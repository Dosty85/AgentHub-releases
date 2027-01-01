# Rotace registrace

`sync rotate` vymění tajemství streamu a zvýší generaci. UUID streamu, projekt, počítač i adresa centrály zůstávají. Použij ji při výměně klíče, po `sync disable` nebo při nesouladu kurzoru s centrálou.

Od přípravy do potvrzení centrálou se ze streamu nic neodesílá. Místní práce běží dál. K předchozímu klíči se nelze vrátit, pokračovat lze jen stejnou nebo vyšší generací.

## Postup

1. Zkontroluj na zdroji čekající rozhodnutí. Zvýšení generace na centrále smaže její frontu odpovědí, přehled i přílohy streamu.
2. Vytvoř nové tajemství, například `openssl rand -hex 32`. Nepiš ho do argumentů, historie ani logu.
3. V `.agenthub/exports.local.json` nastav u streamu novou `Generation`. Ostatní povolení zkontroluj.
4. V `central.key` nastav u stejného `Stream` stejnou `Generation` a nový `Secret`. Restartuj centrálu.
5. V checkoutu projektu spusť příkaz a předej tajemství na standardní vstup. Přepínače uveď stejně jako u `link`, musí odpovídat kroku 3.

       agenthub sync rotate UUID 2 https://hub.example.org --details --decisions

6. Ověř `agenthub sync status` a čas přijetí na centrále. Prohlížeče znovu spáruj.

Kroky 4 a 5 lze prohodit. Příkaz pak skončí chybou, registrace zůstane připravená a neaktivní. Po úpravě centrály dokonči rotaci bez tajemství.

    agenthub sync rotate UUID

## Stav na disku

Vše je v `publish/UUID` v datovém adresáři. Zápisy jdou v tomto pořadí, každý soubor se nahrazuje atomicky.

| Krok | Zápis | Stav po přerušení | Pokračování |
|---|---|---|---|
| 1 | `retired.json`, vyřazená generace | Odesílání starou registrací je odmítnuto | Celý příkaz s tajemstvím |
| 2 | `grant.json` nahrazen journalem | Starou konfiguraci nelze načíst | `sync rotate UUID` |
| 3 | Centrála potvrdí klíč a generaci | Beze změny | `sync rotate UUID` |
| 4 | Odstranění `operators.json` | Neaktivní | `sync rotate UUID` |
| 5 | Prázdný `cursor.json` s novou vazbou | Neaktivní | `sync rotate UUID` |
| 6 | `grant.json` s novou registrací | Aktivní | Není třeba, opakování nic nezmění |

Journal obsahuje nové tajemství, chraň ho stejně jako `grant.json`. `retired.json` obsahuje jen otisky tajemství, generace, čas, důvod a dřívější práva prohlížečů ke kontrole. Nemaž ho, brání návratu starého klíče. Po pádu během zápisu může v adresáři zůstat soubor `.tmp-*` s tajemstvím. Při zastavené službě ho smaž.

Otevřené spojení `/v1/wake` se starým klíčem může trvat do restartu centrály. Přenáší jen upozornění ke kontrole, snímky ani rozhodnutí neodesílá.

## Ověření centrálou

Klient pošle na `/v1/pulse` novou generaci s prázdným otiskem. Centrála nejprve ověří klíč, stream a generaci. Pak vrátí 409 `snapshot required`, protože prázdný otisk neodpovídá žádnému snímku. Jen tato odpověď platí jako potvrzení. Na centrále nic nemění.

| Hlášení | Řešení |
|---|---|
| Klíč je odmítnut | Doplň `Secret` v `central.key`, restartuj centrálu, ověř Cloudflare Access |
| Jiná generace nebo stream | Sjednoť `Generation`. Centrála nedovolí snížení, případně použij vyšší na obou stranách |
| Centrála nebyla ověřena | Zkontroluj spojení a `exports.local.json` |

Chybné tajemství u připravené rotace oprav novým příkazem s vyšší generací a dalším novým tajemstvím. Totéž platí po `sync disable` během přípravy.

## Registrace vypnutá starší verzí

Starší `disable` nezaznamenal generaci. Zjisti poslední použitou generaci na centrále a doplň ji. Nová musí být vyšší.

    agenthub sync rotate UUID 3 https://hub.example.org --details --from=2

## Práva a staré žádosti

Práva prohlížečů se nepřenášejí. Dřívější seznam je v `retired.json` v poli `Operators`, po kontrole použij nové párování. Důvod uzavření se zapisuje souhrnně pro celou generaci. Centrála nesdělí odesílateli výsledek jednotlivých smazaných odpovědí, proto je ověř na zdroji.

## Návrat

Před rotací zálohuj celý adresář streamu jen pro audit. Obnova starého `grant.json` nebo `cursor.json` odesílání neobnoví. Při potížích proveď další rotaci s vyšší generací. Starší verze programu připravenou rotaci nenačte a nic neodešle, rotaci dokonči v nové verzi.
