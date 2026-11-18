#!/usr/bin/env python3
"""T1/T2 — build a mushajjar (knowledge tree) from a classical matn.

docs/quran/TASHJEER_LIBRARY.md: the tree is the matn's OWN divisions, every
node a VERBATIM quote located in the fetched text by its opening words, with
the printed page. The build fails if a quote is not found exactly once — so
nothing is paraphrased, recalled from memory, or attached to the wrong line.

    python tool/knowledge/build_tashjeer.py nukhba      # one tree
    python tool/knowledge/build_tashjeer.py --all       # every tree below

Text comes from turath.io (cached in tool/.cache/<id>/, fetched only when
missing). Output: assets/knowledge_trees/tashjeer_<id>.json + the index
assets/knowledge_trees/tashjeer_index.json.
"""
from __future__ import annotations

import json
import re
import sys
import unicodedata
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT_DIR = ROOT / "assets/knowledge_trees"
UA = "Mozilla/5.0"
VERSION = 1

# ---------------------------------------------------------------------------
# The trees. Each node: (id, parent, rel, title, opening, end)
#   rel     — the science's own word for the edge (أقسامه، أنواعه، مباحثه…)
#   opening — words the quote starts with (compared without tashkeel)
#   end     — None: to the sentence end (. ؛ ؟); else up to and including
#             this text. A quote that stops mid-sentence ends in «…».
# ---------------------------------------------------------------------------
TREES = {
    "nukhba": {
        "title": "نخبة الفكر",
        "science": "mustalah",
        "book_id": 5940,
        "source": {
            "id": "src:nukhbat_al_fikr",
            "name": "نخبة الفكر في مصطلح أهل الأثر",
            "author": "الحافظ أحمد بن علي بن حجر العسقلاني (ت 852هـ)",
            "edition": "turath.io #5940 — ط دار إحياء التراث العربي، ملحقًا بسبل السلام",
            "url": "https://app.turath.io/book/5940",
            "license": "public-domain",
            "notes": "المتن حرفيًّا بصفحات المطبوع. في هذه الطبعة زيادات بين معكوفين من الشرح لا من المتن "
                     "(بنصّ الطبعة نفسها): الزيادة القصيرة (كلمة أو كلمتان) تبقى بمعكوفيها ليُرى أنها زيادة، "
                     "والطويلة تُحذف.",
        },
        "nodes": [
            ("nukhba", None, None, "نخبة الفكر", "فإن التصانيف في اصطلاح أهل الحديث", None),
            # ١. الخبر باعتبار عدد طرقه
            ("turuq", "nukhba", "أقسامه", "الخبر باعتبار عدد طرقه", "فأقول: الخبر إما أن يكون له", "أو بواحد."),
            ("mutawatir", "turuq", "أقسامه", "المتواتر", "فالأول: المتواتر", None),
            ("mashhur", "turuq", "أقسامه", "المشهور", "والثاني: المشهور", None),
            ("aziz", "turuq", "أقسامه", "العزيز", "والثالث: العزيز", None),
            ("gharib", "turuq", "أقسامه", "الغريب", "والرابع: الغريب", None),
            ("fard_mutlaq", "gharib", "أقسامه", "الفرد المطلق", "ثم الغرابة: إما أن تكون في أصل السند", "الفرد المطلق."),
            ("fard_nisbi", "gharib", "أقسامه", "الفرد النسبي", "والثاني: الفرد النسبي", None),
            ("mutabi", "fard_nisbi", "مباحثه", "المتابع", "والفرد النسبي: إن وافقه غيره", None),
            ("shahid", "fard_nisbi", "مباحثه", "الشاهد", "وإن وجد متن", None),
            ("itibar", "fard_nisbi", "مباحثه", "الاعتبار", "وتتبع الطرق", None),
            # ٢. المقبول والمردود
            ("qabul_radd", "nukhba", "أقسامه", "المقبول والمردود", "وفيها المقبول", "دون الأول"),
            ("maqbul", "qabul_radd", "أقسامه", "المقبول", "وتتفاوت رتبه", "ثم شرطهما"),
            ("sahih", "maqbul", "أقسامه", "الصحيح لذاته", "وخبر الآحاد بنقل عدل", "الصحيح لذاته"),
            ("hasan", "maqbul", "أقسامه", "الحسن لذاته، والصحيح لغيره", "فإن خف الضبط", None),
            ("hasan_lighayrih", "maqbul", "أقسامه", "الحسن لغيره", "ومتى توبع سيئ الحفظ", None),
            ("ziyada", "maqbul", "مباحثه", "زيادة الثقة", "وزيادة راويهما مقبولة", None),
            ("mahfuz", "maqbul", "مباحثه", "المحفوظ والشاذ، والمعروف والمنكر", "فإن خولف بأرجح", None),
            ("muhkam", "maqbul", "مباحثه", "المحكم ومختلف الحديث", "ثم المقبول: إن سلم من المعارضة", "فمختلف الحديث."),
            ("naskh", "maqbul", "مباحثه", "الناسخ والمنسوخ", "أو لا وثبت المتأخر", None),
            ("tarjih", "maqbul", "مباحثه", "الترجيح ثم التوقف", "وإلا فالترجيح", None),
            ("mardud", "qabul_radd", "أقسامه", "المردود", "ثم المردود:", None),
            ("saqt", "mardud", "أسبابه", "السقط من الإسناد", "فالسقط: إما أن يكون", None),
            ("muallaq", "saqt", "أقسامه", "المعلق", "فالأول: المعلق", None),
            ("mursal", "saqt", "أقسامه", "المرسل", "والثاني: هو المرسل", None),
            ("mudal", "saqt", "أقسامه", "المعضل والمنقطع", "والثالث: إن كان باثنين", "فالمنقطع."),
            ("mudallas", "saqt", "أقسامه", "المدلس", "والثاني: المدلس", "كعن، وقال"),
            ("mursal_khafi", "saqt", "أقسامه", "المرسل الخفي", "وكذا المرسل الخفي", "من حدث عنه"),
            ("tan", "mardud", "أسبابه", "الطعن في الراوي", "ثم الطعن:", None),
            ("mawdu", "tan", "أقسامه", "الموضوع", "فالأول: الموضوع", "الموضوع"),
            ("matruk", "tan", "أقسامه", "المتروك", "والثاني: المتروك", None),
            ("munkar", "tan", "أقسامه", "المنكر", "والثالث: المنكر على رأي", None),
            ("muallal", "tan", "أقسامه", "المعلل", "ثم الوهم:", None),
            ("mukhalafa", "tan", "أقسامه", "المخالفة", "ثم المخالفة:", "فمدرج الإسناد."),
            ("mudraj_matn", "mukhalafa", "صوره", "مدرج المتن", "أو بدمج موقوف بمرفوع", None),
            ("maqlub", "mukhalafa", "صوره", "المقلوب", "أو بتقديم أو تأخير", None),
            ("mazid", "mukhalafa", "صوره", "المزيد في متصل الأسانيد", "أو بزيادة راو", None),
            ("mudtarib", "mukhalafa", "صوره", "المضطرب", "أو بإبداله ولا مرجح", "فالمضطرب"),
            ("musahhaf", "mukhalafa", "صوره", "المصحف والمحرف", "أو بتغيير", "والمحرف"),
            ("jahala", "tan", "أقسامه", "الجهالة", "ثم الجهالة:", "الموضح."),
            ("mubham", "jahala", "أقسامه", "المبهم", "وفيه المبهمات", None),
            ("majhul", "jahala", "أقسامه", "مجهول العين، ومجهول الحال (المستور)", "فإن سمي وانفرد واحد عنه", None),
            ("bida", "tan", "أقسامه", "البدعة", "ثم البدعة:", None),
            ("su_hifz", "tan", "أقسامه", "سوء الحفظ: الشاذ على رأي، والمختلط", "ثم سوء الحفظ:", "فالمختلط"),
            # ٣. الإسناد ومنتهاه
            ("isnad", "nukhba", "أقسامه", "الإسناد ومنتهاه", "ثم الإسناد", None),
            ("marfu", "isnad", "أقسامه", "المرفوع والموقوف والمقطوع", "فالأول: المرفوع", None),
            ("athar", "isnad", "مباحثه", "الأثر", "ويقال للأخيرين", None),
            ("musnad", "isnad", "مباحثه", "المسند", "والمسند: مرفوع صحابي", None),
            ("uluw", "isnad", "مباحثه", "العلو والنزول", "فإن قل عدده", "كشعبة"),
            ("uluw_mutlaq", "uluw", "أقسامه", "العلو المطلق", "فالأول: العلو المطلق", None),
            ("uluw_nisbi", "uluw", "أقسامه", "العلو النسبي", "والثاني: النسبي", None),
            ("muwafaqa", "uluw", "صوره", "الموافقة", "وفيه الموافقة", None),
            ("badal", "uluw", "صوره", "البدل", "وفيه البدل", None),
            ("musawat", "uluw", "صوره", "المساواة", "وفيه المساواة", None),
            ("musafaha", "uluw", "صوره", "المصافحة", "وفيه المصافحة", None),
            ("nuzul", "uluw", "أقسامه", "النزول", "ويقابل العلو بأقسامه", None),
            ("aqran", "isnad", "مباحثه", "رواية الأقران", "فإن تشارك الراوي", None),
            ("mudabbaj", "isnad", "مباحثه", "المدبج", "كل منهما عن الآخر", "فالمدبج"),
            ("akabir", "isnad", "مباحثه", "الأكابر عن الأصاغر", "وإن روى عمن دونه", None),
            ("sabiq", "isnad", "مباحثه", "السابق واللاحق", "وإن اشترك اثنان عن شيخ", None),
            ("muhmal", "isnad", "مباحثه", "المهمل", "وإن روى عن اثنين متفقي", None),
            ("musalsal", "isnad", "مباحثه", "المسلسل", "وإن اتفق الرواة في صيغ الأداء", None),
            # ٤. صيغ الأداء
            ("ada", "nukhba", "أقسامه", "صيغ الأداء", "وصيغ الأداء:", None),
            # ٥. الرواة: الأسماء
            ("ruwat", "nukhba", "أقسامه", "أسماء الرواة", "ثم الرواة إن اتفقت أسماؤهم", "فهو المتشابه"),
            ("muttafiq", "ruwat", "أنواعه", "المتفق والمفترق", "ثم الرواة إن اتفقت أسماؤهم", "فهو المتفق والمفترق"),
            ("mutalif", "ruwat", "أنواعه", "المؤتلف والمختلف", "وإن اتفقت الأسماء خطا", "فهو المؤتلف والمختلف"),
            ("mutashabih", "ruwat", "أنواعه", "المتشابه", "وإن اتفقت الأسماء واختلفت الآباء", "فهو المتشابه"),
            # ٦. الخاتمة
            ("khatima", "nukhba", "أقسامه", "خاتمة: من المهم", "ومن المهم: معرفة طبقات الرواة", None),
            ("jarh", "khatima", "مباحثه", "مراتب الجرح", "ومراتب الجرح", "أو فيه مقال."),
            ("tadil", "khatima", "مباحثه", "مراتب التعديل", "ومراتب التعديل", "كشيخ"),
            ("taqdim", "khatima", "مباحثه", "الجرح مقدم على التعديل", "والجرح مقدم على التعديل", None),
        ],
    },
    "wasitiyya": {
        "title": "العقيدة الواسطية",
        "science": "aqeedah",
        "book_id": 18098,
        "footnotes": True,
        "pages": (2, 30),  # pg1 = a poem in praise, pg31–32 = the printer's afterword
        "source": {
            "id": "src:aqida_wasitiyya",
            "name": "العقيدة الواسطية",
            "author": "شيخ الإسلام أحمد بن عبد الحليم ابن تيمية (ت 728هـ)",
            "edition": "turath.io #18098 — ت محمد بن عبد العزيز بن مانع",
            "url": "https://app.turath.io/book/18098",
            "license": "public-domain",
            "notes": "المتن حرفيًّا بصفحات المطبوع. حواشي ابن مانع (تحت الخط) وأرقامها داخل المتن من المحقق، "
                     "فلا تُنقل. العناوين الجانبية في هذه الطبعة من المحقق أيضًا؛ عناوين العقد هنا وصف لا اقتباس.",
        },
        "nodes": [
            ("wasitiyya", None, None, "العقيدة الواسطية", "فهذا اعتقاد الفرقة الناجية", None),
            # الإيمان بالله: الأسماء والصفات
            ("billah", "wasitiyya", "أصوله", "الإيمان بالله: الأسماء والصفات", "ومن الإيمان بالله الإيمان بما وصف به نفسه", "وهو السميع البصير."),
            ("manhaj", "billah", "مباحثه", "بلا تحريف ولا تعطيل، ولا تكييف ولا تمثيل", "فلا ينفون عنه ما وصف به نفسه", "من خلقه."),
            ("nafy_ithbat", "billah", "مباحثه", "الجمع بين النفي والإثبات", "وهو سبحانه قد جمع فيما وصف", "عما جاء به المرسلون."),
            ("sifat_quran", "billah", "مباحثه", "الصفات في القرآن", "وقد دخل في هذه الجملة ما وصف به نفسه في سورة الإخلاص", "تعدل ثلث القرآن"),
            ("sifat_sunna", "billah", "مباحثه", "الصفات في السنة", "ثم في سنة رسول الله", "وجب الإيمان بها."),
            ("uluw", "billah", "مباحثه", "العلو والمعية", "وقد دخل فيما ذكرناه من الإيمان بالله الإيمان بما أخبر به", "يعلم ما هم عاملون"),
            ("qurb", "billah", "مباحثه", "القرب والإجابة", "وقد دخل في ذلك الإيمان بأنه قريب مجيب", "قريب في علوه."),
            ("ruya", "billah", "مباحثه", "رؤية المؤمنين ربهم", "وقد دخل أيضًا فيما ذكرناه من الإيمان به وبكتبه", "كما يشاء الله تعالى."),
            # الإيمان بالكتب
            ("quran", "wasitiyya", "أصوله", "القرآن كلام الله", "ومن الإيمان بالله وكتبه", "وإليه يعود"),
            # الإيمان باليوم الآخر
            ("akhira", "wasitiyya", "أصوله", "الإيمان باليوم الآخر", "ومن الإيمان باليوم الآخر", "بعد الموت."),
            ("qabr", "akhira", "مباحثه", "فتنة القبر ونعيمه وعذابه", "فيؤمن بفتنة القبر", "ونعيمه."),
            ("qiyama", "akhira", "مباحثه", "القيامة الكبرى", "إلى أن تقوم القيامة الكبرى", "ويلجمهم العرق"),
            ("mawazin", "akhira", "مباحثه", "الموازين", "فتنصب الموازين", "أعمال العباد"),
            ("dawawin", "akhira", "مباحثه", "الدواوين والحساب", "وتنشر الدواوين", "أو من وراء ظهره"),
            ("hawd", "akhira", "مباحثه", "الحوض", "وفي عرصات القيامة الحوض", None),
            ("sirat", "akhira", "مباحثه", "الصراط", "والصراط منصوب على متن جهنم", "على قدر أعمالهم"),
            ("shafaa", "akhira", "مباحثه", "الشفاعات الثلاث", "وله ﷺ في القيامة ثلاث شفاعات", "حتى تنتهي إليه."),
            # الإيمان بالقدر
            ("qadar", "wasitiyya", "أصوله", "الإيمان بالقدر", "وتؤمن الفرقة الناجية", "كل درجة تتضمن شيئين"),
            ("daraja1", "qadar", "درجاته", "الدرجة الأولى: العلم والكتابة", "الإيمان بأن الله تعالى عليم بما الخلق عاملون", "مقادير الخلق"),
            ("daraja2", "qadar", "درجاته", "الدرجة الثانية: المشيئة والخلق", "فهي مشيئة الله النافذة", "وما لم يشأ لم يكن"),
            ("afal_ibad", "qadar", "مباحثه", "أفعال العباد", "والعباد فاعلون حقيقة", None),
            # من أصول أهل السنة
            ("iman", "wasitiyya", "أصوله", "الدين والإيمان قول وعمل", "ومن أصول أهل السنة والجماعة أن الدين", "والجوارح."),
            ("yazid", "iman", "مباحثه", "يزيد بالطاعة وينقص بالمعصية", "وأن الإيمان يزيد بالطاعة", "بالمعصية"),
            ("fasiq", "iman", "مباحثه", "الفاسق الملّي", "ونقول: هو مؤمن ناقص الإيمان", None),
            ("sahaba", "wasitiyya", "أصوله", "الصحابة وأهل البيت", "ومن أصول أهل السنة والجماعة سلامة قلوبهم", "لأصحاب رسول الله"),
            ("tafdil", "sahaba", "مباحثه", "خير الأمة بعد نبيها", "ويقرون بما تواتر به النقل", "ويربعون بعلي"),
            ("ahl_bayt", "sahaba", "مباحثه", "أهل البيت", "ويحبون أهل بيت رسول الله", "ويحفظون فيهم وصية رسول الله"),
            ("azwaj", "sahaba", "مباحثه", "أمهات المؤمنين", "ويتولون أزواج رسول الله", "أزواجه في الآخرة"),
            ("shajar", "sahaba", "مباحثه", "الإمساك عما شجر بينهم", "ويمسكون عما شجر من الصحابة", "وغير عن وجهه."),
            ("karamat", "wasitiyya", "أصوله", "كرامات الأولياء", "ومن أصول أهل السنة: التصديق بكرامات", "والتأثيرات"),
            ("ittiba", "wasitiyya", "أصوله", "الاتباع: الكتاب والسنة والإجماع", "ثم من طريقة أهل السنة والجماعة اتباع آثار", "والأنصار"),
            ("usul3", "ittiba", "مباحثه", "الأصول الثلاثة", "وهم يزنون بهذه الأصول الثلاثة", None),
            ("akhlaq", "wasitiyya", "أصوله", "الأمر بالمعروف ومكارم الأخلاق", "ثم هم مع هذه الأصول يأمرون", "على ما توجبه الشريعة"),
            ("makarim", "akhlaq", "مباحثه", "مكارم الأخلاق", "ويدعون إلى مكارم الأخلاق", "ومحاسن الأعمال"),
            # الوسطية بين الفرق
            ("wasat", "wasitiyya", "أصوله", "الوسط بين فرق الأمة", "بل هم الوسط في فرقة الأمة", "في الأمم"),
            ("wasat_sifat", "wasat", "أبوابه", "في صفات الله", "فهم وسط في باب صفات الله", "وأهل التمثيل المشبهة"),
            ("wasat_afal", "wasat", "أبوابه", "في أفعال الله", "وهم وسط في باب أفعال الله", "والقدرية وغيرهم"),
            ("wasat_waid", "wasat", "أبوابه", "في وعيد الله", "وفي باب وعيد الله", "من القدرية وغيرهم"),
            ("wasat_asma", "wasat", "أبوابه", "في أسماء الإيمان والدين", "وفي باب أسماء الإيمان", "المرجئة والجهمية"),
            ("wasat_sahaba", "wasat", "أبوابه", "في أصحاب رسول الله ﷺ", "وفي أصحاب رسول الله ﷺ بين الرافضة", "والخوارج"),
        ],
    },
}

