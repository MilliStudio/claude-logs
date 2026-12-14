# 2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Its images are in images\2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files\, shown or linked where they came. Private: never commit or share.

---

### Dani · 2026-12-14 17:30

can yuo make it so a tile can contain more than max 6 harvestables? would that be too much, if not how many max can there be?

---

### Claude · 2026-12-14 17:32

Yes. Six is only where the slider stops; nothing else in the game depends on it. When more are asked for than fit, the game already puts fewer on that tile.

**What sets the real limit** is the tile's size (about 3 × 3 m) and each kind's Distance between. I placed each kind on test tiles with your current sliders:

- **Puffball trees** (1.23 m apart): 7–8 fit. Asking for more adds nothing.
- **Cone trees** (1.56 m apart): only 5–6 fit, so they're already at their limit.
- **Flower bulbs** (0.78 m) and **pod stalks** (0.3 m): 20 fit easily.
- **Porous rocks and coal seams** always keep every rock, so they shrink to fit instead. At 12 to a tile, porous rocks come out about 80% of their size and coal seams about 70%.

**What more would cost:**

- **Drops:** each harvestable gives its full drops, so a tile with 12 gives twice what a tile with 6 gives.
- **Loading:** placing them takes up to about 50 ms a tile at 12 on this computer, and longer on a phone. This happens when the game loads and when you move the slider.
- **Drawing:** the game draws each harvestable separately. Your map has about 340 now, 200 of them porous rocks on 34 tiles. Twelve rocks per tile would add about 200 more for a phone to draw. I haven't measured how much that slows the phone.

**My recommendation is 12 as the new top.** Above that, the rocks get small, placing them slows down, and the trees have no room for more. The slider sets the average, so at 12 a tile gets 11 to 13.

**Q1.** Should I raise the top of the Per tile slider from 6 to 12 for every harvestable? I recommend yes. Before handing it over, I'd check the frame rate on your map with more rocks.

---

### Dani · 2026-12-14 17:33

make it 12 thanks

---

### Claude · 2026-12-14 17:33

Raising the top to 12 should take about 20–30 minutes, including the frame-rate check.

Your imports are committed. Now raising the slider's top to 12.

Now the edits: the slider's range, the comment in key.js, the README and a test.

Nothing else caps the number. Now the README.

Now the frame-rate check in a hidden browser, with every kind at 12.

---

### Dani · 2026-12-14 17:37

(sent while Claude was working) when you're done check for lag bugs in edit window and game

---

### Claude · 2026-12-14 17:37

I'll check both for lag once the change is done. First I'm writing the hidden-browser script.

Still setting up the lag test. Plants only show on green tiles, so I'm looking for a way to turn the whole map green in the test browser.

The test harness is nearly ready: it moves the sliders through the same channel the editor uses. Checking that channel's message format now.

The harness works. Running the game at your saved sliders first, then with every kind at 12.

Now the code changes in src/sizes.js.

Now the rocks' placing, keeping every rock where it stands today.

Now checking that the new code gives exactly the old places, and how much faster it is.

The new code gives exactly the old places in all 12,231 test cases. It runs about 4 times faster for trees and plants and about 2 times for rocks. Now timing the game's own cases at 12.

Still all the same. Rocks at 12 are down to about 0.44 s in Node. Profiling again for what's left.

Factoring the tile-shrinking step out of `mostThatFit()` so the rocks can use it too.

All 291 tests pass. Fixing one long comment line, then the final measurement in the game.

Final numbers are in, the same 1,039 things placed. Checking that the map editor doesn't use the placing code itself, then the version.

I raised the top of every Per tile slider from 6 to 12. That's v0.829.0, committed and pushed at 17:54. It took longer than the 20–30 minutes I estimated because the lag check found a bug that needed fixing.

First, I committed your two imports from M1 testing (09:34 and 09:42). They changed the grass colour to #72a064, Edge size to 1.5, the fruit drop size to 0.65, and the grass flower's and grass decoration's sizes.

**Lag check** (hidden browser on your graphics card, your map, every green tile showing):
- **Playing:** no lag. With every kind at 12, a frame takes about 6 ms, the same as at your saved sliders. This holds with the map editor open or closed, standing still or turning the camera.
- **The bug:** with Per tile at 12, each step of the slider froze the game and the map editor for up to 1.8 s. Loading also took 6.5 s. A tile asking for more than fits tried every lower number, one after another, at full effort.
- **The fix:** a tile now skips any number that can't fit, worked out from its area, and the rocks' placing math runs faster.
  - A slider step now pauses at most about 0.4 s. That's for porous rocks, on their 34 tiles.
  - Loading at 12 takes 3.5 s.
  - At your saved sliders, steps are under 60 ms, as before.
- **Nothing moved:** every harvestable stands exactly where it stood before. I checked this against the old code in over 12,000 cases, and your map placed the same 1,039 things. All 291 tests pass.

One limit: at 12, puffball trees still only fit 4–5 per tile and cone trees 5–6. To get more of those, lower their Distance between or their Hitbox.

M1 testing gets v0.829.0 when you press Update M1 testing.

---

