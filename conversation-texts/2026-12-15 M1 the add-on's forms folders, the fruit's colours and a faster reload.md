# 2026-12-15 M1 the add-on's forms folders, the fruit's colours and a faster reload

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Its images are in images\2026-12-15 M1 the add-on's forms folders, the fruit's colours and a faster reload\, shown or linked where they came. Private: never commit or share.

---

### Dani · 2026-12-15 11:54

can you modify the blender addon feature that creates 4 forms so that it hides the folder the original objects are in instead of the objcts themselves. before starting
what errors can come out of creating a folder (if one doesn't exist yet) and placing the objects inside? How would the plugin know which objects to put in the folder?

---

### Claude · 2026-12-15 11:55

Looking at the add-on's Forms code and how Send to game decides what's hidden, so I can answer from what's actually there.

Checking two Blender facts on a blank file in the background before I answer: whether an object in two folders stays visible when one is hidden, and whether Send to game sees a hidden folder.

No code changed yet. The feature you mean is **Make the 4 forms**, in the Forms panel. Right now it hides each piece with its own eye icon. (Cut into forms doesn't hide anything.)

I tested a few things on a blank file in Blender 5.2, run in the background. Below, "folder" means a Blender collection.

## How the add-on would know which objects go in the folder

It already knows. Pressing a form's **Save** stores the selected objects in the .blend file as that form's pieces. Every object saved to any form from form-1 to form-4 goes in the folder. Nothing else does.

Example: form-1 has the stalk and bulb-1 to bulb-6, and form-4 has only the stalk. The folder gets 7 objects: the stalk once and the six bulbs. A reference object you never saved to a form stays where it is, still shown.

## What can go wrong

1. **A piece in two folders.** In Blender, one object can sit in several folders at once. If one of its folders is hidden and another is shown, it stays visible; I checked this. So the add-on has to move each piece out of its other folders, not add a second link. The cost is that pieces leave folders you put them in. A folder you make inside the pieces' folder is fine: hiding the outer folder hides it too.
2. **The name is taken.** If a folder with that name already exists, Blender names the new one "form pieces.001"; I checked this too. The fix: the add-on remembers its folder the same way it remembers the pieces. Then renaming the folder doesn't break anything, and if you delete it, the next Make builds it again.
3. **Blender can't copy hidden objects.** Make the 4 forms copies the pieces to join them. Today it stops with "these pieces are in a hidden collection". The fix: it shows the folder, makes the forms, then hides the folder again. Show and Show all pieces would show the folder too.
4. **The eye and the tick box.** A folder has an eye (hide) and a tick box (leave it out of the view layer). If you untick the box, the Forms panel can't find the pieces any more and says no form has pieces. The add-on would use only the eye. If the box is unticked, its message would tell you to tick it.
5. **An object that stops being a piece.** Say you save form-2 again without bulb-3, and bulb-3 is in no other form. It stays in the folder, hidden, so the game doesn't show it.

Send to game works as before. It leaves out anything hidden, a hidden folder counts, and that holds after the file is saved and reopened.

After the change, Make the 4 forms would turn every piece's own eye back on and hide only the folder. Then one click on the folder's eye shows all the pieces.

## Questions

**Q1.** Which folder should it hide? I recommend this: if one of your folders already holds all the pieces and nothing else, the add-on hides that one and nothing moves. Otherwise it makes a folder named "form pieces" and moves the pieces into it. I wouldn't just hide whatever folder the pieces are in, for two reasons:
- If the pieces sit in the Scene Collection at the top, it has no eye, so it can't be hidden.
- If their folder also holds things that aren't pieces, those would disappear from the game too.

**Q2.** For problem 5, an object that stops being a piece: I recommend leaving it in the folder, hidden, and naming it in Make's report. If it moved out and showed, the game would draw it in all four forms.

---

### Dani · 2026-12-15 12:11

i don't know how to process all this information. 
would it be safest to always move the saved pieces into a folder of their own?

---

### Claude · 2026-12-15 12:11

Yes. That's the safest way, and the simplest.

Here's how it would work:

- **Make the 4 forms** moves every saved piece into a folder called "form pieces". It makes the folder if there isn't one. Then it hides that folder.
- To see the pieces again, you click the folder's eye once.

There's one side effect. If you had put pieces in folders of your own, they leave those folders. If you want to keep a folder of your own, drag it inside "form pieces" and the add-on leaves it there.

Shall I build it?

---

### Dani · 2026-12-15 12:13

yeah go ahead

---

### Claude · 2026-12-15 12:13

Building it now. First I'll read the Forms panel, the join code it uses and the README's Forms section.

The add-on's Make the 4 forms, Show and Show all pieces all need the change. Let me check what Game check says about forms, then write the code.

Now writing the change in the add-on.

Now the three buttons: Show, Show all pieces / Show the forms, and Make the 4 forms.

Now testing it in Blender 5.2 in the background, on made-up pieces spread over several folders. First, how the export script is run, so the test can also check what Send to game would keep.

All 40 checks pass, and the export leaves every piece out as hidden. One last check: that the add-on remembers the folder after the file is reopened, and switches off cleanly.

Works after reopening too. Now the README's Forms entry.

Now the version, and Dani's unsaved key.js changes, which go into this version.

Dani's saves changed nine numbers in key.js at 11:41: the wayfinder's hops, the porous rocks' drops, the bulbs' fruit size, spread and lean. Updating their notes.

PowerShell added a byte-order mark to package.json; removing it.

One test pins the porous rocks' drop totals, which Dani's save just swapped (12 fragments and 8 water drops). Looking at it.

Tests pass (294/294). Committing v0.837.0.

I've made the change in v0.837.0 (add-on 1.30.0), committed at 12:21 and pushed.

**What happens now:** when you press **Make the 4 forms**, the add-on moves all the saved pieces into a folder called **form pieces**, at the top of the Outliner, and hides that folder. To see all the pieces again, click the folder's eye once.

A few details:
- **Show the forms** puts the pieces in the folder and hides it too. **Show** and **Show all pieces** open the folder.
- If you put a folder of your own inside "form pieces", the add-on leaves the pieces in it where they are.
- You can rename the folder. The add-on still finds it.
- If you take a piece out of every form, it stays hidden in the folder. Make the 4 forms then tells you its name, so you know it won't be in the game.
- Before, Make the 4 forms stopped if a piece was in a hidden folder. Now it moves that piece into "form pieces" and makes the forms.

I tested it with made-up pieces in Blender 5.2, run in the background. Every check passed. Send to game still leaves out the hidden pieces, and the folder is still found after the file is saved and opened again. It hasn't been pressed in a Blender window yet.

To get it, restart Blender. You don't need Update M1 testing for the add-on.

This version also includes your slider saves from about 11:40 this morning: the wayfinder's hops, and the porous rocks' and flower bulbs' sliders.

---

### Dani · 2026-12-15 12:51

the form pieces don't need editing once they are made. the addon needs further improvement. 
once the 4 forms are created, isn't it better to put them in a folder and hide it, while keeping the original visible? can you find suggestions around that. don't do anything yet

---

### Claude · 2026-12-15 12:52

Before suggesting anything, I'm checking one thing in the export: whether Send to game can still read the forms when they sit inside a hidden folder.

---

### Dani · 2026-12-15 12:53

[Request interrupted by user]

sorry for interrupting. the 4 sliced pieces are also similar, they don't need editing once made. the hidden objects not being sent is a good thing i'd like to keep, but at the same time they don't need to be shown once they've been made and sent

---

### Claude · 2026-12-15 12:54

Got it. I'll run the read-only check I'd started on your three harvestable files. It decides which suggestion is simplest.

Here's what I found, and what I suggest. I haven't changed anything.

**What I found**
- Forms inside a hidden folder still go to the game. I tested it.
- In flower-bulbs4, your 28 pieces are already in a folder of your own, called "original".
- The one problem: if the originals stay shown, Send to game puts them into every form, on top of the forms.
- In your three harvestable files (flower-bulbs4, arching-flower01, porous-rock08), nothing else shown would go to the game. The only shown objects outside the forms are the 4 lights in "lights.002", and lights never go to the game.

**My suggestion**
1. **Make the 4 forms** puts form-1 to form-4 in a folder called "forms" and hides it. Your pieces stay where you keep them, shown. The add-on stops moving pieces, which undoes this morning's change (v0.837.0). When Join a copy makes a form, it does the same.
2. **Cut into forms** works the same way. Your object stays whole and shown, under its own name, and the 4 cut forms go into the hidden "forms" folder. On 2 December you asked for no folder there and for the object itself to become form-1; this replaces that.
3. **Send to game:** when a file has form-1 to form-4, only the forms go to the game, plus any items the file holds, like the fruit. Your originals, references and lights stay out, shown or hidden. Hidden objects still never go in. A file with no forms works as it does now.
4. The **Show the forms** button goes. The forms folder's eye does the same job.

One warning until then: don't restart Blender and press Make the 4 forms in flower-bulbs4. This morning's version would move your 28 pieces out of "original" into a new folder.

Want me to build these four changes?

---

### Dani · 2026-12-15 13:03

yeah let's give it a go

---

### Claude · 2026-12-15 13:04

Building it. First I'll read the Cut into forms code and the part of Game check that copies the export's rules.

Writing the change now: the forms go into a hidden "forms" folder, the pieces stay shown, and Send to game sends only the forms. Cut into forms, Join a copy and Game check follow the same rule.

Swapping the morning's pieces-folder helpers for the new forms-folder ones.

Now Show, Show all pieces and Make the 4 forms.

Now the Show all pieces button (dropping Show the forms), Join a copy, and the panel text.

Now Cut into forms: the object stays whole, and the four forms are cut from copies and put in the hidden folder.

Now Game check, so it says what the export will do.

Now the export script itself: for a file with forms, only the forms go in.

The import report would name all 28 pieces as left out. I'll shorten long lists to the first five and a count.

The Forms part passes all 23 checks, and Game check reports the new rule. Cut into forms has a bug in my edit; looking at it.

The loop already used the name `gone` for something else. Renaming mine.

Your map saves since this morning go into this version too. Raising the version and running the tests.

I've built it in v0.838.0 (add-on 1.31.0), committed at 13:10 and pushed. It replaces this morning's version, so the add-on no longer moves your pieces.

**What happens now:**
- **Make the 4 forms** puts form-1 to form-4 in a folder called **forms** and hides it. Your pieces stay where they are, shown. To see the forms, click the folder's eye.
- **Cut into forms** keeps your object whole. The 4 cut forms go into the same hidden folder, in place of any old ones.
- **Join a copy**, when it makes a form, puts it in that folder too.
- **Send to game** sends only form-1 to form-4. Your pieces, references and lights stay out, even when they're shown. Hidden things still never go in. A file with no forms works as before.
- The **Show the forms** button is gone, because the folder's eye does that job.

**Tested:** I pressed Make the 4 forms on a copy of your flower-bulbs4 in the scratchpad, without touching your file. The new forms have the same triangles as the ones you made (980, 715, 460 and 170). All 28 pieces stayed shown in your "original" folder, and the export held only the four forms. Every other test in Blender 5.2, run in the background, passed. It hasn't been pressed in a Blender window yet.

**One thing to know:** in porous-rock08, form-1 is the whole rock. To cut it again, rename it first (for example to porous-rock), or the add-on will refuse and tell you why.

To get it, restart Blender. Send to game already uses the new rule, because it runs from the trial's folder. This version also includes your map saves from today.

---

### Dani · 2026-12-15 14:24

Join a copy, when it makes a form, puts it in that folder too.
What's this for again? was it in the addon before?

---

### Claude · 2026-12-15 14:25

Yes, it was already in the add-on. You asked for it on 5 December: "is there a way to copy several objects in blender then create a single joined copy of them (not linked). if not please add a button to the blender addon".

**What it does:** you select some objects and press Join a copy. It makes one new joined object from copies of them, with their modifiers applied. Your originals stay as they are. Normally it names the new object copy-1, copy-2 and so on, and puts it at the top of the Outliner, shown.

**How it ties to forms:** on 6 December you planned to make the forms one at a time. You'd press Show for form-2, which selects its pieces, then press Join a copy. When the selection is exactly one saved form's pieces, Join a copy names the result form-2 instead of copy-1. Make the 4 forms came later the same day and does all four at once.

**What changed today:** only where that one form goes. Before, it sat at the top of the Outliner, shown. Now it goes into the hidden "forms" folder, like the forms Make the 4 forms makes. Any other join still makes copy-1, shown, as before.

So you only need Join a copy for forms if you want to remake a single form. Make the 4 forms covers everything else.

---

### Dani · 2026-12-15 14:26

do i still need it for anything?

---

### Claude · 2026-12-15 14:26

I'll check your files from 5 December on for anything Join a copy made outside forms (objects named copy-1, copy-2…). This only opens them to read; nothing gets saved.

No, not for forms. Make the 4 forms does that job, and remaking all four takes the same one click as remaking one.

Outside forms, Join a copy is a general modelling tool. It turns several objects into one, keeping each one's modifiers. Blender's own way (Shift+D, then Ctrl+J) messes those up, which is why you asked for the button. I opened your 32 files in Tessera\3d saved since 5 December, and none has an object it made (copy-1, copy-2…). So it looks like you haven't used it that way, unless you renamed what it made.

I'd keep it. It's one button, and it'll save you trouble the day you need one object from many pieces, for example for a prop. If you'd rather have a tidier panel, I can remove it.

---

### Dani · 2026-12-15 14:30

i like to clean un-needed things. can you remind me if possible why i asked for it or which model

---

### Claude · 2026-12-15 14:30

I'm looking up your 5 December session to find what you were modelling when you asked for Join a copy.

You asked for it while modelling the **arching flower**. On 5 December at about 21:50 you saved arching-flower02, and a few minutes later you asked: "is there a way to copy several objects in blender then create a single joined copy of them (not linked)". That night you split the flower into the files "original arching-flower02" to "05".

A few hours later, on 6 December, you said what it was for: "after saving each scene, i'll be using the join copy buttons to make the 4 forms". So it was always the way to make forms by hand, one at a time. Make the 4 forms came the same night and does the joining for you. Since then you've had no other use for it: none of your files has a copy-1.

I recommend removing it. Make the 4 forms joins the pieces itself, so it keeps working. Removing it takes away the Join a copy section in the panel and its line in the how-to text. If you ever need a joined copy again, Blender's Shift+D then Ctrl+J does it, but it handles modifiers badly.

Shall I remove the Join a copy button and its panel section from the add-on?

---

### Dani · 2026-12-15 14:33

yeah go ahead thanks

---

### Claude · 2026-12-15 14:33

I'm removing the Join a copy button and section from the add-on now, then I'll update the README, test it in Blender and save it as a new version.

Now the joining code: I keep what Make the 4 forms uses and remove the button's own parts.

Now matching_form (only Join a copy used it), Show's words, and the operator and panel.

Code's changed; now running the add-on's tests in Blender (the forms, Cut into forms, and your flower-bulbs4 copy).

Both parts pass (0 fails). Now the panel drawing and your flower-bulbs4 copy.

Same result as before: the same triangles, the forms hidden in their folder, and all 28 pieces shown. Now the README.

Now the test note for this version, then the version number, npm test and the commit.

I've removed Join a copy from the add-on in v0.839.0 (add-on 1.32.0). It's saved and backed up.

**What changed:**
- The Join a copy section is gone from the Tessera panel. Forms now sits right under Origins to joints.
- When you press Show on a form, its message no longer tells you to use Join a copy. Show still shows and selects that form's pieces, so you can check them or save them again.
- Make the 4 forms works as before. It does the joining itself.

**Tested:** I ran Blender in the background on a copy of your flower-bulbs4. Make the 4 forms gave the same forms as yours (980, 715, 460 and 170 triangles), hidden in the forms folder, with all 28 pieces shown. Show, Show all pieces and Cut into forms also worked as before. I haven't tried it in an open Blender window yet.

Restart Blender to get it.

---

### Dani · 2026-12-15 14:48

the addon has an issue, it uses the same folder names for both button and hiding tools. if a file were to contain both, they would overwrite each other. instead, can you make the cutting feature folder names be cut-form-1 to 4, and the other one can remain form-1 ti 4. 
i feel the names of the folders aren't clear enough. can you make suggestions

---

### Claude · 2026-12-15 14:49

You're right. Both buttons name what they make form-1 to form-4 and put it in the same folder, "forms". So pressing one replaces what the other made.

There's one catch with renaming: the game only reads objects named form-1 to form-4. A rock cut into cut-form-1 to cut-form-4 would show nothing in the game. So the cut forms need a rule for reaching the game.

**Q1.** I recommend that Send to game takes cut-form-1 to 4 when the file has no form-1 to 4. If a file has both, form-1 to 4 go to the game, the cut forms stay out, and Game check says so. For example, porous-rock would send its cut-form-1 to 4 as its forms. In flower-bulbs, the forms made from your pieces would go, and any cut forms beside them would stay out.

**Q2.** For the folders, I recommend naming each by how its forms were made:
- Make the 4 forms → **joined forms**, holding form-1 to form-4, joined from your pieces.
- Cut into forms → **cut forms**, holding cut-form-1 to cut-form-4.

A file that already has a folder called "forms" would have it renamed to "joined forms".

One note on porous-rock08: its form-1 to form-4 came from the old cutting, so under Q1 they would still win over any new cut forms. Before you cut it again, delete its old form-2 to form-4 and rename form-1, which is the whole rock.

Shall I build it this way: cut-form-1 to 4 in a folder "cut forms", Send to game taking them when a file has no form-1 to 4, and form-1 to 4 in a folder "joined forms"?

---

### Dani · 2026-12-15 14:52

agree on the folder names

---

### Claude · 2026-12-15 14:53

I'll build it: cut-form-1 to 4 in "cut forms", form-1 to 4 in "joined forms". Since you agreed on the names, I'm also using my Q1 recommendation, because without it a cut rock would show nothing in the game. When a file has no form-1 to 4, Send to game sends its cut forms as the forms. Let me read the parts involved.

The game itself stays as it is; only the add-on and Send to game change. Editing the Cut into forms part first.

Now the forms' folders, the naming and the clearing.

Now Make the 4 forms' words, and its panel text.

I'm still in the add-on. The cut and joined forms now have their own names and folders, and next I'll update Game check and the export.

Now Game check.

Now the export, which Send to game runs:

Now testing it in Blender. I'm updating my test script for the new names first.

Expected; I write that part now.

All three parts pass. One wording fix ("form-2, which go" should be "goes" for one), then I'll test the export.

Everything passes. The two panels marked FAIL are the same as before: they need a window to measure, which background Blender doesn't have. Now the README.

Now the README edits.

That one was already changed by my earlier edit; nothing was written, so I'm running the other two again.

Adding this version's test note after the v0.838.0 one, then the version, tests and commit.

I've built it in v0.840.0 (add-on 1.33.0). It's saved and backed up.

**What changed:**
- **Cut into forms** now makes **cut-form-1 to cut-form-4** and puts them in a hidden folder called **cut forms**.
- **Make the 4 forms** still makes **form-1 to form-4**, in a hidden folder called **joined forms**.
- Neither button replaces the other's forms anymore.
- Any folder called "forms" from the last version is renamed "joined forms" the next time you press Make the 4 forms.

**Getting cut forms into the game:** you agreed on the folder names but didn't answer Q1, so I went with my recommendation, because without it a cut model would show nothing in the game. If a file has no form-1 to 4, Send to game sends the cut forms as the forms. If it has both, form-1 to 4 go and the cut forms stay out. Both buttons and Game check tell you when that happens. If you'd rather it worked another way, say so.

**Before you cut porous-rock08 again:** rename its form-1 (the whole rock) and delete its old form-2 to form-4. Otherwise those old forms go to the game instead of the new cut ones. Cut into forms will warn you if you forget.

**Tested:** I ran Blender in the background on test files and on a copy of your flower-bulbs4. Everything worked, including what Send to game exports, and flower-bulbs4's forms came out with the same triangles as yours. I haven't tried it in an open Blender window yet.

Restart Blender to get it. Send to game uses the new rule straight away.

---

### Dani · 2026-12-15 15:55

too much text in the addon makes it harder to find things. for the reports and errors and help, can you put them in tiny arrow buttons in top right of each section so they appear when clicked

![Dani's image 001](<../images/2026-12-15 M1 the add-on's forms folders, the fruit's colours and a faster reload/001 Dani.png>)

---

### Claude · 2026-12-15 15:57

Now each section's panel.

The panels are done. Next I'll update the add-on's header notes, then test it in Blender.

The test touches the add-on's settings file, so I'll point Blender's config folder at the scratchpad. That way your real settings aren't touched.

A setup splash covered the panel, so I'll hide it and the Transform panel and take the picture again.

The arrows sit at the right of each header, and Cut into forms shows the red warning sign. Forms is open with its report. One more picture at a smaller scale to see Send to game and Game check:

I've built it in v0.841.0 (add-on 1.34.0). It's saved and backed up.

**How it works now:**
- Each section has a tiny arrow at its top right. Click it to show that section's help and its last report, and click again to hide them.
- Send to game has no header, so its arrow sits right beside the Send to game button.
- Everything starts hidden, and each section remembers whether you left it open, even after a restart.
- The **?** at the top of the Tessera panel is gone, because the arrows do its job.

**I added one thing so problems don't hide:** while a section's text is hidden, its arrow turns into a **red warning sign** if there's an error in it. That covers a failed import, a button that went wrong, or a problem line in Game check. While Send to game is sending, its arrow is an **hourglass**. Your files currently show the red sign on Game check, because of the 980-triangle line.

**Tested:** I opened Blender with factory settings for a few seconds and took a picture of the panel. Each arrow is at the right of its header, and the red signs show on Cut into forms and Game check. Here it is: C:\Users\someo\AppData\Local\Temp\claude\s\179940979684\scratchpad\arrows3.png

Restart Blender to get it.

![Claude's image 002](<../images/2026-12-15 M1 the add-on's forms folders, the fruit's colours and a faster reload/002 Claude to Dani.png>)

---

### Dani · 2026-12-15 17:27

why isn't the model i'm trying to update not updating. the fruit object doesn't contain yellow anymore yet in the game one of the fruits remains yellow

---

### Claude · 2026-12-15 17:27

I'll look at the fruit model files, the exported game files, and how the game picks the fruit's model.

Now a look inside the copy: every object named fruit, its collections, and which materials its faces use.

The script never saves the .blend, so I'll put the fix at its start, before anything is exported.

Now I'll test it through the real import, the same path Send to game takes. It reads her flower-bulbs6.blend and writes into a scratch folder.

I found it and fixed it in v0.842.0. It's saved and backed up.

**Why the fruit stayed yellow:** In Blender's Material tab, every colour slot has a small Link menu beside the material's name, set to either Object or Data.
- Your fruit's first slot is set to Object, and shows "Material" (dark purple).
- Under it, the fruit's mesh still holds the old orange "Material.008".
- The exporter that makes the game's file reads the mesh's material and skips the object's. So one of the fruit's three colours stayed orange-yellow in the game, though Blender showed it purple.

The pieces on your plant in "original" are also set to Object. My guess is the fruit's slot picked that up when you copied colours from them.

**The fix:** the export now sends what Blender shows, whichever way a slot is set. Your file stays as it is, and you don't need to change anything.

**What to do:** in flower-bulbs6, press **Send to game** again. You don't need to restart Blender or update M1 testing.

**Checked:**
- I ran the real import on your flower-bulbs6.blend into a scratch folder, and fruit.glb now comes out in "Material" in place of the orange.
- Your bulb forms came out exactly as before.
- Of your other model files, none has this problem, so nothing else changes colour in the game.
- Two bulbs on the plant (Sphere.011 and Sphere.012) are orange in Blender too, so they stay orange in the game. That's correct, not this bug.

---

### Dani · 2026-12-15 17:40

there is a massive lag spike when the browser reloads. is it the bulb object being too heavy?

---

### Claude · 2026-12-15 17:40

I'll measure what the game spends its time on while it reloads, so we know whether the bulbs are the cause or something else is.

Now the measuring runs, on M1 testing (port 4892), where you build your map.

Two big stalls on loading: about 2.9 s, then about 2.1 s. The bulbs don't stand out so far. I'll profile the whole load, then compare with the bulbs held back.

Stalls vary from run to run (5.4 s, then 3.1 s), and the profiler slows the page down itself. So I'll compare three loads with the bulbs and three without, with the profiler off.

No, the bulbs aren't the cause. I measured M1 testing reloading in a hidden browser on your computer's graphics card. I loaded it three times with the bulbs' model and three times with it held back:

| | Freeze on reload |
|---|---|
| With the bulbs | 5.5 s, 5.1 s, 5.1 s |
| Without the bulbs | 5.2 s, 2.7 s, 5.1 s |

The freeze is about 5 seconds either way. The bulbs' file is light: about 1,000 triangles a form, against 558 KB for the giant flower's file and 647 KB for the arching flower's.

**Where the 5 seconds go**, on every reload:
- **About 1.5 s:** the graphics card prepares the game's looks for the first picture, one after another.
- **About 0.7 s:** the game works out where you can stand on each giant flower's leaves and head.
- **About 0.7 s:** it draws the item pictures for the bag.
- **About 1.1 s:** it builds the rest of the planet: tiles, plants and things.
- **About 0.3 s:** it starts up the graphics.

If you have the trial and M1 testing open at the same time, Send to game reloads both at once. They then share the computer, so the freeze gets longer.

**My recommendation:** speed it up without changing anything you see.
- **The looks:** have the graphics card prepare them side by side before the first picture, not one at a time.
- **The giant flowers:** speed up the standing-places maths. One step in it is much slower than it needs to be.
- **The item pictures:** draw them after the game is showing.

My guess is the freeze drops to about 2 seconds. I'll measure before and after to confirm.

Should I speed up the game's reload this way?

---

### Dani · 2026-12-15 17:47

no because it wasn't there before. what changed?

---

### Claude · 2026-12-15 17:47

I'll find out. First I'll check what changed in the game's code over the last few versions, and how a model sent from Blender makes the pages reload.

---

### Dani · 2026-12-15 17:48

(sent while Claude was working) could it be blender imports?

---

### Claude · 2026-12-15 17:54

Neither the Blender imports nor the game's code changed it, as far as I can measure. Every test came out the same, on your computer and its graphics card:

| What I tested | Freeze on reload |
|---|---|
| Today's game with today's models | about 5 s |
| Today's game with your 10 December models | about 5 s (slightly longer than with today's) |
| The game as of 10 December (v0.800.0) and 13 December (v0.825.0) | about 5 s |
| Holding back the bulbs' model | no change |
| A reload with a full save (key items, harvestables, max tools) | about 3 s |

So the freeze I described earlier has been there since at least 10 December. Whatever makes it worse for you is something my test browser doesn't have. These questions should find it:

**Q1.** When it lagged, were the trial and M1 testing both open? Send to game reloads both at the same moment, and they slow each other down. If they were, I'd keep only M1 testing open while you send models.

**Q2.** Was the map editor open inside the game? It reloads and builds its own map too.

**Q3.** Have you moved a slider recently without saving, such as Per tile? An unsaved slider lives only in your browser, so my tests can't see it.

I've stopped my test server, and nothing of yours was changed.

---

### Dani · 2026-12-15 17:57

all these possibilities existed before. it's only today this happens, and mostly when i send to game from blender then switch screens.. it's annoying

---

### Claude · 2026-12-15 17:57

That detail helps. It happens after Send to game from Blender, just as you switch over. Today's add-on changes (1.30.0 to 1.34.0) touched Send to game and how the panel redraws, so I'll check whether Blender keeps working after a send and holds up the computer.

---

### Dani · 2026-12-15 17:57

(sent while Claude was working) i starting a worktree conversation to work on item deliveries and and picking them up

---

### Claude · 2026-12-15 17:59

I couldn't find what changed today. Everything I could check is the same as before:

| What I checked | Result |
|---|---|
| The game's code | Today's only change was the wayfinder's lamp colours. Versions from 10 and 13 December freeze just as long (about 5 s). |
| Your models | Your 10 December models freeze as long as today's, and holding back the bulbs changes nothing. |
| Send to game | Takes 2.7 s with flower-bulbs6 and 2.6 s with yesterday's flower-bulbs3. No slower. |
| The add-on | Stops all its work once a send finishes. |
| Your computer | Plenty of disk space and memory, no leftover Blender, and nothing busy in the background. |

**Why it hits when you switch:** Chrome doesn't draw a page you can't see. When Send to game reloads the game behind Blender, Chrome waits until you switch to it. Then it prepares all the looks at once, the roughly 2-second part of the freeze, at the moment you arrive. That has always worked this way, so it doesn't explain why it's worse today.

**What I can do:** the speed-up I suggested earlier cuts exactly that 2-second part, because the looks would be prepared side by side, not one after another. It would also speed up the rest of the reload. It's the practical fix while the cause stays unknown.

To find the cause, tell me next time it happens: which window was hidden, and roughly how long it froze.

I've changed nothing in the game.

---

### Dani · 2026-12-15 18:10

what if it complicates other things or makes a mess

---

### Claude · 2026-12-15 18:10

It's a fair worry. Here's how each part could go wrong, and how I'd keep it safe.

**1. Preparing the looks side by side** (saves about 1.5 s)
- **What could go wrong:** the first picture could appear a moment later than now, but without the freeze. If your browser can't prepare looks side by side, it works as it does now.
- **Risk: low.** The game already does this for the looks it needs later. I'd only move it to before the first picture.

**2. The giant flowers' standing-places maths** (saves about 0.5 s)
- **What could go wrong:** if I got it wrong, the places where you can stand on leaves and heads would shift.
- **How I'd prevent it:** before saving, I'd check that the new maths gives exactly the same numbers as the old, for every giant flower on your map. If even one number differs, it doesn't go in.

**3. Drawing the item pictures later:** I'd leave this one out. You might open the bag and catch a picture still missing, so it changes something you could notice.

**How I'd keep it from making a mess:**
- Each part gets its own version, like the four lag fixes on 12 December. You can undo either one alone, and I'd note the version to go back to.
- I'd measure the freeze before and after each part, so you'd know what each saved.
- **The real risk is the other session.** Your deliveries work changes the same game file. If both sessions change it at the same time, joining the two afterwards can tangle. So I'd wait until the deliveries work is in, then do these two parts.

Should I do parts 1 and 2, each as its own version, once your deliveries work is in?

---

### Dani · 2026-12-15 18:11

let's wait then

---

### Claude · 2026-12-15 18:11

OK, I'll wait. Once your deliveries work is in, tell me and I'll do the two parts, each as its own version. I'll also put it in the handover at the end of this session, so it isn't lost.

The other session's new version (v0.843.0) needs to reach your trial folder, so your trial and Update M1 testing get it. I'll check this folder is clean, then bring it in.

I brought the other session's new version into your trial folder. It's v0.843.0, the machine's delivery: what a machine makes rises out of it, floats, flies to you, and then the spin and hop play, as for a chest. Your open trial reloads by itself to show it. To get it in M1 testing, press Update M1 testing.

I checked the game file for errors and found none. The other session knows it's in, and that I'm making no changes here until its work is done.

The other session says v0.843.0 is all of its delivery work for now. If you ask it for changes, it will tell me, and I'll bring them into your trial folder.

So the speed-up can start now. It would still clash if you ask that session for delivery changes while I'm working, so it's safest once you're happy with the deliveries.

Should I start the two parts now, or wait until you've finished with the deliveries?

---

### Dani · 2026-12-15 18:16

go ahead thanks

---

### Claude · 2026-12-15 18:17

Starting now, one part at a time, each as its own version. First I'll bring this folder up to date and read the code around the first frame.

The rule for when the game draws is clear. I'll check whether the blur is on, since it changes which looks the first picture needs.

Before: 5.2 s each time (2.9 s building, then 2.0 s on the first picture). Now part 2, the giant flowers' maths.

Now the same kind of change in the step before it, which reads each triangle.

Now the check that the answers are identical. A script runs the old and new maths side by side on the triangles of your real models, plus thousands of random ones, and compares every number.

Identical: 652 grids, 166 million numbers compared, not one different. Now I'll time the real load in the browser.

Now the README entry and the comment, with the numbers I measured.

Loads cleanly and all 294 tests pass. Saving v0.844.0.

Saved as v0.844.0. Now part 1, preparing the looks before the first picture. First I'll check how three.js, the drawing library the game uses, tells when a look is ready, so the wait can't block.

Name clash: the game already has something called that, and your open trial just reloaded with the error. Fixing it now.

Fixed. Your trial was broken for about a minute and has reloaded with the fix. Now the timing.

The first picture looks the same before and after. Now the other path: a reload with the blur turned off.

Works with the blur off too, with no errors. I'll stop my test server and save this as v0.845.0.

Both parts are done, each saved as its own version and backed up. Your open trial already has them, and nothing in the game looks or plays differently.

**v0.844.0, the giant flowers' standing places:** working out where you can stand on leaves and heads now takes about 0.5 s instead of 0.65 s. I checked the new maths against the old on your real models: 652 grids, 166 million numbers, all identical.

**v0.845.0, the first picture:** the graphics card now prepares the game's looks side by side before the first picture, not one at a time.
- The freeze on the first picture dropped from 1.7 s to about 0.7–0.85 s.
- The game shows about 0.8 s sooner.
- The page stays usable while the looks are prepared.
- The first picture looks the same as before, with the blur on and off.

**All in all**, a reload freezes for about 1.2 s less than before. That's less than my guess of about 2 s, because building the world itself still takes 2–2.7 s.

**One slip:** for about a minute during the work, your open trial showed an error because I'd reused a name the game already had. I fixed it straight away, and it reloaded fine.

**To undo:**
- **Only the first-picture change:** go back to v0.844.0.
- **Both:** go back to v0.843.0, the other session's delivery work.

To get these in M1 testing, press Update M1 testing. I've told the other session about the two new versions, so if it makes another, it will take v0.846.0 or later.

The other session is making v0.846.0 for you: what a machine makes will fly straight to you when you claim it, as a key item does, without floating over the machine first. When it's done, it will tell me, and I'll bring it into your trial folder. If I make another version after that, it will be v0.847.0 or later. Nothing needs doing from you.

v0.846.0 is in your trial folder. I'll load the game once to check it still starts cleanly with both sessions' changes together.

v0.846.0 is now in your trial folder: what a machine makes flies straight to you as soon as you claim it, as a key item does, then spins and hops. Your open trial has reloaded with it.

I loaded the game once in a hidden browser: it starts without errors, with the other session's change and my two speed-ups together. To get it in M1 testing, press Update M1 testing.

---

### Dani · 2026-12-15 18:37

great work. we can close

---

### Claude · 2026-12-15 18:37

Closing the session. I'll update the handover and the history, save the conversation and its pictures, and back everything up.

Now the handover. Reading the trial's CLAUDE.md as it stands.

That session found why bulbs stayed on harvested plants: shown pieces outside the forms. This session fixed it in v0.838.0, where Send to game sends only the forms. Writing the handover now.

The other session closed, and its handover touches the same two status lines I just edited. I'll look at its changes before merging, so both sets of lines are kept.

Now your saves: what changed in key.js and planet-plan.js.

The test that tracks your drop sizes needs your new values: fruit 1.9 and rock fragments 1.1.

All 294 tests pass. Now the history entries. Reading the top of HISTORY.md, including the other session's new entry.

I'll pull your exact words from this session's log, so the history entry quotes you correctly.

I'll check one claim in that entry: that the 12:42 import was committed with v0.838.0.

Now committing the handover, your imports and their backups, then pushing.

Saved and pushed. Now the conversation texts for claude-logs. I'll check how the last one was titled.

---

Closed on 15 December 2026 at about 19:00: v0.837.0 to v0.842.0, v0.844.0 and v0.845.0 (the add-on's forms in folders of their own, joined forms and cut forms, the pieces shown, Send to game sending only the forms; Join a copy removed; cut-form-1 to cut-form-4; the add-on's arrows; materials linked to the object sent as Blender shows them; a reload's freeze about 1.2 s shorter). v0.843.0 and v0.846.0, the machine-gifts session's, taken into the main folder. No cause found for the reload freeze Dani found new today after Send to game; she is to say which window was hidden and how long it froze. No Tessera Records entries. M1 testing at v0.846.0; Blender has add-on 1.34.0.
