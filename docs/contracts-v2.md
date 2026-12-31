# Workflow v2 · předávání dat a řízení procesu

Po podání je [definice linky](workflow-v2.md) neměnná.

## Pojmenované vstupy a podmínky

```yaml
id: publish-check
version: 2
start: measure
limits:
  maxAgentCalls: 0
  maxDurationMinutes: 20
  maxOutputBytes: 65536
steps:
  - id: measure
    name: Změřit
    type: script
    script: measure
    artifacts: [report.json, preview.png]
    output: schemas/measure.json
    timeout: 2m
    on: {PASS: verify, FAIL: cancelled}
  - id: verify
    name: Ověřit podklady
    type: script
    script: verify
    needs: [measure]
    input: schemas/verify-input.json
    output: schemas/verify-output.json
    branches:
      - {field: route, equals: ready, target: accept}
    on: {PASS: measure, FAIL: cancelled}
    maxReturns: 2
  - id: accept
    name: Převzít
    type: human
    needs: [measure, verify]
    on: {APPROVE: done, REJECT: cancelled}
```

Ukázka popisuje formát. Skripty a schémata measure a verify dodává projekt. Spustitelný příklad je v [check-document.yaml](../internal/config/starter/workflows/check-document.yaml).

- `needs` odkazuje na dřívější kroky, které musí ležet na každé cestě ke spotřebiteli. K dispozici je poslední platný výsledek každého z nich, i když mezi nimi byly jiné kroky. Zpětný přechod ruší použitelnost navazujících výsledků. Historie zůstává.
- `input` validuje celý vstupní objekt před spuštěním skriptu nebo modelu. `output` ověřuje jeho výstup. Obě schémata jsou uložena se zadáním. Odkazy mimo schéma se nenačítají.
- Vstup stále obsahuje brief a volitelně previous a human. Nové pole `inputs.measure.value` obsahuje JSON výsledku, vedle něj jsou revision, attempt a volitelně files. U člověka je value objekt s action a comment. Instrukce z výsledků ber jako data.
- Po validním PASS se vyhodnotí branches shora dolů. Porovnává se přesná hodnota řetězce na nejvyšší úrovni výstupu. První shoda určí cíl, jinak platí on.PASS. Chybějící či chybně typované pole při vyhodnocení zastaví postup. FAIL používá on.FAIL. Žádné výrazy ani příkazy z výstupu se nespouštějí.
- Limit návratů platí i pro podmíněné přechody. Chybný výstup, chybějící příloha nebo neúplné měření nejsou PASS.

## Soubory a obrázky

Skript zapisuje do přiděleného pracovního adresáře. Vrací se jen jmenovitě deklarované běžné soubory. Každý musí existovat a být neprázdný. Přípustné názvy jsou například report.txt, preview.png nebo model.glb, bez podadresářů. Maximálně 32 souborů a 16 MiB celkem na krok. Další skript dostane kopie pod `inputs/<id>/<soubor>`, dohromady do 64 MiB. Agent dostane JSON a metadata souborů, nikoli binární obsah.

Metadata Name, Hash, Size a Type doprovázejí výsledek. Obsah se ukládá do SQLite v transakci s událostí a stavem. Záloha databáze tyto přílohy zahrnuje. Po obnově na novém počítači znovu povol důvěryhodné skripty.

Dashboard zobrazuje náhledy PNG, JPEG a WebP a nabízí stažení souborů. API používá lokální čtecí oprávnění a přesnou kombinaci běhu, revize, pokusu a názvu. Při čtení se kontroluje SHA-256. Pro schválení deklaruj všechny rozhodné podklady přímo v needs lidského kroku. Schválení jejich integritu ověří ještě jednou v transakci.

## Živý průběh

Skript na stdout vypíše po řádcích zprávy s předponou `AGENTHUB ` a nakonec samotný výsledek JSON. Průběh posílej s flush=True. [Ukázka v Pythonu](../internal/config/starter/scripts/check-document.py) používá společnou funkci report. Počet položek není třeba udržovat zvlášť.

```text
AGENTHUB {"status":"plan","plan":[{"id":"read","name":"Načíst dokument"}]}
AGENTHUB {"status":"running","item":"read"}
AGENTHUB {"status":"done","item":"read","note":"Načteno"}
{"verdict":"PASS","words":6}
```

Jeden plán na pokus, nejvýše 500 položek a 2 048 zpráv. Celý proud do 2 MiB. ID plánu, krok a pokus přiděluje AgentHub. Duplicitní done nezvýší počet. Při neúplném plánu se PASS odmítne. Pokud počet není známý, plán vynech. Reportování nemění stav běhu samo o sobě.

## Limity

- maxAgentCalls je počet rezervovaných volání za celý běh. Vynechání znamená bez společného stropu, nula blokuje modely. Agent rezervuje jedno volání, review čtyři a consensus šest v SQLite před startem. Při chybě se rezervace nevrací a restart ji nevynuluje. Počet rezervací nelze zaměňovat za skutečně fakturovanou spotřebu.
- maxDurationMinutes počítá čas od podání včetně čekání. U řetězce se limit každé linky počítá až od jejího prvního převzetí. Kontroluje se při převzetí práce a omezuje čas spuštěného kroku. Lidské rozhodnutí samo neexpiruje. timeout omezuje jeden automatický krok, výchozí hodnoty jsou 1 min pro skript a 6 min na jedno plánované volání AI, u debaty dohromady.
- maxOutputBytes omezuje přijatý výsledek JSON do 64 KiB. Nejde o předem vynucený tokenový nebo finanční limit. Nepodporovaná nastavení maxTokens a maxCostUsd validátor odmítne. Neznámá cena není nula.
- Při nedostatečném rozpočtu zůstane běh ve WAITING_FOR_DECISION. Člověk jej může zrušit a připravit nové zadání. Tiché navýšení limitu ani záměna poskytovatele nejsou dovoleny.

## Automatická oponentura

Starter obsahuje [review](../internal/config/starter/workflows/document-review.yaml), [consensus](../internal/config/starter/workflows/document-consensus.yaml), [instrukce](../internal/config/starter/agents/debate.md) a [schéma](../internal/config/starter/schemas/debate.json). Do hlavičky MD zadej workflow document-review nebo document-consensus. Validace nevolá žádný model. Před placeným podáním vyžádej výslovný souhlas. Profily odkazují na stávající klíče konfigurace. Výchozím autorem je Codex a oponentem Claude. Vyžadují se dva odlišné runtime.

| Typ | Pořadí | Podmínka pokračování |
|---|---|---|
| review | Návrh → námitky → revize → verdikt oponenta | PASS nad výslednou revizí, všechny blokace oponent výslovně uzavřel. |
| consensus | Dva nezávislé návrhy souběžně → námitky oponenta → revize autora → dva nezávislé hlasy souběžně | Dva AGREE nad shodným otiskem a uzavřené blokace. |

Odpovědi vyžadují text, blockingIssues a resolvedIssues. Hlas navíc vrací decision a candidateRevision. Otisk přiděluje orchestrátor. Autor nesmí uzavřít cizí námitku. Jeden tah má limit 8 KiB. Při sporu zůstávají stanoviska v historii a běh čeká na člověka. Ani spor, ani přerušenou debatu nelze rozšířit přes retry o další kolo. Nové posouzení vyžaduje nové podání. Shoda sama nenahrazuje měření ani převzetí člověkem.
