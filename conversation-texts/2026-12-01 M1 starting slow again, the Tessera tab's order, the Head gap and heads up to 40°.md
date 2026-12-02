# 2026-12-01 M1 starting slow again, the Tessera tab's order, the Head gap and heads up to 40°

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Its images are in images\2026-12-01 M1 starting slow again, the Tessera tab's order, the Head gap and heads up to 40°\, shown or linked where they came. Private: never commit or share.

---

### Dani · 2026-12-01 18:09

running speed up time works when character stops moving, but when character stops while running then starts moving again they keep running not start slow

---

### Claude · 2026-12-01 18:10

M1 testing has Speed-up time at 1 s, so any stop shorter than a second picked up almost where it left off. Making the edit.

The fix is in. Next I'm testing it in a hidden browser: run, stop briefly, push again, and check the speed starts from zero.

The test works: stopping drops the speed to 0 at once, and pushing again builds up from 0 (0.35 before the stop, 0 after, then 0.05, 0.1…). Now running the tests and committing.

Dani's map import of 13:55 today goes in with this version, as the rules say. Running the tests now.

All 260 tests pass. Committing and pushing.

I fixed it in v0.703.0: now when you stop, the run speed is gone at once, so moving again starts slow and builds up over Speed-up time.

**The cause:** when you let go, the built-up speed didn't drop to zero. It wound down slowly, over the same Speed-up time. M1 testing has that at 1 s, so any stop shorter than a second picked up almost where it left off.

**One thing stays as it was:** if you jump just after letting go, the jump still carries the speed you had. That way, letting go of the stick a split second before tapping jump at a gap doesn't drop you straight down into the void.

**Tested:** in a hidden browser with Speed-up time at 1 s. I built speed up, stopped for a quarter second, and pushed again: it started from zero. All 260 tests pass.

Your map import from M1 testing at 13:55 today went in with this version. To get the fix in M1 testing, press Update M1 testing.

---

### Dani · 2026-12-01 18:24

i made a mistake with my bllender plugin from the previous session. i need to see the resize, move and rotate gizmos

[Request interrupted by user]

nm ignore

---

### Claude · 2026-12-01 18:24

Okay, I've left it alone. I hadn't changed anything, so the add-on is as it was in v0.702.0.

---

### Dani · 2026-12-01 18:25

remind me please, harvestables, form 4 was the depleted state?

---

### Claude · 2026-12-01 18:26

Yes, form 4 is the depleted state. Form 1 is whole, forms 2 and 3 are the steps in between, and form 4 is what's left behind until it grows back. A porous rock leaves its slab, a puffball tree its trunk and bare stems, and a cone tree its short trunks.

The arching flower is the exception: it leaves nothing, so its form-4 reference file is empty.

---

### Dani · 2026-12-01 22:14

can you edit my blender export addon so that the names of the objects comes second? under it would be the send button and under that the check button

---

### Claude · 2026-12-01 22:15

I'm moving Names up under Model in the add-on's Tessera tab. Send to game will come under Names, and Game check under that. Then I'll check the order in a Blender window.

I'm checking a picture of the new panel order taken in a test Blender window.

The order is right: Model, then Names, then Send to game (no header of its own, so it sits right under Names), then Game check. Next I'll update the README and the version, run the tests and commit.

Now the add-on's own header notes and its version number.

All 260 tests pass, 0 fail. Committing with your Speed-up time save (0.7 s), then pushing.

I've changed the order in the Tessera tab: Model at the top, then Names, then the Send to game button, then Game check.

I checked it in a test Blender window, and the tab showed that order. Send to game sits right under the Names buttons, with its message under it as before.

It's saved as v0.704.0 and pushed. Restart Blender to get it.

Your Speed-up time save (0.7 s) went into the same version.

Another session in this folder is starting v0.705.0. It will have the game cut a porous rock model into its forms, and it asked whether I was editing the same files. I wasn't, so I told it to go ahead.

My change to the add-on (Names, then Send to game, then Game check) is already saved as v0.704.0 and pushed. I asked that session to build on top of it.

The other session has finished its change and pushed it as v0.705.0. When you import a porous rock that's modelled whole, the game now cuts it into its forms itself, taking a slice off the top for each one.

It builds on my v0.704.0 add-on change, and everything is in step with GitHub. Restart Blender to get both versions of the add-on.

---

### Dani · 2026-12-02 00:25

the leaves head gap is off
not sure about petals. also is it possible to make heads walkable up to 40 Bend head along the stem and Bend its head out level at 90 degrees

![Dani's image 001](<../images/2026-12-01 M1 starting slow again, the Tessera tab's order, the Head gap and heads up to 40°/001 Dani.png>)

---

### Claude · 2026-12-02 00:26

