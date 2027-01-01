## v0.11.2-alpha

Oprava párování přes Cloudflare Access, výslovný výběr práv, potvrzení doručení a rotace registrace.

1. Pozastav vzdálené schvalování, ověř vyřízení zpráv na zdroji a zálohuj zastavené služby včetně konfigurací a dat.
2. Aktualizuj nejdřív centrálu a hned poté všechny klienty. Protokol potvrzení se změnil. Při různých verzích nerozhoduj na dálku.
3. Otevři novou kartu, ověř verze, spojení a zkušební žádost. Práva existujících prohlížečů zkontroluj ručně. Stav doručení lze dohledat po dobu 24 hodin. Chybějící potvrzení ověř v historii zdroje.
4. Při problému zastav služby a obnov společnou zálohu se stejnými verzemi před vznikem nové práce. Po rotaci neobnovuj odvolané klíče, pokračuj podle docs/rotation.md.

## v0.11.1-alpha

Lokální dashboard zobrazuje příchozí žádosti nahoře a nabídka u hodin otevře přímo správu párování. Žádost lze v detailu zamítnout nebo po ověření kódu povolit. Oprávnění pro párování je oddělené od schvalování úkolů.

Aktualizuj klienta se zachováním profilu. Starou kartu zavři a otevři novou z aplikace nebo přes agenthub dashboard. Samotné obnovení původní čtecí karty oprávnění nepřidá. Na centrále vytvoř novou žádost a ověř, že se zobrazila na lokálním počítači. Projektové soubory ani klíče se nemění. Pro návrat zastav klienta a vrať binárku 0.11.0. Přidělená práva lze odebrat přes sync unpair.

## v0.11.0-alpha

Párování lze zahájit z centrály i z nabídky Párování a schvalování na počítači. Obě strany musí potvrdit shodný kód do pěti minut. Viz docs/central.md. Šipky v přehledu mají proměnlivou šířku, dokončené a budoucí paralelní kroky zobrazují pouze názvy.

Nejprve aktualizuj centrálu, pak klienta a obnov obě stránky. Ponech profil, klíče a projektové procesy. Ověř /healthz (204), synchronizaci a při novém párování zkontroluj vybraná práva. Při návratu zastav služby a vrať binárky 0.10.2. Návrat verze neruší udělená práva, použij sync unpair.

## v0.10.2-alpha

Centrála dovoluje čtení SQLite při záloze za běhu. Druhé spuštění hlídá agenthub.lock ve složce state. Postup instalace volitelného časovače je v docs/central.md. Před výměnou zazálohuj state, po restartu ověř /healthz (204) a první zálohu. Pro návrat vypni časovač, zastav službu a vrať minulou binárku. Formát dat, klíče a projektové procesy se nemění.

## v0.10.1-alpha

- CLI pro Linux a macOS, kontrola soukromých oprávnění profilu, řízené zastavení služby a výběr python3 na Unixu.
- `doctor <task.md>` ověří nástroje konkrétní linky bez podání. Skriptové linky před podáním ověří spuštění Pythonu.
- Testy v prohlížeči jsou součástí vydávacího skriptu.

## v0.10.0-alpha

- Volitelný souběh nezávislých skriptových kroků několika linek ve stejném checkoutu. Závislosti a výlučné prostředky mají přednost.
- Zrušení čekajících úkolů a otázek. Pro vzdálené rušení je třeba výslovné oprávnění CANCEL.
- Odchozí WebSocket pro upozornění na rozhodnutí. Při výpadku pokračuje pravidelná synchronizace.
- Ověřená obnova výsledku po selhání zápisu, bezpečnější výměna klienta a dokončení rozpracovaného návratu databáze při startu.
- Plánovač vybírá frontu a její závislosti. Lokální dashboard znovu využívá nezměněné dokončené detaily.

## v0.9.0-alpha

- Společný přehled úkolů lokálně i na centrále, průběh paralelních skriptů, zvýraznění čekání a samostatné karty linek se společnou historií.
- CLI `chain` a MCP `submit_chain` pro atomické zařazení více linek a předání výsledku včetně souborů.
- [Postup aktualizace](docs/upgrade.md) a [příklady](docs/automation.md).

## v0.8.1-alpha a přechodová v0.7.2-alpha

Desktop přijímá podepsané aktualizace napříč řadami od 0.7 do 1.0 (bez 1.0). Konzolový start se aktualizuje ručně.
Dashboard podporuje Zpět a Vpřed, historii časů a archiv v prohlížeči. Archiv skryje aktuální stav běhu, při změně se běh znovu ukáže. Na lince je posledních pět ukončených běhů. Číslo u názvu je pořadí stejnojmenných běhů v dostupné historii linky.

# Changelog

## v0.8.0-alpha

- Párování prohlížeče, podepsané rozhodnutí a odpověď, komentáře, potvrzení zdrojovým počítačem a identifikace podpisu v historii.
- Sdílený katalog linek, pravidla, pokusy, rozpočet, diagnostika a debaty podle oprávnění exportu.
- Zachování profilů a databáze 0.7.x. Návod v docs/upgrade.md.

## v0.7.0-alpha (lokální kandidát)

- Centrála pro více počítačů, volitelné přílohy a podepsaná rozhodnutí.
- Závislosti, časování, paralelní skripty a ruční předání úkolu.
- Nový profil a formát záloh 070. Viz docs/upgrade.md.

## v0.6.0-alpha

- Pouze explicitní workflow v2. Projekt určuje celý graf, jména kroků, předávání dat, měření a schvalování.
- Nový profil a jedno schéma SQLite. Záloha zahrnuje přílohy kroků. Převod projektu popisuje [návod pro AI](docs/upgrade.md).
- Dashboard, MCP, náhled a centrála pracují s vlastními ID kroků. Opožděný výsledek odkazuje na původní pokus.
- Bezplatné demo používá jednokrokovou definici ve starteru.
