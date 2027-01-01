local Notify = loadstring(game:HttpGet("https://github.com/dansi31/Notificate/raw/refs/heads/main/source.lua"))()

if game.CreatorId ~= 8195774 then
	Notify(nil, "Invalid Place!", nil, 3)
	return
end

if getgenv().run5v5 then
	Notify(nil, "The script is already running!", nil, 3)
	return
end

getgenv().run5v5 = true

local ScreenGui = Instance.new("ScreenGui", gethui())
local Frame = Instance.new("Frame", ScreenGui)
local UIListLayout = Instance.new("UIListLayout", Frame)
local TextLabel = Instance.new("TextLabel", Frame)
local TextLabel_1 = Instance.new("TextLabel", Frame)
local TextLabel_2 = Instance.new("TextLabel", Frame)
local TextLabel_3 = Instance.new("TextLabel", Frame)

local Inconsolata = Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)

ScreenGui.ResetOnSpawn = false
Frame.AnchorPoint = Vector2.new(0, 1)
Frame.BackgroundTransparency = 1
Frame.Position = UDim2.new(0, 10, 1, -10)
Frame.Size = UDim2.new(0, 100, 0, 130)
Frame.Parent = ScreenGui
UIListLayout.Padding = UDim.new(0, -20)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
TextLabel.FontFace = Inconsolata
TextLabel.Text = "[ F ] - Toggle Auto Shoot"
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.TextSize = 16
TextLabel.TextStrokeTransparency = 0
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.BackgroundTransparency = 1
TextLabel.Size = UDim2.new(0, 200, 0, 50)
TextLabel_1.FontFace = Inconsolata
TextLabel_1.Text = "[ E ] - Toggle Silent Aim"
TextLabel_1.TextColor3 = Color3.new(1.000, 1.000, 1.000)
TextLabel_1.TextSize = 16
TextLabel_1.TextStrokeTransparency = 0
TextLabel_1.TextXAlignment = Enum.TextXAlignment.Left
TextLabel_1.BackgroundTransparency = 1
TextLabel_1.LayoutOrder = 1
TextLabel_1.Size = UDim2.new(0, 200, 0, 50)
TextLabel_2.FontFace = Inconsolata
TextLabel_2.Text = "[ Q ] - Refresh Nearest Target"
TextLabel_2.TextColor3 = Color3.new(1.000, 1.000, 1.000)
TextLabel_2.TextSize = 16
TextLabel_2.TextStrokeTransparency = 0
TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel_2.BackgroundTransparency = 1
TextLabel_2.LayoutOrder = -1
TextLabel_2.Size = UDim2.new(0, 200, 0, 50)
TextLabel_3.FontFace = Inconsolata
TextLabel_3.Text = "[ Z ] - Billy Bounce"
TextLabel_3.TextColor3 = Color3.new(1.000, 1.000, 1.000)
TextLabel_3.TextSize = 16
TextLabel_3.TextStrokeTransparency = 0
TextLabel_3.TextXAlignment = Enum.TextXAlignment.Left
TextLabel_3.BackgroundTransparency = 1
TextLabel_3.LayoutOrder = -2
TextLabel_3.Size = UDim2.new(0, 200, 0, 50)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

local AutoShoot = false
local SilentAim = false
local Break = false

local target_root = nil
local target_hum  = nil

local oldNamecall

-- ===== utilities =====

function anim(text)
	text.TextSize = 17
	task.wait(0.1)
	text.TextSize = 16
end

local function Ping()
	local ok, p = pcall(function() 
		return player:GetNetworkPing() 
	end)
	return (ok and p) or 0.05
end

local function HasLineOfSight(fromPos, targetRoot)
	local targetCharacter = targetRoot.Parent

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { player.Character, targetCharacter }
	params.IgnoreWater = true

	local dir = targetRoot.Position - fromPos
	local result = workspace:Raycast(fromPos, dir, params)

	return result == nil
end

local function GetNearestTarget()
	local Character = player.Character
	local MyRoot = Character and Character:FindFirstChild("HumanoidRootPart")
	if not MyRoot then return nil, nil end

	local bestRoot, bestHum, bestDist = nil, nil, math.huge

	for _, Player in ipairs(Players:GetPlayers()) do
		if Player ~= player then
			local T = Player.Character
			local Root = T and T:FindFirstChild("HumanoidRootPart")
			local Hum  = T and T:FindFirstChildOfClass("Humanoid")

			if not T:FindFirstChildOfClass("ForceField") and Root and Hum and Hum.Health > 0 then
				local d = (MyRoot.Position - Root.Position).Magnitude
				if d < bestDist and HasLineOfSight(MyRoot.Position, Root) then
					bestDist, bestRoot, bestHum = d, Root, Hum
				end
			end
		end
	end

	return bestRoot, bestHum
