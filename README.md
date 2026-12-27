# BNW Browser

A simple desktop browser project for visiting `.bnw` websites with Blind Network.

## Goal

Make BNW browsing easy: start the BNW client, connect a browser through its
local SOCKS5 proxy, and open `.bnw` addresses without manual setup.

The current BNW client listens on `127.0.0.1:5165`. The first site to try is:

[aglisfx5b3kn6ajuk5foc3gyf6lvjmy3ypoetqqzk3zkif4fp6caf6xb.bnw](http://aglisfx5b3kn6ajuk5foc3gyf6lvjmy3ypoetqqzk3zkif4fp6caf6xb.bnw/)

## Status

This repository is the starting point for the browser project. The desktop
application has not been implemented yet.

## Planned work

- Start and stop the BNW proxy from the app.
- Open a browser with SOCKS5 and proxy DNS already configured.
- Show a clear proxy connection status.
- Provide Windows and Linux builds.

## Related project

See the [BNW client and network project](https://github.com/robotixxx/blind-network)
for downloads and setup instructions.

BNW 0.0.1 is experimental and has not had an independent security audit. Avoid
sensitive information.
