# Dashboard a historie workflow v2

## Kde se berou linky

Spusť v kořeni projektu `agenthub init`. Příkaz registruje checkout v adresáři
`workspaces` lokálního profilu AgentHubu. Starší projekt s existujícím během
server najde i z databáze. Pro starší projekt bez běhů zopakuj init pod stejným
profilem jako server.

Dashboard načítá katalog každých 15 sekund. Zobrazuje i prázdné linky.
Pro každou linku použij `.agenthub/workflows/<id>.yaml` se shodným ID.
Katalog pouze čte definice. Před zadáním úlohy ještě použij `validate`.
Při změně YAML se detail existujícího běhu dál řídí definicí uloženou při podání.

## Jak číst detail

- Vyber krok vlevo. Pokud skript ohlásil plán, čitatel ukazuje dokončené položky. Pravidla kroku obsahují přechody, vstupy, přílohy a případné limity.
- Při více pokusech lze přepnout na starší výstup a jeho přílohy. Pro rozhodnutí se vrať na aktuální pokus.
- U review a consensus rozbal jednotlivé odpovědi. Porovnej otisk posuzovaného znění s hlasováním. Oponent může uzavřít námitky k téže revizi. Odlišná revize se zobrazí u hlasu. U nových běhů se ukládají i dokončené části před přerušením debaty.
- Rozpočet uvádí rezervovaná volání včetně nedokončených pokusů. Počty tokenů zahrnují jen odpovědi s oběma hlášenými hodnotami. Peněžní cena není známá.

## Čtení dat

| CLI | HTTP GET | MCP |
| --- | --- | --- |
| `agenthub workflows` | `/workflows` | `list_workflows` pouze pro checkout klienta |
| `agenthub show <id>` | `/runs/<id>/board` | `get_run` pro přehled, `get_step` pro konkrétní pokus |

CLI vrací JSON lokálního serveru. V detailu jsou pod `Run` události a čekající
akce, pod `Board` definice a pod `Insights` rozpočet a pokusy v2. Výpisy mohou
obsahovat neveřejné zadání a výstupy. Nesdílej je bez kontroly.

Přes MCP zavolej například `get_step` s `{"id":"<UUID>","step":"inspect"}`.
Pro starší pokus přidej číslo `attempt`. Pro `get_artifact` použij číslo
vybraného pokusu a přesné jméno z výstupu, například
`{"id":"<UUID>","attempt":1,"name":"report.txt"}`. Server ověří velikost
a otisk souboru. Podporované formáty a oprávnění popisuje [SETUP](SETUP.md).
Tyto nástroje nic neschvalují a nevyžadují nový plugin.