# Harakat, Quranic marks, superscript alif, tatweel — by code point, never
# a typed range (a typed range can silently span every letter).
_TASHKEEL = re.compile("[\\u0610-\\u061A\\u064B-\\u065F\\u0670\\u06D6-\\u06ED\\u0640]")
_AR_DIGITS = str.maketrans("٠١٢٣٤٥٦٧٨٩", "0123456789")


def _norm_char(ch: str) -> str:
    if _TASHKEEL.match(ch):
        return ""
    return {"ى": "ي", "ة": "ه", "أ": "ا", "إ": "ا", "آ": "ا", "ٱ": "ا"}.get(ch, ch)


def norm(s: str) -> str:
    return re.sub(r"\s+", " ", "".join(_norm_char(c) for c in s)).strip()


def _brackets(m: re.Match) -> str:
    inner = m.group(1).strip()
    # A one- or two-word insertion completes the sentence: kept, in its
    # brackets, so it reads as the edition's addition. Longer = commentary.
    return f" [{inner}]" if len(inner.split()) <= 2 else ""


def clean(text: str) -> str:
    text = unicodedata.normalize("NFC", re.sub(r"<[^>]+>", "", text))
    text = re.sub(r"\(\s*[١-٩0-9]+\s*/\s*[٠-٩0-9]+\s*\)", "", text)  # (١ / ٢٣١) volume marks
    text = re.sub(r"\s*\[([^\]]*)\]", _brackets, text)
    text = text.replace("*", " ")
    text = re.sub(r"\s+", " ", text)
    text = re.sub(r"\s+([.،؛:])", r"\1", text)
    # Punctuation left doubled where a bracket was dropped («،،», «،.», «.،»).
    text = re.sub(r"،(\s*،)+", "،", text)
    text = re.sub(r"،\s*\.", ".", text)
    text = re.sub(r"\.\s*،", ".", text)
    return text.strip()