### Dani · 2026-12-14 20:00

can you add a condition to activate or awaken events: tool level
the tally would show an icon of the tool (with the outline ring, as does any other tally). please don't do anything yet
1 explain what you understand needs to be done
2 is it possible to change tool appearance depending on its level? just as wayfinder has a dormant and active forms in one blender file
3 can you list possible code implications

---

### Claude · 2026-12-14 20:00

I'll look at how conditions, tallies, tool levels and the wayfinder's two forms work now, then answer.

Still reading the code for events, tallies, tool levels and the wayfinder's two forms; the answer comes next.

Found the tally code and the wayfinder's "waits for" tally, the closest precedent. Checking how waking and the editor's Needs box work.

I've read the code and haven't changed anything.

**1. What I understand**

- Today a lantern, a machine in pieces, a Guardian and a waypoint each have Needs in the map editor's pink box. Each need is a kind and a number. For example, the lantern on 4,-24 needs 2 small wheels, 1 large wheel and 300 fragments.
- You want a new kind of need: a tool at a level. For example, the lantern on 9,-3 would need 10 leaves and the rock pick at level 3.
- A tool need isn't delivered. The pick doesn't fly in and nothing leaves your bag. The game only checks it: once the pick is level 3 or higher, that line is done.
- Its tally line shows the tool's picture with a count.
- One correction: not every tally line has the outline today. Only key items have it, and so does the wayfinder's "waits for" icon. Resources such as water and leaves have none. The tool would get the key item outline, like those.

**2. Can a tool look different at each level?**

Yes.
- **How the wayfinder does it:** one .blend file holds both forms. An Empty named `dormant` holds the dormant pose, the import keeps both, and the game shows one or the other.
- **The tools today** are built in code, not in Blender.
- **The same way for tools:** one .blend file per tool, with Empties named `level-1`, `level-2` and so on, each holding that level's look.
  - A level without its own Empty uses the last one before it. With only `level-1` and `level-3`, level 4 looks like level 3.
  - One more Empty, `grip`, marks where the hand holds the tool, so the arms keep holding it right.
- **Where the look would show:** in her hand, in the row beside the kit, on the Level sign and in the forge window. The forge window could show the next level's look as the reward. The tally could show the needed level's look, so the player sees which tool to forge.
- Until you make a tool's .blend, the game keeps its code-built tool.
- The knife cuts with the same pose whatever its look, so a very different blade could look odd hooked round a stem.

**3. What it touches in the code**

- **The map file:** a tool need is written as one more line in the same Needs list, such as `pickLevel: 3`. The server's save check must accept it, from level 2 to 99.
- **The map editor's pink box:** a new "Add a tool level" button, with a tool and a level box. It takes one Undo step, like the others.
- **Waypoints that follow the one before:** today, "increases" raises each need by half. A tool level must be copied without increasing it. Otherwise level 2 becomes 3, then 4.5.
- **The Problems box:** a new warning when no forge on the map can raise the tool that high. For example, if the Rock Pick Forge is set up only to level 3 and a lantern needs level 4, the lantern can never wake.
- **The game:**
  - The four "has it all?" checks read the tool's level for these lines.
  - Deliveries skip them.
  - Max tools fulfils them, and Start over resets them.
- **The tally:** the tool picture already exists. It only needs the outline and the key item size.
- **Saves:** nothing new to save, since tool levels are saved already. Old saves load as they are.
- **Tool looks by level:** a new way to import tools (both import scripts), the model in her hand with its grip, and pictures drawn per level, redrawn when a tool levels up. Send to game works as for other models.
- **Lag:** none expected. A tally redraws only when it changes, and each picture is drawn once.
- **Also:** tests, the README, and a decision and feature text in Tessera Records after your yes.
- **Size:** the condition takes about 2–3 hours. The tool looks take about 2–3 more once you've modelled one tool.

**Questions**

Q1. What should the count show? I recommend your tool's level now over the level needed, such as **2/3**, the same format as the other lines. It shows **3/3** once met, even when the tool is higher.

Q2. When does the line count? I recommend when you come within delivery distance with the tool at that level, as with a delivery. Otherwise a lantern could wake the moment you claim the tool at a faraway forge, where you can't see it.

Q3. Which things get it? I recommend all four that have tallies: lanterns, machines in pieces, Guardians and waypoints. The apparatus's bottles and the forges' levels would not get it.

---

### Dani · 2026-12-14 20:08

i didn't understand any of your questions?

---

### Claude · 2026-12-14 20:08

Sorry, here they are again in plain words, each with an example.

**Q1. Which numbers show beside the tool's picture?**
Say a lantern needs the rock pick at level 3, and your pick is level 2. Other tally lines show what you have over what's needed, such as **40/40**. I recommend the tool line works the same way: it shows **2/3**. Once your pick reaches level 3, it shows **3/3** and the line is done.

**Q2. When does the lantern wake?**
Say you've already given the lantern all its leaves, and only the pick's level is missing. You walk to the Rock Pick Forge, far away, and forge the pick to level 3. I recommend the lantern doesn't wake yet. It wakes when you walk back to it, so you see it happen. Otherwise it would wake the moment you claim the pick, while you're far away and can't see it.

