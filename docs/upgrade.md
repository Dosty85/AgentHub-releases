# Přechod z 0.11.0 nebo 0.11.1 na v0.11.2-alpha

Oprava párování přes Cloudflare Access, výslovný výběr práv, potvrzení doručení a rotace registrace.

1. Pozastav vzdálené schvalování, ověř vyřízení zpráv na zdroji a zálohuj zastavené služby včetně konfigurací a dat.
2. Aktualizuj nejdřív centrálu a hned poté všechny klienty. Protokol potvrzení se změnil. Při různých verzích nerozhoduj na dálku.
3. Otevři novou kartu, ověř verze, spojení a zkušební žádost. Práva existujících prohlížečů zkontroluj ručně. Stav doručení lze dohledat po dobu 24 hodin. Chybějící potvrzení ověř v historii zdroje.
4. Při problému zastav služby a obnov společnou zálohu se stejnými verzemi před vznikem nové práce. Po rotaci neobnovuj odvolané klíče, pokračuj podle docs/rotation.md.

# Přechod z 0.11.0 na v0.11.1-alpha

Lokální dashboard zobrazuje příchozí žádosti nahoře a nabídka u hodin otevře přímo správu párování. Žádost lze v detailu zamítnout nebo po ověření kódu povolit. Oprávnění pro párování je oddělené od schvalování úkolů.

Aktualizuj klienta se zachováním profilu. Starou kartu zavři a otevři novou z aplikace nebo přes agenthub dashboard. Samotné obnovení původní čtecí karty oprávnění nepřidá. Na centrále vytvoř novou žádost a ověř, že se zobrazila na lokálním počítači. Projektové soubory ani klíče se nemění. Pro návrat zastav klienta a vrať binárku 0.11.0. Přidělená práva lze odebrat přes sync unpair.

# Přechod z 0.10.2 na v0.11.0-alpha

Párování lze zahájit z centrály i z nabídky Párování a schvalování na počítači. Obě strany musí potvrdit shodný kód do pěti minut. Viz docs/central.md. Šipky v přehledu mají proměnlivou šířku, dokončené a budoucí paralelní kroky zobrazují pouze názvy.

Nejprve aktualizuj centrálu, pak klienta a obnov obě stránky. Ponech profil, klíče a projektové procesy. Ověř /healthz (204), synchronizaci a při novém párování zkontroluj vybraná práva. Při návratu zastav služby a vrať binárky 0.10.2. Návrat verze neruší udělená práva, použij sync unpair.

# Přechod z 0.10.1 na v0.10.2-alpha

Centrála dovoluje čtení SQLite při záloze za běhu. Druhé spuštění hlídá agenthub.lock ve složce state. Postup instalace volitelného časovače je v docs/central.md. Před výměnou zazálohuj state, po restartu ověř /healthz (204) a první zálohu. Pro návrat vypni časovač, zastav službu a vrať minulou binárku. Formát dat, klíče a projektové procesy se nemění.

# Přechod z 0.10.0 na v0.10.1-alpha

Schéma 70, profil, registrace, schválení skriptů a rozsah exportu se nemění. Nejdříve vyměň centrálu. Ve Windows použij podepsanou aktualizaci. Na Linuxu nebo macOS viz [instalace CLI](unix.md). Před výměnou zazálohuj profil, po ní ověř version, doctor pro konkrétní zadání a validate. Při chybě vrať předchozí binárku a původní konfiguraci. Neopakuj už provedené externí operace.

# Přechod z 0.9.0 na v0.10.0-alpha

Nejprve aktualizuj centrálu. Před výměnou klienta ověř, že neběží práce. Zachovej stávající profil, klíče, workspace a databázi schématu 70. Automatická aktualizace používá původní podpis. Při ručním přechodu zastav klienta včetně MCP, zazálohuj profil, ověř SHA-256 balíčku a vyměň binárku. Při zamčeném EXE zavři staré klienty MCP a opakuj aktualizaci. Ověř version, doctor, validate, připojení a detail úkolu.

Projekty nemusíš měnit. Souběh kroků různých linek zapínej jen po prověření izolace výstupů podle [automatizace](automation.md). Nové oprávnění CANCEL vyžaduje samostatné rozhodnutí vlastníka. Nepovoluj ho při běžné aktualizaci. Nové ověření výsledků a návrat databáze platí až pro operace provedené novým klientem.

Pro návrat zastav služby a obnov předchozí binárky i zálohy dat a konfigurace. Vrať případná pole concurrent v projektu. Před spuštěním prověř již provedené externí operace, protože v záloze nebudou novější běhy.

# Přechod z 0.8.1 na v0.9.0-alpha