def fetch(tree_id: str, book_id: int, *, footnotes: bool = False,
          pages: tuple[int, int] | None = None) -> list[tuple[list[tuple[int, int]], str]]:
    """The book as ONE continuous text: [(page starts, text)] with a single
    entry, `page starts` = [(offset, printed page)]. A sentence that runs
    across a page — or across an inline mark ⦗٧٢٣⦘ — stays whole.

    footnotes: the edition puts its notes under «_________» on each page and
      numbers them «(١)» inside the matn — both are the editor's, dropped.
    pages: (first, last) turath pages that hold the matn (skips a poem in
      praise, a printer's afterword…)."""
    cache = ROOT / "tool/.cache" / tree_id
    cache.mkdir(parents=True, exist_ok=True)
    starts: list[tuple[int, int]] = []
    text = ""
    for pg in range(1, 2000):
        f = cache / f"{pg}.json"
        if not f.exists():
            url = f"https://api.turath.io/page?book_id={book_id}&pg={pg}&ver=3"
            try:
                f.write_bytes(urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": UA}), timeout=40).read())
            except Exception:
                break
        j = json.loads(f.read_text(encoding="utf-8"))
        raw = j.get("text") or ""
        if not raw.strip():
            f.unlink()
            break
        if pages and not (pages[0] <= pg <= pages[1]):
            continue
        if footnotes:
            raw = raw.split("_________")[0]
            raw = re.sub(r"\s*\([٠-٩]+\)", "", raw)
        page = int((json.loads(j.get("meta") or "{}")).get("page") or 0)
        parts = re.split(r"⦗([٠-٩0-9]+)⦘", raw)
        for i, part in enumerate(parts):
            if i % 2 == 1:
                page = int(part.translate(_AR_DIGITS))
                continue
            t = clean(part)
            if t:
                if text:
                    text += " "
                starts.append((len(text), page))
                text += t
    return [(starts, text)] if text else []


def locate(pages, opening: str, end: str | None) -> tuple[str, int]:
    """The verbatim quote and its printed page; fails unless found exactly once."""
    want = norm(opening)
    hits = []
    for starts, text in pages:
        idx = [i for i, c in enumerate(text) if _norm_char(c)]  # base chars
        base = "".join(_norm_char(text[i]) for i in idx)
        base_sp = re.sub(r"\s", " ", base)
        start = 0
        while (k := base_sp.find(want, start)) >= 0:
            hits.append((starts, text, idx, base_sp, k))
            start = k + 1
    if len(hits) != 1:
        raise SystemExit(f"«{opening}»: found {len(hits)} times — make the opening unique")
    starts, text, idx, base, k = hits[0]
    if end is None:
        m = re.search(r"[.؛؟]", base[k + len(want):])
        if not m:
            raise SystemExit(f"«{opening}»: no sentence end")
        j = k + len(want) + m.end()
        tail = ""
    else:
        e = base.find(norm(end), k)
        if e < 0 or e - k > 900:
            raise SystemExit(f"«{opening}»: end «{end}» not found")
        j = e + len(norm(end))
        tail = "" if end.rstrip().endswith((".", "؛", "؟")) else " …"
    a = idx[k]
    page = [p for off, p in starts if off <= a][-1]
    b = idx[j - 1] + 1
    while b < len(text) and _TASHKEEL.match(text[b]):  # keep the last letter's marks
        b += 1
    quote = text[a:b].strip().rstrip("،:") + tail
    if len(quote) > 700:
        raise SystemExit(f"«{opening}»: quote too long ({len(quote)})")
    return quote, page


def build(tree_id: str) -> dict:
    spec = TREES[tree_id]
    pages = fetch(tree_id, spec["book_id"], footnotes=spec.get("footnotes", False), pages=spec.get("pages"))
    if not pages:
        raise SystemExit(f"{tree_id}: no text")
    ids = {n[0] for n in spec["nodes"]}
    nodes = []
    for nid, parent, rel, title, opening, end in spec["nodes"]:
        if parent is not None and parent not in ids:
            raise SystemExit(f"{nid}: unknown parent {parent}")
        quote, page = locate(pages, opening, end)
        nodes.append({
            "id": nid, "parent": parent, "rel": rel, "title": title,
            "quote": quote, "locator": f"ص {page}", "source_ref_id": spec["source"]["id"],
        })
    roots = [n for n in nodes if n["parent"] is None]
    if len(roots) != 1:
        raise SystemExit(f"{tree_id}: {len(roots)} roots")
    out = {"version": VERSION, "id": tree_id, "title": spec["title"], "science": spec["science"],
           "sources": [spec["source"]], "nodes": nodes}
    path = OUT_DIR / f"tashjeer_{tree_id}.json"
    path.write_text(json.dumps(out, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"{tree_id}: {len(nodes)} nodes -> {path.relative_to(ROOT)} ({path.stat().st_size // 1024} KB)")
    return out


def write_index(built: dict[str, dict]) -> None:
    path = OUT_DIR / "tashjeer_index.json"
    old = json.loads(path.read_text(encoding="utf-8")) if path.exists() else {"trees": []}
    rows = {r["id"]: r for r in old.get("trees", [])}
    for tid, t in built.items():
        rows[tid] = {"id": tid, "title": t["title"], "science": t["science"],
                     "asset": f"assets/knowledge_trees/tashjeer_{tid}.json", "nodes": len(t["nodes"]),
                     "source": t["sources"][0]["name"], "author": t["sources"][0]["author"]}
    order = list(TREES)
    trees = sorted(rows.values(), key=lambda r: order.index(r["id"]) if r["id"] in order else 999)
    path.write_text(json.dumps({"version": VERSION, "trees": trees}, ensure_ascii=False, indent=1), encoding="utf-8")


def main() -> None:
    args = sys.argv[1:]
    todo = list(TREES) if args == ["--all"] or not args else args
    write_index({t: build(t) for t in todo})


if __name__ == "__main__":
    main()
