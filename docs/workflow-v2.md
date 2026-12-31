# Workflow v2 · etapy 5.1 a 5.2

[Navazující etapy 5.3 a 5.4 · předávání výsledků, souborů, průběh, limity, větvení a oponentura](contracts-v2.md)

Podporován je pouze explicitní graf verze 2.

## Vyzkoušení bez placeného modelu

Z prázdného projektu s vývojovým EXE v PATH spusť v PowerShellu následující příkazy. Ve stejném profilu musí běžet vývojový AgentHub. Příkaz init --starter je pro nový projekt, u existujícího použij init a přenes pouze potřebné soubory vzoru.

```powershell
agenthub init --starter
agenthub validate .agenthub/tasks/document.md
Get-Content .agenthub/scripts/check-document.py
Get-FileHash .agenthub/scripts/check-document.py -Algorithm SHA256
```

Po kontrole skriptu porovnej digest s výpisem validate. Povolení platí pro konkrétní lokální profil, cestu checkoutu, workspace, jméno a bajty skriptu. Do příkazu patří 64 malých hexadecimálních znaků. Samotné validate nespouští skripty ani modely.

```powershell
agenthub allow-script check-document <zkontrolovaný-sha256>
agenthub submit .agenthub/tasks/document.md
agenthub dashboard --decide
```

Ve [vzorové lince](../internal/config/starter/workflows/check-document.yaml) změří [skript](../internal/config/starter/scripts/check-document.py) šest slov a výsledek zkontroluje [schéma](../internal/config/starter/schemas/report.schema.json). V detailu kroku Převzít report lze rozhodnout nad konkrétní revizí a pokusem. Při chybějícím povolení lze po kontrole a autorizaci jednou použít `agenthub retry ID`. Při změně skriptu je nutné nové zadání. Změnu ukončení řádků bere SHA-256 také jako změnu.

Pro CLI použij `agenthub human ID` pro výpis běhu včetně Actions, LastOutput, Step, Revision a Attempt. Rozhodnutí lze zadat přes `agenthub human ID STEP REVISION ATTEMPT ACTION`. Oprávnění pro čtení ani pro běžné odpovědi nestačí. MCP get_run vrací last_output a human_actions pro informaci. Stejný účet OS není izolace identity.

## Jak přidat linku

1. Přidej `.agenthub/workflows/<id>.yaml` s version 2 a start. ID v souboru, názvu a YAML hlavičce zadání musí souhlasit. Viz [vzor zadání](../internal/config/starter/tasks/document.md).
2. Uveď 1 až 64 kroků v pořadí pro dashboard. Každý potřebuje id, name, type a on. Identifikátory začínají malým písmenem, dále mohou obsahovat malá písmena, číslice, pomlčku nebo podtržítko. done a cancelled jsou koncové stavy. Každý přechod na stejnou či dřívější pozici vyžaduje na zdroji maxReturns 1 až 10. Čítač je společný pro návraty z tohoto kroku. Po vyčerpání nastane RETURN_LIMIT, člověk může běh ukončit přes CANCEL.
3. Pro script uveď script jako ID souboru v scripts bez přípony .py. Pro agent uveď cestu role pod agents a klíč profile z konfigurace. Oba potřebují output pod schemas. Pro oba je povinné mapování PASS, doporučené je i FAIL. Nedefinovaný výsledek nemůže automaticky postoupit.
4. Human nabízí jen deklarované akce APPROVE, REJECT, RESUBMIT nebo CANCEL. Pouze PASS a APPROVE mohou vést do done. CANCEL musí vést do cancelled. Opakování vrací stejný zmrazený vstup a volitelný komentář člověka. Změna původního zadání vyžaduje nový běh.
5. Validuj a spusť. Dashboard načítá i prázdné linky registrovaného projektu.

### Příklad kroku agent

```yaml
- id: evaluate
  type: agent
  name: Posoudit dokument
  profile: evaluator
  role: agents/evaluator.md
  output: schemas/report.schema.json
  on: {PASS: accept, FAIL: repair}
```

V config.yaml nebo config.local.yaml definuj profil s runtime codex nebo claude, model a effort. Povol odpovídajícího poskytovatele openai nebo anthropic v providers. Vedle globálního nastavení lze použít workflows.<id>.profiles a workflows.<id>.providers. Změněný nebo zakázaný profil se za běhu nepoužije. Agent umí ASK přes trvalé otázky. Před placeným podáním vyžádej výslovný souhlas. Příkaz demo je vyhrazen pro v1.

### Kontrakt a provozní meze

Vstup je JSON s brief (celé MD), volitelným previous (poslední strojový výsledek) a human (poslední akce a komentář). Python jej čte ze stdin a zapisuje na stdout jediný JSON objekt s verdict PASS nebo FAIL. Agent dostane stejná data v promptu. Každý výsledek musí vyhovět uloženému objektovému JSON Schema. Vnější odkazy se nenačítají. Instrukce, schéma a definice se při zadání uloží, skript se kontroluje proti otisku před spuštěním.

První verze podporuje samostatné soubory Pythonu dostupného jako python. Spouští kopii v dočasné složce s -I -S, vybranými proměnnými prostředí, timeoutem 60 s a limitem 64 KiB na každý výstup. Agent má 6 minut. Nejde o OS sandbox. Skript má práva účtu uživatele. Nepovoluj neprověřený kód. Povolení leží v datovém profilu v script-grants, ne v Gitu.

### Testování

`go test ./...` zahrnuje reálný lokální Python a simulovaný adaptér AI. Pro průchod přes skutečné HTTP a Chrome spusť `node tests/ui/workflow.mjs C:\cesta\agenthub.exe` s vestavěným aktuálním dashboardem a závislostmi podle [UI testů](../tests/ui/README.md). Test používá dočasnou databázi, vlastní port, dvě různé linky a zamítnutí testovacího reportu.
