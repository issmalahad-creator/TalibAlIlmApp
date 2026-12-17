#!/usr/bin/env python3
"""Build assets/ruqya/ruqya.json — the «الرقية الشرعية» section.

Rule (Ismail 2026-12-14): authentic ruqya only, every item with its source;
Quran text from the app's own quran-uthmani.txt; nothing typed from memory;
anything without an authentic source stays out.

How each kind of item is proven:
- Quran: the ayat are read from assets/quran/quran-uthmani.txt by number.
- Hadith: for every cited (collection, number) the anchor words are found
  inside THAT hadith of the Turath edition (tool/ruqya/turath_check.py). The
  text shown in the app is cut from the source page, not written here.
- Grade: al-Bukhari and Muslim need none. Anything else must carry al-Albani's
  «صحيح» or «حسن» as printed under it in «الجامع الصغير وزيادته» (Turath
  21659), with its «صحيح الجامع» number; a «ضعيف» verdict fails the build.
- Scholars' practice: the scholar's own words are found on the cited page.

    python tool/ruqya/build_ruqya.py          # build (fetches what is missing)
    python tool/ruqya/build_ruqya.py --check  # build in memory, compare with the asset

Any item that cannot be proven stops the build; nothing is skipped silently.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from turath_check import (SHARH, CheckError, albani_grade, albani_grade_kalim,  # noqa: E402
                          extract, find_hadith, full_hadith, scholar_quote, sharh_quote)

sys.stdout.reconfigure(encoding='utf-8')
ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'assets/ruqya/ruqya.json'
QURAN = ROOT / 'assets/quran/quran-uthmani.txt'
VERSION = 2

# Turath editions (numbering as printed in them).
COLLECTIONS = {
    'bukhari': (1681, 'صحيح البخاري', 'ط السلطانية'),
    'muslim': (1727, 'صحيح مسلم', 'ت عبد الباقي'),
    'abudawud': (1726, 'سنن أبي داود', 'ت محيي الدين عبد الحميد'),
    'tirmidhi': (7895, 'سنن الترمذي', 'ت بشار'),
    'ibnmajah': (1198, 'سنن ابن ماجه', 'ت عبد الباقي'),
    'ahmad': (25794, 'مسند أحمد', 'ط الرسالة'),
}
SAHIHAYN = {'bukhari', 'muslim'}

# ---------------------------------------------------------------- the list
# h(collection, number, anchor) — anchor: words that must occur in that hadith.
# text=(start, end): the dua as cut from the FIRST reference's page.
# how=(start, end): the instruction around it, cut the same way.
# grade: anchor to look up al-Albani's verdict (non-Sahihayn first reference).


def h(c, n, a):
    return {'c': c, 'n': n, 'a': a}


SECTIONS = [
    {'id': 'usul', 'title': 'ruqya_sec_usul', 'items': [
        {'id': 'shifa', 'kind': 'quran', 'title': 'القرآن شفاء', 'ayat': [(17, 82, 82)]},
        {'id': 'asal', 'kind': 'hadith', 'title': 'العسل شفاء: صدق الله وكذب بطن أخيك', 'ayat': [(16, 69, 69)],
         'refs': [h('bukhari', 5684, 'صدق الله وكذب بطن أخيك')],
         'text': ('أخي يشتكي بطنه', 'فبرأ')},
        {'id': 'la_basa', 'kind': 'hadith', 'title': 'لا بأس بالرقى ما لم تكن شركًا',
         'refs': [h('muslim', 2200, 'اعرضوا علي رقاكم')],
         'text': ('اعرضوا علي رقاكم', 'فيه شرك')},
        {'id': 'nafa', 'kind': 'hadith', 'title': 'من استطاع أن ينفع أخاه',
         'refs': [h('muslim', 2199, 'من استطاع منكم أن ينفع أخاه فليفعل')],
         'text': ('من استطاع منكم', 'فليفعل')},
        {'id': 'nafth', 'kind': 'hadith', 'title': 'النفث في الرقية ومسح المريض',
         'refs': [h('bukhari', 5735, 'كنت أنفث عليه بهن'), h('muslim', 2192, 'لأنها كانت أعظم بركة')],
         'text': ('كان ينفث على نفسه', 'لبركتها')},
    ]},
    {'id': 'quran', 'title': 'ruqya_sec_quran', 'items': [
        {'id': 'fatiha', 'kind': 'quran', 'title': 'الفاتحة', 'ayat': [(1, 1, 7)],
         'refs': [h('bukhari', 5749, 'وما يدريك أنها رقية'), h('muslim', 2201, 'أنها رقية')],
         'how': ('وما يدريك أنها رقية', None)},
        {'id': 'kursi', 'kind': 'quran', 'title': 'آية الكرسي', 'ayat': [(2, 255, 255)],
         'refs': [h('bukhari', 2311, 'لن يزال عليك من الله حافظ')],
         'how': ('لن يزال عليك من الله حافظ', 'حتى تصبح')},
        {'id': 'baqara_end', 'kind': 'quran', 'title': 'خواتيم سورة البقرة', 'ayat': [(2, 285, 286)],
         'refs': [h('bukhari', 5009, 'من آخر سورة البقرة في ليلة كفتاه'),
                  h('muslim', 808, 'من آخر سورة البقرة في ليلة كفتاه')],
         'how': ('من قرأ بالآيتين', 'كفتاه')},
        {'id': 'muawwidhat', 'kind': 'quran', 'title': 'الإخلاص والمعوذتان (المعوذات)',
         'ayat': [(112, 1, 4), (113, 1, 5), (114, 1, 6)],
         'refs': [h('bukhari', 5016, 'كان إذا اشتكى يقرأ على نفسه بالمعوذات'),
                  h('muslim', 2192, 'كان إذا اشتكى يقرأ على نفسه بالمعوذات')],
         'how': ('كان إذا اشتكى يقرأ على نفسه بالمعوذات', 'وينفث')},
        {'id': 'muawwidhat_sleep', 'kind': 'quran', 'title': 'المعوذات عند النوم',
         'ayat': [(112, 1, 4), (113, 1, 5), (114, 1, 6)],
         'refs': [h('bukhari', 5017, 'جمع كفيه ثم نفث فيهما')],
         'how': ('جمع كفيه ثم نفث فيهما', 'ثلاث مرات')},
        {'id': 'muawwidhatan_jinn', 'kind': 'hadith', 'title': 'المعوذتان أغنتا عن غيرهما',
         'refs': [h('tirmidhi', 2058, 'حتى نزلت المعوذتان')],
         'text': ('كان رسول الله', 'ما سواهما'),
         'grade': 'يتعوذ من الجان وعين الإنسان حتى نزلت المعوذتان'},
        {'id': 'baqara_house', 'kind': 'quran', 'title': 'سورة البقرة في البيت', 'ayat': [(2, 1, 5)],
         'ayat_note': 'ruqya_whole_surah',
         'refs': [h('muslim', 780, 'إن الشيطان ينفر من البيت الذي تقرأ فيه سورة البقرة')],
         'how': ('لا تجعلوا بيوتكم مقابر', 'سورة البقرة')},
    ]},
    {'id': 'dua', 'title': 'ruqya_sec_dua', 'items': [
        {'id': 'adhhib', 'kind': 'hadith', 'title': 'أذهب البأس رب الناس',
         'refs': [h('bukhari', 5743, 'اللهم رب الناس أذهب البأس'),
                  h('muslim', 2191, 'لا يغادر سقما')],
         'text': ('اللهم رب الناس', 'لا يغادر سقما'), 'how': ('كان يعوذ بعض أهله', 'اليمنى')},
        {'id': 'imsah', 'kind': 'hadith', 'title': 'امسح البأس رب الناس',
         'refs': [h('bukhari', 5744, 'امسح البأس رب الناس')],
         'text': ('امسح البأس', 'إلا أنت')},
        {'id': 'mudhhib', 'kind': 'hadith', 'title': 'رقية رسول الله ﷺ (حديث أنس)',
         'refs': [h('bukhari', 5742, 'مذهب الباس')],
         'text': ('اللهم رب الناس', 'لا يغادر سقما')},
        {'id': 'jibril', 'kind': 'hadith', 'title': 'رقية جبريل للنبي ﷺ',
         'refs': [h('muslim', 2186, 'أرقيك من كل شيء يؤذيك')],
         'text': ('باسم الله أرقيك', 'يشفيك باسم الله أرقيك')},
        {'id': 'yubrik', 'kind': 'hadith', 'title': 'بسم الله يبريك',
         'refs': [h('muslim', 2185, 'يبريك')],
         'text': ('باسم الله يبريك', 'ذي عين')},
        {'id': 'yunka', 'kind': 'hadith', 'title': 'اللهم اشف عبدك ينكأ لك عدوا',
         'refs': [h('abudawud', 3107, 'ينكأ لك عدوا')],
         'text': ('اللهم اشف عبدك', 'إلى جنازة'), 'how': ('إذا جاء الرجل يعود مريضا', 'فليقل'),
         'grade': ('under',)},
        {'id': 'pain', 'kind': 'hadith', 'title': 'ضع يدك على موضع الألم',
         'refs': [h('muslim', 2203, 'وقدرته من شر ما أجد وأحاذر')],
         'text': ('ضع يدك', 'وأحاذر')},
        {'id': 'asalu', 'kind': 'hadith', 'title': 'أسأل الله العظيم أن يشفيك',
         'refs': [h('abudawud', 3106, 'أسأل الله العظيم رب العرش العظيم أن يشفيك'),
                  h('tirmidhi', 2083, 'أسأل الله العظيم رب العرش العظيم أن يشفيك')],
         'text': ('من عاد مريضا', 'من ذلك المرض'),
         'grade': 'أسأل الله العظيم رب العرش العظيم أن يشفيك'},
        {'id': 'turba', 'kind': 'hadith', 'title': 'تربة أرضنا بريقة بعضنا',
         'refs': [h('bukhari', 5745, 'تربة أرضنا'), h('muslim', 2194, 'تربة أرضنا')],
         'text': ('بسم الله', 'بإذن ربنا')},
        {'id': 'ishfi', 'kind': 'hadith', 'title': 'الدعاء للمريض باسمه',
         'refs': [h('bukhari', 5659, 'اللهم اشف سعدا')],
         'text': ('اللهم اشف سعدا', 'هجرته')},
        {'id': 'hasan_husayn', 'kind': 'hadith', 'title': 'تعويذ الأولاد',
         'refs': [h('bukhari', 3371, 'من كل شيطان وهامة')],
         'text': ('أعوذ بكلمات الله التامة', 'لامة')},
        {'id': 'kalimat_ghadab', 'kind': 'hadith', 'title': 'التعوذ من الفزع في النوم',
         'refs': [h('abudawud', 3893, 'التامة من غضبه'), h('tirmidhi', 3528, 'من غضبه وعقابه')],
         'text': ('أعوذ بكلمات الله التامة', 'يحضرون'),
         'grade': 'من غضبه وعقابه وشر عباده'},
    ]},
    {'id': 'hisn', 'title': 'ruqya_sec_hisn', 'items': [
        {'id': 'bismillah', 'kind': 'hadith', 'title': 'بسم الله الذي لا يضر مع اسمه شيء',
         'refs': [h('abudawud', 5088, 'لا يضر مع اسمه شيء'), h('tirmidhi', 3388, 'لا يضر مع اسمه شيء')],
         'text': ('بسم الله الذي لا يضر', 'السميع العليم'),
         'grade': 'لا يضر مع اسمه شيء في الأرض ولا في السماء'},
        {'id': 'tammat', 'kind': 'hadith', 'title': 'أعوذ بكلمات الله التامات من شر ما خلق',
         'refs': [h('muslim', 2708, 'من شر ما خلق لم يضره شيء')],
         'text': ('من نزل منزلا', 'من منزله ذلك')},
        {'id': 'aqrab', 'kind': 'hadith', 'title': 'التعوذ في المساء (من لدغة العقرب)',
         'refs': [h('muslim', 2709, 'لم تضرك')],
         'text': ('أعوذ بكلمات الله', 'لم تضرك')},
        {'id': 'rabb_samawat', 'kind': 'hadith', 'title': 'اللهم رب السماوات السبع',
         'refs': [h('muslim', 2713, 'فالق الحب والنوى')],
         'text': ('اللهم رب السماوات', 'من الفقر')},
    ]},
    {'id': 'ayn', 'title': 'ruqya_sec_ayn', 'items': [
        {'id': 'ayn_haqq', 'kind': 'hadith', 'title': 'العين حق والاغتسال لها',
         'refs': [h('muslim', 2188, 'العين حق')],
         'text': ('العين حق', 'فاغسلوا')},
        {'id': 'istirqa_ayn', 'kind': 'hadith', 'title': 'الأمر بالرقية من العين',
         'refs': [h('bukhari', 5738, 'أمر أن يسترقى من العين'), h('muslim', 2195, 'من العين')],
         'text': ('أمرني رسول الله', 'من العين')},
        {'id': 'nazra', 'kind': 'hadith', 'title': 'استرقوا لها فإن بها النظرة',
         'refs': [h('bukhari', 5739, 'فإن بها النظرة'), h('muslim', 2197, 'فاسترقوا لها')],
         'text': ('استرقوا لها', 'النظرة')},
        {'id': 'baraka', 'kind': 'hadith', 'title': 'الدعاء بالبركة عند الإعجاب',
         'refs': [h('ibnmajah', 3509, 'فليدع له بالبركة')],
         'text': ('إذا رأى أحدكم', 'بالبركة'),
         'grade': 'إذا رأى أحدكم من أخيه ما يعجبه فليدع له بالبركة'},
        {'id': 'mashaallah', 'kind': 'quran', 'title': 'ما شاء الله لا قوة إلا بالله', 'ayat': [(18, 39, 39)]},
    ]},
    {'id': 'sihr', 'title': 'ruqya_sec_sihr', 'items': [
        {'id': 'sihr_nabi', 'kind': 'hadith', 'title': 'سحر النبي ﷺ وشفاؤه بالدعاء',
         'refs': [h('bukhari', 5763, 'لبيد بن الأعصم'), h('muslim', 2189, 'لبيد بن الأعصم')],
         'text': ('لكنه دعا ودعا', 'عافاني الله')},
        {'id': 'ajwa', 'kind': 'hadith', 'title': 'سبع تمرات عجوة',
         'refs': [h('bukhari', 5769, 'سبع تمرات عجوة'), h('muslim', 2047, 'سم ولا سحر')],
         'text': ('من تصبح', 'ولا سحر')},
        {'id': 'batala', 'kind': 'hadith', 'title': 'سورة البقرة لا تستطيعها البطلة (السحرة)',
         'refs': [h('muslim', 804, 'ولا يستطيعها البطلة')],
         'text': ('اقرؤوا سورة البقرة', 'السحرة')},
    ]},
    {'id': 'jinn', 'title': 'ruqya_sec_jinn', 'items': [
        {'id': 'hirz', 'kind': 'hadith', 'title': 'حرز من الشيطان يومه ذلك',
         'refs': [h('bukhari', 3293, 'حرزا من الشيطان'), h('muslim', 2691, 'حرزا من الشيطان')],
         'text': ('لا إله إلا الله وحده لا شريك له', 'حتى يمسي')},
        {'id': 'majnun', 'kind': 'hadith', 'title': 'الرقية بالفاتحة على المعتوه (المجنون)',
         'refs': [h('abudawud', 3420, 'جمع بزاقه')],
         'text': ('فرقاه بأم القرآن', 'برقية حق'), 'how': ('ثلاثة أيام غدوة وعشية', 'ثم تفل'),
         'grade': ('under',)},
        {'id': 'ukhruj', 'kind': 'hadith', 'title': '«اخرج عدو الله»: الرقية لمن يعرض له الشيطان',
         'refs': [h('ibnmajah', 3548, 'اخرج عدو الله')],
         'text': ('ذاك الشيطان ادنه', 'ثلاث مرات'), 'how': ('فضرب صدري بيده', 'ثلاث مرات'),
         'grade': ('under',)},
        {'id': 'bayt', 'kind': 'hadith', 'title': 'ذكر الله عند دخول البيت والطعام',
         'refs': [h('muslim', 2018, 'لا مبيت لكم ولا عشاء')],
         'text': ('إذا دخل الرجل بيته', 'والعشاء')},
        {'id': 'abwab', 'kind': 'hadith', 'title': 'إغلاق الأبواب وذكر اسم الله عند المساء',
         'refs': [h('bukhari', 3304, 'فإن الشيطان لا يفتح بابا مغلقا'), h('muslim', 2012, 'لا يفتح بابا مغلقا')],
         'text': ('إذا كان جنح الليل', 'لا يفتح بابا مغلقا')},
        {'id': 'khala', 'kind': 'hadith', 'title': 'دعاء دخول الخلاء',
         'refs': [h('bukhari', 142, 'أعوذ بك من الخبث'), h('muslim', 375, 'أعوذ بك من الخبث')],
         'text': ('اللهم إني أعوذ بك من الخبث', 'والخبائث')},
        {'id': 'ahl', 'kind': 'hadith', 'title': 'التسمية عند إتيان الأهل',
         'refs': [h('bukhari', 6388, 'وجنب الشيطان ما رزقتنا'), h('muslim', 1434, 'وجنب الشيطان ما رزقتنا')],
         'text': ('اللهم جنبنا الشيطان', 'أبدا')},
    ]},
    {'id': 'ladgha', 'title': 'ruqya_sec_ladgha', 'items': [
        {'id': 'hima', 'kind': 'hadith', 'title': 'الرقية من كل ذي حمة',
         'refs': [h('bukhari', 5741, 'من كل ذي حمة')],
         'text': ('رخص النبي', 'حمة')},
        {'id': 'namla', 'kind': 'hadith', 'title': 'الرقية من العين والحمة والنملة',
         'refs': [h('muslim', 2196, 'والحمة والنملة')],
         'text': ('رخص رسول الله', 'والنملة')},
        {'id': 'namla_teach', 'kind': 'hadith', 'title': 'تعليم رقية النملة (الشفاء بنت عبد الله)',
         'refs': [h('abudawud', 3887, 'رقية النملة')],
         'text': ('ألا تعلمين', 'الكتابة'), 'grade': ('under',)},
    ]},
    {'id': 'hamm', 'title': 'ruqya_sec_hamm', 'items': [
        {'id': 'karb', 'kind': 'hadith', 'title': 'دعاء الكرب',
         'refs': [h('bukhari', 6346, 'لا إله إلا الله العظيم الحليم'),
                  h('muslim', 2730, 'لا إله إلا الله العظيم الحليم')],
         'text': ('لا إله إلا الله العظيم', 'العرش الكريم')},
        {'id': 'hamm_hazan', 'kind': 'hadith', 'title': 'التعوذ من الهم والحزن',
         'refs': [h('bukhari', 6363, 'من الهم والحزن')],
         'text': ('اللهم إني أعوذ بك من الهم', 'وغلبة الرجال')},
        {'id': 'abduka', 'kind': 'hadith', 'title': 'اللهم إني عبدك',
         'refs': [h('ahmad', 3712, 'ناصيتي بيدك ماض في حكمك')],
         'text': ('اللهم إني عبدك', 'وذهاب همي'),
         'grade': ('kalim', 'ما أصاب عبدا هم ولا حزن')},
        {'id': 'rahmataka', 'kind': 'hadith', 'title': 'دعوات المكروب',
         'refs': [h('abudawud', 5090, 'اللهم رحمتك أرجو')],
         'text': ('اللهم رحمتك أرجو', 'إلا أنت'),
         'grade': 'اللهم رحمتك أرجو فلا تكلني إلى نفسي طرفة عين'},
        {'id': 'dhunnun', 'kind': 'hadith', 'title': 'دعوة ذي النون',
         'refs': [h('tirmidhi', 3505, 'دعوة ذي النون')],
         'text': ('لا إله إلا أنت سبحانك', 'من الظالمين'),
         'grade': 'وهو في بطن الحوت'},
        {'id': 'allah_rabbi', 'kind': 'hadith', 'title': 'الله الله ربي لا أشرك به شيئًا',
         'refs': [h('abudawud', 1525, 'الله الله ربي لا أشرك به شيئا')],
         'text': ('الله الله ربي', 'شيئا'),
         'grade': 'الله الله ربي لا أشرك به شيئا'},
    ]},
    {'id': 'waswasa', 'title': 'ruqya_sec_waswasa', 'items': [
        {'id': 'khinzab', 'kind': 'hadith', 'title': 'الوسوسة في الصلاة',
         'refs': [h('muslim', 2203, 'يقال له خنزب')],
         'text': ('ذاك شيطان', 'ثلاثا')},
        {'id': 'man_khalaq', 'kind': 'hadith', 'title': 'وسوسة «من خلق ربك؟»',
         'refs': [h('bukhari', 3276, 'فليستعذ بالله ولينته'), h('muslim', 134, 'فليستعذ بالله ولينته')],
         'text': ('يأتي الشيطان أحدكم', 'ولينته')},
        {'id': 'hulm', 'kind': 'hadith', 'title': 'الحلم المكروه',
         'refs': [h('muslim', 2262, 'فليبصق عن يساره ثلاثا')],
         'text': ('إذا رأى أحدكم الرؤيا يكرهها', 'عليه')},
        {'id': 'ghadab', 'kind': 'hadith', 'title': 'عند الغضب',
         'refs': [h('bukhari', 6115, 'أعوذ بالله من الشيطان الرجيم'),
                  h('muslim', 2610, 'أعوذ بالله من الشيطان الرجيم')],
         'text': ('إني لأعلم كلمة', 'الرجيم')},
        {'id': 'humma', 'kind': 'hadith', 'title': 'الحمى',
         'refs': [h('bukhari', 5725, 'من فيح جهنم')],
         'text': ('الحمى من فيح جهنم', 'بالماء')},
    ]},
    {'id': 'ahkam', 'title': 'ruqya_sec_ahkam', 'items': [
        {'id': 'tawakkul', 'kind': 'hadith', 'title': 'الذين لا يسترقون وعلى ربهم يتوكلون',
         'refs': [h('bukhari', 5705, 'لا يسترقون'), h('muslim', 218, 'لا يسترقون')],
         'text': ('هم الذين لا يسترقون', 'يتوكلون')},
        {'id': 'tamima', 'kind': 'hadith', 'title': 'من علق تميمة',
         'refs': [h('ahmad', 17422, 'من علق تميمة فقد أشرك')],
         'text': ('من علق تميمة', 'أشرك'),
         'grade': 'من علق تميمة فقد أشرك'},
        {'id': 'arraf', 'kind': 'hadith', 'title': 'إتيان العرافين',
         'refs': [h('muslim', 2230, 'من أتى عرافا')],
         'text': ('من أتى عرافا', 'ليلة')},
        {'id': 'kahin', 'kind': 'hadith', 'title': 'تصديق الكهان',
         'refs': [h('ahmad', 9536, 'فصدقه بما يقول')],
         'text': ('من أتى كاهنا', 'على محمد'),
         'grade': 'فصدقه بما يقول فقد كفر بما أنزل على محمد'},
    ]},
]

# Scholars' practice — verses not tied to a hadith about ruqya, read on the
# word of the scholars named here; each quote is checked on its page.
SCHOLARS = {
    'id': 'ulama', 'title': 'ruqya_sec_ulama', 'items': [
        {'id': 'sihr_ayat', 'kind': 'scholar', 'title': 'آيات السحر وعلاجه بعد وقوعه',
         'ayat': [(7, 117, 119), (10, 79, 82), (20, 65, 69), (2, 255, 255),
                  (109, 1, 6), (112, 1, 4), (113, 1, 5), (114, 1, 6)],
         'quotes': [
             {'book': 21537, 'page_id': 1242, 'name': 'مجموع فتاوى ابن باز',
              'quote': 'ومن علاج السحر بعد وقوعه أيضا وهو علاج نافع للرجل إذا حبس من جماع أهله أن يأخذ سبع ورقات من السدر الأخضر'},
             {'book': 21537, 'page_id': 1242, 'name': 'مجموع فتاوى ابن باز',
              'quote': 'وآيات السحر التي في سورة الأعراف'},
             {'book': 21537, 'page_id': 1243, 'name': 'مجموع فتاوى ابن باز',
              'quote': 'وبعد قراءة ما ذكر في الماء يشرب منه ثلاث مرات ويغتسل بالباقي'},
             {'book': 235, 'page_id': 1244, 'name': 'الذكر والدعاء والعلاج بالرقى (القحطاني)',
              'quote': 'لم يرد في استعمال ورق السدر في رقية شيء مرفوع'},
         ]},
        {'id': 'fatiha_seven', 'kind': 'scholar', 'title': 'تكرار الفاتحة وآيات الرقية',
         'ayat': [(1, 1, 7)],
         'quotes': [
             {'book': 107, 'page_id': 1246, 'name': 'فتاوى نور على الدرب لابن باز',
              'quote': 'الفاتحة تقرأها سبع مرات، آية الكرسي كذلك'},
         ]},
        {'id': 'water', 'kind': 'scholar', 'title': 'القراءة في الماء',
         'quotes': [
             {'book': 107, 'page_id': 1237, 'name': 'فتاوى نور على الدرب لابن باز',
              'quote': 'وإن قرأ ذلك في ماء ثم شرب منه واغتسل به فذلك أيضا من أسباب الشفاء'},
             {'book': 107, 'page_id': 1237, 'name': 'فتاوى نور على الدرب لابن باز',
              'quote': 'وينبغي أن يختار لذلك من أهل الخير المعروفين بالخير والعلم والفضل'},
         ]},
        {'id': 'nushra', 'kind': 'scholar', 'title': 'ما لا يجوز في علاج السحر',
         'quotes': [
             {'book': 21537, 'page_id': 1243, 'name': 'مجموع فتاوى ابن باز',
              'quote': 'وأما علاجه بعمل السحرة الذي هو التقرب إلى الجن بالذبح أو غيره من القربات فهذا لا يجوز'},
             {'book': 21537, 'page_id': 1243, 'name': 'مجموع فتاوى ابن باز',
              'quote': 'أما حله بالرقية والمتعوذات الشرعية والأدوية المباحة فلا بأس بذلك'},
         ]},
    ]}


# --------------------------------------------------------------- building

def load_quran() -> dict[tuple[int, int], str]:
    q = {}
    for line in QURAN.read_text(encoding='utf-8').splitlines():
        parts = line.split('|', 2)
        if len(parts) == 3 and parts[0].isdigit():
            q[(int(parts[0]), int(parts[1]))] = parts[2].strip()
    if len(q) != 6236:
        raise CheckError(f'quran-uthmani.txt has {len(q)} ayat, expected 6236')
    return q


def ayat(quran, ranges):
    out = []
    for s, a1, a2 in ranges:
        if a2 < a1:
            raise CheckError(f'bad range {s}:{a1}-{a2}')
        for a in range(a1, a2 + 1):
            if (s, a) not in quran:
                raise CheckError(f'no ayah {s}:{a}')
            out.append({'s': s, 'a': a, 't': quran[(s, a)]})
    return out


# ------------------------------------------------- how it is done (sharh)
# The commentators' own words, cut from the page named here (start … end):
# 1711 = an-Nawawi, «شرح صحيح مسلم»; 1673 = Ibn Hajar, «فتح الباري».


def s(book, page, start, end):
    return {'book': book, 'page': page, 'start': start, 'end': end}


NAWAWI, FATH = 1711, 1673
SHARH_FOR = {
    'la_basa': [s(NAWAWI, 3200, 'وقد نقلوا بالإجماع على جواز الرقى', 'لجواز أن يكون فيه كفر')],
    'nafth': [s(NAWAWI, 3213, 'والنفث نفخ لطيف', 'فجعل يجمع بزاقه ويتفل'),
              s(FATH, 5970, 'في هذه الترجمة إشارة إلى الرد على من كره النفث', 'أن فيه ريقا خفيفا')],
    'fatiha': [s(FATH, 2747, 'قوله: (وما يدريك أنها رقية) قال الداودي', 'وهو لائق هنا'),
               s(FATH, 5971, 'ووقع في هذه الرواية: فجعل يتفل ويقرأ', 'جاز النفث بطريق الأولى'),
               s(FATH, 5959, 'وقال ابن القيم: إذا ثبت أن لبعض الكلام', 'أن يستشفى بها من كل داء')],
    'kursi': [s(FATH, 2779, 'وفي الحديث من الفوائد غير ما تقدم أن الشيطان قد يعلم', 'فتمكن رؤيته')],
    'muawwidhat': [s(FATH, 5958, 'قال ابن بطال: في المعوذات جوامع من الدعاء', 'يكتفي بها')],
    'adhhib': [s(FATH, 5968, 'قوله: (يمسح بيده اليمنى) أي على الوجع', 'لزوال ذلك الوجع')],
    'jibril': [s(NAWAWI, 3201, 'هذا تصريح بالرقى بأسماء الله تعالى', 'شكا من الراوي في لفظه')],
    'turba': [s(NAWAWI, 3215, 'قال جمهور العلماء المراد بأرضنا', 'في حال المسح'),
              s(FATH, 5969, 'قوله: (تربة أرضنا) خبر مبتدأ محذوف', 'يدل على استحباب ذلك عند الرقية')],
    'ayn_haqq': [s(NAWAWI, 3203, 'وصفة وضوء العائن عند العلماء', 'صبه من خلفه على رأسه')],
    'nazra': [s(NAWAWI, 3216, 'أما السفعة', 'وقيل أخذة من الشيطان')],
    'baraka': [s(FATH, 5966, 'وفي الحديث من الفوائد أيضا أن العائن إذا عرف', 'ويكون ذلك رقية منه')],
    'sihr_nabi': [s(FATH, 5989, 'قال النووي: فيه استحباب الدعاء عند حصول الأمور المكروهات',
                    'وكل من المقامين غاية في الكمال')],
    'ajwa': [s(NAWAWI, 3040, 'وفي هذه الأحاديث فضيلة تمر المدينة', 'فيجب الإيمان بها واعتقاد فضلها')],
    'hima': [s(NAWAWI, 3200, 'أما قوله في الحديث الآخر لا رقية إلا من عين أو حمة فقال العلماء',
               'لشدة الضرر فيهما')],
    'namla': [s(NAWAWI, 3215, 'وأما النملة فبفتح النون', 'تخرج فى الجنب'),
              s(NAWAWI, 3216, 'ليس معناه تخصيص جوازها بهذه الثلاثة', 'في غير هذه الثلاثة')],
    'khinzab': [s(NAWAWI, 3221, 'وفي هذا الحديث استحباب التعوذ من الشيطان', 'التفل عن اليسار ثلاثا')],
    'tawakkul': [s(NAWAWI, 3200, 'بل المدح في ترك الرقى المراد بها', 'بل هو سنة')],
}


def clean(t: str) -> str:
    t = re.sub(r'⦗[^⦘]*⦘', '', t)          # printed-page markers inside the text
    t = re.sub(r'\(\^?[٠-٩0-9]+\)', '', t)  # footnote calls
    t = t.replace('«', '').replace('»', '').replace('"', '')
    t = re.sub(r'\s+', ' ', t)
    return t.strip(' ،,.:')


def cite(found, ref):
    book, name, edition = COLLECTIONS[ref['c']]
    m = found['meta']
    out = {'c': ref['c'], 'book': name, 'edition': edition, 'n': ref['n'],
           'turath': book, 'page_id': found['page_id'],
           'vol': str(m.get('vol', '')), 'page': m.get('page')}
    if found.get('sub') is not None:
        out['sub'] = found['sub']
    return out


def grade_under(found, ref):
    """al-Albani's grade as the edition prints it right under the hadith
    («[حكم الألباني]: صحيح») — for a hadith that al-Jami' does not hold."""
    g = re.search(r'\[حكم الألباني\]\s*:?\s*([^\n\[]+)', found['text'][found['span'][1]:])
    if not g:
        raise CheckError(f"{ref['c']} {ref['n']}: no grade printed under the hadith")
    grade = g.group(1).strip()
    if not grade.startswith(('صحيح', 'حسن')):
        raise CheckError(f"al-Albani grades {ref['c']} {ref['n']} {grade}: left out")
    return {'grade': grade, 'by': 'الألباني', 'work': COLLECTIONS[ref['c']][1], 'number': ref['n'],
            'under_hadith': True}


