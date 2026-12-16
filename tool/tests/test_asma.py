"""Asma al-Husna builder: every Quran name's ayah is proven offline."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'asma'))
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import build_asma  # noqa: E402


def test_counts_match_the_book():
    assert len(build_asma.NAMES_QURAN) == 81
    assert len(build_asma.NAMES_SUNNAH) == 18
    assert len(set(build_asma.NAMES_QURAN + build_asma.NAMES_SUNNAH)) == 99


def test_every_quran_name_has_a_proven_ayah():
    ayat = build_asma.check_quran_only()
    assert set(ayat) == set(build_asma.NAMES_QURAN)
