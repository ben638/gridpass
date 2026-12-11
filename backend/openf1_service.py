import asyncio
import time
from datetime import datetime, timedelta
from typing import Any

import httpx
from fastapi import HTTPException

from schemas import DriverOut, LapSnapshotOut, TelemetryOut

CIRCUIT_ALIASES: dict[str, str] = {
    "monaco": "Monte Carlo",
    "spa": "Spa-Francorchamps",
    "monza": "Monza",
    "silverstone": "Silverstone",
}


class OpenF1Service:
    def __init__(self, client: httpx.AsyncClient, cache_ttl_seconds: int = 600) -> None:
        self._client = client
        self._cache_ttl = cache_ttl_seconds
        self._cache: dict[tuple[str, int], tuple[float, list[TelemetryOut]]] = {}
        self._drivers_cache: dict[tuple[str, int], tuple[float, list[DriverOut]]] = {}

    async def _get(self, path: str, params: dict[str, Any]) -> list[dict[str, Any]]:
        try:
            response = await self._client.get(path, params=params)
            response.raise_for_status()
            return response.json()
        except httpx.HTTPStatusError as exc:
            status = exc.response.status_code
            if status == 429:
                raise HTTPException(
                    status_code=503,
                    detail="Limite de requêtes OpenF1 atteinte, réessaie dans quelques secondes.",
                ) from exc
            raise HTTPException(
                status_code=502,
                detail=f"Erreur OpenF1 ({status}) sur {path}",
            ) from exc
        except httpx.RequestError as exc:
            raise HTTPException(
                status_code=503,
                detail="Impossible de joindre l'API OpenF1.",
            ) from exc

    async def _resolve_race_session_key(self, circuit: str, year: int) -> int:
        circuit_name = CIRCUIT_ALIASES.get(circuit.lower(), circuit)
        sessions = await self._get(
            "/sessions",
            {
                "session_name": "Race",
                "circuit_short_name": circuit_name,
                "year": year,
            },
        )
        if not sessions:
            raise HTTPException(
                status_code=404,
                detail=f"Aucune course OpenF1 trouvée pour '{circuit_name}' en {year}.",
            )
        return int(sessions[-1]["session_key"])

    @staticmethod
    def _format_color(raw_color: Any) -> str:
        if isinstance(raw_color, str):
            cleaned = raw_color.strip().lstrip("#")
            if len(cleaned) == 6:
                return f"#{cleaned.upper()}"
        return "#E8002D"

    @classmethod
    def _build_driver(cls, driver_info: dict[str, Any]) -> DriverOut:
        first = driver_info.get("first_name")
        last = driver_info.get("last_name")
        full_name = (
            f"{first} {last}".strip()
            if first and last
            else driver_info.get("full_name") or driver_info["name_acronym"]
        )
        return DriverOut(
            initials=driver_info["name_acronym"],
            name=full_name,
            team=driver_info.get("team_name") or "F1 Team",
            number=int(driver_info["driver_number"]),
            color=cls._format_color(driver_info.get("team_colour")),
        )

    async def get_pit_stop_telemetry(self,circuit: str = "monaco", year: int = 2026) -> list[TelemetryOut]:
        cache_key = (circuit.lower(), year)
        cached = self._cache.get(cache_key)
        if cached and (time.monotonic() - cached[0]) < self._cache_ttl:
            return cached[1]

        session_key = await self._resolve_race_session_key(circuit, year)

        # Appels séquentiels pour rester sous la limite de 3 req/s d'OpenF1
        drivers_raw = await self._get("/drivers", {"session_key": session_key})
        await asyncio.sleep(0.35)
        laps_raw = await self._get("/laps", {"session_key": session_key})

        # 1. Infos pilotes
        drivers_by_num: dict[int, DriverOut] = {
            int(d["driver_number"]): self._build_driver(d)
            for d in drivers_raw
            if d.get("driver_number") is not None and d.get("name_acronym")
        }

        # 2. Horodatage de fin de chaque tour valide : {driver_num: {lap_num: end_dt}}
        lap_end_times: dict[int, dict[int, datetime]] = {}
        for row in laps_raw:
            num = row.get("driver_number")
            lap_num = row.get("lap_number")
            date_start = row.get("date_start")
            duration = row.get("lap_duration")
            if num is None or lap_num is None or date_start is None or duration is None:
                continue

            start_dt = datetime.fromisoformat(str(date_start).replace("Z", "+00:00"))
            end_dt = start_dt + timedelta(seconds=float(duration))
            lap_end_times.setdefault(int(num), {})[int(lap_num)] = end_dt

        # 3. Position et écart au leader tour par tour
        by_lap: dict[int, list[tuple[int, datetime]]] = {}
        for driver_num, driver_laps in lap_end_times.items():
            if driver_num not in drivers_by_num:
                continue
            for lap_num, end_dt in driver_laps.items():
                by_lap.setdefault(lap_num, []).append((driver_num, end_dt))

        driver_lap_snapshots: dict[int, dict[int, LapSnapshotOut]] = {}
        for lap_num, entries in by_lap.items():
            entries.sort(key=lambda item: item[1])
            leader_end = entries[0][1]
            for pos, (driver_num, end_dt) in enumerate(entries, start=1):
                gap = (
                    0.0
                    if pos == 1
                    else round(max(0.0, (end_dt - leader_end).total_seconds()), 3)
                )
                driver_lap_snapshots.setdefault(driver_num, {})[lap_num] = (
                    LapSnapshotOut(position=pos, gap_to_leader_seconds=gap)
                )

        if not driver_lap_snapshots:
            raise HTTPException(
                status_code=404,
                detail="Aucune donnée de tour exploitable pour cette session.",
            )

        # 4. Tri par classement final (tours bouclés décroissant, puis heure d'arrivée)
        ordered_drivers = sorted(
            driver_lap_snapshots.keys(),
            key=lambda num: (
                -max(lap_end_times[num]),
                lap_end_times[num][max(lap_end_times[num])],
            ),
        )

        results = [
            TelemetryOut(
                driver=drivers_by_num[num],
                laps=driver_lap_snapshots[num],
            )
            for num in ordered_drivers
        ]

        self._cache[cache_key] = (time.monotonic(), results)
        return results

    async def get_drivers(self, circuit: str = "monaco", year: int = 2025) -> list[DriverOut]:
        cache_key = (circuit.lower(), year)
        cached = self._drivers_cache.get(cache_key)
        if cached and (time.monotonic() - cached[0]) < self._cache_ttl:
            return cached[1]

        session_key = await self._resolve_race_session_key(circuit, year)
        drivers_raw = await self._get("/drivers", {"session_key": session_key})

        drivers_by_num: dict[int, DriverOut] = {
            int(d["driver_number"]): self._build_driver(d)
            for d in drivers_raw
            if d.get("driver_number") is not None and d.get("name_acronym")
        }

        drivers = sorted(drivers_by_num.values(), key=lambda d: (d.team, d.number))
        self._drivers_cache[cache_key] = (time.monotonic(), drivers)
        return drivers