def build_item(item, quran, log):
    out = {'id': item['id'], 'kind': item['kind'], 'title': item['title']}
    if item.get('ayat'):
        out['ayat'] = ayat(quran, item['ayat'])
        out['ranges'] = [list(r) for r in item['ayat']]
    if item.get('ayat_note'):
        out['ayat_note'] = item['ayat_note']
    refs, first, first_ref = [], None, None
    for ref in item.get('refs', []):
        book = COLLECTIONS[ref['c']][0]
        found = find_hadith(book, ref['n'], ref['a'], muslim=ref['c'] == 'muslim')
        r = cite(found, ref)
        # the whole hadith: its story and the words around the dua
        r['full'] = clean(full_hadith(book, ref['n'], found, muslim=ref['c'] == 'muslim'))
        refs.append(r)
        first = first or found
        first_ref = first_ref or ref
        log.append(f"  ✓ {item['id']}: {ref['c']} {ref['n']} (Turath {book}, page {found['page_id']})")
    if refs:
        out['refs'] = refs
    def cut(spec):
        try:
            return clean(extract(first['text'], *spec))
        except CheckError:  # the hadith began on the page before
            return clean(extract(first['with_prev'], *spec))

    if item.get('text'):
        out['text'] = cut(item['text'])
    if item.get('how'):
        out['how'] = cut(item['how'])
    if item['kind'] == 'hadith' and not refs:
        raise CheckError(f"{item['id']}: a hadith item without a reference")
    primary = item.get('refs', [{}])[0].get('c')
    if primary and primary not in SAHIHAYN:
        if not item.get('grade'):
            raise CheckError(f"{item['id']}: {primary} needs a grade")
        g = item['grade']
        if isinstance(g, tuple) and g[0] == 'kalim':
            # the grade is in «تخريج الكلم الطيب» instead of al-Jami'
            out['grade'] = albani_grade_kalim(g[1])
        elif isinstance(g, tuple) and g[0] == 'under':
            out['grade'] = grade_under(first, first_ref)
        else:
            out['grade'] = albani_grade(g)
        log.append(f"  ✓ {item['id']}: al-Albani {out['grade']['grade']} ({out['grade']['work']} {out['grade']['number']})")
    if item.get('sharh') or SHARH_FOR.get(item['id']):
        sh = []
        for q in item.get('sharh') or SHARH_FOR[item['id']]:
            got = sharh_quote(q['book'], q['start'], q['end'], q.get('q'), q.get('page'))
            m = got['meta']
            name, author = SHARH[q['book']]
            sh.append({'name': name, 'author': author, 'turath': q['book'], 'page_id': got['page_id'],
                       'vol': str(m.get('vol', '')), 'page': m.get('page'), 'text': clean(got['text'])})
            log.append(f"  ✓ {item['id']}: {author} {m.get('vol')}/{m.get('page')}: {clean(got['text'])[:90]}")
        out['sharh'] = sh
    if item.get('quotes'):
        qs = []
        for q in item['quotes']:
            got = scholar_quote(q['book'], q['page_id'], q['quote'])
            m = got['meta']
            qs.append({'name': q['name'], 'author': m.get('author_name'), 'turath': q['book'],
                       'page_id': q['page_id'], 'vol': str(m.get('vol', '')), 'page': m.get('page'),
                       'quote': clean(extract(got['text'], q['quote'], None))})
            log.append(f"  ✓ {item['id']}: {q['name']} {m.get('vol')}/{m.get('page')}")
        out['quotes'] = qs
    return out


