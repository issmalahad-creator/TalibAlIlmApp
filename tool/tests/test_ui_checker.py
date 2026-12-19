"""tool/ui_checker: the section list matches the app, and the unsafe-label filter holds."""
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parents[1] / 'ui_checker'
sys.path.insert(0, str(HERE))

import talib_checker  # noqa: E402


def test_features_json_is_current():
    before = (HERE / 'features.json').read_text(encoding='utf-8')
    subprocess.run([sys.executable, str(HERE / 'gen_features.py')], check=True, capture_output=True)
    after = (HERE / 'features.json').read_text(encoding='utf-8')
    assert before == after, 'run: python tool/ui_checker/gen_features.py'
    data = json.loads(after)
    assert len(data['features']) >= 60
    assert all(f['title'].get('ar') and f['title'].get('en') for f in data['features'])
    assert data['drawer']['drawer_title']['ar'] == 'كل الأقسام'


def test_unsafe_labels_are_skipped():
    for name in ['حذف الخطة', 'مسح', 'مسح الكل', 'النسخة الاحتياطية الآن', 'مشاركة', 'حفظ', 'تم', 'إرسال',
                 'تحميل التلاوة', 'Delete', 'Export', 'Add note', 'Sign out', '']:
        assert talib_checker.deny(name), name


def test_study_labels_are_not_skipped():
    for name in ['الحفظ', 'خطة الحفظ', 'المسح على الخفين', 'الناسخ والمنسوخ', 'التالي', 'تمارين',
                 'التفسير', 'Adhkar', 'Memorization', 'Credits']:
        assert not talib_checker.deny(name), name


def test_results_folder_choices(tmp_path):
    a = talib_checker.parse(['--quick', '--results-root', str(tmp_path)])
    out = talib_checker.results_folder(a)
    assert out.parent == tmp_path.resolve() and out.name.endswith('-quick')
    a = talib_checker.parse(['--out', str(tmp_path / 'x')])
    assert talib_checker.results_folder(a) == (tmp_path / 'x').resolve()
    a = talib_checker.parse([])
    assert talib_checker.results_folder(a).name.endswith('-full')


def test_recording_skips_cleanly_without_ffmpeg(tmp_path):
    said = []
    rec = talib_checker.ScreenRecorder(tmp_path, str(tmp_path / 'no-ffmpeg.exe'), 8, 720, said.append)
    assert rec.start().startswith('skipped')
    assert 'never installs' in said[0]
    assert rec.stop() == 'not recorded'
    cmd = talib_checker.ScreenRecorder(tmp_path, sys.executable, 8, 720, said.append).command()
    assert 'gdigrab' in cmd and cmd[-1].endswith('screen_recording.mp4')


def test_small_changes_count_as_changes():
    from PIL import Image, ImageDraw
    base = Image.new('L', (135, 240), 230)
    tick = base.copy()
    ImageDraw.Draw(tick).rectangle([60, 100, 65, 105], fill=40)  # a 24 x 24 px tick at full size
    caret = base.copy()
    ImageDraw.Draw(caret).line([10, 10, 10, 13], fill=40)  # a text caret blinking
    assert talib_checker.Grabber.changed(base, tick)
    assert not talib_checker.Grabber.changed(base, caret)
    assert not talib_checker.Grabber.changed(base, base.copy())
