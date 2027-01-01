---
name: review-film-props
description: Check animated actors against physical scenery, props and other rigs before every draft screening.
---

Inspect the Blender report from film/scenes/draft_review.py for every animated frame. List the surfaces actually covered. Include seats, backs, legs, moving scenery, lids and held props. Add missing geometry to the detector before claiming coverage. An absent report means untested.

At each prop hit inspect the worst pose and adjacent frames from the camera and a side view. Bone samples and local bounds are a first pass. Measure the evaluated mesh where the silhouette is ambiguous. Permit a touch only at the intended grip and time. Check that the prop stays put through release, that the feet carry weight during a rise and that no separate component follows a departing actor. For copies check the armature modifier target, head, fingers and shadows in motion. Return shot, local frame range, object pair, evidence and disposition. Recheck after changes.

For a chair, test the path before sitting, the turn, feet, knees, resting hands and rise. Test the cushion, back, rear posts and legs individually. Inspect the evaluated hem after skinning and secondary motion. Constrain it in the correct coordinate space, including clearance behind the cushion. See film/batch/scout_seat.py. Check curtain travel even when the actor is concealed.

A rectangular bound around a disk, torn half or opening includes empty space. Compare the actual silhouette and side view before assigning penetration. A grip is valid only on the intended edge during the hold. Track the release and the next free frame. Verify contact again after moving the camera or changing shared props.