I'm reading how a leaf gets pushed up over the head, to find out why the Head gap doesn't hold. Then I'll test it in the hidden browser.

I'm still looking into the Head gap. I'll set up a test that stands the character under a leaf and measures the gap as it's drawn.

I've made a test copy of the game in the scratchpad. Now I'm adding a test-only readout there that measures, straight up from the character's head, how far away the drawn leaf really is.

Fixing my scan script, which sampled in the wrong units, then running it again under the leaves.

I found the fault. Under a leaf on 7,-15, with the Head gap at 0 m, the leaf is pushed up until it sits 0.39 m over the head instead of touching it. I'm measuring more spots to find out why.

The ray may be passing through leaves seen from below, so I'm making it count both faces.

Some spots alternate between a hit and nothing, so the character may be falling into the void there. I'm now logging the character's height and using only spots over ground.

The leaf being drawn is named leaf-1-dried.002 in your model, so I'm checking which pieces your giant flower model has.

My measurement started at the top of the head, so it missed a leaf that already reaches into the head. I'm starting it from the feet instead.

I'm measuring how wide the character's head is, so the game can clear the head itself instead of a 0.6 m ring.

Updating the info text, then testing the new push-up in the scratch copy.

Found a slip in my own code: the head's middle point had no angle, so it was skipped. Fixing it in both places.

The test spots changed with your latest map import, and none of them needs a push now. I'm listing every leaf's heights over the ground to find spots that do.

Only one leaf has ground under it, and it's barely lower than the head. So in the test copy only, I'll lower the leaves of the flower on -4,-4 by 0.5 m to get spots that need a push.

The character falls into the void at these spots: the tiles under that leaf haven't risen yet, so the game sends her back to the start. I'll raise the tiles first.

The leaf turns up 4.2°, exactly what my code asks, yet the drawn leaf ends up 0.53 m clear. So the turn I check and the turn that's drawn don't match. Checking which frame the leaf turns in.

Both are drawn at the flower's own size, so the frames match. I'm checking the turned leaf against my prediction directly in the game.

With a 0.3 m Head gap, the pushed leaf sits 0.30 m over the head every time. Now testing standing on the tipped heads of 6,-19 and 0,-20.

You can stand on 6,-19's head now. It's tipped 36°, and the character stood on it about 9.5 m up and walked down it until she stepped off its edge. Running the full tests next.

All 262 tests pass. Checking that your open trial loads with the change.

Your trial loads with the change. Updating the README, then committing.

I'm checking that the diff holds only my changes and your saves, then committing.

Another session already took v0.706.0 (a Blender add-on fix), so mine becomes v0.707.0. Renumbering only my own lines.

I'm stopping the test copy's server.

I fixed the Head gap, and heads tipped up to 40° can now be stood on (v0.707.0, pushed). Press Update M1 testing to get it.

**The Head gap:**
- **The cause:** your dried leaves curl, so in places a leaf's top is 1.8 m above its lowest fold. The game measured the underside in the wrong spot, up to 0.6 m lower than it's drawn, so it pushed the leaf up that much too far.
- **The fix:** the game now measures the underside straight above the character, and clears the head itself (a ball 0.2 m wide, measured on your character) instead of a ring 0.6 m wide.
- **Tested:** in a test copy, I lowered a leaf of the flower on -4,-4. With the Head gap at 0 m, the pushed leaf ended up 0 to 6 cm over the head. With 0.3 m, it ended up 0.24 to 0.37 m over (0.30 m at four of six spots).
- **Petals:** flower heads are pushed up the same way, so the fix covers them too. They're 2.5 m or more up, so the test only had leaves to stand under.

**Heads you can stand on:** the limit went from 15° to 40°. With Bend at 90° and Bend head along the stem at 40%, the head on 6,-19 tips 36°. In the test I stood on it 9.5 m up and walked down it until I stepped off the edge.

Your map imports since last night and coal seams at level 2 went in with this version.

The 15° limit for heads is in a Tessera Records decision from 2 November. Should I update it to 40°?

---

### Dani · 2026-12-02 12:43

close the oconversation please. nothing for tr i'm guessing

---

### Claude · 2026-12-02 12:45

I'm writing the handover entry in the M1 trial's CLAUDE.md, then saving the session's text.

The handover is pushed. Now saving the two conversation texts and their pictures.

---

Closed on 2 December 2026 at about 12:55 (Dani: "close the oconversation please. nothing for tr i'm guessing"). Prompt for the next session: read the M1 trial's CLAUDE.md status (1–2 December). Dani hasn't played v0.707.0 yet: a giant flower's leaf or head pushed up over the head should now sit the Head gap over it, and heads tipped up to 40° (6,-19's, 36°) are stood on; M1 testing gets it at Update M1 testing. Tessera Records' decision of 2 November still says heads up to 15°; Dani chose no records this session.