1. Nech doběhnout práci, zastav služby a zálohuj binárky, konfiguraci a celé datové adresáře včetně SQLite na centrále i klientech. Ponech stávající profil a schéma 70.
2. Aktualizuj nejdřív centrálu, pak klienty a restartuj klienty MCP. Starší centrála nemusí přijmout nový formát řetězců.
3. V projektu spusť `doctor` a `validate` pro používaná zadání. Samostatné linky ponech beze změny. Pro nový řetězec uprav vstup prvního kroku každého příjemce podle [návodu](automation.md). Historii neslučuj podle názvu.
4. Vyzkoušej dvě neplacené linky. Ověř převzetí výsledku a na obou dashboardech jeden úkol se dvěma kartami. Na centrále zkontroluj povolený rozsah sdílení.
5. Pro návrat zastav služby a obnov odpovídající binárky, data i konfiguraci ze záloh. Vrať změny projektu pro řetězení. Pozdější běhy v záloze nebudou.

# Aktualizace z 0.7.x na v0.8.1-alpha ve Windows

Jde o výměnu binárky. Desktop 0.7.1 přejde přes 0.7.2 automaticky. Desktop 0.8.0 vybere 0.8.1 přímo. Pro start, manual nebo vypnuté aktualizace použij ruční postup. Databáze má dál schéma 70 a historický název výchozího profilu zůstává 0.7. Nepřejmenovávej ho. Aktualizaci centrály proveď před aktualizací klientů.

