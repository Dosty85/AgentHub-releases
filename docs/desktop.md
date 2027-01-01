# AgentHub Desktop pro Windows x64

## První spuštění

Z [veřejného vydání](https://github.com/Dosty85/AgentHub-releases/releases) stáhni AgentHub.exe do vlastní zapisovatelné složky. Pro běh dashboardu stačí tento soubor. Příklady a dokumentace jsou v ZIPu. Zdrojové kódy, přihlašovací údaje k poskytovatelům a instalace externích nástrojů zůstávají mimo aplikaci.

Dvojklik otevře místní průvodce na náhodném loopback portu s jednorázovou adresou platnou 15 minut. Nabídne portable (výchozí `./data`), uživatelský profil (`%APPDATA%/AgentHub/0.7/data`) a vlastní cestu. Zvol port, spuštění po přihlášení, aktualizace a otevření dashboardu. Druhý dvojklik otevře dashboard stejného běžícího profilu.

Při změně formátu použij [postup pro nový profil](upgrade.md). Průvodce umožňuje přesun dat mezi profily stejné verze.

## Ovládání

Levý klik otevře dashboard s možností párovat prohlížeče. Práva k rozhodování nad úkoly zůstávají oddělená. Nová žádost se zobrazí nahoře. Přes Zobrazit žádost přejdi k detailu a žádost zamítni nebo porovnej kód a vyber práva. Pravý klik nabídne otázky s právem odpovědět, projekty, pozastavení nových úloh, restart, konfiguraci, data, logy, přihlášení, aktualizace a ukončení. Ikona H může být mezi skrytými ikonami Windows. Oranžová označuje čekání, červená chybu, modrá práci, fialová čekající aktualizaci. Pro schválení nadále používej výslovné `dashboard --decide`.

```powershell
.\AgentHub.exe --portable
.\AgentHub.exe --portable D:\MojeData
.\AgentHub.exe --setup
.\AgentHub.exe --config D:\Hub\config.yaml
.\AgentHub.exe --no-update
.\AgentHub.exe update
.\AgentHub.exe version
```

Příklady jsou samostatné alternativy. Portable vynechá průvodce. Při existující konfiguraci se režim nepřepíše, pro změnu nastavení zastav aplikaci a použij --setup. --no-browser potlačí otevření prohlížeče, URL průvodce se vypíše na stderr. Příkaz update je pro zastavený desktop, za běhu použij menu. Příkaz start spouští konzolový server bez desktopových funkcí. CLI bez konfigurace používá %APPDATA%/AgentHub/0.7/data. AGENTHUB_HOME používá oddělený serverový režim bez průvodce.

## Konfigurace a přesun

config.yaml se čte vedle EXE, při nezapisovatelném umístění průvodce nabídne konfiguraci v %APPDATA%/AgentHub/0.7/desktop. Relativní data_dir se počítá od souboru konfigurace. Projektové .agenthub/config.local.yaml je oddělené. Po úpravě konfigurace desktop restartuj. Při přesunu ukonči službu a přesuň celou složku data včetně případných SQLite WAL souborů. Změň data_dir, například na E:/AgentHubData. Pokud chybí agenthub.db, existující profil odmítne start. Při přesunu celého portable adresáře zkontroluj absolutní cesty MCP a automatického spuštění. Pracovní kopie projektů zůstávají na původních cestách, při změně použij [rebind](backup.md).

- server.port má výchozí hodnotu 8740. preview.port je 8741, preview.workspace prázdné vypíná náhled. Obě rozhraní jsou lokální.
- desktop.tray, desktop.start_with_system a desktop.open_dashboard_on_start řídí ikonu, přihlášení a automatické otevření. Přihlášení používá hodnotu AgentHub v HKCU Software/Microsoft/Windows/CurrentVersion/Run.
- runner.max_parallel_jobs povoluje 1 až 4. notifications.enabled zapíná upozornění na otázky.
- backup.enabled, backup.interval (24h) a backup.retention_days (14) řídí denní zálohy databáze do backups. Ruční a předaktualizační zálohy mají oddělené názvy.

## Aktualizace

updates.enabled a updates.check_on_start jsou výchozí zapnuté. updates.check_interval je 24h. updates.channel podporuje alpha, beta, stable a manual. První dva zahrnují stabilnější vydání. Aktualizátor čte veřejný repozitář Dosty85/AgentHub-releases bez Git přihlášení. Desktop od 0.7.2 a 0.8.1 přijímá podepsané aktualizace i mezi řadami 0.x. Na 1.0 přejdi ručně. Při nedostupnosti GitHubu pokračuje provoz, podrobnosti jsou v logs/agenthub.log a ruční kontrole.

Klient ověří Ed25519 podpis nad platformou, verzí a SHA-256 EXE. Jde o podpis pro aktualizátor, nikoliv certifikát Windows Authenticode. První instalaci stáhni z důvěryhodného vydání. Nové úlohy počkají ve frontě, rozpracované doběhnou. Dočasná kopie programu v updates provede snapshot, výměnu, zkoušku startu a při selhání obnoví EXE i databázi. Historie je v dashboardu a updates/history.log. Při výpadku napájení či zamčeném souboru zkontroluj adresář updates a zálohu previous-* před ruční obnovou. Aktuální MCP klienty po změně verze restartuj, aby používali nové nástroje.
