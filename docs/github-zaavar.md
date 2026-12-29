# GitHub Pages дээр сайтаа ажиллуулах заавар

Сайт нь GitHub Pages дээр байрлана. `main` салбарт өөрчлөлт орох бүрт `.github/workflows/pages.yml` нь `site/` хавтсыг автоматаар нийтэлнэ (1–2 минут).

## Анхаарах

- Үнэгүй GitHub акаунт дээр Pages нь зөвхөн **public** репод ажилладаг. Private репод ажиллуулах бол GitHub Pro (сард ~$4) хэрэгтэй.
- Одоо `site/` нь үнэгүй хувилбар (бүх үг нээлттэй). Төлбөртэй болгохдоо `tolbortei/index.html`-ийг `site/index.html` болгоно. Тэгвэл үгс зөвхөн Supabase-д үлдэнэ.

## Pages асаах (нэг удаа)

Settings → Pages → Build and deployment → Source: **GitHub Actions**.

## Домэйн холбох (заавал биш, kotobamn.com-ыг худалдаж авсан үед л)

1. Settings → Pages → Custom domain: `kotobamn.com` → Save.
2. Домэйноо худалдаж авсан газрын DNS тохиргоонд дараах бичлэгүүдийг нэмнэ:

| Төрөл | Нэр (Host) | Утга |
|---|---|---|
| A | @ | 185.199.108.153 |
| A | @ | 185.199.109.153 |
| A | @ | 185.199.110.153 |
| A | @ | 185.199.111.153 |
| CNAME | www | as1m0v475.github.io |

3. DNS шинэчлэгдсэний дараа (хэдэн минутаас 24 цаг) Settings → Pages дээр **Enforce HTTPS**-ийг асаана.

Домэйн тохируулаагүй байхад сайт `https://as1m0v475.github.io/new-words/` хаягаар ажиллана.

## Цаашид засах

GitHub дээр `site/index.html`-ийг нээгээд ✏️ дарж засна, **Commit changes** дарна. Actions таб дээр ногоон тэмдэг гармагц сайт шинэчлэгдсэн байна.
