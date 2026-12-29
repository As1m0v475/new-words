# Сайтыг Google-д гаргах заавар

Сайтын хаяг: https://as1m0v475.github.io/new-words/ (үнэгүй, домэйн хэрэггүй). Гарчиг, тайлбар, canonical, Open Graph, sitemap.xml энэ хаяг руу заасан.

## Google Search Console-д бүртгүүлэх

1. https://search.google.com/search-console руу Google акаунтаараа орно.
2. **Add property → URL prefix** сонгоод `https://as1m0v475.github.io/new-words/` гэж бичнэ.
3. **HTML tag** аргыг сонгоно. Гарч ирсэн `<meta name="google-site-verification" ...>` мөрийг `site/index.html`-ийн `<head>` дотор нэмнэ. Сайт шинэчлэгдсэний дараа **Verify** дарна.
4. **Sitemaps** хэсэгт `sitemap.xml` гэж бичээд **Submit** дарна.
5. Дээд талын хайлтын мөрөнд сайтын хаягаа бичээд **Request indexing** дарна.

Google-д гарч ирэхэд хэдэн өдрөөс хэдэн долоо хоног болж болно, баталгаагүй.

## Дараа нь домэйн авбал

`site/index.html`, `site/robots.txt`, `site/sitemap.xml` доторх хаягийг шинэ домэйнээр сольж, `github-zaavar.md`-ийн «Домэйн холбох» хэсгийг дагана.
