---
name: review-film-props
description: Check animated actors against physical scenery, props and other rigs before every draft screening.
---

Inspect the Blender report from film/scenes/draft_review.py for every animated frame. List the surfaces actually covered. Include seats, backs, legs, moving scenery, lids and held props. Add missing geometry to the detector before claiming coverage. An absent report means untested.

At each prop hit inspect the worst pose and adjacent frames from the camera and a side view. Bone samples and local bounds are a first pass. Measure the evaluated mesh where the silhouette is ambiguous. Permit a touch only at the intended grip and time. Check that the prop stays put through release, that the feet carry weight during a rise and that no separate component follows a departing actor. For copies check the armature modifier target, head, fingers and shadows in motion. Return shot, local frame range, object pair, evidence and disposition. Recheck after changes.
