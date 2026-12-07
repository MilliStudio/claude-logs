# 2026-12-07 M1 leaves, tiles and walls fading

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Private: never commit or share.

---

### Dani · 2026-12-07 21:54

i'm still unable to make leaves tiles and walls fade. can you remind me how to  do it. tilt is sometimes annoying

---

### Claude · 2026-12-07 21:54

Checking the game's code for exactly what can fade, since leaves, tiles and walls may not all be covered.

You can't make them fade yet. No setting does it, so the problem isn't how you're using the sliders.

**What can fade now**
Only three things: floating tiles, giant flowers' heads and arching flowers' heads. When a leaf, a raised ground tile or a wall hides you, the game tilts the camera instead. It never fades them.

The tilt also gets in first. It starts once 30% of you is hidden, but fading starts at 50%. So the camera usually tilts away before even a head gets the chance to fade.

**Leaves came up before.** On 4 December I proposed letting a leaf that hides you fade on its own. You asked me to explain it first, and the session closed before you said yes. So it was never built.

**Making the tilt less annoying now**
Under Tuning → Camera:
- **Tilts to keep you in view**: untick it and the camera stops tilting by itself. Heads and floating tiles will still fade, but leaves, ground tiles and walls will just hide you.
- **Tilts when something hides more than** (now 30%): raise it, for example to 60%, and the camera tilts less often.

**My proposal**
Let leaves, raised ground tiles, walls and mushroom caps fade the way heads already do. Only the piece in your way fades: one leaf with its stalk, one tile, one wall piece. It would use the four fade sliders you already have, so no new sliders. It's a few hours of work.

Q1. Should I build fading for leaves, ground tiles, walls and mushroom caps? I recommend yes.

Q2. Once they can fade, should fading replace the tilt? On 30 October you chose a camera that tilts. I recommend switching the tilt off by default and keeping its checkbox, so you can turn it back on.

---

### Dani · 2026-12-07 22:15

don't replace tilt. a combination between them could work. don't fade mushroom caps because they are small. and make it disable-able like tilts do

---

### Claude · 2026-12-07 22:15

Building it: leaves, raised ground tiles and walls get fading. The tilt stays, and fading gets its own on/off checkbox. Mushroom caps stay solid. First I'll check what another session has uncommitted, since some files were already changed when we started.

Short update: the plan works. Each tile, wall piece and leaf can fade on its own without changing the others. Now reading how walls and leaves are drawn.

---

### Dani · 2026-12-07 22:18

(sent while Claude was working) i started a worktree conversation. the other one is adding a slider to end paths

---

### Claude · 2026-12-07 22:18

The other session works in its own copy (the worktree end-circle-size), so my edits here can't clash with its edits. Continuing with the leaves.

Now writing the code. Mushroom caps will be left out, as you asked.

Agreed with the other session: they take v0.782.0, I take v0.783.0, and I'll merge their branch into the main folder once they've committed it. Now writing the fade code.

Now the sliders: a new checkbox, **Fades what hides you**, at the top of the fading group.

Sliders done. Now the game code, starting with the ground's two looks: a solid one, and a see-through one for a fading tile.

Now the part that finds what hides you and fades it. Reading the spot where the map is built, so fading starts fresh after each rebuild.

The fade code is written. Now making a map rebuild start fading afresh, then checking it loads in the game.

All 265 tests pass. Next I'll test it in the real game with a hidden browser. First I'm looking for the browser script earlier sessions used.

I'm copying the hidden-browser script an earlier session used, giving it its own port so it can't clash with the other session.

Testing now in a hidden browser: first finding a raised tile, a wall and a giant flower's leaf on your map to stand behind.

Found test spots: tile 255 sits 5 m below its neighbour 254, there are walls of each kind, and a giant flower on tile 265 has a leaf standing. Running the fade tests now.

The leaf on tile 160 sits 4.4 m up, which is high enough to stand under. Running the fade tests on a high tile, a wall and that leaf, with the tilt off and then on.

v0.782.0 is in the main folder and pushed. Now the screenshots from the test.

The leaf fades to 10% with you visible under it. Last check: how much time the new check costs the game each frame, measured while something is fading.

Three.js spends a fair share of time rebuilding shader settings. Checking whether that comes from my change or was there before, by profiling the same spot with fading off.

The last saved version shows the same shader cost, so it was already there, and the new check adds nothing noticeable. Stopping the scratch copy.

Now the README: a new section on the fading, and pointers to it from the camera and see-through text.

Leaves, tiles and walls now fade when they hide you. The tilt still works alongside it, and the fading has its own on/off checkbox. It's saved as v0.783.0 and pushed, and all 265 tests pass. It took about 20 minutes, not the few hours I estimated.

