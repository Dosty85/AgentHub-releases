# Experimentální čtecí centrála

Samostatný prototyp ze zdrojů pro **lokální zkoušky na syntetických datech**. Běžný ZIP neobsahuje binárky centrály ani odesílače. Centrála poslouchá jen na IPv4 loopbacku. Více počítačů a projektů zde zastupují samostatné předem povolené proudy. Nepublikuj službu na internet a nepoužívej produkční klíče, workspace ani databáze.

Centrála čte vždy vlastní SQLite. Nepoužívá místní `local.token`, neotevírá databázi pracovníka, nezpracovává otázky ani nespouští žádné úlohy. Odpojení odesílače ponechá poslední přijatý stav. Pokud neběží samotná centrála, její přehled je nedostupný.

## Sestavení a zkouška bez skutečných dat

V kořeni repozitáře s Go toolchainem podle go.mod:

```powershell
go test -count=1 ./internal/central ./cmd/agenthub-central ./cmd/agenthub-publish
go build -o .local/agenthub-central.exe ./cmd/agenthub-central
go build -o .local/agenthub-publish.exe ./cmd/agenthub-publish
$dir = Join-Path $env:LOCALAPPDATA 'AgentHubCentralLab'
& ./.local/agenthub-central.exe init --dir $dir
& ./.local/agenthub-central.exe start --dir $dir --port 8742
```

Testy používají dočasné adresáře a testovací lokální HTTP servery. Pro CLI zvol nový adresář mimo Git, oddělený od AGENTHUB_HOME a dostupný jen aktuálnímu uživateli. Na Windows ověř oprávnění adresáře v ACL. Init nikdy nepřepíše existující `central.key`. Aplikace načítá nastavení při startu. Po startu je na `http://127.0.0.1:8742/` prázdné rozhraní. Vlož klíč z `Readers[0].Secret` **do pole pro čtecí klíč**. Klíče nepatří do URL, argumentů příkazové řádky, chatu, repozitáře ani logů.

## Přiřazení zdrojů a čtenářů

Soubor `central.key` je JSON. Příklad záměrně obsahuje nepoužitelné zástupné klíče. Init vytvoří první zdroj a prvního čtenáře s náhodnými klíči. Další nezávislou dvojici lze vygenerovat stejným příkazem v jiném soukromém adresáři a při vypnuté službě přenést příslušné záznamy do aktivní konfigurace.

```json
{
  "Streams": [
    {
      "Stream": "6811a807-5f8c-4368-b969-e54b8298da27",
      "Generation": 1,
      "Computer": "Notebook",
      "Project": "Ukázka",
      "Secret": "<unikátní klíč zdroje>"
    },
    {
      "Stream": "bb79513d-c3fc-4968-9d67-e793ef797743",
      "Generation": 1,
      "Computer": "Pracovna",
      "Project": "Ukázka",
      "Secret": "<jiný klíč zdroje>"
    }
  ],
  "Readers": [
    {
      "Secret": "<samostatný čtecí klíč>",
      "Streams": [
        "6811a807-5f8c-4368-b969-e54b8298da27",
        "bb79513d-c3fc-4968-9d67-e793ef797743"
      ]
    }
  ]
}
```

- Jeden proud reprezentuje jedinou kombinaci cílové centrály, počítače a projektu. Přiděl mu unikátní UUID a náhodný klíč o 32 bajtech zapsaný jako 64 malých hexadecimálních znaků. Při dalším projektu na stejném PC vytvoř další proud. Firemní a soukromá data patří do samostatných instancí se samostatnými adresáři a odlišnými porty.
- Computer a Project jsou místní aliasy. Odesílatel je nemůže přejmenovat. Každý zdroj smí zapisovat jen do svého registrovaného proudu. Úplný soubor `central.key` mu neposkytuj.
- Každý čtenář má vlastní odlišný klíč a explicitní seznam povolených proudů. Seznam nesmí obsahovat neexistující zdroj. Čtenář nemůže zapisovat. Klíč zdroje nemůže číst přehled.

## Příjem a potvrzení

Odesílač používá `PUT /v1/snapshot` s hlavičkou `Authorization: Bearer <klíč zdroje>` a JSON v následujícím přesném tvaru:

```json
{
  "Version": 1,
  "Stream": "6811a807-5f8c-4368-b969-e54b8298da27",
  "Generation": 1,
  "Seq": 1,
  "Runs": [
    {
      "ID": "316e6635-e852-47b6-a45d-bef6442c46f7",
      "Status": "QUEUED",
      "Step": "design",
      "Attempt": 0,
      "Updated": "2026-12-30T12:00:00Z",
      "Pending": false,
      "Simulation": true
    }
  ]
}
```

