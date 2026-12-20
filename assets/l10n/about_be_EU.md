[اللغة العربية (AR)](./about_ar.md) |
[Azərbaycanlı (AZ)](./about_az.md) |
[Тарашкевіца (BE)](./about_be.md) |
Latsinka (BE) |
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
[Limba română (RO)](./about_ro.md) |
[Русский (RU)](./about_ru.md) |
[Türk dili (TR)](./about_tr.md) |
[Українська (UK-UA)](./about_uk.md) |
[简体中文 (ZH-CN)](./about_zh.md) |
[繁體中文 (ZH-TW)](./about_zh_TW.md) |

---

**Fingrom** - krosplatformiennaje finansavaje ŭlikovaje prykladańnie z adkrytym zychodnym kodam biez reklamy i abmiežavańniaŭ.
Metaj rašeńnia zjaŭliajecca stvareńnie intuityŭna zrazumielaha, efiektyŭnaha i inkliuziŭnaha prylažeńnia dlia finansavaha
ŭliku. Heta daje karystaĺnikam mahčymasć biez asablivych vysilkaŭ kiravać svaimi finansami, harantujučy, što nichto nie
zastaniecca ŭ baku.

[![Hliadzieć videa](../images/presentation_en.png)](https://youtu.be/sNTbpILLsOw)

### Funkcyjanaĺnasć
- Buchhaltarski ŭlik (typ rachunku, valiuta/kryptavaliuta)
  - Prostaja hrupoŭka praz `/`-simval (u nazvie) dlia haloŭnaj staronki
  - Sartavańnie pa ahuĺnaj koĺkasci, datach i nazvach
  - Časopis tranzakcyj
  - Zamarozić sumu pa dacie abnaŭlieńnia (dlia impartu papiaredniaj historyi)
- Biudžetnyja katehoryi
  - Prostaja hrupoŭka praz `/`-simval (u nazvie) dlia haloŭnaj staronki
  - Sartavańnie pa ahuĺnaj koĺkasci, datach i nazvach
  - Z abmiežavańniami:
    - Abnaŭliajecca ŭ pačatku kožnaha miesiaca
    - Naladžvaĺnyja limity ŭ miesiac
    - Adnosna (0,0 ... 1,0) da dachodu
  - Abo biez abmiežavanniaŭ, pakazaŭšy vydatkavanuju sumu
  - Rozny hrafik: štotydzień, štomiesiac, štohod
  - Naladžvaĺny dzień pačatku tydnia i miesiaca
  - Zvodka biudžetu: mahčymasć ihnaravać admoŭnyja značeńni
- Rachunki, pieraklady, dachody (faktury)
  - Pieryjadyčnyja placiažy (z chatnim vidžetam)
  - Fiĺtravańnie
  - Prahnoz/dapuščeńnie pa katehoryi biudžetu
  - Padzialić rachunak
- Vyznačeńnie metaŭ - Kursy valiut, valiuta pa zmaŭčańni dlia zvodki
- Mietryki:
  - Biudžet:
    - Prahnoz (z madeliavanniem Monte-Karla)
    - Limit biudžetu i vydatki ŭ miesiac
  - Rachunak:
    - Dyjahrama padsviečnikaŭ (OHLC).
    - Dyjahrama patokaŭ: dachody i vydatki pa katehoryjach
    - Radar zdaroŭja dachodaŭ
    - Razmierkavańnie valiuty
  - Rachunki:
    - Vydatki z pačatku hoda
    - Barnaja honka pa katehoryjach
  - Dyjahrama metaŭ
  - Histaryčny hrafik valiut
- Sinchranizacyja pamiž pryladami (P2P)
- Adnaŭlieńnie praz WebDav abo fajl
- Impart z fajlaŭ `CSV`, `QIF`, `OFX`, `MT940`, `camt.053` dlia rachunkaŭ i rachunkaŭ-faktur
- Impart z `CSV`-ekspartu inšych prahram: Ivy Wallet, Cashew, YNAB, Mint, Monefy, Spendee, Wallet by BudgetBakers, Firefly III, Actual Budget, Toshl, Bluecoins, Goodbudget
- Ahuĺnyja intehracyi
  - Financial Transaction Services (FinTS 4.1)
  - SimpleFIN Bridge (US)
  - Enable Banking (EU)
  - Plaid (US, CA, UK, EU)
- Pramyja intehracyi
  - Teller (US)
  - Wise API (Global)
  - Investec Programmable Banking (Paŭdniovaja Afryka)
  - Monzo Developer API (Vialikabrytanija)
  - Starling Bank Personal Access (Vialikabrytanija)
  - Akahu Personal App (Novaja Zielandyja)
  - Up Banking API (Aŭstralija)
  - PryvatBank Aŭtaklijent (Ukraina)
  - monobank Personal API (Ukraina)
- Apracoŭščyk Apaviaščeńniaŭ (Android): aperacyi z apaviaščeńniaŭ bankaŭskich i placiožnych prahram
- ŠI-pamočniki (MCP, kampjutar): lakaĺny server, praź jaki Claude i inšyja pamočniki čytajuć rachunki, biudžety, mety i aperacyi, a taksama (pa dazvolie) dadajuć vydatki, dachody i pieravody
- Ekspart u fajl Excel `XLSX`
- Šyfravańnie dadzienych
- Lakalizacyja
- Biaspieka
  - Abarona adnarazovym paroliem
  - Kod adnaŭlieńnia
  - Bijamietryčnaja aŭtentyfikacyja
- Vopyt karystaĺnika
  - Haloŭnaja staronka z mahčymasciu kanfihuracyi (niekaĺki kanfihuracyj na nabor "šyrynia ch vyšynia")
  - Spahadny i adaptyŭny dyzajn
    - Adaptyŭnaja paneĺ navihacyi (vierchniaja, nižniaja, pravaja) i ŭkladki (vierchniaja, lievaja)
  - Tematyčny režym (ciomny, svietly, sistemny) z vyznačeńniem palitry (sistemny, karystaĺnicki, piersanaĺny - sieliektar kolieraŭ)
  - Zachavać apošni vybar dlia rachunku, biudžetu i valiuty
  - Aŭtamatyčnaja prakrutka da vybranaha eliemienta ŭ formie
  - Razharnuć / zharnuć razdziely na haloŭnaj staroncy
  - Praviadzicie paĺcam dlia chutkaha dostupu da dziejanniaŭ redahavannia i vydaliennia
  - Pavieličeńnie/pamianšeńnie (ad 60% da 200%) praz «Nastrojki»
  - Spalučeńnia klaviš

| Apisańnie                           | Shortcut                       |
| ----------------------------------- | ------------------------------ |
| Adkryć/začynić skryniu navihacyi    | `Shift` + `Enter`              |
| Pierajsci ŭvierch                   | `uvierch`                      |
| Pierajsci ŭniz                      | `uniz`                         |
| Adkryć vybranaje                    | `Enter`                        |
| Pavialičyć                          | `Ctrl` + `+`                   |
| Pavialičyć (z dapamohaj myški)      | `Ctrl` + `prakrutka ŭniz`      |
| Pamieńšyć                           | `Ctrl` + `-`                   |
| Pamieńšyć (z dapamohaj myški)       | `Ctrl` + `prakrutka ŭvierch`   |
| Skinuć maštab                       | `Ctrl` + `0`                   |
| Dadać novuju tranzakcyju            | `Ctrl` + `N`                   |
| Viarnucca nazad                     | `Ctrl` + `Backspace`           |
<!--
| Redahavać vybrany eliemient         | `Ctrl` + `E`                   |
| Vydalić vybrany eliemient           | `Ctrl` + `D`                   |
-->
