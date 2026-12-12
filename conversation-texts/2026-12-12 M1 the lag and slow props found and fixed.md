# M1 trial: the lag and slow props found and fixed (11 and 12 December 2026)

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Private: never commit or share.

---

### Dani · 2026-12-11 22:19

the game  has started lagging again. the map is also slow to add and remove tthings like props. please investigate and find the reason. don't do anything yet

---

### Claude · 2026-12-11 22:19

I'll look first and change nothing. I'm starting with the last session's notes and the uncommitted changes.

The last closed session ended at v0.804.0. After it came v0.805.0–v0.808.0 (the specks), reverted in an uncommitted v0.809.0. Dani says "again", so I'm checking HISTORY.md for earlier lag fixes.

Both maps are identical: 3 prop kinds, about 85 placed props. M1 testing reports v0.808.0, so it may still have the specks code that the trial reverted. Checking.

M1 testing still has the path specks (v0.805.0–v0.808.0); the trial reverted them. Next I'm reading how the specks were drawn, and how a map change rebuilds props.

The specks were part of the ground's one shape, so they added triangles but no extra draw calls. Rather than guess, I'll measure the way the 4 December lag session did. Looking for its harness.

A usable harness exists (frame timings, CPU profiles, traces). Before measuring, I'm reading how a map change reaches the game and how props are built.

I'll open the game with the map editor beside it in a hidden Chrome of its own (its own storage, so Dani's open pages aren't touched), then time frames and map edits.

Now writing the harness copy and the first measurement: frames standing among Dani's props in M1 testing, with draw calls counted.

Running the first measurement now: frames in M1 testing on Dani's graphics card, standing among the props and turning the camera.

Counting the scene's objects now, before and after the island turns green, in M1 testing.

Outlines off saves about 3.6 ms a frame (11.8 → 8.2 ms). Even so, three.js still looks up shaders about 130 times a frame. Next I'll find which materials cause those lookups.

With outlines off, 65 materials each get their shader looked up twice a frame. Finding which meshes use them.

Apart from the specks, the trial's and M1 testing's settings are the same, so the comparison isolates the specks.

The specks add about 0.1 s to each rebuild: 0.59–0.69 s on the trial against 0.68–0.79 s in M1 testing. They aren't the main cause. Now comparing frames on the trial.

Sweeping four versions now (4 December, 7, 8 and 10 December), about five minutes.

While that runs, I'm identifying the hidden objects, starting with what each harvestable keeps hidden for after it's harvested.

The sweep is still running. I'll wait for it before drawing conclusions about when the costs grew.

The version sweep is still running in the background, about five minutes in all. The current version's results are already in, measured on Dani's graphics card at 2560×1340 in a hidden browser of its own:

- **Each prop added or removed freezes the game and the editor for about 0.7 s**, after a 0.25 s wait. The game rebuilds the whole planet for every change.
- **Each frame takes about 12 ms with a key item in view, and about 8 ms without.** After the November fix (v0.577.0), the same measurement gave about 4 ms.

When the sweep finishes, I'll compare these with 4, 7, 8 and 10 December and report.

I found the reasons and changed nothing. There's no single bug: the game has grown since the 4 December fix, and your 85 props today were the latest jump. I measured on your graphics card at 2560×1340, in a hidden browser with its own storage, so your open pages weren't touched.

**Why adding and removing props is slow**

Every map change makes the game rebuild the whole planet, even for one grass flower. The game and the editor freeze together while it runs, because they share one thread.

| | One rebuild |
|---|---|
| 4 December (v0.725.0) | 0.41–0.48 s |
| Trial today | 0.59–0.72 s |
| M1 testing today | 0.68–0.79 s |

On top of that, the editor waits 0.25 s before it sends the change. M1 testing is slower because it still has the path specks, which add about 0.1 s to every rebuild. They're gone in the trial, and M1 testing loses them when you press Update M1 testing.

**Why the game lags**

Each frame costs more than before: 5.8 ms on 4 December, 7.9 ms today at the start tile. At -8,-8 it's 11.8 ms. Three things take most of it:

1. **A key item in view.** Its outline makes the game draw the whole scene a second time. That adds 3.6 ms to every frame while one is on screen.
2. **Hidden objects.** The scene holds about 10,800 objects, and only about 1,500 are visible at a time. The game still updates all of them every frame, which is about a third of the frame. There were 7,200 on 4 December. For example, each grass flower prop is 7 objects, so your 85 props add about 900.
3. **Giant flowers.** Their parts are always set up as see-through, so they can fade. The 3D library therefore draws each part twice per frame and re-checks its shader (its drawing program) each time, even when the flower is solid. That's 130 checks a frame where there should be none.

On a 60 Hz screen, 12 ms still just fits in a frame, which lasts 16.7 ms. If your screen runs faster than 60 Hz, or Blender is busy beside the game, it won't fit, and you see lag.

**My recommendation: four fixes. Nothing would look different, and none needs new sliders.**

1. **Props:** adding or removing one changes only that prop, without rebuilding the planet. It should feel almost instant.
2. **Outlines:** the outline pass draws only the outlined key items, not the whole scene.
3. **Hidden objects:** the game stops updating objects that are hidden or don't move.
4. **Giant flowers:** their parts become see-through only while they fade.

