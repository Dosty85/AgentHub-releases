# Instalace a připojení projektu

Pokud projekt už používá jiné vydání, začni [převodem projektu](upgrade.md). Respektuj instrukce v cílovém checkoutu a zachovej necommitované změny. Verzi ověř příkazem `agenthub version`.

Pro Linux a macOS použij nejprve [unixový postup](unix.md). Následující výběr ZIP platí pro Windows.

1. Z [veřejného vydání](https://github.com/Dosty85/AgentHub-releases/releases) stáhni AgentHub-v0.10.1-alpha-windows-amd64.zip a odpovídající .sha256. Porovnej výstup Get-FileHash s kontrolním součtem. Při neshodě nic nespouštěj. Rozbal do nové zapisovatelné složky. Volitelný install.ps1 vytvoří samostatnou instalaci. Automatické archivy Source code na GitHubu neobsahují spustitelný soubor.
2. Spusť EXE, zvol umístění dat a volný port. Pro portable použij `AgentHub.exe --portable`. Pro CLI dej adresář s tímto EXE do PATH nebo používej absolutní cestu. Ověř `agenthub status`. Podrobnosti jsou v [desktopovém návodu](desktop.md).
3. Z kořene cílového projektu s připravenou .agenthub spusť `agenthub init`. V prázdném projektu lze místo toho použít `agenthub init --starter`. Starter odmítne přepsat existující obsah. Zachovej project.yaml v Gitu. workspace.id a config.local.yaml patří pouze na konkrétní počítač.
4. Spusť `agenthub doctor`, `agenthub workflows` a pro každé zadání `agenthub doctor .agenthub/tasks/<název>.md` a `agenthub validate .agenthub/tasks/<název>.md`. Ověř nástroje požadované konkrétní linkou. Chybějící nepoužívaný klient nebrání skriptové lince.
5. Se starterem lze bez volání modelu provést `agenthub demo .agenthub/tasks/example.md` a odpovědět v `agenthub dashboard --answer`. Pro ověření skutečného skriptu použij [postup kontroly dokumentu](workflow-v2.md). Před podáním placené práce získej souhlas. Výsledky neschvaluj za uživatele.

## Codex a Claude Code

V klientovi zaregistruj projektový MCP server přes stdio. Příkaz je absolutní cesta k EXE, argumenty jsou samostatné řetězce `mcp`, `--project` a absolutní cesta ke kořeni checkoutu. Pracuj se stejnou konfigurací jako běžící služba. Při použití AGENTHUB_HOME a AGENTHUB_PORT je nastav také procesu MCP. Nepředávej obsah local.token do příkazové řádky.

Výchozí přístup je čtecí. `--allow-answer` zpřístupní odpovědi a může obnovit práci. `--allow-submit` dovolí nové úlohy. Zapni pouze požadovaná oprávnění. Připojení ověř přes seznam nástrojů a `list_questions`. Viz [otázky](questions.md) a [rozhraní](dashboard-mcp.md). Nepotřebuješ další plugin.
