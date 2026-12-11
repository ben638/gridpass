import json
import sqlite3
from collections.abc import Generator
from pathlib import Path

from seeds import seed_questions, seed_races_badges

DB_PATH = Path(__file__).parent / "gridpass.db"


def get_connection() -> sqlite3.Connection:
    conn = sqlite3.connect(DB_PATH, check_same_thread=False)
    conn.row_factory = sqlite3.Row
    return conn


def get_db() -> Generator[sqlite3.Connection, None, None]:
    conn = get_connection()
    try:
        yield conn
    finally:
        conn.close()


def init_db() -> None:
    with get_connection() as conn:
        conn.executescript(
            """
            CREATE TABLE IF NOT EXISTS quiz_questions (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                correct_index INTEGER NOT NULL
            );

            CREATE TABLE IF NOT EXISTS quiz_question_translations (
                question_id INTEGER NOT NULL,
                lang TEXT NOT NULL,
                category TEXT NOT NULL,
                question TEXT NOT NULL,
                options TEXT NOT NULL,
                explanation TEXT NOT NULL,
                PRIMARY KEY (question_id, lang),
                FOREIGN KEY (question_id) REFERENCES quiz_questions(id) ON DELETE CASCADE
            );

            CREATE TABLE IF NOT EXISTS race_badges (
                id TEXT PRIMARY KEY,
                qr_payload TEXT NOT NULL UNIQUE,
                grand_prix_name TEXT NOT NULL,
                country_code TEXT NOT NULL,
                accent_color TEXT NOT NULL
            );
            """
        )

        if conn.execute("SELECT COUNT(*) FROM quiz_questions").fetchone()[0] == 0:

            for item in seed_questions:
                cursor = conn.execute(
                    "INSERT INTO quiz_questions (correct_index) VALUES (?)",
                    (item["correct_index"],),
                )
                question_id = cursor.lastrowid
                conn.executemany(
                    """
                    INSERT INTO quiz_question_translations (
                        question_id, lang, category, question, options, explanation
                    )
                    VALUES (?, ?, ?, ?, ?, ?)
                    """,
                    [
                        (
                            question_id,
                            lang,
                            category,
                            question,
                            json.dumps(options, ensure_ascii=False),
                            explanation,
                        )
                        for lang, (category, question, options, explanation) in item["translations"].items()
                    ]
                )

        if conn.execute("SELECT COUNT(*) FROM race_badges").fetchone()[0] == 0:
            conn.executemany(
                """
                INSERT INTO race_badges (
                    id, qr_payload, grand_prix_name,
                    country_code, accent_color
                )
                VALUES (?, ?, ?, ?, ?)
                """,
                [
                    (
                        id,
                        qr_payload,
                        grand_prix_name,
                        country_code,
                        accent_color
                    )
                    for (id, qr_payload, grand_prix_name, country_code, accent_color) in seed_races_badges
                ]
            )
