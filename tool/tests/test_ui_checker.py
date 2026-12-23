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


# ---- journey (one person, start to finish)
import journey  # noqa: E402


def _feature_ids():
    return {f['id'] for f in json.loads((HERE / 'features.json').read_text(encoding='utf-8'))['features']}


def test_journey_file_is_valid():
    data = journey.load()
    assert journey.validate(data, _feature_ids()) == []
    assert len(data['flows']) >= 30


def test_journey_covers_what_was_asked_and_leaves_mosques_out():
    data = journey.load()
    ids = {f['id'] for f in data['flows']}
    for want in ['first_open', 'hifz_mark_surah', 'hifz_plan', 'hifz_time', 'today_session', 'review', 'self_quiz',
                 'my_journey', 'wird', 'activities', 'tasks', 'goals', 'my_time', 'mushaf_goto', 'mushaf_bookmark',
                 'mushaf_listen', 'mushaf_tajweed', 'khatma', 'adhkar', 'tasbih', 'prayer_times', 'prayer_log',
                 'ruqya', 'asma_husna', 'turath_library', 'settings', 'notifications', 'backup', 'downloads']:
        assert want in ids, want
    opened = {st['open'] for f in data['flows'] for st in f['steps'] if 'open' in st}
    assert 'mosques' not in opened
    assert any('مساجدنا' in x['what'] for x in data['not_reached'])
    assert data['flows'][0]['id'] == 'first_open'


def test_journey_validation_catches_mistakes():
    bad = {'flows': [{'id': 'x', 'title': {'ar': 'س', 'en': 'x'}, 'steps': [
        {'open': 'nope'}, {'tap': 'a', 'see': 'b'}, {'tap_at': [2, 0]}, {'tap': 'c', 'colour': 1}]}]}
    probs = '\n'.join(journey.validate(bad, _feature_ids()))
    assert "no section with id 'nope'" in probs
    assert 'exactly one action' in probs
    assert 'tap_at needs' in probs
    assert "unknown keys ['colour']" in probs
    assert "can't tell passed from failed" in probs


def test_journey_text_is_filled_and_summarised():
    persona = {'test_text': 'رحلة الفحص {stamp}'}
    assert journey.fill('مهمة {test_text}', persona, '191230') == 'مهمة رحلة الفحص 191230'
    res = [{'id': 'a', 'title': {'ar': 'أ', 'en': 'a'}, 'codes': ['X-1'], 'status': 'passed', 'reason': ''},
           {'id': 'b', 'title': {'ar': 'ب', 'en': 'b'}, 'codes': [], 'status': 'not reached',
            'reason': 'step 1: «x» not found', 'needs_internet': True}]
    text = '\n'.join(journey.summary_lines(res, [{'what': 'W', 'why': 'Y'}]))
    assert 'passed 1, failed 0, not reached 1' in text
    assert '(needs internet)' in text and '- W: Y' in text


def test_engine_and_network_log_lines_are_not_problems():
    ax = '[ERROR:flutter/shell/platform/common/accessibility_bridge.cc(114)] Failed to update ui::AXTree, error: 7570 will not be in the tree'
    assert talib_checker.ENGINE_NOISE_RE.search(ax)
    assert talib_checker.NETWORK_RE.search('SocketException: Failed host lookup: example.supabase.co')
    assert not talib_checker.ENGINE_NOISE_RE.search('Null check operator used on a null value')
    assert 'mosques' in talib_checker.ON_HOLD


class _FakeChecker:
    """Just enough of Checker for JourneyPlayer: a screen is a set of labels."""

    def __init__(self, screens):
        self.screens = screens  # label pressed -> labels now on screen
        self.labels = {'كل الأقسام'}
        self.features = {'features': [{'id': 'tasks'}]}
        self.journey_first_open_pending = False
        self.rect = (0, 0, 540, 960)
        self.args = type('A', (), {'screen_timeout': 0.1})()
        self.recorded = []
        self.uia = self

    # UI Automation stand-ins
    def everything(self, _root):
        return [{'name': n, 'type': 'Edit' if n.startswith('box') else 'Button', 'rect': (10, 10 + i, 50, 30 + i)}
                for i, n in enumerate(sorted(self.labels))]

    def root(self):
        return None

    def _inside(self, h, r):
        return True

    def center(self, h):
        return h['name']

    def point(self, kind, v):
        return ('pt', tuple(v))

    def click_at(self, xy):
        if isinstance(xy, str) and xy in self.screens:
            self.labels = set(self.screens[xy])

    def shot(self):
        from PIL import Image
        return Image.new('RGB', (8, 8))

    def settle(self, before, timeout):
        return {}

    def go_home(self):
        return True

    def drawer_open(self):
        return False

    def open_section(self, feat):
        self.labels = {'مهمة جديدة'}
        return (None, False, [])

    def ensure_app(self):
        pass

    def stop_audio(self):
        pass

    def keys(self, spec):
        pass

    def type_text(self, text):
        self.typed = text

    def back_button(self):
        return None

    def record(self, *a, **k):
        self.recorded.append((a, k))


