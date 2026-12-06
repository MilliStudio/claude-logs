# 2026-12-06 M1 things on pedestal tiles

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Its images are in images\2026-12-06 M1 things on pedestal tiles\, shown or linked where they came. Private: never commit or share.

---

### Dani · 2026-12-06 14:28

the pedestal tile should work like the stump tile and be able to have thingss pllaced on it. and please remove the block in the middle. i highlighted it in the image.

![Dani's image 001](<../images/2026-12-06 M1 things on pedestal tiles/001 Dani.png>)

---

### Claude · 2026-12-06 14:28

Reading how tree stumps carry things, so the pedestal can do the same. Next I'll find every place the stump's carrying shows up (editor, map checks, heights, blocking).

This touches the game, the map editor, the map's drawing rules and the reference file: about an hour's work. Reading the editor's stump handling now.

I've read all the stump code. Now making the changes: the pedestal loses its block, and a waypoint or machine can stand on its floor, as on a stump.

Now the drawing's parser: a new `baseOfChar()` beside `pathOfChar()`, used by the game's cells.

Now the map editor's stump handling, made to cover pedestal tiles too.

Now the editor's map drawing (src/island-look.js): reading the stump-or-pedestal under a thing, and the pedestal drawn without its block.

Now dropping the block from the editor's pedestal drawing.

Now the game itself (src/planet.js): the renames first, then the pedestal carrying a thing.

Splitting the pedestal's height lookup so machine parts can use it, without the block.

Game side is in. Checking how Play from here and Transport place the player, since a pedestal's middle may now hold a machine.

Updating the stump test to the new names and adding a test for things on a pedestal.

Unit tests pass. Now testing in the hidden browser; finding the harness the pedestal session used.

Running the test on the trial in the hidden browser (read only: the map changes go only to that browser).

The numbers look right: the waypoint pedestal's floor is 0.45 m right across its middle (no block), and both machines stand 0.45 m up on the floor. Looking at the pictures.

The machines and waypoint pedestals work in the game; bare pedestals now show no block (left of the first picture). Next: a wayfinder sitting on a pedestal waypoint, then the map editor.

Everything in the editor works but my turn step: `turnPath` hook didn't turn the pedestal. Checking which function the forward button calls for things.

The block is gone, and the wayfinder sits on the floor. Next I'll run the full tests.

Only the version check fails, as expected before the commit. Now the reference file. I'll check the earlier session's script for making it.

Now I'll make the pedestal reference file again, with the models folder blocked.

40 fewer triangles, the block's. Next I'll copy it in and find the README passages that mention the pedestal and stumps.

Now the model-references README and any other old names.

Everything is mine and ready. Next I'll commit, label and push.

Pushed. Next I'll check when this session started, for the handover.

Pedestal tiles now work like tree stumps, and the block in the middle is gone. This is v0.762.0, saved and pushed.

**What changed**
- **A waypoint or a machine can stand on a pedestal.** It stands in the middle of the floor, 0.45 m up. In the map editor it works as on a stump: double-click a waypoint or machine onto a pedestal, or put a pedestal under one. The right button removes the thing first and leaves the pedestal.
- **The floor is bare.** You can stand anywhere on it at 0.45 m.
- **The reference file for Blender is made again** without the block: [pedestal-tile.glb](model-references/pedestal-tile.glb).

**My choices**
- **A machine on a pedestal blocks only its own place.** You can walk up onto the floor beside it to deliver. A stump with a machine still blocks its whole top, because a stump is so narrow.
- **The forward button turns the thing, not the pedestal,** while the pedestal carries something.
- **The stump and pedestal tools swap one for the other** under a thing.

**Tested** on your trial in the hidden browser, without saving anything:
- The Iron Apparatus on a pedestal came together and opened its window while I stood on the floor beside it.
- The wayfinder sits on the pedestal waypoint.
- All 264 tests pass.

You haven't played it yet.

Pictures:
- C:\Users\someo\AppData\Local\Temp\claude\s\478262716419\scratchpad\beside-bird-on-pedestal.png
- C:\Users\someo\AppData\Local\Temp\claude\s\478262716419\scratchpad\iron-together.png
- C:\Users\someo\AppData\Local\Temp\claude\s\478262716419\scratchpad\editor-pedestal-things.png

To get it in M1 testing, press Update M1 testing. The work took about 20 minutes (14:28–14:50).

![Claude's image 002](<../images/2026-12-06 M1 things on pedestal tiles/002 Claude to Dani.png>)

![Claude's image 003](<../images/2026-12-06 M1 things on pedestal tiles/003 Claude to Dani.png>)

![Claude's image 004](<../images/2026-12-06 M1 things on pedestal tiles/004 Claude to Dani.png>)

---

### Dani · 2026-12-06 15:26

thanks. tr and we close

---

### Claude · 2026-12-06 15:26

Next I'll read the pedestal records as they stand now.

Here are the records I propose:

**1. Rock Pedestal** (asset, M1): its description, new text:
> A stone dais that fills a tile, a step above the ground, with two steps up to it on one side between two short posts, and four diamonds on its floor. It is walked on, each part at its own height; the posts block the way. A waypoint or a machine can stand in the middle of its floor, and the player can still walk onto the dais beside it.

This removes "and a stone block in its middle facing the steps."

**2. Restore a machine in pieces** (feature, version 18). The sentences about the stump become:
> A machine can stand on a tree stump or a pedestal tile. A stump then can't be climbed, and the player delivers from beside it; in pieces, the parts that fit lie on the stump's top, the rest on the ground round it. On a pedestal tile, the player can walk up onto the dais beside the machine; in pieces, each part lies on whatever part of the dais is under it.

**3. Unlock with a floating object** (feature, version 17):
> A waypoint can stand on a tree stump or a pedestal tile: its wayfinder sits on its top, and the player can still climb onto it.

There is no decision, because these are additions, as the stump's were.

Q1: Shall I enter all three as written? I recommend yes. After that, I'll save the session's text and pictures and close.

---

### Dani · 2026-12-06 21:41

yes thanks and we close

---

### Claude · 2026-12-06 21:41

Entered. Next I'll check whether Tessera DOCS printed the change.

The app printed the change into four DOCS files. Next I'll commit and push them.

Now the session's text and pictures. I'll check how the two scripts are run.

Next I'll update the handover's Tessera Records line and the closing time.

---

Closed. v0.762.0 (things on pedestal tiles, the block removed) is pushed; the handover in tessera-m1's CLAUDE.md is updated. Tessera Records: the Rock Pedestal, Restore a machine in pieces version 18 and Unlock with a floating object version 17 (Dani: "yes thanks and we close").
