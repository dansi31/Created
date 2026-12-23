local PlaceId = 4924922222

if game.PlaceId ~= PlaceId then
	loadstring(game:HttpGet("https://github.com/dansi31/Notificate/raw/refs/heads/main/source.lua"))()(nil, "Invalid Place!", nil, 3) 
	return
end

task.spawn(function() 
	pcall(function() 
		loadstring(game:HttpGet("https://scriptblox.com/ingest/clientv2.lua"))("proj_96b85b54b2e1", "1.0.0", false) 
	end)
end)

local Hash = "f4098d6c075e2a7a01d0fd924051c1c0"
local File = `Key_{Hash}.json`

if not isfile(File) then
	writefile(File, "")
end

local key = readfile(File)

if key ~= "" then
	local success, result = pcall(function()
		loadstring(game:HttpGet(`https://flowauth.net/v1/loaders/{Hash}.lua`))(key)
	end)
	
	if success then
		return
	else
		writefile(File, "")
	end
end

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/dansi31/UILibs/refs/heads/main/KeySystemUI.lua"))()
local Id = ""

local success, result = pcall(function()
	return game.MarketplaceService:GetProductInfoAsync(PlaceId)
end)

if success and result then
	Id = "rbxassetid://" .. tostring(result.IconImageAssetId)
else
	Id = "rbxassetid://95689821743587"
end

Library.Create({
	Link = "https://flowauth.net/reward/f4098d6c075e2a7a01d0fd924051c1c0",
	Script = Hash,
	Icon = Id,
	Title = "Brookhaven Teleporter"
})
