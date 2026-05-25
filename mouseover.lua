local mouseover

do
	local orig = GameTooltip.SetUnit
	function GameTooltip:SetUnit(unit)
		mouseover = unit
		return orig(self, unit)
	end
end

do
	local orig = GameTooltip.FadeOut
	function GameTooltip:FadeOut()
		mouseover = nil
		return orig(self)
	end
end

do
	local orig = GameTooltip.Hide
	function GameTooltip:Hide()
		mouseover = nil
		return orig(self)
	end
end

do
	local pass = function() end
	local orig = UseAction
	function UseAction(unit, clicked, onself)
		local mouseover = mouseover
		if mouseover and mouseover ~= 'target' then
			local _PlaySound = PlaySound
			local target = UnitName'target'
			PlaySound = pass
			ClearTarget()
			PlaySound = _PlaySound
			do
				local autoSelfCast = GetCVar'autoSelfCast'
				SetCVar('autoSelfCast', nil)
				orig(unit, clicked, onself)
				SetCVar('autoSelfCast', autoSelfCast)
			end
			SpellTargetUnit(mouseover)
			if target then
				PlaySound = pass
				TargetLastTarget()
				PlaySound = _PlaySound
			end
		elseif not UnitName'target' then
			orig(unit, clicked, 1)
		elseif UnitCanAttack('player', 'target') and IsHelpfulAction(unit) then
			orig(unit, clicked, 1)
		else
			orig(unit, clicked, onself)
		end
	end
end
