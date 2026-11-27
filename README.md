# 🎄 Kroužek — hry a aktivity

Webové hry a aktivity pro technický kroužek na ZŠ Pěnčín. Všechno jsou **jednosouborové
HTML aplikace** — fungují offline, bez instalace, bez internetu (stačí si je uložit do počítače).

**Živá verze:** https://czechtechgeek.github.io/krouzek-aktivity/

## Co tu je

| Aktivita | Co to je | Pro koho |
|----------|----------|----------|
| [🎄 Vánoční závod](vanocni-zavod.html) | Hra: závod se sněhulákem, za správně napsané slovo se posouváš k rozsvícenému stromečku | 4.–7. třída |
| [⌨️ Deset prstů](deset-prstu.html) | Trénink psaní všemi deseti na české klávesnici (barevné prsty, tempo, přesnost) | 4.–7. třída |
| [🔐 Tajná zpráva](tajna-zprava.html) | Hlavolam: pět šifer (morseovka, posun, binárka, pozpátku, Base64) | 6.–7. třída |

## Jak to použít ve škole

- **Online:** otevřít https://czechtechgeek.github.io/krouzek-aktivity/ a kliknout na aktivitu
- **Offline:** otevřít stránku a dát `Ctrl+S` (uloží se i s tím, co potřebuje), nebo si
  stáhnout jen ten jeden HTML soubor a otevřít dvojklikem
- Žádná aktivita nepotřebuje internet, účet ani instalaci

## Poznámky pro vedoucího

- Metodika, řešení a průběh hodin jsou ve vaultu v `Krouzek/` (Aktivity.md, Reseni.md u každé aktivity)
- **Zdroj pravdy pro HTML je vault** (`~/thoughts-system/Krouzek/`), tenhle repozitář je
  publikovaná kopie pro GitHub Pages. Po úpravě ve vaultu spusť `tools/publish.sh`.
- Všechny aktivity jsou česky, kód a komentáře anglicky
- Hry neukládají nic na server — výsledky a postup zůstávají v prohlížeči (`localStorage`)

## Struktura

```
index.html            rozcestník pro děti
vanocni-zavod.html    hra (vánoční závod v psaní)
deset-prstu.html      trénink psaní všemi deseti
tajna-zprava.html     dílna šifer
tools/publish.sh      zkopíruje HTML z vaultu a publikuje
```
