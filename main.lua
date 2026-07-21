--[[
    Floz Key System - Luna Interface Suite Version
    v4.0 — Redesigned UI Pass
--]]

-- ============================================
-- SECTION 1: LUNA INTERFACE LOADER
-- ============================================

local Luna = loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/main/source.lua", true))()

-- ============================================
-- SECTION 2: THEME PALETTE
-- ============================================
-- Centralizing colors makes the whole UI easy to re-skin later.

local Theme = {
    Accent   = Color3.fromRGB(114, 137, 218), -- soft indigo (matches Discord branding)
    Success  = Color3.fromRGB(87, 242, 135),
    Danger   = Color3.fromRGB(237, 66, 69),
    Warning  = Color3.fromRGB(254, 179, 77),
    Neutral  = Color3.fromRGB(86, 171, 128),
    Muted    = Color3.fromRGB(160, 160, 170),
}

-- Single source of truth for the invite — change it here once, everything
-- else (labels, clipboard copy, KeySettings, HomeTab) reads from this.
local DISCORD_CODE = "QKQ7EDP8k5"
local DISCORD_URL = "https://discord.gg/" .. DISCORD_CODE

-- Forward-declared so any tab/button defined above Section 9 can safely
-- call it without depending on file ordering.
local ShowNotification

-- ============================================
-- SECTION 3: MAIN WINDOW
-- ============================================

local Window = Luna:CreateWindow({
    Name = "Floz Key System",
    Subtitle = "Premium Verification System • v4.0",
    LogoID = "82795327169782",
    LoadingEnabled = true,
    LoadingTitle = "Floz Key System",
    LoadingSubtitle = "Preparing your verification suite...",

    ConfigSettings = {
        RootFolder = nil,
        ConfigFolder = "FlozKeySystem"
    },

    KeySystem = true,
    KeySettings = {
        Title = "Floz Key System",
        Subtitle = "🔑 Enter your verification key",
        Note = "New here? Grab a free key from our Discord — takes less than a minute.",
        SaveInRoot = false,
        SaveKey = true,
        Key = {"-91hjio"}, -- The correct key
        SecondAction = {
            Enabled = true,
            Type = "Link",
            Parameter = DISCORD_URL
        }
    }
})

-- ============================================
-- SECTION 4: HOME TAB
-- ============================================

Window:CreateHomeTab({
    SupportedExecutors = {
        "Synapse X",
        "Krnl",
        "ScriptWare",
        "Fluxus",
        "Electron",
        "Arceus X",
        "Coco Z"
    },
    DiscordInvite = DISCORD_CODE,
    Icon = 2
})

-- ============================================
-- SECTION 5: VERIFICATION TAB
-- ============================================

local MainTab = Window:CreateTab({
    Name = "Verification",
    Icon = "shield-check",
    ImageSource = "Material",
    ShowTitle = true
})

-- --- Welcome / hero paragraph -----------------------------------------

local InfoParagraph = MainTab:CreateParagraph({
    Title = "✨ Welcome to Floz Key System",
    Text = "A secure, single-use verification layer that stands between your script " ..
           "and the outside world.\n\n" ..
           "What you get:\n" ..
           "  🔒  Secure key verification\n" ..
           "  💬  One-click Discord integration\n" ..
           "  ⚡  Instant status feedback\n" ..
           "  🎨  Clean, modern interface\n\n" ..
           "Enter your key below to unlock full access."
})

-- --- Key entry section ---------------------------------------------------

local KeySection = MainTab:CreateSection({
    Name = "🔑  Key Verification"
})

local KeyLabel = KeySection:CreateLabel({
    Text = "Enter your verification key below",
    Style = 1
})

local KeyInput = KeySection:CreateInput({
    Name = "Verification Key",
    Description = "Paste the key you received from Discord",
    Placeholder = "e.g. -91hjio",
    Flag = "KeyInput",
    Callback = function(Value) end
})

-- --- Actions section ------------------------------------------------------

local ButtonSection = MainTab:CreateSection({
    Name = "⚙️  Actions"
})

local VerifyButton = ButtonSection:CreateButton({
    Name = "Verify Key",
    Description = "Check whether your key is valid",
    Callback = function()
        -- placeholder, replaced by the secure version in Section 10
    end
})

