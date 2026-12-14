"""Offline tests for tool/lib — run with: python -m pytest tool/tests"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from lib.arabic import ar_num, fold, locate, locate_all, skeleton, to_int  # noqa: E402
from lib.quran import uthmani  # noqa: E402
from lib.turath import html_to_text  # noqa: E402


def test_digits_round_trip():
    assert ar_num(2203) == '٢٢٠٣'
    assert to_int('٢٢٠٣') == 2203


def test_fold_ignores_harakat_hamza_seats_and_punctuation():
    assert fold('بِاسْمِ اللَّهِ، أَرْقِيكَ!') == fold('باسم الله ارقيك')
    assert fold('إِلَى') == fold('الي')
    assert fold('رقية') == fold('رقيه')


def test_skeleton_drops_spaces():
    assert skeleton('لا بأس  بالرقى') == skeleton('لابأس بالرقى')


def test_locate_returns_original_span_with_last_harakat():
    text = 'قال: «بِسْمِ اللَّهِ أَرْقِيكَ» ثم'
    s, e = locate(text, 'بسم الله ارقيك')
    assert text[s:e] == 'بِسْمِ اللَّهِ أَرْقِيكَ'


def test_locate_keeps_final_hamza():
    text = 'فَابْرُدُوهَا بِالْمَاءِ.'
    s, e = locate(text, 'فابردوها بالما')
    assert text[s:e].endswith('الْمَاءِ')


def test_locate_all_finds_repeats():
    text = 'باسم الله أرقيك من كل شيء، باسم الله أرقيك'
    assert len(locate_all(text, 'باسم الله ارقيك')) == 2
    assert locate(text, 'غير موجود') is None


def test_html_to_text():
    assert html_to_text('<span>أ</span> &quot;ب&quot; &amp;') == 'أ "ب" &'


def test_uthmani_is_whole_and_exact():
    q = uthmani()
    assert len(q) == 6236
    assert (1, 1) in q and (114, 6) in q
