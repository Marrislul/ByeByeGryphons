local ByeByeGryphons = LibStub("AceAddon-3.0"):NewAddon("ByeByeGryphons", "AceConsole-3.0")
local AceConfig = LibStub("AceConfig-3.0")
local AceConfigDialog = LibStub("AceConfigDialog-3.0")
local AceDB = LibStub("AceDB-3.0")

-- Default settings
local defaults = {
    profile = {
        LeftGryphonHidden = true,
        RightGryphonHidden = true,
        PrintEnabled = true,
    },
}

-- Options table for AceConfig
local options = {
    name = "Bye Bye Gryphons",
    handler = ByeByeGryphons,
    type = "group",
    args = {
        PrintEnabled = {
            type = "toggle",
            name = "Enable Print Output",
            desc = "Enable or disable print output.",
            get = function(info) return ByeByeGryphons.db.profile.PrintEnabled end,
            set = function(info, value) 
                ByeByeGryphons.db.profile.PrintEnabled = value 
                ByeByeGryphons:LoadSettings()
            end,
        },
        LeftGryphonHidden = {
            type = "toggle",
            name = "Hide Left Gryphon",
            desc = "Hide or show the left gryphon.",
            get = function(info) return ByeByeGryphons.db.profile.LeftGryphonHidden end,
            set = function(info, value) 
                ByeByeGryphons.db.profile.LeftGryphonHidden = value 
                ByeByeGryphons:LoadSettings()
            end,
        },
        RightGryphonHidden = {
            type = "toggle",
            name = "Hide Right Gryphon",
            desc = "Hide or show the right gryphon.",
            get = function(info) return ByeByeGryphons.db.profile.RightGryphonHidden end,
            set = function(info, value) 
                ByeByeGryphons.db.profile.RightGryphonHidden = value 
                ByeByeGryphons:LoadSettings()
            end,
        },
    },
}

function ByeByeGryphons:OnInitialize()
    self.db = AceDB:New("ByeByeGryphonsDB", defaults, true)
    AceConfig:RegisterOptionsTable("ByeByeGryphons", options)
    self.optionsFrame = AceConfigDialog:AddToBlizOptions("ByeByeGryphons", "Bye Bye Gryphons")
end

function ByeByeGryphons:OnEnable()
    self:LoadSettings()
    if self.db.profile.PrintEnabled then
        self:Print("Settings applied.")
    end
end

-- The game has two pairs of gryphons: one on the big default bar, and one next to the action
-- bar that it shows instead once the bar was moved or changed in Edit Mode.
function ByeByeGryphons:LoadSettings()
    local settings = self.db.profile
    local endCaps = MainActionBar.EndCaps

    MainMenuBarLeftEndCap:SetShown(not settings.LeftGryphonHidden)
    endCaps.LeftEndCap:SetShown(not settings.LeftGryphonHidden)

    MainMenuBarRightEndCap:SetShown(not settings.RightGryphonHidden)
    endCaps.RightEndCap:SetShown(not settings.RightGryphonHidden)
end
