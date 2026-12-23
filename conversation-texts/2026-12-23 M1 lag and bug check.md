# M1 lag and bug check

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Private: never commit or share.

---

### Dani · 2026-12-23 16:46

can you do a lag and bug check on the game

---

### Claude · 2026-12-23 16:46

A lag and bug check on a 24,000-line game is a big job, probably an hour or two. I'll start by reading where the last session ended.

---

### Dani · 2026-12-23 16:46

(sent while Claude was working) don't do anything jusst check

---

### Claude · 2026-12-23 16:47

Understood: I'll only check and report. No changes, versions or commits.

A harness from the 15 December lag session exists. I'll copy it to this session's scratchpad and look at the measuring steps it used.

The helper scripts it used are gone, so I'll write my own. First, the game's test hooks.

The hooks give me what I need. Before opening the game in a hidden browser, I'll make sure loading it writes nothing to disk on its own.

Loading the game only reads; files are written only when a Save or Copies button is pressed. Next: the tests, a syntax check, and which version M1 testing runs.

300 of 300 tests pass, and both big files parse. M1 testing runs v0.863.0. Now the map's own Problems check, on both maps.

I have what I need. I'll copy the harness to this session's scratchpad (own port and profile), adding a garbage-collect step and exact memory readings so leaks show.

The run takes about four minutes: load, standing, waking every lantern, turning the camera, walking, the map editor open, six live map builds, the item buttons, then a minute left alone.

The hook names the flower's look differently; I'll run it again without that filter.

While that runs (about four minutes), a light check that won't disturb the timing: names defined twice in the game's test hooks, where the second silently replaces the first.

While the measurement runs, a look at the costliest function per frame, `placeShown`:

While the M1 testing run finishes, a look at the freeze Dani reported on 15 December (Send to game from Blender, then switching screens), which no one has explained yet. First, how the page reloads.

The code is clean: of 26,000 lines, the checker finds one misspelled name, the `walls` key written twice, two loops to read, and 104 unused names. Looking at each:

The two loops and the server's pattern are fine as written. Now `undo` in the editor's hooks:

While the sweep runs, the unused names. Most are leftovers, but a value worked out and then never used can mean a step was forgotten.

Most are rule numbers the game reads through its sliders instead, so they're harmless. I'll read the few unused values inside game code, where a forgotten step would show.

I wrote that file one folder too high by mistake; removing it and writing it in the scratchpad.

The test is ready. It needs the graphics card to itself, so I'll wait for the sweep to finish first.

The two scripts declare the same helper names; I'll wrap the second in its own scope and run it again.

Everything is closed: the hidden Chromes are gone, and the project folder is as I found it, with no file changed. Checking how long the work took, as the rules ask:

I only checked; nothing in the game was changed. It took about 45 minutes, less than the hour or two I guessed. I compared against the lag checks of 12 and 15 December in HISTORY.md.

**Lag** (the trial at v0.864.0 and M1 testing at v0.863.0, on your graphics card at your screen size)

- **Playing is smooth.** Standing, walking, turning the camera and with the map editor open, the game ran at 180–430 frames a second, with no slow frames.
- **Nothing builds up.** Memory and the shapes on the graphics card stayed level over six map edits and a minute left alone. So the game won't get slower the longer it runs.
- **Only the freezes we already knew about are left:**
  - A reload freezes the game for about 2 s. With the map editor open, a second freeze of 0.7 s follows.
  - Each map change in the editor freezes it for about 0.9 s.
  - Opening the map editor the first time freezes it for about 0.9 s.
- **Send to game:** it reloads both M1 testing and the trial, but that doesn't double the freeze, because the game behind waits its turn. A game hidden behind Blender reloads in the background and stands still only 0.6 s when you come back. So the freeze you saw on 15 December was most likely the reload itself, with the game's window in view.
- **On a phone-speed processor,** play holds 30 frames a second. But the game freezes for about 7 s while it starts, and waking a lantern stutters a little. I couldn't test a real phone's graphics.
- **Four sliders hold the game 0.5–1.4 s when moved:** Porous rocks' Distance between, Per tile and Hitbox, and Film-camera colours. This happens only while tuning.

**Bugs**

