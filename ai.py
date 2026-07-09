import os
import requests

OLLAMA_URL = os.environ.get("OLLAMA_URL", "http://localhost:11434/api/chat")
MODEL = os.environ.get("OLLAMA_MODEL", "llama3.2")


def ask_ai(system: str, user_message: str, max_tokens: int = 600):
    """Talks to a locally-running Ollama server. Free, no API key, no
    internet required after the model is pulled once.
    Returns (text, error) — exactly one will be None."""
    try:
        resp = requests.post(
            OLLAMA_URL,
            json={
                "model": MODEL,
                "messages": [
                    {"role": "system", "content": system},
                    {"role": "user", "content": user_message},
                ],
                "stream": False,
                "options": {"num_predict": max_tokens},
            },
            timeout=120,
        )

        if resp.status_code == 404:
            # Ollama returns 404 both when the server route is wrong (old
            # version) and when the model itself hasn't been pulled yet.
            # Try to tell those two apart from the response body.
            try:
                detail = resp.json().get("error", "")
            except Exception:
                detail = ""
            if "not found" in detail.lower() or not detail:
                return None, (
                    f"Ollama doesn't have the model '{MODEL}' yet. Pull it with:\n"
                    f"  ollama pull {MODEL}\n"
                    f"(Details: {detail or 'model not found'})"
                )
            return None, f"Ollama error: {detail}"

        resp.raise_for_status()
        data = resp.json()
        text = (data.get("message", {}) or {}).get("content", "").strip()
        if not text:
            return None, "The local model returned an empty response. Try again."
        return text, None

    except requests.exceptions.ConnectionError:
        return None, (
            "Couldn't reach Ollama at localhost:11434. Install it from "
            "https://ollama.com, run `ollama serve`, and pull a model with "
            f"`ollama pull {MODEL}` — see README.md for the full setup."
        )
    except requests.exceptions.Timeout:
        return None, "The local model took too long to respond. Try again, or use a smaller model."
    except requests.exceptions.HTTPError as e:
        try:
            detail = resp.json().get("error", str(e))
        except Exception:
            detail = str(e)
        return None, f"Ollama error: {detail}"
    except Exception as e:
        return None, f"AI request failed: {e}"