**Q3. Which things can need a tool level?**
I recommend everything that shows a tally: lanterns, machines in pieces, Guardians and waypoints. Two things would not get it: what the apparatus needs for each bottle, and what a forge needs for each level. Those are orders to make something, not waking.

---

### Dani · 2026-12-14 20:12

q1 no text, just like when the apparatus or forge need to be whole
q2 would it be troublesome to limit this new requirmeent to wayfinders for now, then add them to machines or lantern if needed later?
q3 i think q2 covers t hat

(sent while Claude was working) don't do anything yet, still discussing

---

### Claude · 2026-12-14 20:12

I haven't built anything. This is only the plan as it stands now.

Limiting it to wayfinders isn't troublesome. It's simpler, and adding it to machines or lanterns later is easy, because the check is written once.

**How it would work, given your answers:**
- It works like **Appears**, the setting that makes a waypoint wait until, say, the Iron Apparatus is whole.
- The wayfinder flies to its waypoint as usual. Over it, its tally shows only the tool's picture, with the outline and no numbers. The waypoint takes nothing yet.
- Once your tool reaches the level, the picture goes and the usual counts show. Then you deliver as normal.
- In the map editor, the waypoint's pink box gets a tool menu (none, pruning knife or rock pick) and a level box, under Appears.
- Since it's a setting of its own and not a line in Needs, it doesn't change when a waypoint copies and raises the needs of the one before it.
- The Problems box warns when no forge on the map can raise the tool that high.

Q1. A waypoint can wait for both a machine and a tool level. Which pictures should its tally show? I recommend both pictures, one above the other, each going away once it's met.

---

### Dani · 2026-12-14 20:17

q1 yes, each in one line, first line shows the item in which the one after depends on. for example, the tool needs the forge to be whole first, so it appears in the second line, with the forge in the first line. please let me know if that will require a ton of code to produce

---

### Claude · 2026-12-14 20:17

No, it doesn't need much code. A fixed order covers it: the **Appears** line always goes first, and the tool line second.

That order always matches what depends on what, because only a forge can hold a tool back. For example, with Appears set to the Rock Pick Forge and the rock pick needed at level 3:
1. Line 1 shows the forge. Once the forge is whole, that line goes and the tool moves up.
2. Line 2 shows the rock pick. Once the pick reaches level 3, the tally shows the usual counts.

When the two don't depend on each other, such as a lantern and the pruning knife, the Appears line still goes first.

The second line adds only a few lines to what I described. The whole feature is about 2–3 hours, with tests. The tool looks by level are separate and aren't included.

Should I build the tool level condition for wayfinders as described, and release it as a new version?

---

### Dani · 2026-12-14 20:18

can you list all the additions we agreed on first

---

### Claude · 2026-12-14 20:18

These are the additions we agreed on. Nothing is built yet.

**The tool level condition, for wayfinders only for now**
1. A waypoint can wait for a tool at a level: the pruning knife or the rock pick, at level 2 or higher.
2. The wayfinder still flies to that waypoint, but the waypoint takes no deliveries until your tool reaches that level.
3. Over the wayfinder, the tally shows the tool's picture with the outline, and no numbers. This works like the picture shown when a forge or the apparatus needs to be whole.
4. Once your tool reaches the level, the picture goes and the usual counts show. Then you deliver as normal.

**When the waypoint also waits for something to appear**
5. Each condition gets its own line in the tally.
6. The line for what the waypoint waits to appear always comes first, and the tool line second. For example, the Rock Pick Forge goes on line 1 and the rock pick on line 2.
7. Each line goes away once it's met, and the next one moves up.

**In the map editor**
8. The waypoint's pink box gets a tool menu (none, pruning knife or rock pick) and a level box, under Appears. Save writes them into the map.
9. When a waypoint copies and raises the needs of the one before it, the tool level stays as set. It's a setting of its own, not a line in Needs.
10. The Problems box warns when no forge on the map can raise the tool that high, or when the map has no forge for that tool.

**With every new version, as usual**
11. Tests, the README, a new version, and its commit and push.
12. Tessera Records: a decision and the wayfinder feature's text, once you've played it and said yes.

**Not included**
- Machines, lanterns and Guardians don't get the condition yet. We can add it later if needed.
- Tool looks that change with their level: possible, but kept separate.

---

### Dani · 2026-12-14 20:20

Tool looks that change with their level: possible, but kept separate.
why is it not included?

---

### Claude · 2026-12-14 20:20

I left it out for two reasons:
- You asked whether it was possible, not to build it.
- Additions to the game get discussed before building, and we hadn't discussed how it would work.

I recommend including it in the same version. Here's how it would work:

1. **One Blender file per tool** in the Tessera 3d folder, such as `rock-pick.blend` and `pruning-knife.blend`. A number at the end works as for your other models, and the newest file wins.
2. **One Empty per level** inside, named `level-1`, `level-2` and so on, each holding that level's look. A level without its own Empty uses the last one before it.
3. **One Empty named `grip`**, where the right hand holds the tool, so the arms keep holding it right at every level.
4. **Where the look shows:**
   - in her hand
   - in the row beside the kit
   - on the Level sign
   - in the forge window, which shows the next level's look as the reward
   - in the wayfinder's tally, which shows the needed level's look, so the player sees which tool to forge
