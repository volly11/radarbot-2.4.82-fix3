# تقرير كامل — Radar Bot آخر نسخة (2.4.82 fix3)

## النسخة
- الملف: radarbot-2.4.82-fix3.apk (مرفق في Release)
- MD5: d8ce3cc91116f24b8519fbeb38be0bea
- الحجم: 192,785,901 بايت (~184 ميجا)
- الباكدج: com.vialsoft.radarbot_free — versionCode 509 — versionName 2.4.82
- التوقيع: v3 فقط، نفس المفتاح المصري المثبت عند المستخدم (CN=RadarBot Egyptian, OU=Mod, O=Ousha, C=EG)، شهادة SHA-256: 1c68cd6bb0f8bb2885bf99a8fd9fd21153fb6b8a6ce6b6f3820fa5a56b69e072
- التثبيت: فوق النسخة الموجودة، ممنوع الحذف (بيانات HERE والمطبات المسجلة والتعليم الصوتي)
- رابط درايف: https://drive.google.com/file/d/1IgBzeyPprIHAbBHJ6u4Y1AmoDYgrNOvn/view

## الأساس 2.4.82
- محرك صوت TinyASR «تيسر» (assets/tinyasr/ar.tzf + silero_vad.onnx + libtinyasr.so)، زر صوت يقول «جاهز»، زر تعليم أوامر/أماكن بالتسجيل
- assets/pack/places.tsv: 731,433 مكان (بحث أماكن أوفلاين)
- ملفات تنبيهات جوه assets/pack: bumps 5,022 — crossings 2,930 — schools 12,203 — signals 410 — signs 9 — zebra 624 — cameras 665
- مقاطع مسجلة فقط، ممنوع TTS التليفون نهائياً

## المشكلة الأصلية (طلب المستخدم 2026-12-13)
البرنامج ما بينطقش أنواع الأماكن أثناء القيادة: مدرسة، تقاطع سكة حديد، منطقة سكنية، إشارة، عبور مشاة، كاميرا، مطب من ملف الأماكن. المطلوب مقطع صوتي لكل نوع مربوط بملف الأماكن.

## اللي اتعمل
### fix (2026-12-13) — فشل في اختبار المحاكي 2026-12-15
- تصحيح شروط مقلوبة لمقاطع stop/giveway/signal/zebra/camera
- إلغاء قيد وقت المدرسة (كان 7ص–5م)
- عمل مقطع «انتبه، منطقة سكنية» (assets/warn_residential.mp3) من غير ربط ببيانات
- النتيجة: نطق مطبات البرنامج الأصلية بس، لا مدرسة ولا سكة ولا سكنية

### التشخيص بعد الفشل
1. OushaPack.loadPackFile كان بيحمّل places.tsv بس ويرجع لأي نوع تاني — ملفات التنبيهات عمرها ما اتحمّلت
2. اختيار مقطع السكة/المدرسة في onFix كان بيقارن بريجسترات متبوظة (v12=0 و v2=1) فعمره ما طابق

### fix2 (2026-12-15) — فشل تثبيت
- عكس بوابة التحميل: places يتخطى وملفات التنبيهات تتحمّل
- إصلاح مقارنات rail/school بـ const-string
- إضافة نوع residential: ملف residential.tsv (6,274 نقطة من Neighbourhood في places، تنقية شبكة ~500م)، نصف قطر 300م، مقطع warn_residential.mp3، وتحميله في OushaPack$1
- محاكاة منطق ببيانات حقيقية (مسارات اقتراب من الجنوب): مدرسة التحرير، سكة حديد، مساكن الساحة، مطب، كاميرا — كلهم اختاروا المقطع الصح
- فشل التثبيت: resources.arsc اتضغط غلط أثناء التغليف