end

local function AimPoint()
	if SilentAim and target_root and target_hum and target_hum.Health > 0 and target_root.Parent then
		local lead = target_root.AssemblyLinearVelocity * (Ping() * 0.5)
		return target_root.Position + lead
	end
	return mouse.Hit.Position
end

local function FindTool(timeout)
	local t0 = os.clock()
	timeout = timeout or 5

	while os.clock() - t0 < timeout do
		local character = player.Character
		local backpack  = player:FindFirstChildOfClass("Backpack")

		local tool = character and character:FindFirstChildOfClass("Tool")
		if not tool and backpack then
			tool = backpack:FindFirstChildOfClass("Tool")
		end

		if tool then return tool end
		task.wait(0.05)
	end

	return nil
end

function Start(tool)
	if not (tool and tool:FindFirstChild("ToolEvents")) then return end
	local GunEvent = tool.ToolEvents:FindFirstChild("GunShot")
	if not GunEvent then return end

	Break = false

	while not Break and tool.Parent do
		local ok = pcall(function()
			GunEvent:FireServer(AimPoint())
		end)
		if not ok then break end
		task.wait(0.15)
	end
end

oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
	local method = getnamecallmethod()

	if method == "FireServer" and self:IsA("RemoteEvent") and self.Name == "GunShot" then
		return oldNamecall(self, AimPoint())
	end

	return oldNamecall(self, ...)
end))

task.spawn(function()
	while getgenv().run5v5 do
		if SilentAim then
			local dead = not target_root
				or not target_hum
				or not target_root.Parent
				or target_hum.Health <= 0

			if dead then
				target_root, target_hum = GetNearestTarget()
			end
		end
		task.wait(0.25)
	end
end)

local emoting = false
local emoteAnim = Instance.new("Animation")
emoteAnim.AnimationId = "rbxassetid://133394554631338"

local track = nil

local function loadEmote(character)
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return nil end

	local animator = humanoid:FindFirstChildOfClass("Animator")
	if not animator then
		animator = humanoid:WaitForChild("Animator", 5)
	end
	if not animator then return nil end

	local t = animator:LoadAnimation(emoteAnim)
	t.Priority = Enum.AnimationPriority.Action4
	return t
end

if player.Character then
	track = loadEmote(player.Character)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.F then
		task.spawn(anim, TextLabel)
		AutoShoot = not AutoShoot

		if AutoShoot then
			TextLabel.Text = "[ F ] - Toggle Auto Shoot [ON]"
			task.spawn(function()
				local tool = FindTool(5)
				if tool and AutoShoot then
					Start(tool)
				end
			end)
		else
			TextLabel.Text = "[ F ] - Toggle Auto Shoot [OFF]"
			Break = true
		end
	end

	if input.KeyCode == Enum.KeyCode.E then
		task.spawn(anim, TextLabel_1)
		SilentAim = not SilentAim

		if SilentAim then
			TextLabel_1.Text = "[ E ] - Toggle Silent Aim [ON]"
			target_root, target_hum = GetNearestTarget()
		else
			TextLabel_1.Text = "[ E ] - Toggle Silent Aim [OFF]"
			target_root, target_hum = nil, nil
		end
	end

	if input.KeyCode == Enum.KeyCode.Q then
		task.spawn(anim, TextLabel_2)
		target_root, target_hum = GetNearestTarget()
	end

	if input.KeyCode == Enum.KeyCode.Z then
		task.spawn(anim, TextLabel_3)
		emoting = not emoting

		if track then
			if emoting then
				TextLabel_3.Text = "[ Z ] - Billy Bounce [ON]"
				track:Play()
			else
				TextLabel_3.Text = "[ Z ] - Billy Bounce [OFF]"
				track:Stop()
			end
		end
	end
end)

player.CharacterAdded:Connect(function(char)
	track = nil
	emoting = false
	Break  = true
	AutoShoot = false
	TextLabel_3.Text = "[ Z ] - Billy Bounce [OFF]"
	TextLabel.Text = "[ F ] - Toggle Auto Shoot [OFF]"

	if AutoShoot then
		task.spawn(function()
			local tool = FindTool(5)
			if tool and AutoShoot then
				Start(tool)
			end
		end)
	end

	task.wait(0.2)
	track = loadEmote(char)
end)

Notify("DN") 