- **No errors anywhere.** All 300 tests pass. Nothing went wrong in loading, playing, waking lanterns, the map editor and its edits, or the item buttons. Every one of the 555 sliders went to both ends without an error, and all 19 Try buttons ran. The map has no errors under Problems.
- **The code checker found two small mistakes,** both in the test hooks, not in play:
  1. `planet.walls` is written twice, and the old one replaces the new one, so tests can't read a wall's ends or doorway ([planet.js:25670](src/planet.js#L25670)).
  2. `editor.undo` is the Undo button, not the undo itself ([editor.js:5772](src/editor.js#L5772)).
- **Crack scan:** with every tile raised, I scanned all 3,978 tile edges for narrow drops like the ones fixed on 21 December.
  - **Beside the walls around 3,-15 and 3,-17:** 5 gaps, 18–28 cm wide and 1–3 m deep. I walked the player across each one both ways, and she never dropped in.
  - **Along the secret tiles on 10,-4 and 14,-2 to 14,-1:** slits 2–10 cm wide and 1–3 m deep. They are the same kind the 21 December fix closed for walls, but the fix didn't cover secret tiles. She didn't drop in there either, and that part of your map is walled off for now.
- **The graphics card warns about the outline glow's blur.** The warning is harmless.

**My recommendation:** nothing is urgent. Two things are worth doing when it suits you:
1. Fix the two test-hook mistakes and close the secret tiles' slits. Both jobs are small and safe.
2. If the freeze after Send to game still bothers you, swap in the changed model without reloading the page. That would remove the 2 s freeze, but it's a bigger job.

Do you want me to fix the two test-hook mistakes and close the secret tiles' slits, as one new version?

---

### Dani · 2026-12-23 18:43

ok go

---

### Claude · 2026-12-23 18:43

This is a small job: about 30–60 minutes for the fixes, tests and the new version.

Fixing now. The two test-hook mistakes are simple. I'm reading how secret tiles stand, so I can close their slits the way the 21 December fix closed the ones beside walls.

I'm finding the README's part on secret tiles, to add the fix there.

Making the three changes now.

Now the duplicate `walls` hook: I'm merging the two into one, so tests get every field.

The tests pass. I'm running the crack scan again in the hidden browser to see that the slits are closed.

While the scan runs, I'm updating the README.

The scan takes several minutes. I'll wait for it to finish.

The fixes are in and all 300 tests pass. The undo hook works now. The crack scan is running again to confirm the secret tiles' slits are closed. I'll commit as soon as it finishes.

Three parts of the scan stopped on an error. I'm checking whether my change caused it.

The secret tiles' slits are closed: the scan finds none there now. The five gaps beside the walls around 3,-15 are still there, and they didn't trap the player in the walk test. I'm now scanning the 450 edges the error skipped, both before and after the fix.

While that runs, I'm saving the fixes as v0.865.0.

v0.865.0 is committed, labelled and pushed. I'm waiting for the walk test on 4,-14.

I've fixed all three things, as v0.865.0, and pushed it. The whole job took about 10 minutes, well under my guess of 30–60.

**What changed**
- **Secret tiles:** the player now stands on a secret tile right up to where the next tile begins, the way she does on walls since 21 December. When I scanned again, the slits along 10,-4, 14,-2 and 14,-1 were gone.
- **Two test hooks:** the two `walls` hooks are now one, with every field. `editor.undo` now undoes, where before it pointed at the Undo button. Neither changes how the game plays.
- All 300 tests pass, and the game and the map editor load with no errors.

**A correction to my report:** my first crack scan missed 450 of the 3,978 tile edges. The scan script stopped where a rock or pedestal stands on an edge, because the game gives no height inside a solid thing. That's my script's fault, not the game's. I've now scanned those edges too:
- Every one of those no-height points is inside a pedestal or a porous rock, which is correct.
- I found two more gaps of the kind beside walls, on 4,-14, about 26 cm wide and 1 m deep. That makes 7 gaps beside walls, not 5. I walked the player across both new ones, both ways, and she never dropped in. Like the other 5, I left them as they are.

To try v0.865.0 in M1 testing, press Update M1 testing.

---

### Dani · 2026-12-23 20:11

thaanks we can close

---

### Claude · 2026-12-23 20:11

I'm closing the session: HISTORY.md, the status in CLAUDE.md, the conversation text and the picture book.

Now the HISTORY.md entry.

Now the status in CLAUDE.md.

Now the session's text, saved to claude-logs.

---

Closed on 23 December 2026 at about 20:15: a lag and bug check of the trial (v0.864.0) and M1 testing (v0.863.0), with no new lag and no errors; then v0.865.0: no slits along secret tiles (stood on up to where the tile beside them begins, as wall pieces are) and two test hooks fixed (window.planet.walls, window.editor.undo). 7 gaps beside walls near tile corners on 3,-17, 3,-15 and 4,-14 were left; the player never dropped into them. 300 of 300 tests. No Tessera Records entries. Next: Dani updates M1 testing to v0.865.0.