### fix3 (2026-12-15) — اتثبت، فشل اختبار التليفون
- نفس fix2 مع الحفاظ على نوع ضغط كل ملف في الـ zip (resources.arsc يفضل stored)
- اختبار المستخدم: قيادة تجريبية لوجهة مدرسة التحرير — ما نطقش أي حاجة: لا مدرسة ولا منطقة سكنية ولا حتى مطب من ملف الأماكن. مطبات وازدحام البرنامج الأصلي بينطقوا.
- سهم القيادة التجريبية بيروح وييجي (موقع حقيقي بيشد ضد حقن التجربة)

## المشتبه فيهم لسه (مش متشخص على الجهاز)
- تحميل ملفات الـ pack على التليفون (مجلد pack الخارجي فيه ملفات قديمة/فاضية؟ copyAssetToPack بيشتغل بس لو الملف مش موجود)
- وصول onFix أصلاً في وضع التجربة (dispatchFix من OushaDemo.tick)
- تفضيل pack_warn_on
- بوابة OushaAudio.shouldPlaySound / isCommandListening
- sLoaded/sLoading في ensureLoaded (خيط تحميل)

## قواعد تغليف مؤكدة
- الحفاظ على نوع ضغط كل entry (resources.arsc stored إجباري)
- 0 data descriptors + zipalign -p 4 + توقيع v3 فقط بنفس المفتاح
- المفتاح وكلمة سره مش في الريبو

## محتوى الريبو
- smali-classes14/: تفكيك classes14.dex كامل كما في fix3 (كلاسات Ousha)
- residential.tsv + warn_residential.mp3
- الـ APK في Release

## fix4 (2026-12-15) — بعد تقرير GPT
- GPT وجد السبب الجذري: isNum() معكوسة (أي نص غير فارغ يرجع false) فكل سجلات ملفات الأماكن كانت تُرفض في normRow ولا تدخل sGrid. أنا لم أرها.
- الإصلاح: إعادة كتابة isNum بـ Double.parseDouble + رفض NaN/Infinity/الفارغ.
- ملف المنطقة السكنية بصيغة id,lat,lon,name (residential2.tsv، id يبدأ 9000000) واسم جديد حتى لا يمنع الملف الخارجي القديم النسخ.
- اختبار تحليل بنفس منطق normRow بعد الإصلاح: crossings 2930/2930، schools 12203/12203، bumps 5022/5022، signals 410/410، zebra 624/624، cameras 665/665، signs 9/9، residential 6274/6274.
- النسخة: radarbot-2.4.82-fix4.apk، MD5 a0762d93ae6cdb59430c6ffe44f0160d، درايف 1OOr2dI7Fs01b401TECXHEhb3u5EzK-Nr. اختبار التليفون لسه.
- سهم القيادة التجريبية: لم يُصلح بعد (تنافس GPS حقيقي مع حقن التجربة داخل HERE).

## fix5 (2026-12-15) — باتش GPT
- تطبيق refreshStalePackFile على كل ملفات التنبيهات قبل التحميل بعتبات عدد السطور الكاملة: crossings 2930، schools 12203، bumps 5022، signs 9، signals 410، zebra 624، cameras 665، residential2 6274. أي ملف خارجي ناقص/قديم يتمسح ويتنسخ من Assets.
- النسخة: radarbot-2.4.82-fix5.apk، MD5 310c3c129ee7337fda2925079e435ff4. اختبار التليفون لسه.

## fix6 (2026-12-15)
- fix5 phone test: still no school announcement in demo drive.
- Suspect: onFix adds entry to sWarned BEFORE shouldPlaySound/cooldown gates; if suppressed once (stock TTS speaking / listening / 2.5s cooldown), entry is marked warned and never retried.
- Fix: remove entry from sWarned in both suppressed branches so it retries on next fix.
- No offline/online condition in onFix: announcements are designed for both modes.
- النسخة: radarbot-2.4.82-fix6.apk، MD5 45c89c0ab56bdf62aa42d298a29ce906. اختبار التليفون لسه.
