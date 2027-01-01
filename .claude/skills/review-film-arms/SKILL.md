---
name: review-film-arms
description: Check hands and forearms against the animated torso and clothing before draft screenings.
---

Read body hits and torso mesh coverage from film/scenes/draft_review.py. Check forearm, wrist, palm, thumb and digits on both sides through interpolation, turns and idle poses. Verify belly, coat, shoulder and face from a side angle. Signed nearest normals can mislead on open meshes. Inspect the evaluated arm and garment at the peak and on both sides. A missing torso or finger mesh is a coverage gap. Record actor, side, frame range, depth, camera evidence and disposition. Move the elbow pole or target and repeat the whole reach before release.

Test the approach, shared grip, release and recovery separately. Release the near hand before a carried object sweeps across the belly. Follow the other hand until the receiver supports the load. Give seated characters a deliberate resting pose. Check the transition into it, plus fingers returning from applause.

A sweater may contain its own sleeves. Identify skin weights before treating a forearm inside a sleeve as a torso collision. A distant finger outside an open coat can return a negative signed distance. Check both sides in a witness camera and compare the actual garment surface at the peak and adjacent frames. Keep ambiguous cases in the report. See film/batch/scout_side.py.
