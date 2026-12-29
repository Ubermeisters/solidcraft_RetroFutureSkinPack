# Retro Future Skin Pack for SolidCraft

Five animated skins that turn SolidCraft into a piece of retro equipment, with neon light under its panels. They change the shape and surface of the panels as well as the colours: cut corners, patterns, engraved details and a glow that changes colour under the pointer.

![The five skins, one strip each](docs/images/cover.png)

## The skins

Each skin has its original colours plus nine more sets, panels included. Three of the nine are shown under each one.

### Stack

A black hi-fi stack: brushed graphite, gold lettering, a level meter, and light under the lower edges.

![Stack in its original colours](docs/images/stack.png)

![Stack in three of its other colour sets: Teal and lilac; Navy, gold and pink; Plum and green](docs/images/stack-colours.png)

*Left to right: Teal and lilac; Navy, gold and pink; Plum and green*

### Armour

Worn olive plates bolted over lit machinery, with stencil lettering and a charge gauge.

![Armour in its original colours](docs/images/armour.png)

![Armour in three of its other colour sets: Violet and pink; Burgundy and emerald; Olive and blue](docs/images/armour-colours.png)

*Left to right: Violet and pink; Burgundy and emerald; Olive and blue*

### Soft

The light one: a moulded putty shell with gills and a warm halo.

![Soft in its original colours](docs/images/soft.png)

![Soft in three of its other colour sets: Pink and emerald; Peach and blue; Mint and purple](docs/images/soft-colours.png)

*Left to right: Pink and emerald; Peach and blue; Mint and purple*

### Glass

Softly frosted glass, lit from its edges, with an engraved dial.

![Glass in its original colours](docs/images/glass.png)

![Glass in three of its other colour sets: Deep teal and coral; Navy and periwinkle; Plum and yellow](docs/images/glass-colours.png)

*Left to right: Deep teal and coral; Navy and periwinkle; Plum and yellow*

### Federation

Black starship screens in split colour frames, with a scan trace and the grip and lamps of a hand-held instrument.

![Federation in its original colours](docs/images/federation.png)

![Federation in three of its other colour sets: Violet and orange; Charcoal and green; Teal and lilac](docs/images/federation-colours.png)

*Left to right: Violet and orange; Charcoal and green; Teal and lilac*

## Install

Needs SolidCraft 0.76.0, the only version tested, on Windows 10. macOS and Linux are not tested.

1. Open **Preferences > Plugins** and press **Install from URL...**
2. Enter `Ubermeisters/solidcraft_RetroFutureSkinPack` and press **Review package**, then install it.

## Turn it on

A plugin cannot switch its own faceplates on, so this takes three steps, once:

1. In **Preferences > Plugins**, under Retro Future Skin Pack, tick **Panel backdrop: Faceplates, animated** (or **Faceplates, no animation**). Tick **Background effect: 3D view background** too, for a matching background behind your model.

   ![The plugin's settings](docs/images/settings.png)

2. In **Preferences > Appearance**, pick a card: Stack, Armour, Soft, Glass or Federation.
3. Right under the cards, turn on **Faceplates**. Each skin has its own switch, so do this once for every skin you use.

   ![The Faceplates switch under the theme cards](docs/images/settings-appearance.png)

### Faceplates not showing?

| What you see | What to do |
|---|---|
| **The Panel backdrop box is already ticked, but there are no faceplates** | In **Preferences > Plugins**, untick **Panel backdrop** and tick it again. This can happen after an update. Restarting SolidCraft may help too. |
| Panels are plain and solid | Turn on **Faceplates** under the skin's card in **Preferences > Appearance** (step 3). After updating from 1.0.0, do this once for each skin you use. |
| Panels are see-through | Tick **Panel backdrop** in **Preferences > Plugins** (step 1). If it is already ticked, untick it and tick it again. |

## Make it yours

| Setting | Where | What it does |
|---|---|---|
| **Colours** | Under the card, in Appearance | Ten colour sets for each skin, named after the panels first, then the neon and trim. |
| **Accent** | Under the card, in Appearance | Changes the trim. |
| **Panel detail** | Plugins | Depth of the cuts and strength of the texture. 0 turns both off. |
| **Neon brightness** | Plugins | 0 turns the light off. |
| **Neon hue shift** | Plugins | Turns the light's colour, at rest and under the pointer separately. |

Text colours are checked against the panels in all 50 colour sets, to at least 4.5:1.

## Good to know

- The skins are made for a normal full-size window. The large ribbon artwork only shows when the ribbon is wide enough to hold it.
- If your graphics card is busy, use **Faceplates, no animation**.
- The plugin only changes how SolidCraft looks. It has no commands, asks for no permissions and never touches your designs.

## Licence

[MIT](LICENSE). The theme files started from SolidCraft's own Graphite theme (MIT or Apache-2.0).
