# activeCycles

A Minecraft datapack that determines if players are AFK, and if no active players are online, the pack will change the gamerule "doDaylightCycle" to false.

## Features
- AFK detection via camera rotation
- 5-minute inactivity timeout
- Freezes `doDaylightCycle` when:
  - all players are AFK
  - or nobody is online
- Resumes time when an active player returns
- Minecraft 1.21.1 (pack format 48); vanilla, Fabric and NeoForge
- Other mods can read the `afk` player tag (Terra Continental slows its pregen while any player is not tagged)