def build() -> tuple[dict, list[str], list[str]]:
    quran = load_quran()
    log, errors, sections = [], [], []
    for sec in SECTIONS + [SCHOLARS]:
        items = []
        for item in sec['items']:
            try:
                items.append(build_item(item, quran, log))
            except CheckError as e:
                errors.append(f"✗ {item['id']}: {e}")
        sections.append({'id': sec['id'], 'title': sec['title'], 'items': items})
    data = {'version': VERSION, 'sections': sections}
    return data, log, errors


def main():
    data, log, errors = build()
    print('\n'.join(log))
    if errors:
        print('\n'.join(errors))
        print(f'{len(errors)} item(s) could not be proven — nothing written.')
        sys.exit(1)
    text = json.dumps(data, ensure_ascii=False, separators=(',', ':'))
    n = sum(len(s['items']) for s in data['sections'])
    if '--check' in sys.argv:
        same = OUT.exists() and OUT.read_text(encoding='utf-8') == text
        print(f'{n} items — asset {"matches" if same else "DIFFERS"}')
        sys.exit(0 if same else 1)
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(text, encoding='utf-8')
    print(f'{n} items, {len(text.encode("utf-8")) / 1024:.1f} KB → {OUT.relative_to(ROOT)}')


if __name__ == '__main__':
    main()
