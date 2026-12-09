# M1 trial: the sideways swing in the void, and Transport onto void tiles

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Its images are in images\2026-12-09 M1 the swing in the void\, shown or linked where they came. Private: never commit or share.

---

### Dani · 2026-12-09 16:45

this is a worktree conversation. the other one is cleaning and reorganizing tabs in the map interface. 
please investigate why the character swings sideways when they are in the void. specifically on cloudes close to the void or when i teleport into the void, not jump into it. don't do anything yet, just find the cause

---

### Claude · 2026-12-09 16:45

I'll start by reading the end of the last session's log, as the rules ask, then look at how the game handles the void.

Still reading the code: I'm tracing which pose and movement the game gives the player when they stand over the void, to find what makes them swing sideways.

Found a strong lead: a "breeze" that rocks the player side to side across the screen when they hang still over the void. Checking when it switches on, and how clouds count.

The breeze explains the teleport case. For the cloud case I want to see it happen rather than guess, so I'm checking how earlier sessions drove the hidden browser.

Looking for how Dani teleports in the game (probably the map editor sends the player to a tile), so I can test the same path.

Writing a hidden-browser test: teleport into the void and onto cloud tiles, then measure how far the drawn character moves sideways while standing still.

The first lantern isn't restored in a fresh game, so no tiles were green and no clouds formed. Turning the island's standable tiles green instead and running it again.

The void teleport shows rocking and then a jump of 32 m back to the start tile. I'll look at the screenshot and record the first seconds in finer steps.

Checking one more way into the void: the game keeps the player's place across a reload (each of Dani's saves reloads the game), which could put them back over the void mid-fall.

Measured: teleported onto 5,31, the void tile beside the clouds, the player swings almost 1 m from side to side (±0.47 m) about twice a second, and no fall starts. Checking the picture.

That's the cause confirmed. Stopping the copy's server.

I found the cause and changed nothing. Teleporting drops the character into the void without starting a fall. With no fall running, the game switches to its old "floats" behaviour, and a breeze in that behaviour rocks the character from side to side.

**How it happens, step by step:**

1. Your void setting is "falls in, with hearts". With that setting, the character should only get into the void by falling: stepping off an edge or jumping. A fall leads to the slow fall and the float back, and neither uses the breeze. That's why jumping in doesn't swing.
2. Transport (Ctrl and a click on the map) works differently. On a tile with nowhere to stand, it puts the character in the tile's middle and leaves them floating there. No fall starts.
3. When the character is in the void and no fall is running, the game uses the floating code from the "floats" setting. That code never checks which void setting you picked. So you get the floating pose and the breeze. After 4 seconds, the void's fade also sends you back to the start.
4. Both breeze sliders are at their limits: Breeze rocks you is 0.5 m and Breeze takes is 0.5 s. In a hidden browser, the character swung almost 1 m from side to side, about twice a second.
   - Until v0.606.0 (20 November), the breeze was 0.16 m over 4.4 s. The change came in with that version, and its notes don't mention it, so it was most likely a slider save.
   - These sliders only show when "floats" is picked, so you can't see them now.

**The clouds:** the clouds themselves are fine.
- I teleported onto all 176 cloud tiles of a test island, and the character stood on each one.
- The swing comes from the void tiles right beside the clouds. Puffs spill over those tiles, so they look like cloud, but they're void. 79 tiles on the test island were like that, such as 5,31. This picture shows the character floating there: `C:\Users\someo\AppData\Local\Temp\claude\s\139136836438\scratchpad\beside-clouds.png`
- Walking off a cloud's edge works as it should: fall, slow fall, float back, with no swing.

**Something you should know:** this conversation isn't in a worktree. It runs in the main tessera-m1 folder, the one your game runs from. While I tested, someone was editing key.js, tuning.js, slider-info.js and flower-settings.js there, probably the other conversation. For a moment your game wouldn't load because of a missing setting (`DEMO_DECORATIVE_FLOWER`). So I ran my last test on a copy of v0.794.0, on port 4891. If we build a fix, I'll do it in a worktree so the two conversations don't clash.