1. Zjisti aktivní EXE, parametry, spouštěč, datový adresář, config.yaml, porty, MCP a identitu. Ověř verzi a stav rozpracovaných běhů. Nespojuj nesouvisející profily.
2. Z [vydání](https://github.com/Dosty85/AgentHub-releases/releases/tag/v0.8.1-alpha) stáhni AgentHub-v0.8.1-alpha-windows-amd64.zip a jeho .sha256. Porovnej Get-FileHash, při neshodě skonči. Rozbal mimo projekt a ověř agenthub.exe version.
3. Po dokončení aktivní práce zastav jen tuto instanci. Zálohuj původní EXE a celý zastavený profil včetně publish, access a soukromých klíčů do zabezpečeného místa mimo Git. Zálohuj také místní exportní pravidla. Zachovej data, cestu a název EXE, argumenty, porty a proměnné prostředí. Nahraď pouze agenthub.exe. Při zámku EXE ukonči příslušný MCP proces až po ověření, že je nečinný. Neměň projektové definice, neprováděj init --starter.
4. Spusť stejným způsobem jako předtím, ověř version, status, doctor, workflows a ověření existujících zadání. Znovu připoj MCP. Po dvou cyklech ověř sync status a porovnej běhy s centrálou. Registraci přes sync link neopakuj. Pro další aktualizace řady 0.8.x lze u desktopové instalace použít nabídku aktualizace, pro zastavený desktop příkaz update. Server spouštěný přes start nemá aktualizátor na pozadí.
5. Změnu rozsahu sdílení a párování proveď jen na pokyn vlastníka podle [central.md](central.md). Při problémech zastav novou verzi. Vrať EXE, konfiguraci i granty jako celek ze zálohy, nevracej databázi přes novější práci. Pokud už byl odeslán nový snímek, zachovej aktuální pořadí přenosů a ověř synchronizaci před dalším spuštěním práce.

# Přechod z 0.6 na 0.7.0-alpha

Dokonči rozpracované běhy, zastav agenta a zazálohuj profil nástrojem 0.6. Ponech staré EXE i profil pro návrat. Nainstaluj kandidáta do nové složky s prázdným data. Zkontroluj AGENTHUB_HOME a porty. Databáze má schéma 70 a záloha 060 do ní nepatří. Historie zůstává u starého profilu.

Projektové definice zachovej, ověř je podle SETUP.md a znovu povol potřebné skripty. Přesměruj MCP. Pro synchronizaci založ novou centrálu, nové klíče a exports.local.json podle central.md. Do Gitu patří pouze vzor bez místních oprávnění. Při návratu nejprve zastav 0.7, aby dvě instalace nezpracovaly stejnou práci.

# Přechod z 0.1–0.5 na 0.6.0-alpha

Tento postup je zadání pro AI v cílovém projektu. Do vydání 1.0 mohou vznikat nekompatibilní změny. Úprava je jednorázová a patří do projektu. Do AgentHubu nepřidávej kompatibilní adaptéry.

**Výsledek** je čistý profil, původní ID projektu, funkční linky verze 2 a nový ověřovací běh. Historie, rozpracované pokusy, oprávnění a schválení zůstávají ve starém profilu. Nepřenášej je ani neupravuj SQLite ručně.

## 1. Zjisti výchozí stav

- Zkontroluj instrukce repozitáře, Git status, verzi a absolutní cestu obou EXE, data_dir, porty, MCP konfigurace a proměnné prostředí. Zdokumentuj aktivní úlohy, otázky a externí soubory.
- Původní službou dokonči nebo bezpečně odlož práci a vytvoř zálohu. Zachovej původní binárku, konfiguraci a externí výstupy. Rozpracované zásahy uživatele nepřepisuj. Převod připrav v samostatném commitu.
- Nainstaluj novou verzi do jiné složky. Použij nový datový adresář, případně jiný volný port. Po dobu zkoušky nespouštěj nad týmž projektem dvě aktivní fronty. Při souběhu nevytvářej druhou registraci automatického startu. Staré nastavení AGENTHUB_HOME může přesměrovat službu i CLI do nežádoucího profilu.
- Pro každý úkol vypiš pořadí kroků, vstupy, výstupy, pravidla průchodu, návraty a rozhodnutí člověka. Včetně toho, co dříve zajišťoval program bez konfigurace. Pokud je projekt už celý ve v2 bez handoff, ponech jeho definice a ověř je.

## 2. Přepiš soubory v .agenthub

| Dosavadní způsob | Nová podoba |
|---|---|
| project.yaml, config.yaml, config.local.yaml | Zachovej id, název a používané profily. Lokální přepisy zůstanou mimo Git. Použij execution.mode user. |
| board.yaml nebo seznam kroků ve v1 | Pro každou aktivní linku vytvoř workflows/<id>.yaml. Urči version 2, id, name, start a pole steps. Sloupce a pořadí určuje tento soubor. |
| roles/*.md a společná pravidla | Vytvoř agents/*.md. Do každé role zahrň potřebná pravidla. AgentHub automaticky nepřipojuje rules.md. |
| Implicitní návrh a oponentura | Použij agent, review nebo consensus. Definuj profile, případně opponent, role, output a on. U oddělených kroků použij needs pro vstup předchozího výsledku. |
| Pevný build, handoff, externí testování | Každou spustitelnou činnost zabal do projektového kroku script. Kód a pomocné soubory dej do [balíčku](universal.md). Pro výhradní přístup určuj resource. |
| Externí soubory a obrázky v průběhu | Uveď artifacts u příslušného skriptu. Do pracovního adresáře zapiš soubory a na stdout události AGENTHUB a závěrečný JSON. Další krok čte inputs/<step>/<file>. |
| Konečný komentář nebo speciální schválení | Vytvoř explicitní human krok s needs, akcemi a návratovou větví. ASK je upřesnění v kroku agent. Souhlas je samostatné rozhodnutí uživatele. |
| Zadání | Zachovej Markdown a doplň YAML hlavičku s title a workflow. ID musí odpovídat názvu souboru i id definice. |

Každý strojový výsledek má schéma v schemas/ a explicitní verdict. PASS vyžaduje doložený výsledek. Chybějící měření neoznačuj za úspěch. Definuj FAIL nebo zastavení k zásahu, pro každý návrat maxReturns. Odstraň nahrazené soubory a odkazy až po kontrole, že je nepoužívá jiný nástroj. Uprav projektové AGENTS.md a odkazy dalších klientů.

## 3. Převeď externí integrace

Zdroje a měřidla přenes do projektu. Nástroje pro tvorbu výstupů, ověření a vizuální kontrolu odděl do samostatných kroků. Při chybě oprav příslušný krok. Pro činnosti sdílející editor nastav shodný resource. Ověř identitu dokumentu před změnou a nic automaticky nepublikuj. Lokální cesty nevkládej do Gitu.

## 4. Ověř převod

Používej novou binárku a její profil. Z kořene cílového projektu spusť

```powershell
agenthub version
agenthub init
agenthub doctor
agenthub workflows
Get-ChildItem .agenthub/tasks -Filter *.md -File | ForEach-Object {
    agenthub validate $_.FullName
    if ($LASTEXITCODE) { throw $_.Name }
}
```

Zkontroluj, že katalog hlásí všechny zamýšlené linky bez invalidních definic. Prověř kód včetně pomocných souborů a lokálních cest. Teprve poté použij `agenthub allow-script <id> <sha256-z-validate>`. Ověř nový neplacený běh, skutečné přílohy a pozastavení na člověku. Pro placené podání potřebuješ souhlas. Schválení neprováděj za uživatele.

Přesměruj klienty MCP na nový profil, ověř list_questions a get_run. Zkontroluj případnou centrálu a přístup k náhledům. Nově je vidět i projektové ID kroku. Nakonec uživateli vypiš změněné soubory, výsledek validace, ID běhu a neověřené kroky.

**Návrat** vyžaduje zastavit novou službu, vrátit projektové soubory před převod a použít původní EXE, původní profil a odpovídající konfiguraci klientů. Před opakováním akcí ověř, co už provedly externí nástroje.
