-- Enemy Class Colors: enemy player nameplate health bars use class color.
-- Works on Blizzard's default nameplates only (disable Plater etc.).

local function HealthBar(frame)
  return (frame.HealthBarsContainer and frame.HealthBarsContainer.healthBar)
      or frame.healthBar
end

-- Paint the bar in class color if this is an enemy player's nameplate.
local function Recolor(frame)
  local unit = frame and frame.unit
  if not unit or not unit:find("^nameplate") then return end
  if not UnitIsPlayer(unit) or not UnitCanAttack("player", unit) then return end
  local _, class = UnitClass(unit)
  local c = class and RAID_CLASS_COLORS[class]
  local bar = HealthBar(frame)
  if c and bar then
    bar:SetStatusBarColor(c.r, c.g, c.b)
  end
end

-- Re-apply after every time Blizzard recolors a bar, so ours wins.
if CompactUnitFrame_UpdateHealthColor then
  hooksecurefunc("CompactUnitFrame_UpdateHealthColor", Recolor)
end

-- Color new nameplates as soon as they appear.
local f = CreateFrame("Frame")
f:RegisterEvent("NAME_PLATE_UNIT_ADDED")
f:SetScript("OnEvent", function(_, _, unit)
  local plate = C_NamePlate.GetNamePlateForUnit(unit)
  if plate and plate.UnitFrame then Recolor(plate.UnitFrame) end
end)