def test_journey_player_reports_passed_failed_and_not_reached():
    flow = {'id': 'tasks', 'title': {'ar': 'م', 'en': 't'}, 'steps': [
        {'open': 'tasks'}, {'tap': 'مهمة جديدة'}, {'type': 'مهمة {test_text}', 'into': 'field:1'},
        {'tap': 'إضافة المهمة'}, {'see': 'مهمة {test_text}', 'timeout': 0.3}]}
    data = {'persona': {'test_text': 'فحص'}, 'flows': [flow]}
    ok = _FakeChecker({'مهمة جديدة': {'box1', 'إضافة المهمة'}, 'إضافة المهمة': {'مهمة فحص'}})
    r = journey.JourneyPlayer(ok, data).play()[0]
    assert r['status'] == 'passed', r
    assert ok.typed == 'مهمة فحص'
    saved_lost = _FakeChecker({'مهمة جديدة': {'box1', 'إضافة المهمة'}, 'إضافة المهمة': {'شيء آخر'}})
    r = journey.JourneyPlayer(saved_lost, data).play()[0]
    assert r['status'] == 'failed' and 'step 5' in r['reason']
    no_button = _FakeChecker({})
    no_button.open_section = lambda feat: (False, False, ['side menu did not open'])
    r = journey.JourneyPlayer(no_button, data).play()[0]
    assert r['status'] == 'not reached'


def test_journey_seek_scrolls_to_a_label_and_failures_list_the_screen():
    flow = {'id': 'tasks', 'title': {'ar': 'م', 'en': 't'}, 'steps': [
        {'open': 'tasks'}, {'tap': 'الرحمن', 'seek': 3, 'exact': True}, {'see': 'نُسخ', 'timeout': 0.3}]}
    data = {'persona': {}, 'flows': [flow]}
    far = _FakeChecker({'الرحمن': {'نُسخ'}})
    scrolls = []

    def scroll_at(xy, notches):
        scrolls.append(notches)
        if len(scrolls) == 2:  # the name comes into view after two scrolls
            far.labels = far.labels | {'الرحمن'}
    far.scroll_at = scroll_at
    r = journey.JourneyPlayer(far, data).play()[0]
    assert r['status'] == 'passed', r
    assert scrolls == [-3, -3]
    lost = _FakeChecker({})
    lost.scroll_at = lambda xy, n: None
    r = journey.JourneyPlayer(lost, data).play()[0]
    assert r['status'] == 'failed' and 'step 2' in r['reason']
    assert 'مهمة جديدة' in r['on_screen']
    assert any('on screen: مهمة جديدة' in line for line in journey.summary_lines([r], []))


def test_journey_starts_matches_a_title_not_a_snippet():
    flow = {'id': 'tasks', 'title': {'ar': 'م', 'en': 't'}, 'steps': [
        {'open': 'tasks'}, {'tap': 'رياض الصالحين', 'starts': True, 'pick': 'first'}, {'see': 'فتح', 'timeout': 0.3}]}
    chk = _FakeChecker({'رياض الصالحين للنووي': {'فتح'}, 'فتاوى: من رياض الصالحين': {'خطأ'}})
    chk.open_section = lambda feat: (setattr(chk, 'labels', {'فتاوى: من رياض الصالحين', 'رياض الصالحين للنووي'})
                                     or (None, False, []))
    r = journey.JourneyPlayer(chk, {'persona': {}, 'flows': [flow]}).play()[0]
    assert r['status'] == 'passed', r


def test_journey_first_open_ends_on_home_even_when_the_language_is_preselected():
    first = next(f for f in journey.load()['flows'] if f['id'] == 'first_open')
    lang = next(s for s in first['steps'] if s.get('tap') == 'العربية')
    assert lang.get('optional') and not lang.get('exact')
    assert any(s.get('tap') == 'تخطي' for s in first['steps'])
    assert first['steps'][-1] == {'see': 'كل الأقسام', 'timeout': 15}
