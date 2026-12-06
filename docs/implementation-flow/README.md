# Book: From Zero to Market with Flutter

[![License: CC BY-NC-ND 4.0](https://img.shields.io/badge/License-CC_BY--NC--ND_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by-nc-nd/4.0/) <a href="https://www.buymeacoffee.com/lyskouski"><img height="20" src="https://img.buymeacoffee.com/button-api/?text=Buy me a coffee&emoji=&slug=lyskouski&button_colour=FFDD00&font_colour=000000&font_family=Cookie&outline_colour=000000&coffee_colour=ffffff" /></a>

## Availability

Scheduled to 1st November 2023

- **Amazon Books**:
  - Kindle eBook (ASIN: B0CLLKNXQR): https://www.amazon.com/dp/B0CLLKNXQR
  - Paperback (ASIN: B0CLP5JQJC): https://www.amazon.com/Zero-Market-Flutter-Desktop-Distribution/dp/B0CLP5JQJC/
  - Hardcover (ASIN: B0CLNT8GPC): https://www.amazon.com/Zero-Market-Flutter-Desktop-Distribution/dp/B0CLNT8GPC/
- **Google Books**
  - https://play.google.com/store/books/details?id=FkqIEQAAQBAJ&pli=1 (free)
- **Apple Books**
  - https://books.apple.com/us/book/from-zero-to-market-with-flutter/id6470395206
- **Leanpub**
  - https://leanpub.com/to-market-with-flutter (set your price)
- **draft2digital**
  - https://www.smashwords.com/books/view/1471129
  - https://www.everand.com/book/680105554/From-Zero-to-Market-with-Flutter
  - https://www.barnesandnoble.com/w/from-zero-to-market-with-flutter-viachaslau-lyskouski/1144274308
  - https://fable.co/book/x-9798215870877
  - https://www.hoopladigital.com/title/17144864
  - https://www.kobo.com/pl/en/ebook/from-zero-to-market-with-flutter
  - https://market.thepalaceproject.org/item/5689711
  - https://www.thalia.de/shop/home/artikeldetails/A1071072713
  - https://shop.vivlio.com/product/9798215870877_9798215870877_10020/from-zero-to-market-with-flutter


## Sampling on Financial Accounting App Life-Cycles

This book is diving deep into the core mechanisms of Flutter to implement a platform-agnostic application.

> Remarks of [Fingrom](https://github.com/lyskouski/app-finance) development process.

**NOTE:** To compile the project
1. Install [LaTeX](https://miktex.org/download)
2. Run command (from current directory):
  - PDF: `pdflatex -halt-on-error -aux-directory=build -output-directory=build index.tex`
  - EPUB: `pandoc --from=latex index.tex --to=epub3 --mathml --lua-filter=_lib/epub.lua --highlight-style=_lib/epub.theme -M lang=en-US -o build/index.epub`
    - https://gist.github.com/lyskouski/9cc9abbc2dbf1589af4f26133a517d4c
  - MOBI: `tex4ebook -f mobi -l -r 640 index.tex`
  - TXT: `pdftotext -enc ASCII7 -nopgbrk -layout index.pdf`
  - HTML: `mk4ht htlatex index.tex "html,mathplayer,info"`

## Contributions

Please feel free to contribute to the quality of this content by submitting PRs.

Any contributions you make to this effort **are of course greatly appreciated** (don't forget to update "info.tex"
by adding your name into "Contributors"-section as a gratitude).

However, if you choose to contribute content (not just typo corrections) to this repo, you agree that you're giving
me a non-exclusive license to use that content for the book, as I (and my possible publisher) deem appropriate.
You probably guessed that already, but I just wanted to be extra clear on that.

## Support (Sponsorship)

If you'd like to contribute financially towards the efforts, please consider these options:

* [Github Sponsorship](https://github.com/users/lyskouski/sponsorship)
* [Paypal](https://www.paypal.me/terCAD)
* [Patreon](https://www.patreon.com/terCAD)
* [Donorbox](https://donorbox.org/tercad)

Or, [treat me to :coffee:](https://www.buymeacoffee.com/lyskouski).

## License & Copyright

The materials herein are all &copy; 2023 Viachaslau Lyskouski.

<a rel="license" href="http://creativecommons.org/licenses/by-nc-nd/4.0/"><img alt="Creative Commons License" style="border-width:0" src="https://i.creativecommons.org/l/by-nc-nd/4.0/88x31.png" /></a><br />This work is licensed under a <a rel="license" href="http://creativecommons.org/licenses/by-nc-nd/4.0/">Creative Commons Attribution-NonCommercial-NoDerivs 4.0 Unported License</a>.


