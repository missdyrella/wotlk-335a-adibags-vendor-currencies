# AdiBags - Vendor Currencies Widget (WotLK 3.3.5a)

A lightweight plugin for **AdiBags** on World of Warcraft: Wrath of the Lich King (3.3.5a / Interface `30300`) that adds a clean, dynamically updating list of your WotLK currencies to the bottom bar of your AdiBags window.

Instead of using hardcoded item IDs, it dynamically scans your character's **Currency** tab and displays every tracked currency inline—separated by subtle grey bullet dots (`•`)—so you can see your balances at a glance whenever you open your bags.

## Features
- **Dynamic Currency Scanning:** Reads directly from the WoW 3.3.5a Currency tab via `GetCurrencyListSize()` and `GetCurrencyListInfo(i)`, automatically skipping category headers.
- **Live Automatic Updates:** Refreshes on `AdiBags_PreAnchorWidgets`, `BAG_UPDATE`, `CURRENCY_DISPLAY_UPDATE`, and `HONOR_CURRENCY_UPDATE`.
- **Clean Bottom-Bar Layout:** Registers a `1200 × 20` bottom-row widget (`VendorCurrencies`) directly into the AdiBags container anchor system.
- **Empty-State Handling:** Displays `No currencies found` in grey if no currencies are listed on the character.

## Example Display
```text
Emblem of Frost: 24  •  Emblem of Triumph: 12  •  Honor Points: 15400  •  Champion's Seal: 15
```

## Requirements
- **World of Warcraft:** 3.3.5a (Interface: `30300`)
- **Required Addon:** AdiBags (with `AceAddon-3.0` / `AceEvent-3.0` via `LibStub`)

## Installation
1. Download or clone this repository:
   ```bash
   git clone https://github.com/missdyrella/wotlk-335a-adibags-vendor-currencies.git
   ```
2. Copy the `AdiBags_VendorCurrencies` folder into your WoW AddOns directory:
   ```text
   <WoW Folder>\Interface\AddOns\AdiBags_VendorCurrencies\
   ```
3. Ensure both **AdiBags** and **AdiBags - Vendor Currencies Widget** are enabled on the character select screen.
4. Open your bags in-game to see the currency bar along the bottom row.

## Links
- **Repository:** https://github.com/missdyrella/wotlk-335a-adibags-vendor-currencies
- **Author:** Dyrella