5. **Until you make a tool's file,** the game keeps its own code-built tool, so nothing changes before then.
6. **Import models and Send to game** take the tool files like your other models.
7. **Testing:** I'll make a simple test file with two levels in the scratchpad to check it. Your own model then replaces it.

It adds about 2–3 hours, so both parts come to about 5 hours in all.

Should I build both the tool level condition for wayfinders and the tool looks by level, as listed, in one new version?

---

### Dani · 2026-12-14 20:22

all is correct, so all in one version please

---

### Claude · 2026-12-14 20:22

Building both in one version, about 5 hours. First I'll check the time and what's changed since v0.829.0.

Clean tree. Now reading how waypoints wait, show their tally and take deliveries.

Reading how the map file stores waypoints and how the Problems box checks them; then I'll start writing.

Now the picture side: how tally tokens, item pictures and model pictures are drawn.

No knife or pick files exist in your 3d folder yet, so nothing you have changes. Checking how the reference files for items are made, so the tools get ones to model over.

The character model already has `pruning-knife` and `rock-pick` pieces. Checking how the game uses them.

Plan is set. Checking the existing tests and every place the knife's and pick's pictures show.

I have what I need. Starting with the map file: a waypoint's new tool level, read into the game and checked by the Problems box.

I'll put the shared rules for a tool level in a small new module, so the game, the map editor and the server check it the same way.

Now the Problems box checks for a waypoint's tool level.

Now the server, which checks and writes the waypoint's tool level when you press Save.

Now the map editor. Reading where it loads and writes waypoints.

Adding the tool menu and level box to the waypoint's pink box.

Still in the map editor: making Move and Duplicate carry a waypoint's tool level.

Now the game. A waypoint gets its tool level, takes nothing until the tool is high enough, and its tally shows the tool.

Next, the tool looks by level. Checking how the game reads named parts in a model, such as a harvestable's forms.

Adding the per-level tool shapes and pictures to the item models module.

Now the game side of tool looks: reading the level parts from the model, and swapping the tool in her hand when its level changes.

Now the tool pictures: the row beside the kit, the Level sign, the forge's window, plaque and Claim button.

Making the reference files for the tools: each tool as the hand holds it, inside a `level-1` Empty, with a `grip` Empty.

Now the import: Blender keeps each `level-…` Empty with what's inside it (shown or hidden), the `grip`, and whatever is shown.

Next, the Blender add-on, so its Game check and name buttons know the tools' level Empties.

Add-on updated. Running the tests now to catch anything broken so far.

All 291 pass. Now writing tests for the new parts, starting with how existing tests build maps.

Writing the tests: the tool level's rules, the Problems box checks, and which look each level takes.

Tests pass. Next, the hidden-browser check on a scratch copy of the trial on port 4891, with its own models folder. Setting up the copy and reading the game's test hooks.

The scratch copy is starting on port 4891. Next I'll write a small hidden-browser helper for the checks.

Reference files made: each tool inside `level-1`, with a `grip`. Now I'll make test tool files in Blender with three different levels, to check the import and the game.

Test files made. Now running Import models on the copy, exporting them into the copy's own models folder.

Import works: the hidden `level-3` came through, and the hidden background was left out. Now checking the game and the map editor in the hidden browser. Looking for the editor's test hooks first.

I'll add one test hook to the game, so a check can read which look each tool wears.

Editor box works so far; the Problems box names the too-high level. Fixing my script's Undo call and running again.

The editor checks work, and the Problems box rightly flags a waypoint that raises its own forge. But the Save didn't write the tool level, so I'm checking what the editor's save hook does.

Save writes both into the map file, the tool level before Appears. Now the game check: the tally lines, deliveries held back, and Max tools.

The tutorial box covers the tally in that picture. I'll close the tutorial and take close-ups of the tally and the tool pictures.

The tally and the row beside the kit check out. In the hand, the player faces away from the camera, so I'm turning the camera round to see the tool.

Walking her toward the camera turns her to face it; then the Try runs.

Taking close-ups of the tool in the hand at levels 1 and 5.

The Blender add-on's Game check works on the test files: it names the three looks and which levels use each. Running the full test suite now.

293 tests pass. Now the README.

Writing the README entries for the new waypoint condition and the tool looks.

Now the README edits, as exact replacements.

Adding the tools' modelling notes to model-references/README.md, then the version bump and commit.

Pushed. Stopping the scratch copy's server now.

I built v0.830.0, tested it, committed it at 20:49 and pushed it.

