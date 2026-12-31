# Mobilní náhled jednoho workspace

Volitelná funkce pro běžící počítač s AgentHubem. Na telefonu lze přečíst stav práce a zobrazit zmenšené snímky. Odpovědi, schvalování, řízení úloh a místní dashboard zůstávají na počítači. Při vypnutí počítače náhled není dostupný.

## Nejdřív lokálně

1. V cílovém checkoutu musí existovat alespoň jeden běh, případně simulace. Zkontroluj, že smíš zpřístupnit i obsah snímků **všech běhů tohoto workspace**.
2. Pokud už služba běží, počkej na dokončení aktivní práce a domluv restart. Druhou instanci nespouštěj. V PowerShellu nastav `$hub` na absolutní cestu instalovaného agenthub.exe a v kořeni vybraného projektu spusť

```powershell
$workspace = (Get-Content -Raw -LiteralPath .agenthub/workspace.id).Trim()
& $hub start --preview-workspace $workspace
```

3. V druhém terminálu se stejnou cestou k programu a stejným `AGENTHUB_HOME` lze získat lokální odkaz. Spouštěj v soukromém terminálu bez záznamu výstupu.

```powershell
& $hub preview-link http://127.0.0.1:8741
```

4. Odkaz obsahuje dočasný tajný klíč za `#`. Lokální stránka jej vyjme z adresy a drží jej jen v paměti. Po opětovném načtení nebo odpojení je potřeba zadat klíč znovu. Klíč nepatří do chatu, repozitáře, URL parametrů, logů, screenshotů ani konfigurace tunelu.

Náhled používá samostatný klíč v souboru `preview.token` v datovém adresáři AgentHubu. Každý start s náhledem vygeneruje nový klíč. Staré odkazy přestanou fungovat. Vypnutí náhledu provedete novým spuštěním služby bez volby `--preview-workspace`. Vypněte i případnou trasu tunelu. Klíč poskytuje čtení celého vybraného workspace. Držitel klíče nepotřebuje další heslo AgentHubu.

## Rozsah dat

- Veřejná stránka na `/` obsahuje pouze prázdné rozhraní. Všechny datové endpointy vyžadují hlavičku `Authorization: Bearer <klíč náhledu>`. API nikdy neposílá klíč v URL ani v odkazech na snímky a klient nevyhoví přesměrování datového požadavku.
- `GET /runs` vrátí nejvýše 100 běhů daného workspace. Přednost mají otevřené otázky, potom běžící úlohy a fronta, čekání na zásah či Studio a ostatní běhy. Uvnitř skupiny jsou první poslední změny. Při dosažení limitu nemusí být úplný ani počet otázek. Na telefonu se zobrazí zkrácené ID, čas aktualizace, krok, pokus, stav, označení simulace a příznak otevřené otázky. Seznam se obnovuje po 15 sekundách v aktivní kartě. Při chybě načtení se předchozí data skryjí.
- Pro pozastavené běhy zpřístupňuje `GET /runs/{id}/images` až 12 otisků aktuálních příloh PNG a JPEG. `GET /runs/{id}/images/{hash}` vrátí překódovaný obrázek. Sdílej pouze workspace s vhodnými náhledy.
- Názvy projektů a úloh, lokální cesty, celé zadání, otázky, odpovědi, diagnostika a výstupy modelů se neposílají. Aktivní pracovník zůstává oddělený. Tato funkce neprovádí synchronizaci ani neuchovává vzdálenou historii.

## Volitelný Cloudflare Tunnel a Access

Instalátor žádné připojení nevytváří. Následující správní kroky vyžadují oprávnění vlastníka domény a souhlas se zpřístupněním vybraných dat přes Cloudflare. Pokud tyto předpoklady nejsou splněny, ponech náhled lokální.

1. Vyber vyhrazený hostname, například `hub.example.com`, pod svojí správou. Nejdřív nastav v Cloudflare Zero Trust v Access controls → Applications aplikaci typu Self-hosted pro celý hostname včetně všech cest. Povol jen konkrétní oprávněné identity. Nepoužívej Bypass, veřejné výjimky ani nezabezpečené alternativní domény. [Ochrana aplikace přes Cloudflare Access](https://developers.cloudflare.com/cloudflare-one/access-controls/applications/http-apps/self-hosted-public-app/)
2. Spusť důvěryhodný konektor `cloudflared` na stejném počítači podle instrukcí pro daný operační systém v Cloudflare. V nastavení tunelu vytvoř trasu publikované aplikace pro tento hostname na službu **HTTP 127.0.0.1:8741**. Nikdy nesměruj tunel na port 8740. Neotvírej příchozí porty firewallu. [Nastavení Cloudflare Tunnel](https://developers.cloudflare.com/tunnel/get-started/)
3. Na trase zapni **Protect with Access** a nastav tým a správné publikum aplikace (AUD). Tím konektor před předáním požadavku místnímu náhledu ověří token Access. AgentHub sám neověřuje identitu uživatele Cloudflare. Vyžaduj HTTPS pro veřejnou adresu, nepřidávej pravidla pro cache, přepis HTML ani cizí skripty. [Ověření identity na hranici aplikace](https://developers.cloudflare.com/reference-architecture/design-guides/identity-gated-edge/) a [parametry konektoru](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/configure-tunnels/origin-parameters/)
4. V anonymním okně na telefonu otevři nejprve **čistou adresu** `https://hub.example.com/` bez klíče. Zkontroluj, že Access vyžaduje přihlášení i při přímém požadavku na `/runs` nebo přílohu. Přihlas se povolenou identitou a ověř výslednou doménu. Před přihlášením odkaz s fragmentem nepoužívej, protože prohlížeč může fragment přenést i při přesměrování k poskytovateli identity.
5. Na počítači získej odkaz přes `& $hub preview-link https://hub.example.com` s vlastní ověřenou doménou. Tento příkaz nenastavuje tunel ani neprověřuje vlastníka domény. Přenes bezpečně jen část za `#` a vlož ji do pole **Klíč náhledu** v již přihlášeném okně telefonu. V případě nejasností ohledně přihlášení, přesměrování nebo ochrany přístup ihned vypni.

## Přejímka

Automaticky lze spustit `go test ./internal/api -run TestReadOnly -count=1`. Reálný telefon, přihlášení uživatelů a nastavení vlastního tunelu vyžadují samostatnou provozní zkoušku.

- Bez přihlášení do Access se uživatel nedostane ani na stránku. Po přihlášení bez klíče je dostupná prázdná stránka, API vrátí 403.
- S platným klíčem porovnej ID, čas, stav a dostupnost snímku s místním dashboardem. Žádné cizí ID se nesmí objevit. Přímý dotaz na snímek cizího běhu musí skončit 404.
- POST, PUT, PATCH a DELETE musí být odmítnuté. Všechny typy místních klíčů pro port 8740 jsou v náhledu neplatné.
- Ověř restart, zneplatnění starého klíče, chování při ztrátě spojení a nedostupnost při vypnutém PC. Po zkoušce zruš dočasná oprávnění a nepotřebné trasy.
