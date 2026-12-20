[اللغة العربية (AR)](./about_ar.md) |
[Azərbaycanlı (AZ)](./about_az.md) |
[Latsinka (BE)](./about_be_EU.md) |
[Тарашкевіца (BE)](./about_be.md) |
[Čeština (CS)](./about_cs.md) |
[Deutsch (DE)](./about_de.md) |
[English (EN-US)](./about_en.md) |
[Español (ES)](./about_es.md) |
[فارسی (FA)](./about_fa.md) |
[Français (FR)](./about_fr.md) |
[हिंदी (HI-IN)](./about_hi.md) |
[Bahasa Indonesia (ID)](./about_id.md) |
[Italiano (IT)](./about_it.md) |
[日本語 (JA)](./about_ja.md) |
[ქართული (KA-GE)](./about_ka.md) |
[한국어 (KO)](./about_ko.md) |
[Nederlandse (NL)](./about_nl.md) |
[Polski (PL)](./about_pl.md) |
[Português Europeu (PT)](./about_pt.md) |
[Português Brasileiro (PTB)](./about_pt_BR.md) |
Limba română (RO) |
[Русский (RU)](./about_ru.md) |
[Türk dili (TR)](./about_tr.md) |
[Українська (UK-UA)](./about_uk.md) |
[简体中文 (ZH-CN)](./about_zh.md) |
[繁體中文 (ZH-TW)](./about_zh_TW.md) |

---

**Fingrom** -- aplicație de contabilitate financiară cross-platform open-source fără anunțuri și limitări.
Scopul soluției este de a crea o aplicație de contabilitate financiară care este intuitivă, eficientă și incluzivă.
Care permite utilizatorilor să își gestioneze finanțele fără efort, asigurându-se în același timp că nimeni nu este lăsat în urmă.

[![Urmăriți videoclipul](../images/presentation_en.png)](https://youtu.be/sNTbpILLsOw)

### Funcționalitate
- Contabilitate (Tip de cont, Monedă/Criptomonedă)
  - Grupare simplă prin simbolul `/` (în nume) pentru pagina principală
  - Sortare după totaluri, date și titluri
  - Jurnalul tranzacțiilor
  - Înghețarea sumei în funcție de data actualizării (pentru a importa istoricul anterior)
- Categorii de buget
  - Grupare simplă prin `/`-simbol (în nume) pentru pagina principală
  - Sortare după totaluri, date și titluri
  - Cu limite restate:
    - Reînnoite la începutul fiecărei luni
    - Limite configurabile pe lună
    - Relative (0.0 ... 1.0) la venituri
  - Sau, fără limite prin afișarea unei sume cheltuite
  - Cronologie diferită: săptămânală, lunară, anuală
  - Zi de început a săptămânii și a lunii personalizabilă
  - Rezumat buget: opțiunea de a ignora valorile negative
- Facturi, transferuri, venituri (facturi)
  - Plăți recurente (cu un widget de pornire)
  - Filtrare
  - Ipoteza/previziunea categoriei bugetare
  - Împărțirea unei facturi
- Definirea obiectivelor
- Ratele de schimb, Moneda implicită pentru rezumat
- Metrici:
  - Buget:
    - Previziune (cu simulare Monte Carlo)
    - Limita bugetară și cheltuielile pe lună
  - Cont:
    - Diagrama lumânărilor (OHLC)
    - Diagramă de flux: venituri și cheltuieli pe categorii
    - Radarul sănătății veniturilor
    - Distribuția monedei
  - Facturi:
    - Cheltuieli YTD
    - Bar Race pentru categorii
  - Grafic de măsurare a obiectivelor
  - Diagrama istorică a monedei
- Sincronizare între dispozitive (P2P)
- Recuperare prin WebDav sau un fișier direct
- Import din fișiere `CSV`, `QIF`, `OFX`, `MT940`, `camt.053` pentru facturi și facturi
- Import din exporturile `CSV` ale altor aplicații: Ivy Wallet, Cashew, YNAB, Mint, Monefy, Spendee, Wallet by BudgetBakers, Firefly III, Actual Budget, Toshl, Bluecoins, Goodbudget
- Integrări generice
  - Financial Transaction Services (FinTS 4.1)
  - SimpleFIN Bridge (US)
  - Enable Banking (EU)
  - Plaid (US, CA, UK, EU)
- Integrări directe
  - Teller (US)
  - Wise API (Global)
  - Investec Programmable Banking (Africa de Sud)
  - Monzo Developer API (Regatul Unit)
  - Starling Bank Personal Access (Regatul Unit)
  - Akahu Personal App (Noua Zeelandă)
  - Up Banking API (Australia)
  - PrivatBank Autoclient (Ucraina)
  - monobank Personal API (Ucraina)
- Notificări Parser (Android): tranzacții din notificările aplicațiilor bancare și de plată
- Asistenți AI (MCP, desktop): server local prin care Claude și alți asistenți citesc conturi, bugete, obiective și tranzacții și, opțional, adaugă cheltuieli, venituri și transferuri
- Export către fișiere Excel `XLSX`.
- Criptarea datelor
- Localizare
- Securitate
  - Protecție prin cod de parolă unică
  - Cod de recuperare
  - Autentificare biometrică
- Experiența utilizatorului
  - Pagina principală configurabilă (configurații multiple pentru fiecare set `lățime x înălțime`)
  - Design receptiv și adaptabil
    - Panou de navigare adaptiv (sus, jos, dreapta) și file (sus, stânga)
  - Mod temă (întunecat, deschis, sistem) cu definirea paletei (sistem, personalizat, personal -- selector de culori)
  - Păstrarea ultimei alegeri pentru Cont, Buget și Monedă
  - Derulare automată la elementul focalizat pe formular
  - Extindeți / reduceți secțiunile pe pagina principală
  - Swipe pentru un acces rapid la acțiunile de editare și ștergere
  - Zoom in/out (de la 60% până la 200%) prin „Setări”
  - Comenzi rapide

| Descriere                               | Scurtătură                     |
| --------------------------------------- | ------------------------------ |
| Deschide / închide sertarul de navigare | `Shift` + `Enter`              |
| Navigare în sus                         | `up`                           |
| Navigare în jos                         | `down`                         |
| Deschide selecția                       | `Enter`                        |
| Zoom In                                 | `Ctrl` + `+`                   |
| Zoom In (cu mouse-ul)                   | `Ctrl` + `scroll down`         |
| Zoom Out                                | `Ctrl` + `-`                   |
| Zoom Out (cu mouse-ul)                  | `Ctrl` + `scroll up`           |
| Resetare zoom                           | `Ctrl` + `0`                   |
| Adaugă o nouă tranzacție                | `Ctrl` + `N`                   |
| Înapoi                                  | `Ctrl` + `Backspace`           |
<!--
| Editează elementul selectat             | `Ctrl` + `E`                   |
| Șterge elementul selectat               | `Ctrl` + `D`                   |
-->
