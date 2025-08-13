-- Author: Ozy
local addonName, twc = ...
local ver = GetAddOnMetadata(addonName, "Version")
local label = string.format("%s v%s",addonName, ver)
local L = twc.L
_G[addonName] = twc
------- Config & Setup -------

function twc.OnLoad(self) 
    print("|cffffff00"..label.." - Use /tankwarningsreaper or /twr for options.")
    --load default values if they don't exist
    TankWarningsReaperSV = TankWarningsReaperSV or {
--	TankWarningsClassicSV = {
		["firstTime"] = true,
		["raidDoNothing"] = true,
		["raidWarning"] = true,
		["raidChat"] = true,
		["raidYell"] = true,
		["raidSay"] = true,
		["partyDoNothing"] = true,
		["partyChat"] = true,
		["partyYell"] = true,
		["partySay"] = true,
		["noGrpDoNothing"] = true,
		["noGrpYell"] = true,
		["noGrpSay"] = true,
		["includeTargetName"] = true,
		["showExpirations"] = true,
		["abilities"] = {
			[L["Last Stand"]] = true,
			[L["Shield Wall"]] = true,
			[L["Challenging Shout"]] = true,
			[L["Taunt"]] = true,
			[L["Mocking Blow"]] = true,
			[L["Challenging Roar"]] = true,
			[L["Growl"]] = true,
			[L["Frenzied Regeneration"]] = true,
		},
	}
	
	--Custom messages were introduced in version 1.1.2 - make sure we load them properly
    if TankWarningsReaperSV.messages == nil then
        TankWarningsReaperSV.messages = {}
        TankWarningsReaperSV.messages["%s activated!"] = L["%s activated!"]
        TankWarningsReaperSV.messages["%s will expire in 3 seconds!"] = L["%s will expire in 3 seconds!"]
        TankWarningsReaperSV.messages["%s resisted!"] = L["%s resisted!"]
	end
	
	self:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")

    if TankWarningsReaperSV.firstTime == true then 
        TankWarningsReaperConfigFrame:Show()
        TankWarningsReaperSV.firstTime = nil
	end

end

function TankWarningsReaper_OnConfigFrameLoaded(self)
	self.name = addonName
	self.okay = function(self)
		self:Show()
	end
	self.cancel = function(self)
		self:Hide()
	end
	--InterfaceOptions_AddCategory(self)
end
function TankWarningsReaper_OnConfigFrameShow(self)
	local configWidgets = {self:GetChildren()}
	-- refresh gui from sv
	for _, widget in pairs(configWidgets) do
        if widget._option then
            local value = (TankWarningsReaperSV[widget._option]~=nil and TankWarningsReaperSV[widget._option])
                or (TankWarningsReaperSV.abilities[widget._option]~=nil and TankWarningsReaperSV.abilities[widget._option])
				or nil
			if value ~= nil then
				widget:SetChecked(value)
			end
        elseif widget._content then
            _G[widget:GetName()]:SetText(TankWarningsReaperSV.messages[widget._content])
		end
	end
    if TankWarningsReaperSV["raidDoNothing"] == false then
        TankWarningsReaperConfigFrameShowRaidWarningButton:Disable()
        TankWarningsReaperConfigFrameShowRaidChatButton:Disable()
        TankWarningsReaperConfigFrameShowRaidYellButton:Disable()
        TankWarningsReaperConfigFrameShowRaidSayButton:Disable()
	end
    if TankWarningsReaperSV["partyDoNothing"] == false then
        TankWarningsReaperConfigFrameShowPartyChatButton:Disable()
        TankWarningsReaperConfigFrameShowPartyYellButton:Disable()
        TankWarningsReaperConfigFrameShowPartySayButton:Disable()
	end
    if TankWarningsReaperSV["noGrpDoNothing"] == false then
        TankWarningsReaperConfigFrameShowNoGrpYellButton:Disable()
        TankWarningsReaperConfigFrameShowNoGrpSayButton:Disable()
	end
end
function TankWarningsReaper_OnConfigFrameClose(self) 
	self:GetParent():Hide()
end

------- Checkmark options -------
function TankWarningsReaper_OnConfigCheckButtonClicked(self)
	if self._option then
        if TankWarningsReaperSV[self._option]~=nil then
            TankWarningsReaperSV[self._option] = not TankWarningsReaperSV[self._option]
        elseif TankWarningsReaperSV.abilities[self._option]~=nil then
            TankWarningsReaperSV.abilities[self._option] = not TankWarningsReaperSV.abilities[self._option]
		end
        if self._option == "raidDoNothing" then
            if TankWarningsReaperSV["raidDoNothing"] == false then
                TankWarningsReaperConfigFrameShowRaidWarningButton:Disable()
                TankWarningsReaperConfigFrameShowRaidChatButton:Disable()
                TankWarningsReaperConfigFrameShowRaidYellButton:Disable()
                TankWarningsReaperConfigFrameShowRaidSayButton:Disable()
            elseif TankWarningsReaperSV["raidDoNothing"] == true then
                TankWarningsReaperConfigFrameShowRaidWarningButton:Enable()
                TankWarningsReaperConfigFrameShowRaidChatButton:Enable()
                TankWarningsReaperConfigFrameShowRaidYellButton:Enable()
                TankWarningsReaperConfigFrameShowRaidSayButton:Enable()
			end
		end
        if self._option == "partyDoNothing" then
            if TankWarningsReaperSV["partyDoNothing"] == false then
                TankWarningsReaperConfigFrameShowPartyChatButton:Disable()
                TankWarningsReaperConfigFrameShowPartyYellButton:Disable()
                TankWarningsReaperConfigFrameShowPartySayButton:Disable()
            elseif TankWarningsReaperSV["partyDoNothing"] == true then
                TankWarningsReaperConfigFrameShowPartyChatButton:Enable()
                TankWarningsReaperConfigFrameShowPartyYellButton:Enable()
                TankWarningsReaperConfigFrameShowPartySayButton:Enable()
			end
		end
        if self._option == "noGrpDoNothing" then
            if TankWarningsReaperSV["noGrpDoNothing"] == false then
                TankWarningsReaperConfigFrameShowNoGrpYellButton:Disable()
                TankWarningsReaperConfigFrameShowNoGrpSayButton:Disable()
            elseif TankWarningsReaperSV["noGrpDoNothing"] == true then
                TankWarningsReaperConfigFrameShowNoGrpYellButton:Enable()
                TankWarningsReaperConfigFrameShowNoGrpSayButton:Enable()
			end
		end

	end
end

------- Messages panel -------
function TankWarningsReaper_EditBoxEventHandler(self, event, ...)
    TankWarningsReaperSV.messages[self._content] = self:GetText()
end

------- Movable (seph) -------
function TankWarningsReaper_OnMouseDown()
    TankWarningsReaperConfigFrame:StartMoving()
end
function TankWarningsReaper_OnMouseUp()
    TankWarningsReaperConfigFrame:StopMovingOrSizing()
end
------- Main logic -------

local playerGUID = UnitGUID("player")
local language = GetLocale()

local f = CreateFrame("Frame")
f:SetScript("OnEvent", function(self, event, ...)
	return self[event] and self[event](self,event,...)
end)
f:RegisterEvent("ADDON_LOADED")

-- Track only-first resist per AoE taunt cast
local aoeArmed = { [L["Challenging Shout"]] = false, [L["Challenging Roar"]] = false }
local aoeUsed = { [L["Challenging Shout"]] = false, [L["Challenging Roar"]] = false }

local function armAoeWindow(spellName)
    aoeArmed[spellName] = true
    aoeUsed[spellName] = false
    C_Timer.After(1.0, function()
        aoeArmed[spellName] = false
        aoeUsed[spellName] = false
    end)
end

local function buildFailureMessage(spellName, missType, destName)
    local missLabel = L[missType] or missType
    if TankWarningsReaperSV.includeTargetName and destName and destName ~= "" then
        return string.format("%s %s on %s!", spellName, missLabel, destName)
    else
        return string.format("%s %s!", spellName, missLabel)
    end
end

function f:ADDON_LOADED(event, ...)
	if event == "ADDON_LOADED" and ... == addonName then
		twc.OnLoad(self)
		self:UnregisterEvent("ADDON_LOADED")
	end
end

function f:COMBAT_LOG_EVENT_UNFILTERED(event)
    local timestamp, spellType, hideCaster, sourceGUID, sourceName, sourceflags, sourceflags2, destGUID, destName, destFlags, destFlags2, spellId, spellName, spellSchool = CombatLogGetCurrentEventInfo()
    if sourceGUID == playerGUID then
		--Go out if ability is deactivated
        if not TankWarningsReaperSV.abilities[spellName] then
			return
		end
		
		if spellType == "SPELL_CAST_SUCCESS" then
			--Casts with critical expirations
            if spellName == L["Last Stand"] or spellName == L["Shield Wall"] then
                f:TWC_SendChatMessage(string.format(TankWarningsReaperSV.messages["%s activated!"], spellName))
                if TankWarningsReaperSV.showExpirations == true then
					for i=1,40 do
						local name,icon,count,debuffType,duration,expirationTime = UnitBuff("player",i)
						if name == spellName then
                            C_Timer.After(duration-3, function()
								if UnitIsDeadOrGhost("player") ~= true then
                                        f:TWC_SendChatMessage(string.format(TankWarningsReaperSV.messages["%s will expire in 3 seconds!"], spellName))
								end
							end)
							break
						end
					end
				end
			--Casts without critical expirations
			elseif spellName == L["Challenging Shout"] or spellName == L["Challenging Roar"] or spellName == L["Frenzied Regeneration"] then
                f:TWC_SendChatMessage(string.format(TankWarningsReaperSV.messages["%s activated!"], spellName))
                if spellName == L["Challenging Shout"] or spellName == L["Challenging Roar"] then
                    armAoeWindow(spellName)
                end
			end
		--Failures
		elseif spellType == "SPELL_MISSED" then
			-- Typed miss handling
            local missType = select(15, CombatLogGetCurrentEventInfo())
            if spellName == L["Taunt"] or spellName == L["Growl"] then
                if missType == "RESIST" or missType == "IMMUNE" then
                    f:TWC_SendChatMessage(buildFailureMessage(spellName, missType, destName))
                end
            elseif spellName == L["Challenging Shout"] or spellName == L["Challenging Roar"] then
                if (missType == "RESIST" or missType == "IMMUNE") and aoeArmed[spellName] and not aoeUsed[spellName] then
                    aoeUsed[spellName] = true
                    f:TWC_SendChatMessage(buildFailureMessage(spellName, missType, destName))
                end
            elseif spellName == L["Mocking Blow"] then
                if missType == "MISS" or missType == "PARRY" or missType == "BLOCK" then
                    f:TWC_SendChatMessage(buildFailureMessage(spellName, missType, destName))
                end
            end
		end
	end
end

function f:TWC_SendChatMessage(message)
	if IsInRaid() == true then
        if TankWarningsReaperSV.raidDoNothing == true then
            if TankWarningsReaperSV.raidWarning == true then
				SendChatMessage(message, "RAID_WARNING", "Common")
			end
            if TankWarningsReaperSV.raidChat == true then
				SendChatMessage(message, "RAID", "Common")
			end
            if TankWarningsReaperSV.raidYell == true then
				SendChatMessage(message, "YELL", "Common")
			end
            if TankWarningsReaperSV.raidSay == true then
				SendChatMessage(message, "SAY", "Common")
			end
		end
	elseif IsInRaid() ~= true and IsInGroup() == true then
        if TankWarningsReaperSV.partyDoNothing == true then
            if TankWarningsReaperSV.partyChat == true then
				SendChatMessage(message, "PARTY", "Common")
			end
            if TankWarningsReaperSV.partyYell == true then
				SendChatMessage(message, "YELL", "Common")
			end
            if TankWarningsReaperSV.partySay == true then
				SendChatMessage(message, "SAY", "Common")
			end
		end
	elseif IsInRaid() ~= true and IsInGroup() ~= true then
        if TankWarningsReaperSV.noGrpDoNothing == true then
            if TankWarningsReaperSV.noGrpYell == true then
				SendChatMessage(message, "YELL", "Common")
			end
            if TankWarningsReaperSV.noGrpSay == true then
				SendChatMessage(message, "SAY", "Common")
			end
		end
	end
end

SLASH_TWR1 = "/twr"
SLASH_TWR2 = "/tankreaper"
SLASH_TWR3 = "/tankwarningsreaper"

function SlashCmdList.TWR(msg,editbox)
    if not TankWarningsReaperConfigFrame:IsShown() then
        TankWarningsReaperConfigFrame:Show()
    else 
        TankWarningsReaperConfigFrame:Hide()
    end
end


