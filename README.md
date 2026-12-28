# BNW Browser

**BNW Browser is a privacy-focused Firefox ESR desktop browser for the Blind Network (BNW), with built-in BNW SOCKS5 routing and Linux and Windows x64 downloads.** Version 1.0.0 combines Firefox ESR 153.8.0 with a local BNW client that builds a three-hop relay circuit for `.bnw` sites.

[Download BNW Browser 1.0.0](https://github.com/robotixxx/BNW_BROWSER/releases/tag/v1.0.0)

## Downloads

- [Linux x86_64 ZIP](https://github.com/robotixxx/BNW_BROWSER/releases/download/v1.0.0/BNW-Browser-1.0.0.zip)
- [Windows x64 ZIP](https://github.com/robotixxx/BNW_BROWSER/releases/download/v1.0.0/BNW-Browser-Windows-1.0.0.zip)

Both packages include the BNW network client and browser. They start with a fresh local profile; your existing Firefox profile, bookmarks, and personal data are not bundled.

## Features

- Firefox ESR browser engine with a BNW black-and-white home page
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
3. Run `start-bnw-browser.bat`.

The launcher starts the BNW client and browser together. Close BNW Browser to stop its local BNW proxy. Use the circuit button in the toolbar to restart the BNW circuit and reload the current tab.

## Privacy and network notes

BNW is its own network and is not Tor. The three-hop circuit and browser privacy settings do not guarantee anonymity, and the project has not had an independent security audit. Reachability of a `.bnw` site depends on the BNW relays and that site's service being online.

## SHA-256

- Linux: `04ecbc0c72ab76508a96f36141e519a4747cffbd38c4ce1bfff15e48e17658f1`
- Windows: `c6fe820b1e977b1fbffdf2f48c81336b9d0bbb53c9339ccc3974fb4b61ed8947`

For the BNW network client and relay project, see [robotixxx/blind-network](https://github.com/robotixxx/blind-network).
