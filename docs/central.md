# Centrální dashboard v0.11.2-alpha

Přehled Úkoly seskupuje běhy podle pracovního prostoru a ID řetězce. Pro plný detail zapni Details a zkontroluj povolené kategorie dat. Nový pohled respektuje omezení exportu. Přenos dál používá číslované snímky přes HTTP(S).

Nejprve aktualizuj centrálu, pak klienty. Pro oba programy sestav frontend a použij Go build tag embedui. Profil 0.7 zůstává stejný. Starší klient nebo export bez Details poskytuje omezený přehled.

> Od v0.11.2 může operátor párovat přes Access. Zkontroluj dříve přidělená práva. Prohlížeči přiděluj práva jen tehdy, když důvěřuješ serveru dodávajícímu web. U zprávy bez potvrzení zkontroluj historii na zdroji, než akci zopakuješ.

## Co se sdílí

- Details zahrnuje i katalog linek bez běhů, názvy kroků, modely, pokusy, čas, rozpočet, historii, otevřené otázky a plán činností.
- Results s --results vyžaduje Details. Přidává zadání, pravidla kroků, diagnostiku, oponentury, uzavřené otázky, poznámky a výsledky včetně komentářů. Text zadání a jednotlivé výsledky mají limit 64 KiB. Při překročení 512 KiB na detail běhu mohou chybět analýzy, otázky nebo nejstarší události. Zkontroluj citlivost podkladů, výstupů, cest i příloh před zapnutím. Sdílené texty mohou obsahovat neveřejné údaje.
- Images přidává obrázky a Artifacts ostatní povolené soubory. Přenos neobsahuje celou databázi ani konfiguraci přístupových údajů.

## Schvalování z počítače a telefonu

1. V central.key přidej do Access vedle Users volitelnou mapu Operators ve stejném formátu. Každý účet může mít jen podmnožinu vlastních zdrojů z Users. Restartuj centrálu. Při ručním přihlášení je třeba Reader s Operator=true. Cloudflare Service Token stroje nezakládá oprávnění uživatele.
2. Ve stejném lokálním profilu a checkoutu spusť agenthub sync keygen. Zachovej existující klíč. V exports.local.json povol Details a Decisions a přidej --details --decisions do link nebo expand. Zkontroluj ostatní oprávnění. Bez lokálního párování se žádný podpis nového zařízení nepřijme.
3. Stav „Centrála · Připojeno“ potvrzuje přenos dat. Oprávnění pro schvalování se kontrolují zvlášť. Po aktualizaci otevři dashboard z aplikace nebo příkazem `agenthub dashboard`. Nahoře se při nové žádosti objeví upozornění pro všechny projekty. Zvol „Zobrazit žádost“. Zkontroluj počítač, projekt, adresu centrály a čas platnosti. Neznámou žádost můžeš přímo zamítnout. Z nabídky u hodin otevřeš stránku „Párování a schvalování“ i bez příchozí žádosti. Párování má vlastní oprávnění pro danou kartu. Samostatná karta otevřená jen zadáním URL s uloženým čtecím přístupem může upozornění zobrazit, ale nemůže přidělit práva. Ve v0.11.0-alpha běžná karta příchozí žádosti vůbec nezobrazuje.

   Na počítači otevři z nabídky AgentHubu „Párování a schvalování“ nebo použij `agenthub dashboard --decide`. V cílovém prohlížeči se přihlas k centrále jako operátor. Začni buď lokálně tlačítkem „Požádat centrálu o párování“, nebo na centrále u projektu tlačítkem „Spárovat tento prohlížeč“. Druhý dashboard zobrazí žádost. Pokud je lokální dashboard zavřený, běžící Windows klient s ikonou v oznamovací oblasti upozorní na novou žádost při synchronizaci. Centrála vyžaduje otevřenou přihlášenou stránku. Při více přihlášených operátorech reaguj jen v zamýšleném prohlížeči.

   Na druhé straně zvol „Zobrazit ověřovací kód“. Porovnej všechny tři skupiny znaků na obou zařízeních. Pokud žádost nepoznáváš nebo se kódy liší, zamítni ji. Při shodě potvrď nejprve v prohlížeči, pak lokálně vyber práva a potvrď. Nový výběr nahradí práva tohoto klíče. Žádost platí pět minut a zaniká restartem centrály. Zavření dialogu není souhlas. Když po místním potvrzení nedorazí potvrzení prohlížeči, práva už mohou být zapsaná. Zopakuj párování nebo je odeber podle bodu 5.

   Ruční alternativa. Na HTTPS dashboardu vyber projekt a rozbal Ruční párování přes příkazovou řádku. Vytvoř klíč. Ověř původ a veřejný klíč. V checkoutu spusť zobrazený příkaz agenthub sync pair UUID VEŘEJNÝ_KLÍČ APPROVE REJECT ANSWER. Omez akce dle potřeby. RESUBMIT lze povolit výslovně. Příkaz nahrazuje práva jen daného klíče. Výstupem je veřejný klíč stroje. Ověř jej nezávislou cestou a vlož do formuláře prohlížeče. Soukromé klíče nikam nepřenášej. Každý profil prohlížeče nebo telefon spáruj zvlášť. Vyžaduje WebCrypto Ed25519 a IndexedDB.
