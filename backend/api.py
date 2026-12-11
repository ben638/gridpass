import json
import sqlite3
from fastapi import Depends, FastAPI, Query, Request
from fastapi.middleware.cors import CORSMiddleware
from contextlib import asynccontextmanager
import httpx


from openf1_service import OpenF1Service
from database import get_db, init_db
from schemas import TelemetryOut, DriverOut, QuizQuestionOut, RaceBadgeOut

SUPPORTED_LANGS = {"fr", "en"}

def _row_to_badge(row: sqlite3.Row) -> RaceBadgeOut:
    return RaceBadgeOut(
        id=row["id"],
        qr_payload=row["qr_payload"],
        grand_prix_name=row["grand_prix_name"],
        country_code=row["country_code"],
        accent_color=row["accent_color"]
    )

@asynccontextmanager
async def lifespan(app: FastAPI):
    async with httpx.AsyncClient(base_url="https://api.openf1.org/v1", timeout=httpx.Timeout(15.0)) as client:
        app.state.openf1 = OpenF1Service(client)
        init_db()
        yield



app = FastAPI(lifespan=lifespan)
app.add_middleware(CORSMiddleware, allow_origins=["*"], allow_methods=["GET"], allow_headers=["Content-Type", "Accept"])

def get_openf1_service(request: Request) -> OpenF1Service:
    return request.app.state.openf1

# @app.get("/api/v1/quiz/questions", response_model=list[QuizQuestionOut])
# def list_quiz_questions(db: sqlite3.Connection = Depends(get_db)) -> list[QuizQuestionOut]:
#     rows = db.execute("SELECT * FROM quiz_questions ORDER BY id").fetchall()
#     return [
#         QuizQuestionOut(

#             category=row["category"],
#             question=row["question"],
#             options=json.loads(row["options"]),
#             correct_index=row["correct_index"],
#             explanation=row["explanation"],
#         )
#         for row in rows
#     ]

@app.get("/api/v1/quiz/questions", response_model=list[QuizQuestionOut])
def list_quiz_questions_lang(lang: str = Query(default="fr", description="Code langue ISO (fr, en)"), db: sqlite3.Connection = Depends(get_db)) -> list[QuizQuestionOut]:
    target_lang = lang.lower()[:2]
    if target_lang not in SUPPORTED_LANGS:
        target_lang = "fr"
    rows = db.execute(
    """ SELECT q.id, q.correct_index, t.category, t.question, t.options, t.explanation FROM quiz_questions q 
        JOIN quiz_question_translations t ON t.question_id = q.id
        WHERE t.lang = ?
        ORDER BY q.id
    """, (target_lang,)).fetchall()
    return [
        QuizQuestionOut(
            id=row["id"],
            category=row["category"],
            question=row["question"],
            options=json.loads(row["options"]),
            correct_index=row["correct_index"],
            explanation=row["explanation"]
        )
        for row in rows
    ]

@app.get("/api/v1/badges", response_model=list[RaceBadgeOut])
def list_badges(db: sqlite3.Connection = Depends(get_db)) -> list[RaceBadgeOut]:
    rows = db.execute("SELECT * FROM race_badges").fetchall()
    return [_row_to_badge(row) for row in rows]



@app.get("/api/v1/pit-stop/telemetry")
async def get_telemetry(
    circuit: str = Query(default="monaco", description="Slug ou nom court du circuit"),
    year: int = Query(default=2026, ge=2023, le=2026),
    openf1: OpenF1Service = Depends(get_openf1_service),
)-> list[TelemetryOut]:
    return await openf1.get_pit_stop_telemetry(circuit=circuit, year=year)

@app.get("/api/v1/drivers")
async def get_drivers(
    circuit: str = Query(default="monaco", description="Nom du circuit"),
    year: int = Query(default=2026, ge=2023, le=2026),
    openf1: OpenF1Service = Depends(get_openf1_service),
) -> list[DriverOut]:
    return await openf1.get_drivers(circuit=circuit, year=year)

