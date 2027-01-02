# Retro Future Skin Pack for SolidCraft

Six animated skins that turn SolidCraft into a piece of retro equipment, with neon light under its panels. They change the shape and surface of the panels as well as the colours: cut corners, patterns, engraved details and a glow that changes colour under the pointer.

![The six skins, one strip each](docs/images/cover.png)

## The skins

Each skin has its original colours plus nine more sets, panels included. Three of the nine are shown under each one.

### Uber

Rings of orange light spread from a glowing emblem at the top right, fading to violet at the bottom left. They run on from the panels into the 3D view as one moving pattern.

![Uber in its original colours](docs/images/uber.png)

![Uber in three of its other colour sets: Violet and cyan; Wine and gold; Coal and emerald](docs/images/uber-colours.png)

*Left to right: Violet and cyan; Wine and gold; Coal and emerald*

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

Needs SolidCraft 0.76.0 or newer. Version 1.1.0 is tested on 0.81.0, on Windows 10. Earlier versions were tested on 0.76.0 to 0.81.0. macOS and Linux are not tested.

1. Open **Preferences > Plugins** and press **Install from URL...**
2. Enter `Ubermeisters/solidcraft_RetroFutureSkinPack` and press **Review package**, then install it.

## Turn it on

A plugin cannot switch its own faceplates on, so tick them once. That covers all six skins.

1. In **Preferences > Plugins**, under Retro Future Skin Pack, tick **Panel backdrop: Faceplates, animated** (or **Faceplates, no animation**). Tick **Background effect: 3D view background, animated** too, for a matching background behind your model. Only Uber's background moves; there is a **no animation** version as well.

   ![The plugin's settings](docs/images/settings.png)

2. In **Preferences > Appearance**, pick a card: **'Armour**, **'Federation**, **'Glass**, **'Soft**, **'Stack** or **'Uber**. The apostrophe is part of each name. It is there so the skins show up at the front of the list, right after Light and Dark.

   ![The skin's options under the theme cards](docs/images/settings-appearance.png)

### Turning the faceplates off and on again

SolidCraft also shows a **Panel backdrop** and a **Background effect** switch in **Preferences > Appearance**, but only while they are on. If you turn one off there, its switch disappears. **To get it back, tick it again in Preferences > Plugins.**

### Faceplates not showing?

| What you see | What to do |
|---|---|
| **Panels are plain frosted glass, with no shapes or neon** | Tick **Panel backdrop** in **Preferences > Plugins** (step 1). |
| **The Panel backdrop box is already ticked, but there are no faceplates** | Untick it and tick it again. This can happen after an update. |
| "Saved value for faceplates is invalid" or "solid_panels is invalid" in Appearance | Left over from a switch that older versions had. It does no harm. To remove it for good, press **Reset** beside the skin's name, then pick your colours again. |

## Make it yours

| Setting | Where | What it does |
|---|---|---|
| **Colours** | Under the card, in Appearance | Ten colour sets for each skin, named after the panels first, then the neon and trim. With the faceplates on, the list shows a preview beside each name. |
| **Accent** | Under the card, in Appearance | Changes the trim. Uber has no trim: its emblem, rings and edges follow **Colours**. |
| **Blur behind panels** | Under the card, in Appearance | How frosted the panels are without the faceplates. With them on, it only affects Glass. |
| **Panel detail** | Plugins | Depth of the cuts and strength of the texture. 0 turns both off. |
| **Neon brightness** | Plugins | 0 turns the light off. |
| **Neon hue shift** | Plugins | Turns the light's colour, at rest and under the pointer separately. In Uber, the two sliders turn the two ends of the colour sweep. |

In the **Colours** list, each preview shows the neon at rest on the left, the panel colour and finish in the middle, and the neon under the pointer on the right. For Uber, the left end shows the outline colours and the right end the ring colours. The set in use has no preview.

![The open Colours list in all six skins, with a preview beside each name](docs/images/colour-list.png)

With the faceplates on, text colours are checked against the panels in all 60 colour sets, to at least 4.5:1.

## Good to know

- The skins are made for a normal full-size window. The large ribbon artwork only shows when the ribbon is wide enough to hold it.
- If your graphics card is busy, use **Faceplates, no animation** and **3D view background, no animation**.
- The plugin only changes how SolidCraft looks. It has no commands, asks for no permissions and never touches your designs.

## Licence

[MIT](LICENSE). The theme files started from SolidCraft's own Graphite theme (MIT or Apache-2.0).
