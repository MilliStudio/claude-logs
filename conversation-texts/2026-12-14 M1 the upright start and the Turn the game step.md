# 2026-12-14 M1 the upright start and the Turn the game step

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Private: never commit or share.

---

### Dani · 2026-12-14 00:40

is there information in the beginning tutorial about the landscape portrait button?

---

### Claude · 2026-12-14 00:40

Now the tutorial's steps themselves:

No. The tutorial at the start doesn't mention the landscape/portrait button (Turn the game).

The tutorial has five steps, and none of them is about turning the screen:

1. Walk
2. Turn the camera
3. Zoom, and tilt the camera
4. Whistle (press and hold your character)
5. Jump

The button only has a hover label, "Turn the game." A phone has no hover, so players there never see that label. The button also exists only in the online copy. The trial, M1 testing and the phone on the home Wi-Fi don't have it. So a tutorial step about it could only appear online.

If you want players to learn about it, tell me and we can talk through how it should work first.

---

### Dani · 2026-12-14 00:44

add it as a step. highlight it the button with the pulsing circle like other steps. also please ake the game start in portrait mode, since hops are back that should be ok. portrait mode from the very start:
the intro screen with the wayfinder logo and play on browser link
username and password entries
and the game as it starts

---

### Claude · 2026-12-14 00:45

Let me read how the tutorial, the pulsing ring, the turning and the web copy's pages work now.

I'm reading how the corner buttons and the whistle step's pulsing ring work, so the new step can ring the Turn the game button the same way.

Now the glow filter and the frame loop's call to placeSigns, so the button's rings can share the tallies' look:

I have what I need. Writing the step into key.js first:

Now the tutorial in planet.js: steps that only show where their button does, the count, and moving on.

---

### Dani · 2026-12-14 00:48

(sent while Claude was working) when you're done can you update the online version as well

---

### Claude · 2026-12-14 00:48

Will do: once this version is saved and tested, I'll put it online with `npm run web:send`.

Now the button's glow and pulsing rings in the frame loop, beside the whistle step's ring:

Now the comment above the tutorial, which still says it ends with hopping:

Now the upright start, the turns counting for the step, and the tutorial starting after the button is settled:

Moving the tutorial's start below the turning setup, so a reload on the last step finds the button already shown:

Now the tests: the step list, the tutorial's last step, and the app's description saying upright.

289 tests pass. Now the hidden browser: the trial as it runs, and a web copy in the scratchpad made to read as the installed app on a phone.

---

### Dani · 2026-12-14 00:51

(sent while Claude was working) when you're done please update trial with the tuning values and map from testing, and then update the online version too

---

### Claude · 2026-12-14 00:51

Noted: once v0.826.0 is saved, I'll bring M1 testing's tuning values and map into the trial, then put it online. Checking how the imports work while the browser test runs:

The button glows and grows, as tallies do. The rings happened to be between pulses in that picture, so I'm catching them mid-pulse, and checking the trial on the computer too:

Rings pulse out from the button, and the trial on the computer counts five steps, with jumping ending it. Now the README:

All 289 pass, and the trial at 4890 loaded the change with no errors. Saving v0.826.0:

v0.826.0 is pushed. Next, Dani's second request: the imports need M1 testing on the newest version, so I'm reading how the update and the imports run.

Updating M1 testing to v0.826.0 (it keeps its own map and tuning values), then importing both into the trial:

