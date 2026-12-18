# Game Mechanics

## Scope and evidence

This document describes mechanics visible in `The lost Island - Git.inform/Source/story.ni` on `main` at commit `34a115d58c4a73e505b7b64a4367f3768a756fdc`.

The active source is authoritative. The descriptions below distinguish implemented mechanics from design possibilities and behaviour that still needs runtime validation. This documentation pass inspected source code but did not compile or play-test the current commit.

## Exploration and world

The current source defines these principal locations:

- Beach
- Cave
- Shrine
- Cliff
- Cove
- Tidepools
- Spring
- Wreck
- Lighthouse
- Grove
- Ruins
- Vault

Exploration involves moving between locations, finding and using objects, opening doors, discovering hidden content, reading inscriptions, and reaching the Cove. The player chooses when to attempt to leave using `SAIL AWAY`; the action is restricted to the Cove and cannot be performed while a dialogue step is unfinished.

The Cove is reached through a hidden path. The current dialogue system can reveal that path through selected choices; other discovery conditions are handled elsewhere in the source.

## Items and object interactions — current implementation

The current source includes, among other objects:

- Silver amulet
- Sea-glass shard
- Weathered compass
- Torn journal page
- Brass key
- Clay ocarina
- Reed pipe
- Silver flute
- Brass dividers
- Worn songbook
- Glass bottle containing a manuscript

Notable current placements and interactions include:

- The silver amulet is found in the Shrine.
- The clay ocarina is found in the Shrine.
- The weathered compass is found in the Spring. The sea-glass shard is the item found in the Tidepools.
- The torn journal page is found in the Lighthouse.
- The brass dividers are found in the Lighthouse.
- The worn songbook is found in the Ruins.
- The glass bottle is initially carried by Kael; asking him for it requires a friendly attitude and affection of at least 7.
- The reed pipe is revealed by practising Cartography at the Wreck.
- The silver flute is revealed by reading signs at the Lighthouse with sufficient Glyph reading skill.

Giving the silver amulet to Mira, sea-glass shard to Kael, brass dividers to Mira, and worn songbook to Kael invokes the corresponding memory-recall routine and updates the relevant relationship state. The brass dividers and songbook are moved to the NPCs and their return flags are set.

The current object set is a limited authored set, not a general item-system framework.

## Future item-system direction — not implemented as a general system

The user would like to consider expanding item mechanics. Possible categories include:

- Items unique to one NPC.
- Items relevant to either of two NPCs.
- Items that force the player to choose who receives them.
- Consumable items.
- Items that can be destroyed or permanently lost.

These are design possibilities only. No general scarcity, consumption, destruction, or mutually exclusive gifting framework is established by the current source. Such mechanics should be designed around their gameplay consequences before implementation.

## Skills and progression — current implementation

The source defines four skill tracks. Each starts at level 0 and currently has a maximum level of 3.

| Skill | Teacher | Requirements and progression |
|---|---|---|
| Cartography | Mira | Mira must be present, friendly, and at affection 6 or higher. The first lesson grants level 1. Chart at least 4 locations to reach level 2, then at least 8 locations to reach level 3. |
| Glyph reading | Mira | Mira must be present, friendly, and at affection 6 or higher. The first lesson grants level 1. Read carvings in at least 2 locations to reach level 2, then at least 4 to reach level 3. |
| Ancient Language | Mira | Mira must be present, friendly, and at affection 6 or higher. The player must first show her the manuscript. Translate at least 2 pieces of writing to reach level 2, then at least 4 to reach level 3. |
| Music | Kael | Kael must be present, friendly, and at affection 6 or higher. The player must carry the clay ocarina for level 1, the reed pipe for level 2, and the silver flute for level 3. |

The lesson checks are performed when the player uses `LEARN ...`. The teacher's presence, attitude, affection, and the relevant item or practice requirements are checked by the corresponding lesson routine.

### Skill practice and discovery

- **Cartography:** `DRAW MAP` charts the current location once and increments `rooms-charted`. Charting the Wreck reveals the reed pipe if it has not already appeared.
- **Glyph reading:** `READ SIGNS` reads carvings in locations where they exist and increments `glyphs-read`. The Lighthouse requires Glyph reading level 2 before its faint markings can be read; this reveals the silver flute if it is still off-stage.
- **Ancient Language:** after the manuscript has been shown to Mira and the player has learned the language, examining the manuscript, tablet, and logbook, and translating the cave wall, can increment `translations-done` and set their corresponding translated flags. Examining the manuscript also teaches the player the phrase `sael ruun varen`.
- **Music:** the player must carry an instrument and have sufficient Music level to play it. The ocarina, reed pipe, and flute each have a defined difficulty and correct tune. In the Grove, selecting the matching tune causes the songbird to answer.

When Cartography, Glyph reading, and Ancient Language all reach level 3, `settle the ruins door` reveals the stone door in the Ruins. The player must know the ancient phrase before speaking it to open the door and access the Vault.

Music mastery is not one of the three conditions for revealing the Ruins door.

## Memory flags

The active source defines four memory-unlock flags:

- `amulet-memory-unlocked`
- `sea-glass-memory-unlocked`
- `dividers-memory-unlocked`
- `songbook-memory-unlocked`

They are associated with the corresponding personal items and the NPC interactions that return them. Source comments describe the flags as unlocked once and never reset between playthroughs. The NG+ routine does not explicitly reset these flags. Their persistence and the expected narrative output should still be confirmed in a current-main playthrough.

## New Game Plus

The source contains a second-playthrough transition. It resets selected relationship and dialogue state for Mira and Kael while intending to preserve player inventory, NPC-held items, memory flags, skills, practice counters, translated texts, and player knowledge.

See [NEW_GAME_PLUS.md](NEW_GAME_PLUS.md) for the reset list, historical 43-scenario audit, and current validation requirements. Do not treat source comments or non-reset variables as proof that all persistence cases work at runtime.

## Future skill-system direction — not implemented

The four current skills and level-3 cap are not immutable design constraints. Additional skills and/or more levels may be considered.

Potential expansion should be evaluated for:

- Meaningful gameplay differences between levels.
- New uses in exploration, dialogue, puzzles, and character interactions.
- Avoiding repetitive or purely numerical progression.
- Whether skills should be taught by particular NPCs, discovered independently, or acquired through choices.
- How skill progression behaves in NG+.

No additional skills or levels are specified or authorised by this document.

## Design principle

The systems described here should support meaningful player agency. Future mechanics may introduce trade-offs, exclusive choices, lost opportunities, and non-linear outcomes. These remain directions for design exploration, not claims that such branches already exist.