**What's new**
- **Tool level on a waypoint.** The waypoint's pink box has a new **Tool level** row under Appears: pick the pruning knife or the rock pick, then a level from 2 up.
  - The wayfinder still comes to the waypoint. The waypoint takes no deliveries until the tool reaches that level.
  - Until then, the tally shows the tool's picture with the key item outline and no numbers. When the waypoint also has Appears, the forge (or whatever it waits for) shows on the first line and the tool on the second. Each line goes once it's met.
  - Follows and Increase never change the tool level.
  - The Problems box warns when the level can't be reached: the map has no forge for that tool, or the forge's levels stop too low. For example, if a waypoint on -6,-9 asked for a knife level, Problems would flag it: that waypoint's chain raises the knife forge on 18,-3, so it would come before any forging.
- **Tool looks by level.** Make one file per tool in `Tessera\3d`: `pruning-knife01.blend` and `rock-pick01.blend`.
  - Put each level's parts inside an Empty named `level-1`, `level-3` and so on. A level without its own Empty uses the one before it.
  - Parts outside the Empties show at every level.
  - An Empty named `grip` marks where the hand holds the tool.
  - Model over the reference files in `model-references/items/`. They now have the handle up, with `level-1` and `grip` already in them.
  - Until you make these files, the game keeps its own tools.

**What I checked**
- On a copy, with test tools of my own: each level showed its own look in the hand, beside the kit and in the tally.
- The two tally lines appeared in the right order and went away when met.
- Waypoints took no deliveries until the tool reached the level, then took them.
- The map editor's Save wrote the setting, and Undo took back each change.
- Blender's Game check read the test files correctly.
- All 293 tests pass, and your trial loads without errors.

**To do on your side**
1. Press **Update M1 testing**.
2. Restart Blender to get add-on 1.24.0, which lists which levels use which look.

The Tessera Records entries (the decision and the feature text) wait until you've played it and said yes.

---

### Dani · 2026-12-14 20:59

the wayfinder wings are still not moving correctly

---

### Claude · 2026-12-14 20:59

Looking into the wings now: first what the code does with your model's wings, then the model itself.

Your newest file is wayfinder08.blend, saved at 20:58, and M1 testing has its export from the same minute. Reading what's in it.

---

### Dani · 2026-12-14 20:59

(sent while Claude was working) the wings sink into the body when it's activating

---

### Claude · 2026-12-14 20:59

Noted: the wings sink into the body as it wakes. Reading the .blend to see how its wings are set up.

Recreating the wake in the hidden browser, slowed to a fifth of its pace, with your model as the game reads it now.

The player stands on the bird and hides it. I'll use the scratch copy with your model and a camera aimed at the bird, so the shots show the wings up close.

The player stood in the way, so I'm hiding her from these close-ups and taking them again.

Send to game doesn't stop on red lines, so the stronger wing-spread line won't block you.

Making the add-on changes now (version 1.25.0).

The new checks name the reference copy and the missing wing-spread. The copy with a wing-spread passes, at a 96° turn (the test of 13 December had 97°). Now watching that copy wake in the game.

Stopping the scratch server, then putting the before and after shots side by side for you.

I found the cause: the problem is in your Blender file, not the game's code. Your wayfinder08.blend has two problems:

- **No wing-spread.** Without one, the game turns the wings round its own built-in hinge. That hinge fits the game's own bird. Your wings end up flat against the body as it wakes, half inside it, cog too.
- **A copy of the reference file is inside it.** body.002, wing.002, cog.002 and cog-light.002 go into the game together with your pieces. So the bird has a second pair of red legs, and the game's own wing and body are drawn on top of yours. The copy is also why Game check said the bird is over its triangle budget: 10,308 triangles in the file, 918 without it.

On a test copy of your file, I deleted the reference copy and added a wing-spread laid flat out to the sides, swept back, as in your pictures of 13 December. The wings then spread clear of the body. The comparison is here: C:\Users\someo\AppData\Local\Temp\claude\s\356467550996\scratchpad\wings-compare.png

**To fix it in Blender:**
1. In the Outliner, right-click **body.002** and choose **Delete Hierarchy**. Then select **wing.002, cog.002, cog-light.002, mirror-wing, mirror-cog** and **mirror-cog-light**, and press X to delete them.
2. Click **wing**, press **Alt+D**, then right-click so the copy stays in place. Press **F2**, name it **wing-spread**, then press **R** and turn it until it lies the way the open wing should. Don't scale it or move it.
3. Press **Game check**, then **Send to game**.

Game check used to mention the missing wing-spread only as a grey note, and it didn't notice the reference copy at all. In v0.831.0, both are red lines, and the wing-spread line gives the steps above. To get it, press **Update M1 testing**, then restart Blender for add-on 1.25.0.