The imports brought one tuning value, the grass colour (#65ae99 → #96c08a), and one map change, the grass flower prop's size (0.3 → 0.25). Updating the grass colour's note, as with her saves:

The earlier imports went in as their own commits without a new version, so I'll do the same. Testing, then committing:

Pushed. Stopping my scratch server, then putting v0.826.0 online with the trial's map:

Online. Checking the live app description reads portrait:

I've done all three: the tutorial step, the upright start, and the imports followed by putting it online. v0.826.0 was pushed at 00:53 and went online at about 00:56.

**The new tutorial step (v0.826.0)**
- The tutorial now has a sixth step at the end: "Tap the button at the top left to turn the game sideways or upright. Turning your phone turns it too."
- While that step shows, the Turn the game button glows and grows like a tally, with the pulsing rings spreading from it.
- Turning the game ticks the step off, whether by the button or by turning the phone.
- The step only appears where the button does, which is the installed app online. Everywhere else, including your trial, the card still counts five steps and ends after the jump.
- I put it last so the basic controls come first. Tell me if you'd rather have it first.

**Upright from the start**
- In the installed app, the app's first screen, the username and password box and the game all start upright, however the phone is held. It still turns with the phone afterwards, and the button still turns it by hand.
- Phones that already have the app installed pick up the change by themselves within about a day of opening it. Until then, the first screen and the sign-in box may still open sideways, but the game turns upright as soon as it loads. Reinstalling gets the change at once.
- One part can't be done: the intro screen with the wayfinder and "Play in the browser instead" opens in Chrome, not in the app. Chrome only lets a page fix which way the screen stands in full screen, and full screen brings back the notice you didn't want. So in Chrome, the intro screen, the sign-in box and the browser game follow the phone's own auto-rotate setting. With auto-rotate off, they're upright.

I tested it in a hidden browser set up to look like the installed app on a phone. The game locked upright at the start, the card read "1 of 6", the rings pulsed round the button, a reload on step 6 kept that step, and tapping the button turned the game sideways and ended the tutorial. All 289 tests pass.

**Imports and online**
- To run the imports, I first updated M1 testing to v0.826.0. It kept its own map and tuning values, and its open page reloaded.
- Two things came across:
  - the grass colour, which went from #65ae99 to #96c08a
  - the grass flower prop's size, which went from 0.3 to 0.25
- Your old map is saved in maps/before-import.
- Only what was saved in M1 testing came across.
- Online is now v0.826.0 with the trial's map. The live app settings now say portrait, and the game still asks for the password.

**Q1.** Tessera Records has a decision under Game › Controls and camera: "On a phone, the game starts in landscape and turns with the phone, whatever the phone's auto-rotate setting…". It's now out of date. I recommend a new decision to replace it: "On a phone, the game starts upright and turns with the phone, whatever the phone's auto-rotate setting; the Turn the game button turns it by hand." The reason would be your own words: "since hops are back that should be ok". The tutorial's sixth step would go into the tutorial feature's text only, since it's an addition, not a decision.

Should I enter the new decision and the tutorial step into Tessera Records?

---

### Dani · 2026-12-14 07:15

The tutorial now has a sixth step at the end: "Tap the button at the top left to turn the game sideways or upright. Turning your phone turns it too."
i forgot about the auto turning. please roll t he tutorial back

---

### Claude · 2026-12-14 07:15

I'll take the tutorial step out and keep the upright start. Restoring planet.js from v0.825.0, then putting the upright start back in:

---

### Dani · 2026-12-14 07:15

(sent while Claude was working) and remove the rotate button

---

### Claude · 2026-12-14 07:15

The rotate button goes too. Finding every place it appears:

Removing the tutorial step from key.js, with a note of what it was:

Now planet.js: the upright start back in, and the button out.

Now the page and its test:

Now the README, in its three places:

Raising the version, running the tests, and checking both copies in the hidden browser again:

Upright at the start, no rotate button (only the cog in the top-left row), and five steps again. The trial loads too. Saving v0.827.0:

I've taken out the tutorial step and the rotate button in v0.827.0, pushed at 07:17.

- **Tutorial:** it's back to its five steps, ending with the jump.
- **Rotate button:** gone from the top left, so online that row now has only the cog, plus Install where Chrome offers it.
- **Upright start:** stays. The installed app starts upright and still turns by itself when you turn the phone.

I checked it in a hidden browser set up as the installed app on a phone. The game starts upright, the button is gone and the card counts 5 steps. Your trial loads, and all 288 tests pass.

The online copy is still v0.826.0, which has the step and the button. M1 testing is also on v0.826.0, so its imports and Send the map stay greyed out until you press Update M1 testing.

**Q1.** Tessera Records still says the game starts in landscape. I recommend replacing that decision with: "On a phone, the game starts upright and turns with the phone, whatever the phone's auto-rotate setting."

Should I put v0.827.0 online, and should I enter that decision in Tessera Records?

---

### Dani · 2026-12-14 08:50

q1 yes update the record and the reason is because playing with one hand is working now

---

### Claude · 2026-12-14 08:50

I'm looking up how decisions are entered in Tessera Records so I can add the new one.

Found the 29 November decision and one design text line that still says "starts in landscape… a button turns it by hand". Now checking how a save is sent.

I've added the decision to Tessera Records under Game › Controls and camera:

- **Title:** On a phone, the game starts upright
- **Decision:** "On a phone, the game starts upright and turns with the phone, whatever the phone's auto-rotate setting: held upright, sideways or upside down, the game turns to match. There is no button to turn it by hand. In M1, online version 2, installed as an app, does this. It replaces "On a phone, the game starts in landscape and turns with the phone…" (29 November 2026)."
- **Why:** "Playing with one hand works now, since hops came back (Dani, 14 December 2026: "playing with one hand is working now", and "since hops are back that should be ok")."
- **Milestones:** M1 M2 M3, the same as the decision it replaces.

The 29 November decision stays as it was, since decisions are never edited. I also updated one line in the design text, in the CURRENT BASELINE block. It said "starts in landscape … and a button turns it by hand". It now reads "on a phone, the game starts upright and turns with the phone, whatever its auto-rotate setting;".

I left the open question "Portrait orientation possibilities — for the real-world layer specifically, or more broadly." (M3) open. Tell me if this decision answers it.

The online copy is still v0.826.0, which has the tutorial step and the rotate button.

Should I put v0.827.0 online?

---

### Dani · 2026-12-14 09:12

no it's ok thanks. can we close the conversatio

---

### Claude · 2026-12-14 09:12

I'll close the session now: the HISTORY.md entry, the status in CLAUDE.md, the conversation text and the picture book. It's about 15 minutes of work.

There's a v0.828.0 commit from 08:53 that this session didn't make, so another session is working in this folder. I'll check it before writing anything.

The conversation has no pictures this time, so there's no picture book. Now I'm writing the HISTORY.md entry and the status.

Committing the status and history now, then saving the conversation text to claude-logs.

---

Closed on 14 December 2026 at about 09:20: v0.826.0 (the game starts upright on a phone; a Turn the game step in the tutorial) and v0.827.0 (the step and the Turn the game button removed). M1 testing updated to v0.826.0, its grass colour and map imported, and v0.826.0 put online at about 00:56; v0.827.0 isn't online (Dani: "no it's ok thanks"). Tessera Records: the decision On a phone, the game starts upright, in place of the one of 29 November. M1 testing is at v0.826.0 until Dani presses Update M1 testing. No pictures this session.
