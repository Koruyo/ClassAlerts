# Changelog

## 0.2.2
- New condition "Own mana at least" for spell-ready and missing alerts on yourself: the alert only
  appears while your mana is at or above this share. It works together with "Own mana at most"
  and in combat, because the game evaluates the secret mana itself. Also by command:
  /cla set <alert> minmana <0-100>

## 0.2.1
- A right-click on an alert in the list on the left switches it on or off, without leaving the
  page you are on. The tooltip of each alert says so

## 0.2.0
- The core works for every class:
  - Own alerts belong to the class they were made on and are only listed and shown there.
    A checkbox "Only for <class>" on the Conditions tab lets one work for every class
  - Classes without totems get the bar as a pure cooldown bar, with its own spells per class
    (empty at first). Totem slots, totem settings and the side of the row are hidden there
  - Supplies for every class; water and mana potions only for classes with mana, ankh and
    totems only for shamans, weapon stones for shamans, warriors and paladins
  - New supplies: Soul Shards for warlocks (warns from 3) and ammunition for hunters (the
    equipped kind, warns from 200)
  - The shaman specializations no longer restrict alerts or supplies of other classes
- The built-in alerts are still shaman alerts and stay hidden on other classes

## 0.1.0
- ClassAlerts starts as a copy of ShamanAlerts 2.73.0, under its own name, settings
  (`ClassAlertsDB`) and commands (`/cla`, `/classalerts`), so both addons can be installed side
  by side
