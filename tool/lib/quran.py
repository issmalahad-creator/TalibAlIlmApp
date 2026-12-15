"""The app's own Quran text — the only source a builder may copy ayat from."""
from __future__ import annotations

from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
UTHMANI = ROOT / 'assets/quran/quran-uthmani.txt'


@lru_cache(maxsize=1)
def uthmani() -> dict[tuple[int, int], str]:
    """{(surah, ayah): text} from assets/quran/quran-uthmani.txt (6236 ayat)."""
    out: dict[tuple[int, int], str] = {}
    for line in UTHMANI.read_text(encoding='utf-8').splitlines():
        parts = line.split('|', 2)
        if len(parts) == 3 and parts[0].isdigit():
            out[(int(parts[0]), int(parts[1]))] = parts[2]
    if len(out) != 6236:
        raise ValueError(f'{UTHMANI}: {len(out)} ayat, expected 6236')
    return out