**Q1.** When your void setting isn't "floats", should Transport onto a void tile put the character on the nearest place they can stand instead, such as the cloud beside 5,31? I recommend yes. Starting a fall there would be odd: the float back would carry them to wherever they stood before the teleport, maybe across the map, and it would cost a heart.

![Claude's image 001](<../images/2026-12-09 M1 the swing in the void/001 Claude to Dani.png>)

---

### Dani · 2026-12-09 18:34

would the problem appear in the online version where teleport isn't enabled?

---

### Claude · 2026-12-09 18:34

I'm checking which version is online and what the void setting is there.

No, the online copy shouldn't show it. I checked this in the code; I didn't test the live site.

- **Transport is the trigger, and it's switched off online.** The game only listens for the map editor's messages on your computer. The web copy leaves that out, so Ctrl and a click can't send anyone into the void there.
- **The other ways into the void all start a fall.** Walking off an edge, stepping off a cloud, jumping and hopping all do. A fall never uses the breeze, so nothing swings. Reloading the page while over the void sends you back to the start.
- **The cause is still in the online copy, just never reached.** The version online now is v0.795.0, put online today (CLAUDE.md still says v0.687.0, so I'll correct that). It has the same void setting and the same 0.5 m, 0.5 s breeze. If a later mechanic ever leaves someone over the void without a fall, they'll swing the same way.

That's another reason I recommend the fix from Q1: the floating behaviour would run only when the void is set to "floats", so this can't come back by accident.

---

### Dani · 2026-12-09 18:37

but it's not a big deal or is it?

---

### Claude · 2026-12-09 18:37

No, it isn't a big deal.

- **Players never see it.** Online, the only way into the void is a fall, and falls don't swing.
- **It only affects you, and only when you teleport onto a void tile.** That includes the void tiles beside clouds that look like cloud. You swing, and after about 4 seconds you're sent back to the start. It's annoying while testing, but nothing breaks and no progress is lost.

The fix is small and wouldn't touch falls or anything players do. I'd still make it at some point, so a later mechanic can't bring the swing back. It can wait until you want it, though. Say yes to Q1 whenever you like.

---

### Dani · 2026-12-09 18:38

if it's small and harmless then go ahead.

---

### Claude · 2026-12-09 18:38

I'll make the fix now. First I'm checking what the other conversation has open in the folder, so we don't clash.

The other conversation has committed its work. The only change still open is a grass colour you saved (#65ae99), which will go in with this version. Now I'm reading the code the fix touches.

---

### Dani · 2026-12-09 18:39

(sent while Claude was working) and we can close when you're done

---

### Claude · 2026-12-09 18:39

I'll close the session when the fix is done. Next I'm reading the rest of the code the fix touches.

I've read everything the fix touches. Now I'm writing it in planet.js.

The code parses. Now I'm testing it in the hidden browser.

The player stands on the cloud's edge, close to the clicked tile. Next I'm checking that walking off a cloud still falls as before.

Walking off still falls as before (fall, slow fall, float back, landing), with no rocking. Now I'm running the tests and saving the version.

The other conversation has closed, so the folder is mine now. All 283 tests pass. Your saved grass colour (#65ae99) goes in with this version. I'm updating its note, the README and the version.

I'm updating the handover files (CLAUDE.md and HISTORY.md) before the commit.

v0.796.0 is committed (18:45), labelled and pushed. Now I'm closing the session: saving the conversation text and the picture book.

---

Closed on 9 December 2026 at about 18:50: v0.796.0 (Transport onto a void tile goes to the nearest place to stand; the floating pose and the breeze only with In the void at floats; with Dani's Grass colour save #65ae99) committed and pushed; no Tessera Records entries (a fix). Next: her play of Transport onto void tiles beside the clouds and far out in the void.