![Claude's image 001](<../images/2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files/001 Claude to Dani.png>)

---

### Dani · 2026-12-14 21:33

Delete Hierarch
that will delete the objects themselves

---

### Claude · 2026-12-14 21:33

Checking exactly what Delete Hierarchy would remove, and whether you can keep the reference copy as a guide without the game drawing it.

Yes, that's what I meant: it deletes body.002 and the two objects inside it, Mesh_0 and Mesh_1. Those three are only the reference file's copy of the game's own bird body.

None of your objects go with them:
- Your body is a separate group: **body**, with body.001, the beak, eyes, legs, toes and tail inside it. Delete Hierarchy on body.002 doesn't touch it.
- Mesh_0 and Mesh_1 share no mesh with any of your objects. I checked in the file: each is used once.

If you'd rather keep the reference copy in the file as a guide, hiding it isn't enough. The game reads a wayfinder's pieces by their names, hidden or not. Rename the four instead (**ref-body**, **ref-wing**, **ref-cog**, **ref-cog-light**); Import models then leaves them out, and Game check stops flagging them.

I'd still delete them: the reference file stays in model-references/, so you can import it again any time.

---

### Dani · 2026-12-14 21:34

why are the original files getting sent when they're hidden

---

### Claude · 2026-12-14 21:35

It's on purpose: for the wayfinder (and the character and the lantern), the game takes each part by its name, shown or hidden. You hide whole collections while you work, and the game still needs what's in them. Right now your **dormant** collection is hidden as well as **originial**. If hidden meant "left out", the dormant pose would vanish from the game. Your lantern's pod went missing that way once, in lantern09, which is why named parts go in hidden or not.

The copies in **originial** have the same names as your parts, plus Blender's ending: body.002 counts as body, and wing.002 as wing. So the game takes them as part of your bird.

Q1: Should a collection you untick with its checkbox in the Outliner (not the eye) stay out of the game? I recommend yes. Then you could keep **originial** in the file, unticked, and hiding with the eye would still work as it does now.

---

### Dani · 2026-12-14 21:37

i deleted it
q1 no
the model's wings still sink into the body

![Dani's image 002](<../images/2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files/002 Dani.png>)

![Dani's image 003](<../images/2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files/003 Dani.png>)

---

### Claude · 2026-12-14 21:37

Checking your newest file and what M1 testing got from it.

Now the code that works out the spread from the wing's own shape.

Testing on the scratch copy with your model as you sent it at 21:35 (no wing-spread).

The game now works out a 95.5° turn for your wing by itself, the same as the wing-spread I made in Blender for the test (95.6°). Looking at the shots.

A file with its own wing-spread still uses its own (own: true). Now I'm changing Game check's line to match: a missing wing-spread is no longer a red line.

Now the README, then checking the add-on on your current file.

Your current file now passes Game check with "Nothing to fix". Checking your running trial loads the new code with your model, then committing.

I fixed it in v0.832.0, committed at 21:41 and pushed. The wings sank because your file still has no wing-spread. Without one, the game turned your wing round its own built-in hinge, which only fits the game's own bird.

Now, when a model's wing has no wing-spread, the game spreads it by itself the way your pictures of 13 December show: flat, out to the sides, swept back, with the cogs on top. If you add a wing-spread later, your pose wins.

I tested it on a copy of the trial with your 21:35 file: as the bird woke, the wings spread clear of the body. Your running trial already loads the new code with your model. Before and after: C:\Users\someo\AppData\Local\Temp\claude\s\356467550996\scratchpad\wings-fixed.png

To see it in M1 testing, press **Update M1 testing**: it's still on v0.830.0. Then restart Blender to get add-on 1.26.0. Game check on your current file then says "Nothing to fix", and it notes that the game lays the wings out itself.

I chose how far the wings sweep back: 25°. The number is in src/key.js, with no slider.

![Claude's image 004](<../images/2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files/004 Claude to Dani.png>)

---

### Dani · 2026-12-14 23:07

the problem isn't wing spread it's the joints. the cog origin neets to be  at the top side of the object, so that the cog doesn't dig into the body when the wayfiner moves it

---

### Claude · 2026-12-14 23:08

Checking where the wing's and cog's origins sit in your wayfinder08 file, so I can see which point the game turns the wing round.

Now the code change: a hinge at the cog's top edge, used for both your own wing-spread and the game's layout.

Testing the new hinge on the trial's copy with your 21:35 model.

Dani's Saves changed key.js and planet-plan.js while I worked. They go into this version, as usual. Starting the test copy now.

Halfway through the wake, the cogs now swing out from the body instead of into it. Checking the fully spread pose next.

The cog now folds out like a lid and lies flat at the shoulder, clear of the body. Making a before/after picture.

With a hand-made wing-spread, the wing still ends exactly in that pose. Only the swing on the way there changed. Now the add-on's Game check lines.

Add-on checks pass on your file ("Nothing to fix"). Now the README.

Still updating the README, then I'll raise the version, run the tests and commit.

Tests pass (293/293) and your running trial loads it without errors. Committing v0.833.0.

You were right: the cause was the joint, not the spread. I fixed it in v0.833.0, committed at 23:16 and pushed.

The game turned the wing and cog round the wing's origin, which in your file sits in the cog's middle. So as the wing rose, the cog's lower half swung into the body. Now the game swings them round the cog's top edge, on the body's side. The cog folds out like a lid on a hinge, and the spread wings lie flat at the shoulders, clear of the body. I tested it on a copy of the trial with your 21:35 file, and your running trial already shows it.

Before and after: C:\Users\someo\AppData\Local\Temp\claude\s\356467550996\scratchpad\hinge-fixed.png

**Don't move the cog's origin in Blender.** The cog spins round its origin, so it has to stay in the middle, or the cog wobbles. The game finds the top edge by itself. Game check now says so, and on your file it says "Nothing to fix".

To see it in M1 testing, press **Update M1 testing**, then restart Blender for add-on 1.27.0.

Your Saves made while I worked are in this version too: Forge to next level at 40 s, the flower bulbs' sliders, and -1,-19 now waits for the rock pick's level 2.

![Claude's image 005](<../images/2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files/005 Claude to Dani.png>)

---

### Dani · 2026-12-14 23:30

there is no wing transition animation for when the wayfinger swaps models between active and dormant. the wings are tilted and flatter when dormant. it's a rouch sudden change when all of a sudden it's above ground and wings at 90 degrees

---

### Claude · 2026-12-14 23:32

Your dormant pose is the same pieces as the standing bird, moved and turned, so the game can move each piece from its dormant place to its standing place. Checking how the exported file names them.

Plan: as the bird wakes, the game moves its body, wings and cogs from where your dormant pose has them to where they stand. As it settles on its next waypoint, it moves them back. Writing it now.

Now the game code.

The getting-up and sitting-down both run on the test copy. Checking the pictures, starting with whether the first frame matches your dormant pose.

Getting up looks right: frame 0 matches the dormant pose, then the body rises and the wings come up to the side. Now sitting down on landing.

Sitting down matches too: the last step before the swap looks the same as the dormant pose. Now the add-on's Game check line, then the README and the version.

The Game check catches both problems: a missing copy and a copy at another scale. Now the README.

Tests pass (293/293), and your running trial finds the body, wing and cog copies in your 23:27 model with no errors. Committing v0.834.0.

I fixed it in v0.834.0, committed at 23:39 and pushed. The wayfinder now gets up out of its dormant pose instead of swapping at once.

- **Waking:** the body rises, and the wings come up from tilted to the sides, over the first 0.4 of the wake (about half a second). Then the wings spread as before. The first frame matches your dormant pose exactly, so there's no jump.
- **Landing on its next waypoint:** it sits back down as its light flickers out (0.6 s), then shows the dormant pose with no jump.

This works because the pieces in your dormant pose are copies of the standing ones (body.003, wing.001, cog.001). The game moves each standing piece from where its copy lies. Game check (add-on 1.28.0) lists which pieces it moves. If a dormant copy is missing or scaled differently, that piece still jumps, and Game check says so.

One thing you'll notice: your dormant pose has no legs. As it gets up, the standing legs rise out of the ground under the body.

I made two choices you can change:
- **Timing:** 0.4 of the wake is my number. It's `DEMO_BIRD_STANDS_UP` in src/key.js, with no slider.
- **When it sits down:** it happens while the light flickers out, so it looks like it's powering down.

Pictures (I filmed the sitting down with the flicker slowed to 8 s so it shows):
- Getting up: C:\Users\someo\AppData\Local\Temp\claude\s\356467550996\scratchpad\stand-up.png
- Sitting down: C:\Users\someo\AppData\Local\Temp\claude\s\356467550996\scratchpad\sit-down.png

Your running trial already shows it with your 23:27 model. For M1 testing, press **Update M1 testing**, then restart Blender for add-on 1.28.0.

![Claude's image 006](<../images/2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files/006 Claude to Dani.png>)

![Claude's image 007](<../images/2026-12-14 M1 tool levels, the wayfinder's wings and items in harvestables' files/007 Claude to Dani.png>)

---

### Dani · 2026-12-15 00:21

can you make the resource models contained in their harvestable;s file? for example, fruit's model would be saved inside flower-bulbs file. that way edits don't need to be applied in multiple files

---

### Claude · 2026-12-15 00:21

Looking at how the game maps each harvestable to the items it drops, and how the importer finds each model's file, so I can work out how this would fit.

Building it now. First the list of which harvestable's file can hold which items, with a test.

Now the Blender export script: it exports the named item on its own, at the origin, and leaves it out of the harvestable.

Now the importer: it passes each harvestable's items to Blender, saves the ones it finds, and skips an item's own file when the harvestable's file holds it.

The order was backwards: fruit1.blend went first. Fixing the sort and running it again.

Right order now: the bulbs file goes first, its fruit becomes fruit.glb, and fruit1.blend is passed over. Checking the exported fruit against the one from fruit1.blend.

Centred: the fruit's box now runs evenly either side of the middle. Now the add-on: the item's name as a Names button, and Game check lines in both files.

Every file came out the same as M1 testing's, apart from Blender's own mesh numbering (Plane.002 against Plane.003), which the importer already varied before this change. Now the README.

Tests pass (294/294). Your Saves changed key.js and planet-plan.js again while I worked; checking what they changed before committing.

Done in v0.835.0, committed at 00:29 and pushed. A harvestable's file can now hold the models of what it drops.

**How to use it:** in your flower-bulbs file, name one object `fruit`. The Names panel in Blender now has a fruit button. Import models and Send to game then also save that object as the fruit's model. They centre it and keep its turn and size as it is in your file. It isn't drawn as part of the plant unless it sits inside a form. Once the bulbs file has a fruit, fruit1.blend is skipped, and the import report says so.

I'd name one of your hidden bulbs. They all share one shape, so editing any bulb's shape changes the fruit too.

It works for every harvestable:

| Harvestable's file | Item names |
|---|---|
| arching flower | `flower-petal`, `nectar` |
| porous rock | `porous-rock-fragment`, `water-drop` |
| puffball tree | `fresh-leaf`, `tree-sap` |
| cone trees | `pine-cone`, `tree-bark` |
| pod stalks | `seed` |
| coal seam | `lump-of-coal` |
| ladder vine clump | `ladder-vine-sprout` |
| lantern | `lantern-pod` |

Game check says which items the file holds. In an item's own file, such as fruit1.blend, it says which harvestable file can take its place.

**One side effect:** the fruit takes the bulb's size, which is about a fifth smaller than fruit1's (0.04 against 0.049). The drop size slider in the flower bulbs' box can make up for it.

I tested it on a copy of your flower-bulbs4.blend with one bulb named fruit. fruit.glb came from it, turned as fruit1's fruit is, and flower-bulbs.glb came out byte for byte the same. Your own files aren't changed, so the game keeps using fruit1.blend until you name a fruit.

To use it, press **Update M1 testing**, then restart Blender for add-on 1.29.0.

Your Saves are in this version too: the flower bulbs' sliders, the herbs' place and the grass decoration's size.

---

### Dani · 2026-12-15 00:31

thanks. we can close, add 4 work hours to tr. any records?

---

### Claude · 2026-12-15 00:32

Closing up: I'll add the hours, update HISTORY.md and the status, save the session text and pictures, then list the records I'd propose. First, how hours and records are entered.

Adding the HISTORY.md entry and the status now. Then I'll save the session text and pictures.

Now writing the HISTORY.md entry.

M1 testing is already at v0.834.0, so Dani updated it. Correcting that line, then the status in CLAUDE.md.

Status and history are written. Now the hours record for 14 December in the Bring in file.

Looking up the Tessera Records features on waypoints and tools, so the proposed records name the right places.

Finding the Tessera Records tables for decisions and features, so the proposals point at the right records.

Writing the close now: checking the tool-level details so the proposed records are accurate.

Here are the Tessera Records entries I propose. None are entered yet; they wait for your yes.

**1. New decision: A waypoint can wait for a tool's level**
Filed with the wayfinder decisions. M1 M2 M3, 14 December 2026, decided by Dani.
- **Decision:** A level designer can set a waypoint to wait for the pruning knife or the rock pick to reach a level, from 2 up.
  - Its wayfinder still flies to it once the waypoint before it is done. But the waypoint takes nothing until the player's tool has that level.
  - Until then, its tally shows the tool in a key item's outline, with no words and no count. This works the same way as a waypoint that waits for a forge to be whole.
  - A waypoint that also waits to appear shows two lines. What brings it is on the first line and the tool is on the second. Example: the Rock Pick Forge whole, then the rock pick.
  - For now, only waypoints can wait for a tool's level. Machines and lanterns can get this later if they need it.
- **Why** (my proposal, please check): It ties the way forward to forging the tools up, so a new level opens new places as well as bigger harvests. The tool in the tally shows the player what to forge without any words.

**2. New decision: A tool's look changes with its level**
Filed with the tool decisions. M1 M2 M3, 14 December 2026, decided by Dani.
- **Decision:** Each level of the pruning knife and the rock pick can have its own look. A level with no look of its own takes the look of the level below it.
- **Why** (my proposal): The player sees the tool get stronger with each forging.

**3. Lines added to features.** These are additions, not decisions.
- **Unlock with a floating object**, after "An open waypoint with no wayfinder calls the nearest free one.":
  "A waypoint can also wait for a tool's level (see Upgrade a tool). It takes nothing until the player's tool has that level. Until then, its tally shows the tool, with a key item's outline and no count. Where it also waits to appear, what brings it shows first and the tool below it."
- **Show a tally**, after "Each line has a count … and a token beside it.":
  "A waypoint that waits before it takes anything has a line with a token and no count: what brings it, or the tool at the level it waits for (see Unlock with a floating object)."
- **Upgrade a tool**, after "each level needs its own items.":
  "Each level can have its own look. Some waypoints wait until a tool reaches a level (see Unlock with a floating object)."

**4. Nothing for these:**
- The wayfinder's wings, hinge, and getting up and sitting down. Same as your "skip the tr" on 13 December.
- Per tile up to 12, and items kept in their harvestable's file. Both are trial tools.

Now committing, saving the session text and making the picture book.

---

Closed on 15 December 2026 at about 00:45: v0.829.0 to v0.835.0 (Per tile up to 12; a waypoint that waits for a tool's level, and tools' looks by level; the wayfinder model's wings and cogs swinging round the cog's top edge, getting up from its dormant pose and sitting back down; items' models kept in their harvestable's file). 4 hours for 14 December in the Bring in file. Tessera Records entries proposed, waiting for Dani's yes. M1 testing at v0.834.0 until Dani presses Update M1 testing; Blender needs a restart for add-on 1.29.0.