4. Přezkoumej aktuální revizi, podklady a zvolenou akci. Zamítnutí vyžaduje komentář. Další krok určuje projekt. Odpověď může obnovit běh včetně volání modelů. Po druhém potvrzení čeká podpis ve frontě až pět minut platnosti. Provedení potvrzuje až stejný identifikátor ve zdrojové historii. Při chybě nebo vypršení ověř stav na zdroji. Neopakuj odeslání naslepo.
5. Pro odvolání spusť agenthub sync unpair UUID VEŘEJNÝ_KLÍČ. Odeber oprávnění i v Operators, pokud už uživatel nemá rozhodovat. Odhlášení z Google nemaže klíče v prohlížeči. Na sdíleném zařízení nepáruj trvalý profil.

Zdroj ověřuje podpis, lokální povolení, konkrétní běh, revizi, krok, pokus a otisk podkladů. V historii je otisk podpisového klíče, centrála audituje identitu podávajícího. Prohlížeč musí důvěřovat JavaScriptu z centrály. Kompromitovaný web může při otevření zneužít i neexportovatelný klíč. Pro citlivá schválení používej nezávislý CLI postup nebo místní kontrolu. Server nemůže zadat příkaz operačního systému.

Existující registraci lze rozšířit bez nového klíče. Zastav synchronizaci, zálohuj adresář publish/<stream> a exports.local.json, přidej požadovaná oprávnění do lokálního JSON a použij sync expand se stejnými argumenty jako sync link včetně všech dosavadních oprávnění, bez stdin. Cíl, generaci ani identitu nelze změnit. Po přerušení zápisu před opětovným spuštěním obnov oba soubory grant.json a cursor.json ze stejné zálohy. Spusť službu a ověř sync status.

# Centrála 0.7 · provozní návod

Jeden lokální profil obsluhuje více projektů. Každý pracovní adresář má vlastní oprávnění k odesílání. Centrála drží v jedné SQLite poslední přijaté přehledy a přílohy všech povolených zdrojů. Při výpadku zůstane místní práce funkční. Po obnovení spojení klient odešle aktuální stav. Přenos používá odchozí HTTP(S) s periodickou kontrolou, bez otevřeného portu u pracovníka. Centrála nemá přístup do jeho souborového systému.

## Spuštění

Windows v samostatné soukromé složce mimo Git

    agenthub-central init --dir state
    agenthub-central start --dir state --port 8742

Linux amd64 s Docker Compose v soukromém adresáři. Ověř SHA256 balíku, rozbal archiv centrály a v jeho adresáři spusť jako správce následující příkazy. Při sestavení ze zdrojů nejdřív vytvoř v kořeni repozitáře binárku pomocí `CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -o deploy/central-linux ./cmd/agenthub-central` a přejdi do deploy.

    install -d -o 10001 -g 10001 -m 700 state
    docker compose build
    docker compose run --rm central init --dir /state
    docker compose up -d
    docker compose exec -T central /central health

Init se provede jen jednou. Hostitel zpřístupňuje službu na http://127.0.0.1:8742. Pro vzdálený provoz použij vlastní HTTPS doménu a reverzní proxy nebo Cloudflare Tunnel na tomto hostiteli s cílem na uvedeném loopbacku. Zakázat cache pro celou doménu, nepřepisovat Authorization, nelogovat tokeny, omezit provoz na proxy. Nezveřejňuj port 8742. U další centrály změň hostitelský port, použij jinou složku a jiné COMPOSE_PROJECT_NAME.