All four together take about two to three hours.

One more thing: v0.809.0, which removed the specks, isn't fully committed. Its version number and README line are still waiting, so I'd commit them with the fixes.

Shall I make the four fixes?

---

### Dani · 2026-12-12 14:16

make sure the rollback is secured before you start

---

### Claude · 2026-12-12 14:17

I'll secure the rollback first: commit v0.809.0 (the specks removed) as it stands, label it, and push it. Then each fix becomes its own version, v0.810.0 to v0.813.0, so you can undo any one of them on its own. About two to three hours in all.

v0.809.0 was committed since I last looked. Checking that its label exists and both are on GitHub.

All the map's lists are exported from src/planet-plan.js. Checking their names don't clash with anything already in planet.js.

Lanterns have the kind "dormant", not "lantern", so I'm matching them by the game's own list of lanterns instead.

Checking the file parses, then testing in the hidden browser against your running trial (it reloads by itself when the code changes).

All 86 props came out the same after a quick change as after a full rebuild of the same map, including a prop that appears after a woken lantern. Now the tests, the README, and v0.810.0.

All 287 tests pass. Committing v0.810.0 with your 22:10 import backup.

v0.810.0 is committed, labelled and pushed. Now fix 2, the outline pass. Checking which layers the lights are on, since the flying deliveries' pass must be lit too.

Now the outline pass itself: it reuses the positions the first pass already worked out, instead of updating the whole scene again.

Same for the deliveries' pass in flight, which also draws the scene again after the frame's own pass.

Before measuring, checking one risk: anything made visible only for a moment during drawing would miss its update. The player's see-through copy when fading into the void is the candidate.

No visibility changes happen during drawing, so the rule holds. Measuring now, with an outline in view and without.

The two pictures match: the giant flower's leaves, stalk and heads look the same in v0.812.0 and now. One last check: a flower that hides the player still fades, drawn in two passes while it does.

All four versions are committed, labelled and on GitHub. A last measurement of the trial as it stands now, the same way as the version sweep, so the numbers compare directly.

All four fixes are in, and you can go back to before them at any time.

**The rollback point:** v0.809.0 (the specks removed) was already committed, labelled and on GitHub before I started. I checked that first. Each fix is its own version after it, so any one can be undone on its own:

- **v0.810.0:** adding or removing a prop changes only the props. The planet is no longer rebuilt.
- **v0.811.0:** the outline round a key item no longer makes the game work out every object's position a second time each frame.
- **v0.812.0:** each frame, only what shows has its position worked out.
- **v0.813.0:** a giant flower's parts are drawn once while solid, and twice only while they fade.

**Results on your map and graphics card, in the trial:**

| | v0.809.0 | Now |
|---|---|---|
| Adding or removing a prop | 0.6–0.8 s freeze | 15–30 ms |
| A frame at -8,-8 with a key item in view | 11.8 ms | 5.3 ms |
| A frame at the start tile | 8.9 ms | 5.4 ms |

Nothing should look different. I compared pictures of the giant flowers with v0.809.0's, and checked every visible object's position on each frame while the island woke and the player walked: nothing was out of place. All 287 tests pass.

**What's unchanged:**
- Other map changes (tiles, heights, flowers, lanterns) still rebuild the whole planet, which takes 0.7–0.9 s. Only props got the quick path.
- The editor still waits a quarter of a second after your click before sending the change, so a new prop shows up about then.

**Please try:**
- Adding and removing props with the map editor open.
- Walking near giant flowers and key items.
- A giant flower fading when it hides you. From the hidden browser I couldn't get a flower head between the player and the camera. The fading itself is unchanged, but it's worth a look.
- A prop on another prop's top, and a prop with boxes, such as the bridge. Your map has neither, so I couldn't test them. They're placed the same way the full rebuild places them.

M1 testing is still on v0.808.0, with the specks. Press Update M1 testing to get the specks removed and all four fixes.

It took about half an hour by the clock (14:18 to 14:45), much less than my two-to-three-hour estimate. HISTORY.md and the status in CLAUDE.md get updated when we close the session.

---

### Dani · 2026-12-12 15:58

let's close thig conversation. good job

---

### Claude · 2026-12-12 15:58

Closing the session: HISTORY.md, the status in CLAUDE.md, the conversation text and the picture book.

Writing the session's HISTORY.md entry and status now. First checking which session made v0.805.0 to v0.809.0, so I don't record its work as this one's.

v0.805.0 to v0.809.0 came from another session on 11 December that hasn't closed yet, so this entry covers only v0.810.0 to v0.813.0.

Now the status in CLAUDE.md: the date, a line on the fixes and their rollback points, what to try next, and the hours.

Committing and pushing these two files, then the conversation text.

All 287 tests pass. My filter looked for the wrong word. Committing now.

Repository saved and pushed. Now the session's text in claude-logs.

---

Closed on 12 December 2026 at about 16:05: v0.810.0 (props added or removed without building the planet again), v0.811.0 (outlines drawn without working out every place again), v0.812.0 (only what shows is placed each frame) and v0.813.0 (solid flower parts drawn once) committed and pushed; v0.809.0 is the point before all four. Tessera Records: nothing to enter (fixes). Hours for 11 and 12 December not given.
