# M1: hearts in secret passages

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Its images are in images\2026-12-05 M1 hearts in secret passages\, shown or linked where they came. Private: never commit or share.

---

### Dani · 2026-12-05 23:25

i need to be able to place hearts in sectret passages

---

### Claude · 2026-12-05 23:25

I'm reading how key items find their spot: today a heart placed on a secret passage's or secret tile's tile lies on top of the wall or tile, never in its doorway. Looking at the doorway code next.

Writing the change in src/planet.js: the doorway spot, hidden while shut, taken only once walkable.

Also making Put here work inside an open doorway: today it would still put the heart on the top, as the doorway's floor isn't offered. Updating the surfaces a key item can lie on.

Now the map editor's words for a key item on such a tile.

Both files parse. Running the tests, then trying it in a hidden browser on the trial.

Writing the hidden-browser test now: a live map (never saved) with hearts on the two secret tiles and on a secret passage I add near the start.

The picture step read a second `walls` hook that has no directions. I'll find each doorway's through-direction by sampling where the floor is open instead.

Both pictures show the heart floating in the opened doorway, on the wall and on the secret tile. Checking the map editor's box words next.

The editor's box says "On 12,-2, inside the secret tile's doorway, hidden until its door opens." Now the README, the version and the commit.

All three files hold only this change. Raising the version to 0.758.0, testing, committing and pushing.

I've built it as v0.758.0, and it's pushed. To put a heart in a secret passage or secret tile, double-click its tile with the heart tool. The heart lies inside the doorway, on its floor. M1 testing gets it when you press Update M1 testing.

**How it plays:**
- While the door is shut, the heart is hidden. Its glint and outline don't show through the wall either.
- It appears as the door shatters. The player can take it once they can walk into the doorway, so never through the rocks.
- Passages close again when the game reloads, so a heart nobody has found hides again. A heart that's been found stays found.
- In the map editor, the heart's box says "inside the secret tile's doorway, hidden until its door opens."

**Two other ways to place it:**
- **By an edge** (the mouse's back button): it lies on the top, as before.
- **Put here:** standing inside an open doorway puts the heart on the doorway's floor. Standing on top puts it on the top. Before this change, Put here inside a doorway also put it on the top.

**My choices, which you can change:**
- It works for every key item, not only hearts, the same way a key item on a chest's tile goes into the chest.
- The Gatherer's Kit still lies on top of the passage.

I tested it on your trial in a hidden browser, without saving anything. I added a secret passage on -7,-9 for the test and put hearts on it and on your secret tiles 10,-4 and 12,-2:
- All three hearts lay on their doorway floors: 0 m, 13 m and 2.5 m.
- They stayed hidden while the doors were shut and showed once the doors opened.
- The heart on 12,-2 was taken by walking in.
- Put here inside the open doorway on 12,-2 gave 2.5 m, the floor, not 16 m, the top.

All 263 tests pass. Your map had no key items on its secret tiles, so nothing you've already placed moves.

Pictures of the hearts in the open doorways:
- On a secret passage: `C:\Users\someo\AppData\Local\Temp\claude\s\680415109197\scratchpad\x-open-a.png`
- On a secret tile: `C:\Users\someo\AppData\Local\Temp\claude\s\680415109197\scratchpad\tile-open-a.png`

![Claude's image 001](<../images/2026-12-05 M1 hearts in secret passages/001 Claude to Dani.png>)

![Claude's image 002](<../images/2026-12-05 M1 hearts in secret passages/002 Claude to Dani.png>)

---

### Dani · 2026-12-06 01:51

tr if anything and we can close this session.

---

### Claude · 2026-12-06 01:51

Checking Tessera Records' rules and what the hidden passage feature says now, so I can propose any entries.

One entry fits, a feature change, with no decision because this is an addition:

**Find a hidden passage** (version 9)

Add a new paragraph after the one about secret tiles, before "The other kinds are designed together with the map.":
> A key item, such as a heart, can lie inside a hidden passage's doorway, in a wall or a secret tile. It stays hidden until the door opens, its glint and band too, and the player takes it once they can walk into the doorway.

Change **Saved** from:
> Nothing. A found passage closes again when the player comes back to the map.

to:
> Nothing. A found passage closes again when the player comes back to the map. A key item taken from its doorway stays taken.

Q1. Shall I enter it? I recommend yes. Once you answer, I'll close the session: update the handover, save the session's text and pictures to claude-logs, and push.

---

### Dani · 2026-12-06 02:11

no it's not necessary

---

### Claude · 2026-12-06 02:11

Closing up: handover first, then the session's text and pictures.

Another session updated the handover at 01:52; reading its top before adding this session's entry.

Now committing the handover and saving the session's text.

---

Closed. v0.758.0 (key items in secret passages) is pushed; the handover in tessera-m1's CLAUDE.md is updated. Tessera Records: nothing entered (Dani: "no it's not necessary").
