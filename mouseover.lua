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

	local function IsEnemy(unit)
		if UnitCanAttack then
			return UnitCanAttack('player', unit)
		end
		return UnitIsEnemy and UnitIsEnemy('player', unit)
	end

	local function IsHarmful(unit)
		return IsHarmfulAction and IsHarmfulAction(unit)
	end

	local function IsPlayer(unit)
		return UnitIsPlayer and UnitIsPlayer(unit)
	end

	local function UseActionOnMouseover(unit, clicked, onself)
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
	end

	function UseAction(unit, clicked, onself)
		local mouseover = mouseover
		if not UnitName'target' then
			orig(unit, clicked, 1)
		elseif IsEnemy('target') then
			local harmful = IsHarmful(unit)
			if harmful then
				orig(unit, clicked, onself)
			else
				if mouseover and mouseover ~= 'target' and IsPlayer(mouseover) then
					UseActionOnMouseover(unit, clicked, onself)
				else
					orig(unit, clicked, 1)
				end
			end
		else
			orig(unit, clicked, onself)
		end
	end
end