**What fades now**
- A giant flower's leaf, with its stalk. Only the leaf in your way fades.
- A raised ground tile, and corner pieces.
- Walls of every kind: walls, low walls, slopes, secret passages, secret tiles and corner walls.
- Flower heads and floating tiles fade as before.
- Mushroom caps stay solid, as you asked. So do trees, rocks, crates, stumps, pedestals and machines.

**How the tilt and fading work together:** the camera tilts first. Whatever still hides you after the tilt then fades.

**Where to find it:** Tuning → Camera → Fading what hides you.
- **Fades what hides you** is the new checkbox at the top, ticked at first. Unticking it stops all fading, the same way **Tilts to keep you in view** stops the tilt.
- The other fade sliders now apply to leaves, tiles and walls too: Fades what hides more than, Fades to and Fading takes.

**Why the tilt feels annoying:** your saved **Tilts when something hides more than** is 10%. At that value the camera tilts whenever a tenth of you is hidden. I recommend raising it to 40–50%. The camera would then tilt less often and leave more to fading.

**Side effects**
- Through a faded tile, you see the soil sides of the tiles next to it, going down into the ground.
- A faded tile or wall still casts its shadow.
- A leaf now fades on its own even when **Only a giant flower's head fades** is ticked. That checkbox now only decides whether the whole flower fades when its head hides you.

**Tested** in a hidden browser on your map:
- Two tiles 4 m higher than the player faded to your 10%.
- So did a wall and the low wall beside it.
- So did a leaf on the flower on tile 160, with the player standing under it.
- With the checkbox off, nothing faded.

**Also done**
- I added the other session's v0.782.0 (End circle size for path ends) to the main folder and pushed it.
- Your map save from 22:16 went in with v0.783.0.
- M1 testing gets both versions when you press Update M1 testing.

---

### Dani · 2026-12-07 22:37

great thanks. we can close and tr

---

### Claude · 2026-12-07 22:37

Closing the session: HISTORY.md, the handover, the session's text and its pictures.

Updated today's hours in the Bring in file to cover up to v0.783.0. I read "tr" as Tessera Records, so I'm checking the recording rules before I propose entries.

Looking up what Tessera Records already says about the camera hiding and fading, so I can propose exact entries.

Found the camera records: four camera decisions and the design text's camera list. I'll propose the entries at the end. Now the HISTORY.md entry.

Your newest save (path Edge size 2.1) is in key.js. The path session is making v0.784.0 next, so I'll leave that save for them to commit and tell them. Writing HISTORY.md now.

I got a detail wrong in that message to the other session. The second save is Fades to (0.1 → 0.05), not a path slider. Correcting it now.

Now saving the session's text and pictures to claude-logs.

No pictures came up in this session, so there's no picture PDF. Committing the session text to claude-logs.

The session is closed, at about 22:45. Two records are waiting for your yes, just above.

- **Saved:** the HISTORY.md entry, the handover in CLAUDE.md, and this session's text in claude-logs. All are committed and pushed. The session had no pictures, so there's no picture PDF.
- **Hours:** today's 8 hours in the Bring in file now cover v0.767.0 to v0.783.0.
- **Your two newest saves,** path Edge size 2.1 and Fades to 5%, aren't committed yet. The path session is making v0.784.0 next and will commit them with it. I've told it about both.
- **Tessera Records:** I'll enter the two entries above (the new decision and the one-line change to the camera list) as soon as you say yes. Tell me if you want the why worded differently.

---

### Dani · 2026-12-07 22:42

you did an amazing job thanks

---

### Claude · 2026-12-07 22:42

Thank you, Dani. The two Tessera Records entries are still waiting. Say yes whenever you want them entered.

---

### Dani · 2026-12-07 22:42

oyes you can commit them

---

### Claude · 2026-12-07 22:42

Entering both now. First I'll check how earlier sessions created a decision through the records API.

Tessera Records wrote the change into the design documents in DOCS. Checking that diff before I commit it.

Both records are entered, and the design documents are committed. Updating HISTORY.md, the handover and the session text to match.

---

Closed on 7 December 2026 at about 22:45: v0.783.0 committed and pushed (leaves, tiles and walls fade while they hide the player, beside the tilt; Fades what hides you turns fading off), and the path session's v0.782.0 merged into main and pushed; today's hours in the Bring in file name v0.767.0 to v0.783.0. Entered in Tessera Records at about 22:43, with Dani's yes: the decision Leaves, tiles and walls turn see-through too, and the camera line of the design text's current baseline (Tessera DOCS 7180a2f). Next: her play of the fading, and Tilts when something hides more than raised from her 10%.
