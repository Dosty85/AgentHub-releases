# Automatizace úkolů

## Jeden úkol přes více linek od v0.9.0-alpha

Připrav v projektu 2 až 16 zadání. Každé ověř samostatně přes `agenthub validate cesta.md`, zkontroluj skripty a jejich oprávnění. Před placeným během si vyžádej souhlas s celým plánem.

```sh
agenthub chain .agenthub/tasks/build.md export .agenthub/tasks/verify.md verify .agenthub/tasks/docs.md
```

Mezi soubory napiš ID kroku předchozí linky, který vytváří výstup. V příkladu druhá linka přebírá výstup kroku `export` a třetí výstup kroku `verify`. Výstup nesmí být lidské rozhodnutí. Použij jeden checkout, bez simulace, opakování a vlastního `after`. Fronta uloží celý řetězec v jedné transakci. Opakování identického požadavku vrací stejné běhy. Pro novou práci změň zadání.

Časový limit každé linky řetězce běží od prvního převzetí ke zpracování. Zrušení linky zruší i čekající pokračování řetězce.

Další linka čeká na DONE předchozí linky. Její první krok musí být skript nebo skupina paralelních skriptů. Dostane produkt s verdiktem PASS z aktuální revize. Chybějící produkt zastaví předání. Vstupní schéma musí povolit `inputs.handoff`. Příklad pro Python při čtení JSON ze standardního vstupu

```python
import json, sys
product = json.load(sys.stdin)["inputs"]["handoff"]
result = product["value"]
```

Produkt obsahuje i `revision`, `attempt` a případně `files`. Soubory po kontrole otisku najdeš v `inputs/handoff/<Name>`. Zdokumentuj formát výsledku v projektu. Předání platí pro první krok, dál používej běžné `needs`. Paralelismus uvnitř kroku podporuje 2 až 8 nezávislých skriptů. Linky řetězce běží postupně.

V MCP zavolej pro každé zadání `validate_task`. Po souhlasu použij `submit_chain` (vyžaduje `--allow-submit`). Zadej například `{"tasks":[{"task":"build.md","digest":"…"},{"task":"verify.md","digest":"…"}],"outputs":["export"]}` se skutečnými cestami a otisky. Při změně vstupů obnov validaci i souhlas.

Dashboard seskupuje jen explicitní řetězce. Stejný název ani samotná závislost `after` nespojí samostatná zadání.

## Závislosti a plánování

Volitelná pole v YAML hlavičce Markdown úkolu

    after: ["db8f2632-ae09-4412-b9d0-173adfb9f631"]
    notBefore: 2027-01-15T08:00:00+01:00
    every: 1h
    count: 3

Nahraď UUID existujícím během stejného projektu a workspace. Všech nejvýše 64 předchůdců musí skončit DONE. Simulace nesplní podmínku skutečného běhu. Neúspěšný předchůdce blokuje spuštění. Pro jednorázový odklad stačí notBefore. Plánovaná linka začíná vykonatelným krokem. Opakování vytvoří při zadání 2 až 32 běhů předem s intervalem 1m až 720h. Je povoleno jen bez modelových kroků. Po výpadku mohou být splatné i starší běhy.

## Paralelní kontrola

Příklad položky steps ve workflow

    - id: checks
      name: Checks
      type: parallel
      parallel: [left, right]
      output: schemas/out.json
      on: {PASS: done, FAIL: cancelled}

Registruj a povol 2 až 8 skriptů jako u běžného kroku. Sdílejí vstupy a časový limit kroku, každý má oddělený pracovní adresář. Nezapisuj do společných cest. Výstupní schéma musí přijmout objekt s verdict a branches, kde klíči jsou identifikátory skriptů. Průběh ukazuje dokončené větve. Při opravách počítej s opakováním celého kroku.

## Předání mezi PC

Použij pouze pro samostatnou dosud nezahájenou práci. Zastav oba agenty, ověř veřejné klíče z agenthub sync keygen nezávislým kanálem a zjisti cílovou hodnotu .agenthub/workspace.id. Připrav stejný projekt a zadání v cíli.

    agenthub transfer out RUN DESTINATION_PUB DESTINATION_WORKSPACE ticket.json
    agenthub transfer in ticket.json PINNED_SENDER_PUB TASK --confirm

První příkaz na zdroji zruší původní běh s vazbou na cíl. Podepsaný soubor přenes soukromým kanálem. Druhý příkaz spusť v cílovém projektu s cestou k místnímu zadání. Zkontroluj místní skripty a oprávnění. Opakovaný import stejného předání nesmí vytvořit další běh. Při obnově staré databáze ověř, že nepoběží současně původní i předaná práce.

Vzdálené odpovědi a oprávnění popisuje [návod k centrále](central.md).


## Souběh linek ve stejném checkoutu

Od 0.10 může krok typu script nebo parallel nastavit `concurrent: true`. Současně poběží pouze kroky, které to povolují všechny a nezávisí na sobě. Nastavení se hodí pro nezávislé čtení a kontroly. Skripty smějí zapisovat jen do svých oddělených pracovních adresářů. Jde o příslib autora, systém zápis do projektu technicky nezakazuje. Ponech výchozí výlučný režim pro práci měnící checkout. Pro sdílený nástroj uveď shodné `resource` napříč projekty. Závislosti after a předání výstupu v chain mají přednost. Celkový souběh omezuje počet workerů.

Souběh povol v lokálním config.yaml nastavením `runner.max_parallel_jobs` na 2 až 4 (výchozí 1).

## Ukončení práce

V detailu aktuálního kroku lze zrušit čekající úkol včetně otevřené otázky nebo úkol ve frontě. CLI používá `agenthub human ID STEP REVISION ATTEMPT CANCEL`. Zrušení uzavře i navazující linky řetězce a uchová historii. Běžící externí operaci tím nelze přerušit. Vzdálené zrušení vyžaduje Decisions a explicitní CANCEL v seznamu práv při párování prohlížeče. Při novém párování uveď i všechna původní požadovaná oprávnění.
