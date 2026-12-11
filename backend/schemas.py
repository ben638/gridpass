from pydantic import BaseModel


class DriverOut(BaseModel):
    initials: str
    name: str
    team: str
    number: int
    color: str

class LapSnapshotOut(BaseModel):
    position: int
    gap_to_leader_seconds: float

class TelemetryOut(BaseModel):
    driver: DriverOut
    laps: dict[int, LapSnapshotOut]


class QuizQuestionOut(BaseModel):
    id: int
    category: str
    question: str
    options: list[str]
    correct_index: int
    explanation: str


class RaceBadgeOut(BaseModel):
    id: str
    qr_payload: str
    grand_prix_name: str
    country_code: str
    accent_color: str
