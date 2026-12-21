pcall(function() loadstring(game:HttpGet("https://scriptblox.com/ingest/clientv2.lua"))("proj_96b85b54b2e1", "1.0.0", false) end)

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/dansi31/UILibs/refs/heads/main/KeySystemUI.lua"))()
local Id = ""

local success, result = pcall(function()
    return game.MarketplaceService:GetProductInfoAsync(4924922222)
end)

if success and result then
    Id = "rbxassetid://" .. tostring(result.IconImageAssetId)
else
    Id = "rbxassetid://95689821743587"
end

Library.Create({
    Link = "https://flowauth.net/reward/f4098d6c075e2a7a01d0fd924051c1c0",
    Script = "f4098d6c075e2a7a01d0fd924051c1c0",
    Icon = Id,
    Title = "Brookhaven Teleporter"
})