Rozhraní přijme celý filtrovaný stav do 1 MiB a 1 000 běhů. Všechna uvedená pole jsou povinná včetně obou příznaků. Nepřenášej názvy úloh, zadání, přílohy, cesty, prompty, otázky, odpovědi ani jiné volné texty. Status musí být známý stav. Step je ID kroku definované projektem a je viditelné na centrále. Nevkládej do něj soukromé údaje. ID běhu je v rámci jednoho snapshotu unikátní. Prázdné pole Runs odstraní předchozí běhy z aktivního náhledu.

Generation i Seq začínají nejméně jedničkou. Generace musí odpovídat místní konfiguraci centrály. Vyšší Seq nahradí předchozí stav. Mezery jsou přípustné pouze proto, že každý přenos je úplný snapshot. Stejné Seq se stejnými řádky ve stejném pořadí pouze obnoví čas posledního kontaktu. Úspěšné potvrzení vždy přijde až po commitu SQLite jako HTTP 204 bez těla. Nižší Seq, jiný obsah při stejném Seq nebo odlišná generace znamenají 409. Neplatný tvar znamená 400, chybějící oprávnění 403, příliš velké tělo 413. Odesílač při chybě nic z odpovědi nevykonává.

Pro propojení syntetického checkoutu použij odesílač s lokálním cílem `http://127.0.0.1:8742`. Cíl, Stream a Generation musí souhlasit s jednou položkou pole v `.agenthub/exports.json` obsahující výhradně Origin, Stream a Generation. Z kořene tohoto checkoutu se registruje přes `agenthub-publish link <UUID> <generace> http://127.0.0.1:8742` s klíčem zdroje na standardním vstupu. Přes `push <UUID>` se odešle jediný snapshot, přes `watch <UUID>` se doručení opakuje každých zhruba 30 sekund. Samotné zapsání cíle do Gitu k odeslání nestačí. Při testech používej samostatné AGENTHUB_HOME a lokální instanci s výhradně testovacími daty.

## Čerstvost a odvolání

Dashboard načítá `GET /v1/streams` s čtecím klíčem každých 15 sekund v aktivní kartě. Vrací seznam výhradně povolených zdrojů a jejich běhů. Heartbeat udává čas posledního úspěšného přenosu a Changed čas poslední změny obsahu na centrále. Oba časy stanovuje server. Updated patří zdroji.

Z jednoho proudu se vejde nejvýše 1 000 běhů. Přednost mají otevřené otázky a aktivní běhy. Při dosažení limitu může být neúplný i počet otázek. „Schváleno v době rozhodnutí“ označuje stav zaznamenaný při schválení. Centrála neověřuje, zda se od té doby změnily podklady nebo soubory na zdrojovém počítači.

| Stav | Význam |
|---|---|
| PENDING | V povolené generaci dosud nedorazila žádná data. |
| FRESH | Poslední potvrzené spojení je nejvýše 90 sekund staré. Nezaručuje aktuálnost jednotlivých úloh. |
| STALE | Spojení není potvrzené. Zobrazené údaje jsou poslední známá kopie. |

Při odebrání přístupu zastav centrálu, odstraň čtenáře nebo jeho konkrétní oprávnění z `central.key` a službu znovu spusť. Změny souboru se za chodu nenačítají. Při odebrání zdroje nejprve zastav odesílač a zneplatni jeho registraci přes `disable <UUID>`. Na centrále odeber zdroj ze Streams i ze všech čtecích oprávnění. Při dalším úspěšném startu se jeho čtecí kopie logicky odstraní. Centrála v `central.db` ponechá identifikátor a číslo generace, aby obnovení staré konfigurace nemohlo znovu přijmout staré pořadí.

Při změně politiky, klíčů nebo obnově ze zálohy spusť novou registraci s čerstvým klíčem. Centrála odmítne pokles generace a návrat odvolaného proudu na stejnou generaci. Vyšší generaci přijme až po výslovné změně konfigurace a restartu. Prototyp odesílače zakazuje opětovné použití adresáře původního proudu, proto je pro něj nejjednodušší vygenerovat také nové UUID a starý proud odvolat. Neobnovuj starou databázi současně se starými oprávněními. Logické odstranění dat nezaručuje vymazání souborů ze záloh ani dříve zobrazených kopií.

## Omezení

Prototyp neobsahuje vzdálenou správu, TLS, WSS, průběžnou replikaci jednotlivých událostí, synchronizaci příloh ani audit identity uživatelů. Ověření klíče zdroje prokazuje oprávnění k danému proudu. Stále je potřeba důvěřovat správnosti jeho dat. Testy ověřují izolaci proudů na jednom stroji. Skutečné nasazení mezi počítači, autentizace přes síť a provoz na VPS zbývají samostatně.
