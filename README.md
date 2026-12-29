# Kotoba MN

Монголчуудад зориулсан япон үг цээжлэх сайт: 15 000 гаруй үг (JLPT N5–N1 ба N1+), карт, шалгалт, кана, ханз, дүрэм.
Сайт: https://as1m0v475.github.io/new-words/

## Бүтэц

```
site/            Нийтлэгдэх сайт (GitHub Pages зөвхөн энэ хавтсыг нийтэлнэ)
  index.html     Үндсэн хуудас (үнэгүй хувилбар, анхны 3176 үг дотор нь)
  words-more.js  Нэмэлт 12 544 үг (id 3176-аас). Шинэ үгийг зөвхөн төгсгөлд нь нэмнэ; нэмсний дараа index.html доторх `words-more.js?v=...` дугаарыг солино
  kanji-hw.js    Ханз бичих дасгалын өгөгдөл
  exams.js       JLPT/NAT-TEST загварын шалгалт N5–N1, түвшин бүрд 3 бичгийн (T), 3 сонсголын (L): асуулт, зураг, хуудасны код. Өөрчилсний дараа index.html доторх `exams.js?v=...` дугаарыг солино
  audio/         Сонсголын шалгалтын 150 аудио (1-р шалгалт n5-01.mp3 …, 2, 3-р шалгалт n5-2-01.mp3 …)
  robots.txt
  sitemap.xml
tolbortei/
  index.html     Төлбөртэй хувилбар (үгс Supabase-ээс). Нийтлэгдэхгүй.
supabase/
  1-setup.sql    Хүснэгт, эрхийн тохиргоо (төлбөртэй хувилбар)
  3-sync.sql     Аккаунтын синк (явц, нэмсэн үгс)
docs/
  account-zaavar.md    Аккаунт (нэвтрэх, синк) асаах заавар
  supabase-zaavar.md   Supabase, төлбөр тохируулах заавар
  seo-zaavar.md        Домэйн, Google-д гаргах заавар
  github-zaavar.md     GitHub Pages, домэйн тохируулах
.github/workflows/pages.yml   site/-ийг GitHub Pages руу автоматаар нийтэлнэ
```

`supabase/2-words.sql` репод **ороогүй** (`.gitignore`-д байгаа). Одоогийн `site/index.html` нь үнэгүй хувилбар тул бүх үг сайт болон репод нээлттэй харагдана.

## Тохиргоо

**Аккаунт (үнэгүй, төлбөргүй):** `docs/account-zaavar.md`-г үзнэ үү. `site/index.html` дотор `SUPABASE_URL` гэж хайгаад 2 мөрийг бөглөж, `supabase/3-sync.sql`-ийг ажиллуулна. Бөглөөгүй үед сайт аккаунтгүйгээр ажиллана.

**Төлбөртэй хувилбар:** 
Төлбөртэй болгох үед `tolbortei/index.html`-ийг `site/index.html` болгож солино. Түүн дотор `SUPABASE_URL` гэж хайгаад 4 мөрийг бөглөнө: Project URL, Publishable key, үнэ, данс.
Publishable (anon) түлхүүр нийтэд харагдах нь зүгээр. `service_role` / `secret` түлхүүрийг хэзээ ч энд бүү хий.

## Үгсийн эх сурвалж

`site/words-more.js`-ийн япон үг, уншлага, англи утга нь [JMdict/EDICT](https://www.edrdg.org/wiki/index.php/JMdict-EDICT_Dictionary_Project) толиос авсан бөгөөд [EDRDG](https://www.edrdg.org/edrdg/licence.html)-ийн өмч, CC BY-SA 4.0 лицензтэй. JLPT түвшин: [open-anki-jlpt-decks](https://github.com/jamsinclair/open-anki-jlpt-decks) (MIT). Монгол орчуулга, сэдвийн ангилал нь энэ төслийнх. `N1+` = JLPT-ийн жагсаалтад ороогүй үг.

## Шалгалтын эх сурвалж

`site/exams.js`-ийн асуулт, яриа, зургийг энэ төсөлд зориулж шинээр зохиосон, албан ёсны шалгалтаас хуулаагүй. Аудиог [VOICEVOX Nemo](https://voicevox.hiroshiba.jp/nemo/) (кредит заавал бичнэ: «VOICEVOX Nemo») дууны загвараар үүсгэсэн.
