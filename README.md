# AgentHub · [v0.21.0-alpha · pilot](https://github.com/Dosty85/AgentHub-releases/releases/tag/v0.21.0-alpha)

[Windows x64](https://github.com/Dosty85/AgentHub-releases/releases/download/v0.21.0-alpha/AgentHub-v0.21.0-alpha-windows-amd64.zip) · [Přechod z pilotu 0.20](PILOT.md)

**Pozor** – pilot vyžaduje samostatný profil. Z verze 0.11 nepřecházej na místě. Níže je dokumentace starší řady.

# AgentHub · v0.11.2-alpha

Lokální služba pro řízení projektových workflow. Jedna instalace obslouží několik checkoutů. Graf, skripty, instrukce agentů a schémata patří do repozitáře konkrétního projektu. AgentHub řídí frontu, kontroluje přechody, ukládá výsledky do SQLite a poskytuje dashboard, CLI a MCP.

[Stáhnout pro Windows x64](https://github.com/Dosty85/AgentHub-releases/releases/download/v0.11.2-alpha/AgentHub-v0.11.2-alpha-windows-amd64.zip). [Veřejná vydání](https://github.com/Dosty85/AgentHub-releases/releases) · [Automatizace](docs/automation.md)

[Linux a macOS · instalace CLI a omezení](docs/unix.md)


## Aktualizace pro Claude a Codex

Při pokynu „aktualizuj AgentHub“ najdi aktivní profil, přečti [postup aktualizace](docs/upgrade.md), stáhni výše uvedený ZIP a ověř jeho SHA256 proti souboru se stejným názvem a příponou .sha256 v témže vydání. Zachovej data a původní porty. Není potřeba klonovat tento repozitář do projektu. Rozšíření exportu výsledků a vzdálené rozhodování jsou volitelné podle [návodu k centrále](docs/central.md).

## Začni zde

- **Nový projekt nebo nový počítač** — postupuj podle [instalace a integrace](docs/SETUP.md).
- **Existující integrace** — nejdřív přečti [jednorázový postup přechodu pro AI](docs/upgrade.md). Při aktualizaci z 0.7.x zachovej profil i workflow.
- **Vlastní linka** — prostuduj [workflow v2](docs/workflow-v2.md), [balíčky skriptů](docs/universal.md) a [datové kontrakty](docs/contracts-v2.md). Kompletní [starter](internal/config/starter) obsahuje kontrolu dokumentu, oponenturu, konsenzus a ukázkový agentní krok.

Před 1.0 negarantujeme kompatibilitu mezi verzemi. Změny formátu řešíme převodem projektových souborů podle dokumentace. Služba přijímá pouze explicitní workflow verze 2.

## Provoz

[Desktop a aktualizace](docs/desktop.md) · [Otázky](docs/questions.md) · [Dashboard a MCP](docs/dashboard-mcp.md) · [Záloha](docs/backup.md) · [Vzdálený náhled](docs/remote-preview.md) · [Centrála](docs/central.md)