Volitelně před Tunnel nastav Cloudflare Access s pravidlem pro uživatele a Service Auth pro stroje. Příkaz `agenthub sync access-path https://hub.example.org` určí lokální soubor. Do něj ulož JSON s poli Origin (přesná HTTPS adresa bez koncového lomítka), ClientID a ClientSecret. Přístup omez na účet pracovníka. Token Access je další vrstva, stále potřebuješ klíče centrály. Viz [Service tokens](https://developers.cloudflare.com/cloudflare-one/access-controls/service-credentials/service-tokens/).

## Přístup a připojení

V soukromém state/central.key je JSON. Streams obsahuje pro každý pár PC a projektu unikátní Stream (UUID), Generation (začíná 1), Computer a Project pro zobrazení a samostatný Secret. Readers obsahuje Name, vlastní Secret a Streams jako seznam povolených UUID. Pro každého čtenáře vytvoř vlastní záznam. Operator nastav true jen pro předávání podepsaných zpráv. Nové UUID generuj pomocí uuidgen, každé tajemství zvlášť pomocí openssl rand -hex 32. Po úpravě restartuj centrálu. Do webu vlož jen Secret čtenáře. Celý central.key na pracovní stanice nekopíruj.

V kořeni inicializovaného projektu přidej .agenthub/exports.local.json do .gitignore. Do tohoto souboru zapiš pole podle vzoru a nahraď adresu i UUID.

    [{"Origin":"https://hub.example.org","Stream":"67e09fe3-7791-4194-96fb-6dd609211e4c","Generation":1,"Details":true,"Images":true}]

    agenthub sync identity
    agenthub sync link 67e09fe3-7791-4194-96fb-6dd609211e4c 1 https://hub.example.org --details --images
    agenthub sync status

Příkazu link předej Secret zdroje na standardní vstup a ukonči vstup. Nepiš jej do argumentů ani historie. Po spuštění agenta ověř první synchronizaci v dashboardu. Bez přepínačů se sdílí metadata. Ke každému true musí odpovídat přepínač. Details sdílí i texty, Images obrázky, Artifacts ostatní přílohy, Decisions umožní podepsané odpovědi. Předem zkontroluj citlivá data. Pro další projekt opakuj postup v jeho adresáři. Bez lokálního povolení se projekt automaticky neodesílá.

Limit snímku je 8 MiB a 1 000 běhů. Přednost mají čekající a aktivní běhy. Starší položky mohou z přehledu vypadnout. Na běh připadá nejvýše 128 příloh, na proud 64 MiB. Centrála nenahrazuje zálohu. Při chybě sleduj čas posledního přijetí. Zastavení exportu přes `agenthub sync disable UUID` nesmaže vzdálenou kopii. Při odvolání zkontroluj přístupy v Readers, Access.Users, Access.Operators a místní oprávnění prohlížečů. Pro výměnu klíče a obnovu registrace použij [sync rotate](rotation.md).

## Přímé čtení přes Cloudflare Access

V central.key lze přidat objekt Access na stejnou úroveň jako Streams a Readers.

    "Access": {
      "Team": "nazev-tymu",
      "Audience": "<64 malých hex znaků z Application Audience (AUD) Tag>",
      "Users": {"owner@example.org": ["67e09fe3-7791-4194-96fb-6dd609211e4c"]}
    }

Team je první část hostname před .cloudflareaccess.com. V Users uváděj adresy malými písmeny a jen existující Stream UUID. Nový proud vyžaduje výslovné přidělení. Po změně restartuj centrálu. Při prvním nasazení nové verze aktualizuj také compose.yaml kvůli připojení kořenových certifikátů Ubuntu. Povol odchozí HTTPS na doménu týmu. Ověření používá RS256, veřejný klíč podle kid, vydavatele, AUD a čas platnosti JWT z Cf-Access-Jwt-Assertion. Samotná e-mailová hlavička nestačí.

V Access chraň celý hostname. Pro uživatele vyžaduj konkrétní adresu i Google. Pro každý počítač nastav zvláštní Service Auth s konkrétním tokenem. Zachovej vlastní oprávnění streamu. Strojový token nedává čtecí oprávnění uživatele. Ověř v prohlížeči seznam běhů bez zadání klíče, odmítnutí anonymního požadavku a nový běh přes sync. Bez Operators má Google účet pouze čtecí přístup. API s explicitním Bearer klíčem dál vyžaduje odpovídající grant. Bez Access používá web ruční přihlášení. Pro návrat odeber sekci Access a restartuj centrálu.

## Podepsané odpovědi

Na obou strojích spusť `agenthub sync keygen`. Veřejné klíče ověř nezávislým kanálem. identity.key nesdílej. Na pracovní stanici povol Decisions a --decisions a pod datovým adresářem vytvoř publish/UUID/operators.json s minimálními právy.

    [{"Public":"VEŘEJNÝ_KLÍČ_OPERÁTORA","Actions":["ANSWER","REJECT"]}]

Na samostatném důvěryhodném počítači operátora použij CLI. CLI umožňuje nezávislou kontrolu podpisu.

    agenthub sync inspect ORIGIN UUID RUN VEŘEJNÝ_KLÍČ_STANICE
    agenthub sync decide ORIGIN UUID RUN VEŘEJNÝ_KLÍČ_STANICE DIGEST REJECT

Inspect čte na stdin klíč čtenáře. Ověř obsah, povolené akce a digest. Decide čte na prvním řádku klíč operátora a na dalších text odpovědi nebo důvod. Výzva se při změně běhu nebo restartu může změnit. Podpis má krátkou platnost. Ověř výsledek na pracovní stanici, doručení do fronty samo o sobě nepotvrzuje přijetí. Pokud nemáš nezávisle ověřené podklady, ponech APPROVE pouze lokálně. Pro odebrání oprávnění odstraň veřejný klíč z operators.json i účet z centrály. Agent s přístupem k soukromému klíči může jednat za jeho vlastníka.

## Záloha a obnova

Jako root spusť `sh backup.sh`. Krátce zastaví kontejner a uloží databázi i klíče do backups. Archiv obsahuje přístupové údaje. Uchovávej šifrovanou kopii mimo server. Při obnově ověř z adresáře nasazení `sha256sum -c backups/NAZEV.tgz.sha256`, zastav službu, přesuň původní state stranou, vytvoř prázdný state jako při instalaci a rozbal ověřený archiv příkazem `tar -xzf backups/NAZEV.tgz`. Zkontroluj vlastníka 10001, spusť službu, ověř health a znovu prověř oprávnění obnovená ze zálohy.


## Spojení od 0.10

Zdroj s povolenými Decisions otevírá odchozí WebSocket na /v1/wake pomocí vlastního klíče streamu. Zpráva `check` jen urychlí běžnou synchronizaci. Všechny podpisy, oprávnění a aktuálnost rozhodnutí ověřuje klient i po upozornění. Bez WebSocketu pokračuje pravidelná kontrola po deseti sekundách. Po výpadku klient nabídne aktuální číslovaný snímek, nikoli každou přechodnou podobu přehledu. Historie a přílohy respektují nastavené limity a rozsah exportu.

Při párování lze ke stávajícím oprávněním přidat CANCEL. Oprávnění neuděluj automaticky při aktualizaci. Zrušení čekající linky ruší i další čekající články řetězce. Nezávislé úkoly se závislostí after zůstávají zablokované a lze je samostatně zrušit.

## Denní zálohy za běhu

Na Linuxu se systemd a Pythonem 3.11+ umísti snapshot.py do /opt/agenthub-central vedle state a backups. Ověř, že skript i nadřazený adresář může měnit jen správce. Nainstaluj agenthub-snapshot.service a agenthub-snapshot.timer do /etc/systemd/system jako root. Po systemctl daemon-reload spusť systemctl start agenthub-snapshot.service a až po úspěchu systemctl enable --now agenthub-snapshot.timer.

Ve 03:20 UTC vzniká v backups/daily ověřený archiv databáze a central.key. Zůstává posledních 14 záloh. Uchovávej je jen pro správce, obsahují přístupové údaje. Jde o místní zálohu na stejném disku. Při změně klíčů pozastav časovač a vyčkej dokončení služby. Před obnovou ve složce daily ověř sha256sum -c daily-ČAS.tgz.sha256, zastav centrálu, odlož celé původní state a obnov state/central.db a state/central.key z téhož archivu s vlastníkem 10001:10001 a právy 0600. Před spuštěním prověř platnost oprávnění ve starém klíči.
