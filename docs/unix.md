# Linux a macOS · AgentHub CLI

Ve [vydání v0.11.2-alpha](https://github.com/Dosty85/AgentHub-releases/releases/tag/v0.11.2-alpha) vyber klienta `AgentHub-v0.11.2-alpha-OS-ARCH.tar.gz` a stejnojmenný soubor s příponou .sha256. Pro Linux je OS linux, pro macOS darwin. Pro x86_64 použij amd64 a pro aarch64 nebo Apple Silicon arm64. Archiv začínající AgentHub-central je server.

Linux amd64 byl vyzkoušen v Ubuntu pod WSL. Linux arm64 a obě varianty macOS jsou experimentální sestavení bez ověření na cílovém hardwaru. macOS balíčky nejsou notarizované. Pokud je správa zařízení nepovolí, neobcházej její ochranu.

1. Porovnej kontrolní součet přes `sha256sum -c soubor.tar.gz.sha256` nebo na macOS přes `shasum -a 256 -c soubor.tar.gz.sha256`. Při neshodě nepokračuj.
2. Rozbal archiv příkazem `tar -xzf soubor.tar.gz` v nové soukromé složce. Ověř `./agenthub version`. Pracuj pod běžným účtem. Nesdílej datovou složku mezi uživateli ani s Windows. Ve WSL použij pro data linuxový domovský adresář mimo /mnt/c.
3. Přidej absolutní cestu k binárce do PATH. Nastav pro všechny klienty včetně MCP stejné proměnné prostředí. Například

```sh
export AGENTHUB_HOME="$HOME/.local/share/agenthub"
export AGENTHUB_PORT=8740
agenthub start --workers 2
```

Služba běží v popředí. Ukonči ji Ctrl+C nebo SIGTERM a počkej na dokončení. V případě pádu stroje či SIGKILL prověř případné externí procesy před opakováním. Pokud složka existuje, musí patřit aktuálnímu uživateli a být přístupná jen jemu (0700, soubory 0600). Nepřidávej práva ostatním uživatelům.

4. V druhém terminálu se stejným prostředím přejdi do checkoutu a pokračuj od init podle [SETUP.md](SETUP.md). Pro skripty klient preferuje python3 a potřebuje verzi s podporou izolovaného režimu a UTF-8. Použij `agenthub doctor cesta.md` a `agenthub validate cesta.md`.
5. Otevři `agenthub dashboard` v grafické relaci. Tray, autostart a podepsaný automatický aktualizátor jsou funkce Windows. Unixový klient aktualizuj ručně po zastavení služby a záloze. Ponech stejné AGENTHUB_HOME. Přihlašovací údaje a soubory MCP zůstávají lokální.