local GetKeyButton = ButtonSection:CreateButton({
    Name = "Get Key",
    Description = "Copies the Discord invite link so you can grab a key",
    Callback = function()
        local success = pcall(function()
            if setclipboard then
                setclipboard(DISCORD_URL)
            elseif toclipboard then
                toclipboard(DISCORD_URL)
            elseif writeclipboard then
                writeclipboard(DISCORD_URL)
            else
                print("Copy this link manually: " .. DISCORD_URL)
            end
        end)

        GetKeyButton:SetText(success and "✅ Copied!" or "⚠️ Copy manually")
        task.wait(2)
        GetKeyButton:SetText("Get Key")
    end
})

-- --- Live status section ---------------------------------------------------

local StatusSection = MainTab:CreateSection({
    Name = "📡  Live Status"
})

local StatusLabel = StatusSection:CreateLabel({
    Text = "● Status: NOT VERIFIED",
    Style = 3
})

local KeyDisplay = StatusSection:CreateLabel({
    Text = "🔑  Demo Key: -91hjio",
    Style = 1
})

local DiscordInfo = StatusSection:CreateLabel({
    Text = "💬  " .. DISCORD_URL:gsub("https://", ""),
    Style = 2
})

-- ============================================
-- SECTION 5.5: COMMUNITY TAB (new)
-- ============================================

local CommunityTab = Window:CreateTab({
    Name = "Community",
    Icon = "message-circle",
    ImageSource = "Material",
    ShowTitle = true
})

local CommunityIntro = CommunityTab:CreateParagraph({
    Title = "💬  Join the Community",
    Text = "Keys, updates, and support all live in one place. Hop in, say hi, " ..
           "and grab your verification key in seconds."
})

local CommunitySection = CommunityTab:CreateSection({
    Name = "🚀  Quick Actions"
})

local JoinDiscordButton = CommunitySection:CreateButton({
    Name = "Join Discord Server",
    Description = DISCORD_URL:gsub("https://", ""),
    Callback = function()
        pcall(function()
            if setclipboard then
                setclipboard(DISCORD_URL)
            end
        end)
        ShowNotification("Discord Link Copied", "Paste it in your browser to join!", 4)
    end
})

local CommunityStatus = CommunitySection:CreateLabel({
    Text = "💬  " .. DISCORD_URL:gsub("https://", ""),
    Style = 2
})

-- ============================================
-- SECTION 6: APPEARANCE TAB (new)
-- ============================================
-- Gives the user a sense of control/polish without touching logic.

local AppearanceTab = Window:CreateTab({
    Name = "Appearance",
    Icon = "palette",
    ImageSource = "Material",
    ShowTitle = true
})

local AppearanceSection = AppearanceTab:CreateSection({
    Name = "🎨  Interface"
})

local AppearanceInfo = AppearanceSection:CreateParagraph({
    Title = "Theme",
    Text = "The interface uses a soft indigo accent to match Discord branding, " ..
           "with clear green / red / amber states so verification status is " ..
           "readable at a glance."
})

-- ============================================
-- SECTION 7: SETTINGS TAB
-- ============================================

local SettingsTab = Window:CreateTab({
    Name = "Settings",
    Icon = "settings",
    ImageSource = "Material",
    ShowTitle = true
})

local BehaviorSection = SettingsTab:CreateSection({
    Name = "⚙️  Behavior"
})

local AutoVerifyToggle = BehaviorSection:CreateToggle({
    Name = "Auto-Verify on Enter",
    Description = "Automatically checks your key when you press Enter",
    CurrentValue = false,
    Callback = function(Value)
        print("Auto-Verify: " .. tostring(Value))
    end
}, "AutoVerify")

local AutoCopyToggle = BehaviorSection:CreateToggle({
    Name = "Auto-Copy Discord Link",
    Description = "Copies the Discord invite the moment the UI loads",
    CurrentValue = false,
    Callback = function(Value)
        if Value then
            pcall(function()
                if setclipboard then
                    setclipboard(DISCORD_URL)
                end
            end)
        end
    end
}, "AutoCopy")

-- ============================================
-- SECTION 8: ABOUT TAB
-- ============================================

local AboutTab = Window:CreateTab({
    Name = "About",
    Icon = "info",
    ImageSource = "Material",
    ShowTitle = true
})

