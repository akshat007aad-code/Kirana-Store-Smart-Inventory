import hashlib
import random
import re
import string

SPECIAL_CHARS = "!@#$%^&*()_+-=[]{}"


def hash_password(password: str) -> str:
    return hashlib.sha256(password.encode()).hexdigest()


def is_strong_password(password: str) -> bool:
    """Same rules as the original CLI: 8+ chars, upper, lower, digit, special."""
    if len(password) < 8:
        return False
    if not re.search(r"[A-Z]", password):
        return False
    if not re.search(r"[a-z]", password):
        return False
    if not re.search(r"\d", password):
        return False
    if not re.search(r"[!@#$%^&*()_+\-=\[\]{};':\"\\|,.<>\/?]", password):
        return False
    return True


def password_requirements_text():
    return [
        "At least 8 characters",
        "At least one UPPERCASE letter",
        "At least one lowercase letter",
        "At least one number",
        "At least one special symbol (!@#$%^&* etc.)",
    ]


def generate_unique_password(cursor, table: str, length: int = 12) -> str:
    """Generates a strong random password guaranteed not to collide
    (by hash) with an existing password in the given user table."""
    while True:
        password = "".join(
            random.choice(string.ascii_letters + string.digits + SPECIAL_CHARS)
            for _ in range(length)
        )
        if not is_strong_password(password):
            continue
        hashed = hash_password(password)
        cursor.execute(f"SELECT COUNT(*) FROM {table} WHERE password = %s", (hashed,))
        if cursor.fetchone()[0] == 0:
            return password
