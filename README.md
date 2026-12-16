# Kotoba MN

Монголчуудад зориулсан япон үг цээжлэх сайт: JLPT N5–N2 үгс, карт, шалгалт, кана, ханз, дүрэм.
Сайт: https://kotobamn.com

## Бүтэц

```
site/            Нийтлэгдэх сайт (GitHub Pages зөвхөн энэ хавтсыг нийтэлнэ)
  index.html     Үндсэн хуудас (үнэгүй хувилбар, 3176 үг бүгд нээлттэй)
  kanji-hw.js    Ханз бичих дасгалын өгөгдөл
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
