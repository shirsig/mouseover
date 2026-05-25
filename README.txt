mouseover
=========

A small World of Warcraft 1.12 addon for target-aware casting with a
mouseover fallback for helpful actions.

When you use an action, the addon checks your current target first.

If your target is an enemy, attack actions cast on that target normally.

If your target is an enemy and the action is not an attack action, the addon
casts it on a hovered player unit frame when available. If there is no hovered
player unit, it self-casts instead.

If your target is friendly, helpful actions cast on that target normally.

If you have no current target, beneficial self-castable actions should cast on
yourself.

Note: world tooltips do not always provide a usable unit token, so hovering a
character or creature in the 3D world may not work unless it is also targeted.
