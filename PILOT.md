# AgentHub v0.21.0-alpha

Společný přehled úkolů, filtr organizací, priority chyb a čekajících úkolů, detail všech linek a nastavení připojení. Při výpadku zdroje zůstává připomínka v otevřeném formuláři. Po návratu ji odešli ručně.

Pouze pro samostatný pilot 0.20. Nejprve aktualizuj přijímač, pak zdroje. Ověř SHA-256 archivu proti publikovanému součtu, rozbal bokem a ověř příkazem version. Zastav jen pilot, zálohuj jeho binárku, konfiguraci a data. Vyměň binárku a spusť stejným příkazem se stejným profilem. Neměň registrace ani oprávnění. Zkontroluj spojení, projekty, historii a náhledy. Pro návrat zastav pilot a obnov zálohu odpovídající verze.

Volitelná položka kroku `instruction` má jeden řádek do 100 znaků. Přenos pokynu vyžaduje Results. Live dashboard na /board je pouze pro čtení. Podepsané odpovědi vyžadují párovaný režim. Distribuce pilotu je ruční kvůli nekompatibilním starším profilům.
