AdiBags - Vendor Currencies Widget (WotLK 3.3.5a)
Author: Dyrella
Version: 1.0
Repository: https://github.com/missdyrella/wotlk-335a-adibags_vendorcurrencies

Description
-----------
Adds a clean, dynamically updating list of WotLK currencies to the bottom bar
of AdiBags (WoW 3.3.5a / Interface 30300).

Instead of hardcoded item IDs, it scans your character's Currency tab directly
via GetCurrencyListSize() and GetCurrencyListInfo(i), displaying every currency
entry in a single bottom-row widget separated by bullet dots (•).

Features
--------
  - Dynamic scanning of all non-header entries in the Currency tab
  - Live updates on AdiBags_PreAnchorWidgets, BAG_UPDATE,
    CURRENCY_DISPLAY_UPDATE, and HONOR_CURRENCY_UPDATE
  - 1200 x 20 bottom-row AdiBags widget
  - Gracefully shows "No currencies found" if the Currency tab is empty

Requirements
------------
  - World of Warcraft 3.3.5a (Interface 30300)
  - AdiBags (AceAddon-3.0 / AceEvent-3.0 via LibStub)

Installation
------------
1. Place the "AdiBags_VendorCurrencies" folder inside:
   <WoW Folder>\Interface\AddOns\
2. Make sure AdiBags and AdiBags - Vendor Currencies Widget are enabled on the
   character select screen.
3. Open your bags in-game to view the currency bar along the bottom row.

Changelog
---------
v1.0 - Initial release with dynamic Currency tab scanning for WotLK 3.3.5a.