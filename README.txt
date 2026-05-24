mouseover
=========

This is a small World of Warcraft 1.12 addon that enables mouseover casting
for unit frames.

How it works
------------

The addon watches GameTooltip:SetUnit(unit). When the game shows a tooltip for
a unit frame, the addon stores the unit token passed to the tooltip, such as
player, party1, raid5, target, or pet.

When the player uses an action bar slot, the addon hooks UseAction and checks
whether a tooltip unit is currently stored.

If a mouseover unit exists and it is not the current target, the addon:

1. Remembers the current target.
2. Clears the current target without playing the normal target sound.
3. Temporarily disables auto self-cast.
4. Uses the selected action.
5. Targets the spell at the stored mouseover unit.
6. Restores the previous target, if there was one.

This lets spells and actions cast on hovered unit frames without permanently
changing the player's target.

Self-cast fallback
------------------

This version also adds a fallback for the case where there is no tooltip
mouseover unit and no current target.

In that situation, the addon calls UseAction with the self-cast flag enabled.
For beneficial actions such as heals, buffs, shields, and cleanses, this should
make the spell cast on the player.

If there is no mouseover unit but the player does have a target, the addon does
not force self-cast. The action is used normally so the current target behavior
is preserved.

Limitations
-----------

The addon depends on the game providing a real unit token through the tooltip.
It works best with unit frames, party frames, raid frames, player frames, and
other frames that call GameTooltip:SetUnit with a valid unit token.

Hovering a character, creature, or player directly in the 3D game world may
show a tooltip, but that does not always provide a usable unit token. In those
cases, the addon may not be able to cast on that world unit unless it is also
selected as the player's target.

The addon does not inspect whether an action is beneficial, harmful,
ground-targeted, an item, or a macro. It relies on the game client to decide
whether self-cast or unit targeting is valid for the action being used.