local AboutParagraph = AboutTab:CreateParagraph({
    Title = "Floz Key System — v4.0",
    Text = "Premium Verification System\n\n" ..
           "Developer:  Floz Development\n" ..
           "Version:    4.0\n" ..
           "Status:     Stable\n\n" ..
           "This system provides secure key verification with Discord\n" ..
           "integration and a redesigned, modern interface.\n\n" ..
           "© 2024 Floz Development. All rights reserved."
})

-- ============================================
-- SECTION 9: NOTIFICATION HELPER
-- ============================================

ShowNotification = function(title, message, duration)
    pcall(function()
        Luna:Notify({
            Title = title,
            Content = message,
            Duration = duration or 5
        })
    end)
end

-- ============================================
-- SECTION 10: SECURE VERIFY LOGIC (single source of truth)
-- ============================================

local ProtectedKey = "-91hjio"

local function SecureVerify(inputKey)
    return inputKey == ProtectedKey
end

local function SetVerifiedUI()
    VerifyButton:SetText("✅ Verified!")
    VerifyButton:SetColor(Theme.Success)
    StatusLabel:SetText("● Status: VERIFIED")
    StatusLabel:SetColor(Theme.Success)
end

local function SetInvalidUI()
    VerifyButton:SetText("❌ Invalid Key")
    VerifyButton:SetColor(Theme.Danger)
    StatusLabel:SetText("● Status: INVALID KEY")
    StatusLabel:SetColor(Theme.Danger)
end

local function ResetUI()
    VerifyButton:SetText("Verify Key")
    VerifyButton:SetColor(Theme.Neutral)
    StatusLabel:SetText("● Status: NOT VERIFIED")
    StatusLabel:SetColor(Theme.Warning)
end

VerifyButton.Callback = function()
    local enteredKey = KeyInput:GetValue()

    if SecureVerify(enteredKey) then
        SetVerifiedUI()
        ShowNotification("Success", "Key verified successfully!", 3)
        print("✅ Key verified successfully!")
    else
        SetInvalidUI()
        ShowNotification("Error", "Invalid key — please try again.", 3)
        task.wait(2)
        ResetUI()
    end
end

-- ============================================
-- SECTION 11: KEYBOARD SHORTCUTS
-- ============================================

local UserInputService = game:GetService("UserInputService")

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if input.KeyCode == Enum.KeyCode.Return then
        if AutoVerifyToggle:GetValue() then
            local enteredKey = KeyInput:GetValue()
            if SecureVerify(enteredKey) then
                SetVerifiedUI()
                ShowNotification("Success", "Key verified successfully!", 3)
            else
                SetInvalidUI()
                ShowNotification("Error", "Invalid key! Please try again.", 3)
            end
        end
    end
end)

-- ============================================
-- SECTION 12: STARTUP SEQUENCE
-- ============================================

print(string.rep("=", 50))
print("Floz Key System v4.0 Loaded Successfully!")
print("Discord: " .. DISCORD_URL)
print(string.rep("=", 50))

task.wait(1)
if AutoCopyToggle:GetValue() then
    pcall(function()
        if setclipboard then
            setclipboard(DISCORD_URL)
            print("Discord link copied to clipboard!")
        end
    end)
end

task.wait(1.5)
ShowNotification(
    "Welcome 👋",
    "Enter your key to verify, or hit 'Get Key' to grab one from Discord.",
    5
)

-- ============================================
-- SECTION 13: EXPORT FUNCTIONS
-- ============================================

_G.FlozKeySystem = {
    GetStatus = function()
        return StatusLabel:GetText()
    end,
    IsVerified = function()
        return StatusLabel:GetText():find("VERIFIED") ~= nil
              and not StatusLabel:GetText():find("INVALID")
              and not StatusLabel:GetText():find("NOT VERIFIED")
    end,
    VerifyKey = function(key)
        return SecureVerify(key)
    end
}

-- ============================================
-- SECTION 14: CLEANUP
-- ============================================

local function Cleanup()
    print("Cleaning up Floz Key System...")
    Window:Destroy()
    print("Cleanup complete!")
end

game:GetService("RunService").Stepped:Connect(function()
    if not game:IsLoaded() then
        Cleanup()
    end
end)

-- ============================================
-- END OF SCRIPT
-- ============================================
