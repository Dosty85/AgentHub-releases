# Automatizace úkolů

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
