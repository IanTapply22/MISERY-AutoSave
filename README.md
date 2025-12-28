# MISERY AutoSave

Having issues with losing progress because you forget to save on MISERY? This mod auto-saves your progress and keeps at least 3 current saves on hand!

## Overview

This mod aims to implement a feature that lots of people complain about: auto-saving! This mod will automatically be enabled and will auto-save your game every 60 seconds. Along with this, in the case that something goes wrong and it crashes on a save, we store the latest 3 saves to increase reliability and redundancy.

In the future, this mod will include a config file to configure the save interval and whether this mod is enabled or not.

## Installing

1. Please ensure that you have **[ue4ss](https://www.nexusmods.com/misery/mods/2)** installed for your MISERY game instance. This consists of downloading the ZIP file and extracting it to your game directory. This is most likely:

```
C:\Program Files (x86)\Steam\steamapps\common\MISERY\MISERY\Binaries\Win64
```

2. Boot up your game to load ue4ss and its mods. This is to generate the runtime and utilities to run autosave.
3. Drag and drop the autosave mod folder into your ue4ss mod directory. This is most likely:

```
C:\Program Files (x86)\Steam\steamapps\common\MISERY\MISERY\Binaries\Win64\ue4ss\Mods
```

4. Boot up your game again, and you should see that every 60 seconds, a save is made when you are in a server and have a valid save instance accessible (you are the game host).
