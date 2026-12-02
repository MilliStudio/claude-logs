# 2026-12-01 M1 Blender's six side views and their gaps

The messages of this conversation, Dani's and Claude's, without the code, tool calls and tool output. Private: never commit or share.

---

### Dani · 2026-12-01 12:59

the blender views addon you made me, for the 6 windows to the left, they're suppossed to always be 
x, -x
y, -y
z, -z

please make it so using the addon also ensures the views aren't changed. sometimes i accidentally rotate one fo them

---

### Claude · 2026-12-01 13:02

Looking at your saved Blender layout to see how the six side views are set up before I change the add-on.

---

### Dani · 2026-12-01 13:03

(sent while Claude was working) oh and make sure the gizmos and overlays are always turned off

---

### Claude · 2026-12-01 13:04

Your new message: I'll turn off the gizmos and overlays in the six side views and keep them off. First I'm checking what your file has now, so I don't touch the big view by mistake.

Blender's own lock stops orbiting, Numpad 4/6/8/2, view changes and rolling in a view, while Numpad . framing still works. Writing it into the add-on now.

Now testing it in a real Blender window on a copy of your file, with a throwaway settings folder so your own Blender settings aren't touched.

Numpad . put the tilted view back straight. Framing didn't move anything, but the object it picked was probably your hidden background. Rerunning with a visible one.

260 of 260 pass. Committing and pushing.

The six side views now stay x, −x / y, −y / z, −z, with their gizmos and overlays off. It's in your Tessera add-on, so there's nothing new to install. It's v0.701.0, saved and pushed.

**To get it:** restart Blender, or press F3 and type Reload Scripts.

- **They can't be rotated anymore.** The add-on turns on the lock that Blender uses for quad view. Orbiting, Numpad 4/6/8/2, Numpad 5 and switching a view to another side all do nothing in the six views. Numpad . framing, panning and zooming still work.
- **They get put back straight** whenever Blender starts, a file opens, or you press Numpad .. Each one goes back to its own side and to orthographic.
- **Gizmos and overlays stay off.** If you turn either one on in a side view, it switches straight back off.
- **The big view isn't touched**, and its gizmos and overlays stay as you set them.

Your x view (top left) was already 1.3° off and in perspective, in both porous-rock02 and giant-flower211. It gets fixed the first time each file opens.

**How it finds them:** by their place. It looks for seven 3D views, takes the six smaller ones in three rows of two, and treats your Animation, Shading and other workspaces as different layouts. If you ever change that layout, it does nothing there and tells you nothing.

**Tested:** in a real Blender 5.2 window, on a copy of porous-rock02, using a throwaway settings folder so your settings weren't touched. Overlays and gizmos I turned on went off again, a tilted view came back straight at Numpad ., and all seven views framed a selected sphere. Pressing the actual key isn't covered, as last time.

Your two map imports from M1 testing on 30 November (21:33 and 22:01) are in this version too. They had been saved but not yet committed.

---

### Dani · 2026-12-01 13:15

how can i make it so the 6 windows scale:
all 6 scale sideways if i click and drag the middle gap
both windows in one row get taller or shorter if i resize using the gap below or above?

---

### Claude · 2026-12-01 13:16

I'll check this on a copy of your layout first: which gaps Blender already moves as one line, and which don't.

---

### Dani · 2026-12-01 13:16

(sent while Claude was working) also can you make the addon hide the header bars of the 6 side windows too

---

### Claude · 2026-12-01 13:18

The readings were taken before Blender redrew, so they're stale. Rerunning with a pause after each move.

Now testing the whole thing on a fresh copy of your file, with the add-on enabled as you have it.

You don't need to do anything yourself: the add-on now handles the gaps, and it hides the header bars of the six side views. It's v0.702.0, saved and pushed. Restart Blender to get it.

**Gaps:**
- **Gap above or below a row:** this already worked. Dragging it resizes both windows in that row.
- **Middle gap:** this was the broken one. In your files the top row's middle gap sat 1 pixel off the other two rows' (2 pixels in giant-flower211). So Blender treated it as two separate gaps: the top row moved on its own, and the bottom two rows moved together. Lining it up wasn't enough, because Blender still kept them apart. The add-on now lines it up and gets Blender to join it into one line. After that, dragging the middle gap in any row moves all three rows.
- **Gap next to the big view:** dragging it only widens or narrows the right column. That's how Blender handles it.

**Header bars:** the header bar and the tool header of the six side views stay off, and switch straight back off if they're turned on. The big view keeps its own.

The gap fix happens when a file opens, and only if a gap is off. Saving a file once keeps the fix, but it would come back by itself anyway.

**Tested:** in a real Blender window on a copy of porous-rock02. I dragged the middle gap in each of the three rows, and all three rows moved together every time. I dragged a row gap, and both windows in the row moved. Header bars I turned back on went off again, and the big view's angle and header stayed as they were. The drags were made by a script that picks the gaps the same way a mouse drag does; I didn't drag them with a real mouse.

---

### Dani · 2026-12-01 13:43

when an object contains more than one mesh, i forgot the shortcul to select one of the meshes inside edit mode.

---

### Claude · 2026-12-01 13:43

In Edit Mode it's **L**. Your keymap has the same keys as Blender's own:

- **L** with the mouse over a piece selects that whole piece. Press it over another piece to add that one too.
- **Shift+L** over a piece deselects it.
- **Ctrl+L** selects every piece that has something already selected. For example, click one vertex, then Ctrl+L.

If L takes in too much, as when two pieces are welded at a vertex, check the **Delimit** setting in the panel at the bottom left after pressing it.

Once a piece is selected, **P**, then **Selection**, splits it off into an object of its own.

---

Continued in the next conversation, "2026-12-01 M1 starting slow again, the Tessera tab's order, the Head gap and heads up to 40°".
