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

	local function IsValidUnit(unit)
		if not unit then
			return nil
		end
		if UnitExists then
			return UnitExists(unit)
		end
		return UnitName(unit)
	end

	local function IsEnemy(unit)
		if UnitCanAttack then
			return UnitCanAttack('player', unit)
		end
		return UnitIsEnemy and UnitIsEnemy('player', unit)
	end

	local function UseActionOnUnit(action, clicked, onself, unit)
		local _PlaySound = PlaySound
		local target = UnitName'target'
		PlaySound = pass
		ClearTarget()
		PlaySound = _PlaySound
		do
			local autoSelfCast = GetCVar'autoSelfCast'
			SetCVar('autoSelfCast', nil)
			orig(action, clicked, onself)
			SetCVar('autoSelfCast', autoSelfCast)
		end
		SpellTargetUnit(unit)
		if target then
			PlaySound = pass
			TargetLastTarget()
			PlaySound = _PlaySound
		end
	end

	function UseAction(action, clicked, onself)
		local unit = mouseover
		if UnitName'target' and IsEnemy('target') and IsValidUnit(unit) then
			UseActionOnUnit(action, clicked, onself, unit)
		elseif UnitName'target' and IsEnemy('target') then
			orig(action, clicked, onself)
		else
			orig(action, clicked, 1)
		end
	end
end
