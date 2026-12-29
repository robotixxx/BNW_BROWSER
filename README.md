# BNW Browser

**BNW Browser 1.0.1 is ready to use** on Linux and Windows x64. It combines a
Firefox ESR browser with the BNW 0.0.3 client, which routes `.bnw` site traffic
through a three-hop BNW circuit.

[Download BNW Browser 1.0.1](https://github.com/robotixxx/BNW_BROWSER/releases/tag/v1.0.1)

## Downloads

- [Linux x86_64 ZIP](https://github.com/robotixxx/BNW_BROWSER/releases/download/v1.0.1/BNW-Browser-1.0.1.zip)
- [Windows x64 ZIP](https://github.com/robotixxx/BNW_BROWSER/releases/download/v1.0.1/BNW-Browser-Windows-1.0.1.zip)

Both packages include the browser and BNW client and start with a fresh local
profile. They do not include your system Firefox profile or browsing data.

## Features

- Firefox ESR with a BNW black-and-white home page
- Bundled BNW SOCKS5 client listening on `127.0.0.1:5165`
- Three-hop BNW relay circuit with a toolbar control to request a new circuit
- Private browsing, strict tracking protection, fingerprinting protection, and NoScript
- DuckDuckGo as the default search provider, with search suggestions disabled
- No default bookmarks or Mozilla account sign-in

## Quick start

### Linux

1. Download and extract the Linux ZIP.
2. Open the extracted `BNW_BROWSER` folder.
3. Run `./start-bnw-browser.sh`.

### Windows

1. Download and extract the Windows x64 ZIP.
2. Open the extracted `BNW_BROWSER` folder.
3. Run `start-bnw-browser.bat`. The Windows launcher sources and restart instructions are in [`windows/`](windows/).

The launcher starts the BNW client and browser together. Close BNW Browser to
stop its local BNW proxy. Use the circuit button in the toolbar to restart the
BNW circuit and reload the current tab.

BNW Browser is ready to use for `.bnw` sites. Site availability depends on its
BNW service and the relays being online. For the network client and relay
project, see [robotixxx/blind-network](https://github.com/robotixxx/blind-network).

## SHA-256

- Linux: `009d3d5d53f94c97e3abbabc0eaa229928892c96cafa1f7de9feb40768dc6ac5`
- Windows: `73bbb4f93d5f700fb05f27053829c13630008cc6db793f91614c03857cd2e7de`
