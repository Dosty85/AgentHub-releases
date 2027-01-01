# Záloha a obnova

`agenthub backup <nový-adresář>` vytvoří konzistentní SQLite snapshot včetně příloh a manifest s kontrolním součtem. Funguje i nad běžící službou. Záloha může obsahovat důvěrná zadání a výsledky. Uchovávej ji v soukromí.

`agenthub restore <záloha> <nová-datová-složka>` ověří formát, otisk a integritu. Rozpracované položky fronty pozastaví k prověření. Před spuštěním ověř stav externích operací a zabraň duplicitní práci. Nastav data_dir na obnovenou složku při vypnuté službě.

Zálohuj samostatně konfiguraci, projekt a jeho pracovní soubory. Přístupy, místní autorizace skriptů a instalace nástrojů se s databází nepřenášejí. Po přesunu checkoutu se shodným ID projektu a workspace použij při zastavené službě `agenthub rebind` v kořeni projektu. Zkontroluj skripty před novým povolením.

Obnova je určena pro stejný formát. Mezi nekompatibilními verzemi postupuj podle [převodu projektu](upgrade.md).


## Obnova po přerušení

Po třech neúspěšných zápisech výsledku služba uloží do recovery soubor s výsledkem a přílohami. Při dalším startu před výměnou místního tokenu ověří jeho HMAC, ID běhu, stav RUNNING, revizi i pokus. Platný výsledek zapíše bez dalšího volání a soubor označí .imported. Poškozený, nepodepsaný nebo zastaralý soubor se neimportuje. Nedokončený běh bez ověřitelného výsledku vyžaduje kontrolu externích operací před opakováním. Chraň celou složku recovery stejně jako databázi. HMAC nechrání proti procesu se stejnými právy ke čtení tokenu.
