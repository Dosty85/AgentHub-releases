# Projektové linky v2

Projekt verzujte v jeho vlastním Git repozitáři. Jedno výchozí EXE obslouží různé linky bez kompilace. AgentHub načte graf, řídí frontu, kontroluje výstupy a zpřístupňuje historii, přílohy a lidská rozhodnutí. Význam kontrol určuje projekt. Samotný popis v Markdownu nevytvoří spustitelný krok.

## Co patří do projektu

- `.agenthub/workflows/<id>.yaml` určuje kroky, typy, vstupy `needs`, přechody `on`, případné limity a výstupy. Identifikátor `build` nemá ve v2 zvláštní význam.
- `.agenthub/tasks/*.md` obsahuje zadání s hlavičkou `title` a `workflow`. Role agentů, JSON schémata a skripty verzujte společně s linkou.
- Pro výpočet použijte `type: script`. Pro posouzení člověkem použijte `human`. Příklady najdete v [ukázkové lince](../internal/config/starter/workflows/check-document.yaml). Pro první jednoduchý test bez externích nástrojů kromě Pythonu použijte `agenthub init --starter` v prázdném projektu a zkontrolujte vytvořené soubory.
- Volitelné `resource: local-editor` omezuje souběh kroků se stejnou hodnotou napříč projekty jednoho plánovače. Jiná instance AgentHubu tento zámek nesdílí. Výchozí je jedna úloha na checkout. Výjimku pro nezávislé skripty popisuje [souběh linek](automation.md).
- Lokální nastavení, přihlašovací údaje, workspace ID, databázi ani oprávnění nepřenášejte přes Git.

## Rozhraní skriptu

Pro `script: export-model` připravte `.agenthub/scripts/export-model.py` a případně sousední adresář `export-model/` s nejvýše 64 běžnými soubory bez podadresářů. Vynechte odkazy, cache, `main.py` a názvy výstupů. AgentHub započítá názvy i obsah do jednoho SHA-256. Samostatný skript si zachová původní otisk.

AgentHub zapíše ověřený obsah do dočasného pracovního adresáře. Vstupem je JSON na stdin. Přílohy předchozích kroků jsou v `inputs/<step>/<file>`. Na stdout patří jediný JSON dle schématu. Před výsledkem lze posílat na stdout řádky s předponou `AGENTHUB ` podle [ukázky](../internal/config/starter/scripts/check-document.py). Deklarujte nejvýše 32 příloh, celkem do 16 MiB za krok. Uložte je přímo v pracovním adresáři.

Python běží izolovaně od běžného import path. Jde o spuštění pod lokálním účtem s jeho oprávněními. Otisk balíčku nepokrývá externí binárky ani systémové knihovny. Před povolením prověřte i tyto závislosti. Změna obsahu balíčku vyžaduje novou kontrolu, povolení a nové zadání. Změněný balíček brání schválení původního výsledku.
