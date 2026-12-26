local v8 = game:GetService("Players")
local v9 = game:GetService("ReplicatedStorage")
local v10 = game:GetService("UserInputService")
local v11 = game:GetService("TweenService")
local v12 = game:GetService("MarketplaceService")
local v13 = v8.LocalPlayer

local v18 = {
	"Red Halo",
	"Blue Halo",
	"Green Halo",
	"Pink Halo",
	"Teal Halo",
	"Purple Halo",
	"Orange Halo",
	"Carmine Halo",
	"Loading Halo",
	"Silver Halo",
	"Gold Halo",
	"Glass Halo",
	"Translucent Halo",
	"Blue Ring",
	"Black Ring",
}
local v19 = CFrame.new(0, 1.35, 0) * CFrame.Angles(math.rad(-90), 0, 0)
local v20 = {
	bg = Color3.fromRGB(48, 48, 52),
	bar = Color3.fromRGB(72, 72, 78),
	btn = Color3.fromRGB(98, 98, 104),
	btnOn = Color3.fromRGB(170, 170, 176),
	field = Color3.fromRGB(34, 34, 37),
	text = Color3.fromRGB(215, 215, 220),
	dark = Color3.fromRGB(25, 25, 28),
}
local v21, v22 = pcall(function()
	return Font.fromName("Zekton")
end)
if not v21 or not v22 then
	v22 = Font.fromEnum(Enum.Font.SciFi)
end
local function v23(v48, v49, v50)
	local v51 = Instance.new(v48)
	for v116, v117 in pairs(v49) do
		v51[v116] = v117
	end
	if v48 == "TextLabel" or v48 == "TextButton" or v48 == "TextBox" then
		v51.FontFace = v22
	end
	v51.Parent = v50
	return v51
end
local function v24(v53, v54)
	v23("UICorner", {CornerRadius = UDim.new(0, v54 or 6)}, v53)
end
local function v25(v55, v56, v57)
	local v58 = 0
	local v59
	while true do
		if v58 == 0 then
			v59 = v11:Create(v55, TweenInfo.new(v56, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v57)
			v59:Play()
			v58 = 1
		end
		if v58 == 1 then
			return v59
		end
	end
end
local function v26(v60, v61)
	local v62 = 0
	local v64
	local v63
	local v65
	while true do
		if v62 == 0 then
			v63, v64, v65 = nil
			v61.InputBegan:Connect(function(v161)
				if v161.UserInputType == Enum.UserInputType.MouseButton1 or v161.UserInputType == Enum.UserInputType.Touch then
					v63, v64, v65 = true, v161.Position, v60.Position
					v161.Changed:Connect(function()
						if v161.UserInputState == Enum.UserInputState.End then
							v63 = false
						end
					end)
				end
			end)
			v62 = 1
		end
		if v62 == 1 then
			v10.InputChanged:Connect(function(v162)
				if v63 and (v162.UserInputType == Enum.UserInputType.MouseMovement or v162.UserInputType == Enum.UserInputType.Touch) then
					local v188 = v162.Position - v64
					v60.Position = UDim2.new(v65.X.Scale, v65.X.Offset + v188.X, v65.Y.Scale, v65.Y.Offset + v188.Y)
				end
			end)
			break
		end
	end
end
local v27 = v23("ScreenGui", {
	Name = "GamepassMenuGui",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, game:GetService("CoreGui"))
local v28 = v23("UIScale", {}, v27)
local function v29()
	local v67 = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 800, 0.5, 1.5)
	v28.Scale = v67
end
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(v29)
v29()
local function v30(v69, v70, v71, v72)
	local v73 = 0
	local v75
	local v77
	local v74
	local v78
	local v76
	while true do
		if v73 == 2 then
			v76 = v23("TextButton", {
				Size = UDim2.fromOffset(28, 22),
				Position = UDim2.new(1, -34, 0, 5),
				BackgroundColor3 = v20.btn,
				Text = "X",
				TextColor3 = v20.text,
				TextSize = 14,
				AutoButtonColor = true,
			}, v75)
			v24(v76, 4)
			v77 = nil
			v73 = 3
		end
		if 1 == v73 then
			v24(v75, 8)
			v23("Frame", {
				Size = UDim2.new(1, 0, 0, 10),
				Position = UDim2.new(0, 0, 1, -10),
				BackgroundColor3 = v20.bar,
				BorderSizePixel = 0,
			}, v75)
			v23("TextLabel", {
				Size = UDim2.new(1, -80, 1, 0),
				Position = UDim2.fromOffset(12, 0),
				BackgroundTransparency = 1,
				Text = v69,
				TextColor3 = v20.text,
				TextSize = 16,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, v75)
			v73 = 2
		end
		if v73 == 4 then
			return v74, v78, v76, v77
		end
		if v73 == 0 then
			v74 = v23("Frame", {
				Size = UDim2.fromOffset(v70, v71),
				Position = UDim2.new(0.5, -v70 / 2, 0.5, -v71 / 2),
				BackgroundColor3 = v20.bg,
				BorderSizePixel = 0,
				ClipsDescendants = true,
			}, v27)
			v24(v74, 8)
			v75 = v23("Frame", {
				Size = UDim2.new(1, 0, 0, 32),
				BackgroundColor3 = v20.bar,
				BorderSizePixel = 0,
			}, v74)
			v73 = 1
		end
		if v73 == 3 then
			local v145 = 0
			while true do
				if v145 == 1 then
					v26(v74, v75)
					v73 = 4
					break
				end
				if v145 == 0 then
					if v72 then
						v77 = v23("TextButton", {
							Size = UDim2.fromOffset(28, 22),
							Position = UDim2.new(1, -66, 0, 5),
							BackgroundColor3 = v20.btn,
							Text = "-",
							TextColor3 = v20.text,
							TextSize = 16,
						}, v75)
						v24(v77, 4)
					end
					v78 = v23("Frame", {
						Size = UDim2.new(1, 0, 1, -32),
						Position = UDim2.fromOffset(0, 32),
						BackgroundTransparency = 1,
					}, v74)
					v145 = 1
				end
			end
		end
	end
end
local function v31(v79, v80, v81, v82)
	local v83 = 0
	local v84
	while true do
		if v83 == 1 then
			return v84
		end
		if v83 == 0 then
			v84 = v23("TextButton", {
				Size = v81,
				Position = v82 or UDim2.new(),
				BackgroundColor3 = v20.btn,
				Text = v79,
				TextColor3 = v20.text,
				TextSize = 15,
				AutoButtonColor = false,
			}, v80)
			v24(v84, 6)
			v83 = 1
		end
	end
end
local v35 = false
local v36 = {}
local v34
local v37
local function v39()
	if not v37 then
		return
	end
	v37.Text = "Equipped: " .. (v34 or "None")
	for v119, v120 in pairs(v36) do
		local v121 = 0
		local v122
		while true do
			if v121 == 1 then
				v25(v120, 0.25, {
					BackgroundColor3 = v122 and v20.btnOn or v20.btn,
					TextColor3 = v122 and v20.dark or v20.text,
				})
				break
			end
			if v121 == 0 then
				v122 = v119 == v34
				v120.Text = v122 and v119 .. "  [ON]" or v119
				v121 = 1
			end
		end
	end
end
local v32, v33
local function v40()
	if v32 then
		v32:Destroy()
	end
	if v33 then
		v33:Destroy()
	end
	v32, v33, v34 = nil, nil, nil
end
local function v41(v86)
	for v123, v124 in ipairs(v9:GetDescendants()) do
		if v124.Name == v86 then
			return v124
		end
	end
end
local function v42(v87)
	local v88 = 0
	local v90
	local v92, v92
	local v94
	local v89
	local v93
	local v91
	local v95
	while true do
		if v88 == 7 then
			v32, v33, v34 = v93, v95, v87
			break
		end
		if v88 == 6 then
			v95.Part0 = v91
			v95.Part1 = v94
			v95.Parent = v91
			v88 = 7
		end
		if v88 == 2 then
			v92 = v41(v87)
			if not v92 then
				warn(v87 .. " не найден в ReplicatedStorage")
				return
			end
			v93 = v92:Clone()
			v88 = 3
		end
		if 5 == v88 then
			local v150 = 0
			while true do
				if v150 == 1 then
					v95.Name = "AttachedItemWeld"
					v88 = 6
					break
				end
				if v150 == 0 then
					v94.CFrame = v91.CFrame * v19
					v95 = Instance.new("WeldConstraint")
					v150 = 1
				end
			end
		end
		if v88 == 3 then
			v94 = nil
			if v93:IsA("Accessory") then
				local v177 = 0
				local v178
				while true do
					if v177 == 1 then
						v178 = v94:FindFirstChild("AccessoryWeld")
						if v178 then
							v178:Destroy()
						end
						break
					end
					if v177 == 0 then
						v90:AddAccessory(v93)
						v94 = v93:WaitForChild("Handle")
						v177 = 1
					end
				end
			else
				v93.Parent = v89
				v94 = v93:IsA("BasePart") and v93 or v93:FindFirstChildWhichIsA("BasePart", true)
			end
			if not v94 then
				v93:Destroy()
				return
			end
			v88 = 4
		end
		if v88 == 1 then
			local v151 = 0
			while true do
				if 0 == v151 then
					v90 = v89:FindFirstChildOfClass("Humanoid")
					v91 = v89:FindFirstChild("Head")
					v151 = 1
				end
				if v151 == 1 then
					if not v90 or not v91 then
						return
					end
					v88 = 2
					break
				end
			end
		end
		if 4 == v88 then
			v94.Anchored = false
			v94.CanCollide = false
			v94.Massless = true
			v88 = 5
		end
		if v88 == 0 then
			v40()
			v89 = v13.Character
			if not v89 then
				return
			end
			v88 = 1
		end
	end
end
local __w1 = v13.CharacterAdded:Connect(function(v96)
	local v97 = 0
	local v98
	while true do
		if v97 == 1 then
			if v35 and v98 then
				local v182 = 0
				while true do
					if v182 == 0 then
						v96:WaitForChild("Head", 5)
						v96:WaitForChild("Humanoid", 5)
						v182 = 1
					end
					if 1 == v182 then
						task.wait(0.2)
						v42(v98)
						break
					end
				end
			else
				v34 = nil
				if v37 then
					v39()
				end
			end
			break
		end
		if 0 == v97 then
			v98 = v34
			v32, v33, v34 = nil, nil, nil
			v97 = 1
		end
	end
end)
local function v43()
	local v99 = 0
	local v101
	local v103
	local v105
	local v107
	local v109
	local v111
	local v100
	local v104
	local v108
	local v112
	local v106
	local v102
	local v110
	while true do
		if v99 == 5 then
			v109 = false
			v105.Activated:Connect(function()
				local v165 = 0
				while true do
					if 1 == v165 then
						if v109 then
							v103.Visible = false
							v25(v102, 0.3, {Size = UDim2.fromOffset(v100, 32)})
						else
							local v211 = v25(v102, 0.3, {Size = UDim2.fromOffset(v100, v101)})
							v211.Completed:Connect(function()
								if not v109 then
									v103.Visible = true
								end
							end)
						end
						break
					end
					if v165 == 0 then
						v109 = not v109
						v105.Text = v109 and "+" or "-"
						v165 = 1
					end
				end
			end)
			v110 = v23("CanvasGroup", {
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = v20.dark,
				BackgroundTransparency = 0.1,
				GroupTransparency = 1,
				Visible = false,
				ZIndex = 10,
				Active = true,
			}, v103)
			v99 = 6
		end
		if v99 == 8 then
			v112.Activated:Connect(function()
				local v167 = v25(v110, 0.25, {GroupTransparency = 1})
				v167.Completed:Connect(function()
					v110.Visible = false
				end)
			end)
			v111.Activated:Connect(function()
				local v169 = 0
				while true do
					if v169 == 1 then
						v27:Destroy()
						break
					end
					if v169 == 0 then
						if __w1 then
							__w1:Disconnect()
						end
						v40()
						v169 = 1
					end
				end
			end)
			break
		end
		if v99 == 3 then
			v108 = v23("ScrollingFrame", {
				Size = UDim2.new(1, -20, 1, -80),
				Position = UDim2.fromOffset(10, 70),
				BackgroundColor3 = v20.field,
				BorderSizePixel = 0,
				ScrollBarThickness = 5,
				ScrollBarImageColor3 = v20.btnOn,
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
			}, v103)
			v24(v108, 6)
			v23("UIListLayout", {
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
			}, v108)
			v99 = 4
		end
		if v99 == 6 then
			v24(v110, 8)
			v23("TextLabel", {
				Size = UDim2.new(1, 0, 0, 40),
				Position = UDim2.new(0, 0, 0.5, -50),
				BackgroundTransparency = 1,
				Text = "Close the menu?",
				TextColor3 = v20.text,
				TextSize = 20,
				ZIndex = 11,
			}, v110)
			v111 = v31("Yes", v110, UDim2.fromOffset(80, 34), UDim2.new(0.5, -90, 0.5, 0))
			v99 = 7
		end
		if v99 == 1 then
			v106 = v31("Auto Re-equip: OFF", v103, UDim2.new(1, -20, 0, 28), UDim2.fromOffset(10, 36))
			v106.TextSize = 13
			v107 = nil
			v99 = 2
		end
		if v99 == 7 then
			v112 = v31("No", v110, UDim2.fromOffset(80, 34), UDim2.new(0.5, 10, 0.5, 0))
			v111.ZIndex, v112.ZIndex = 11, 11
			v104.Activated:Connect(function()
				local v170 = 0
				while true do
					if v170 == 0 then
						if v109 then
							v105:Activate()
						end
						v110.Visible = true
						v170 = 1
					end
					if v170 == 1 then
						v25(v110, 0.25, {GroupTransparency = 0})
						break
					end
				end
			end)
			v99 = 8
		end
		if 2 == v99 then
			local v160 = 0
			while true do
				if v160 == 1 then
					v107()
					v99 = 3
					break
				end
				if v160 == 0 then
					function v107()
						v106.Text = "Auto Re-equip: " .. (v35 and "ON" or "OFF")
						v25(v106, 0.25, {
							BackgroundColor3 = v35 and v20.btnOn or v20.btn,
							TextColor3 = v35 and v20.dark or v20.text,
						})
					end
					v106.Activated:Connect(function()
						v35 = not v35
						v107()
					end)
					v160 = 1
				end
			end
		end
		if v99 == 4 then
			v23("UIPadding", {
				PaddingTop = UDim.new(0, 6),
				PaddingLeft = UDim.new(0, 6),
				PaddingRight = UDim.new(0, 6),
				PaddingBottom = UDim.new(0, 6),
			}, v108)
			for v171, v172 in ipairs(v18) do
				local v173 = v31(v172, v108, UDim2.new(1, -12, 0, 36))
				v173.LayoutOrder = v171
				v36[v172] = v173
				v173.Activated:Connect(function()
					if v34 == v172 then
						v40()
					else
						v42(v172)
					end
					v39()
				end)
			end
			v39()
			v99 = 5
		end
		if v99 == 0 then
			v100, v101 = 200, 360
			v102, v103, v104, v105 = v30("Item Menu", v100, v101, true)
			v37 = v23("TextLabel", {
				Size = UDim2.new(1, -20, 0, 26),
				Position = UDim2.fromOffset(10, 8),
				BackgroundTransparency = 1,
				Text = "Equipped: None",
				TextColor3 = v20.text,
				TextSize = 16,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, v103)
			v99 = 1
		end
	end
end
local v44 = true
if v44 then
	v43()
else
	local function v125(v135)
		local v136 = 0
		local v138
		local v137
		local v139
		while true do
			if v136 == 0 then
				v137 = 0
				v138 = nil
				v136 = 1
			end
			if v136 == 1 then
				v139 = nil
				while true do
					if v137 == 1 then
						if v138 and v139 then
							local v204 = 0
							local v206
							local v205
							while true do
								if v204 == 1 then
									if v206 and v205 then
										return true
									else
										return false, "Gamepass not found for this user"
									end
									break
								end
								if v204 == 0 then
									v205 = false
									v206 = pcall(function()
										v205 = true
									end)
									v204 = 1
								end
							end
						else
							return false, "Invalid username"
						end
						break
					end
					if v137 == 0 then
						if typeof(v135) ~= "string" or v135 == "" then
							return false, "Enter username"
						end
						v138, v139 = pcall(function()
							return v8:GetUserIdFromNameAsync(v135)
						end)
						v137 = 1
					end
				end
				break
			end
		end
	end
	local v126, v127, v128 = v30("Gamepass Verification", 340, 235, false)
	v128.Activated:Connect(function()
		if __w1 then
			__w1:Disconnect()
		end
		v27:Destroy()
	end)
	v23("TextLabel", {
		Size = UDim2.new(1, -20, 0, 20),
		Position = UDim2.fromOffset(10, 8),
		BackgroundTransparency = 1,
		Text = "Get Gamepass here:",
		TextColor3 = v20.text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, v127)
	local v129 = v23("TextBox", {
		Size = UDim2.new(1, -100, 0, 30),
		Position = UDim2.fromOffset(10, 30),
		BackgroundColor3 = v20.field,
		Text = "PRESS",
		TextColor3 = v20.text,
		TextSize = 11,
		ClearTextOnFocus = false,
		TextEditable = false,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, v127)
	v24(v129, 6)
	v23("UIPadding", {
		PaddingLeft = UDim.new(0, 6),
		PaddingRight = UDim.new(0, 6),
	}, v129)
	local v130 = v31("Copy", v127, UDim2.fromOffset(70, 30), UDim2.new(1, -80, 0, 30))
	v130.Activated:Connect(function()
		local v142 = 0
		while true do
			if v142 == 0 then
				v142 = 1
			end
			if v142 == 1 then
				task.delay(1.5, function()
					v130.Text = "Copy"
				end)
				break
			end
		end
	end)
	local v131 = v23("TextBox", {
		Size = UDim2.new(1, -20, 0, 34),
		Position = UDim2.fromOffset(10, 78),
		BackgroundColor3 = v20.field,
		Text = "",
		PlaceholderText = "Enter Username",
		PlaceholderColor3 = Color3.fromRGB(130, 130, 136),
		TextColor3 = v20.text,
		TextSize = 14,
		ClearTextOnFocus = false,
	}, v127)
	v24(v131, 6)
	v131:GetPropertyChangedSignal("Text"):Connect(function()
		if #v131.Text > 20 then
			v131.Text = string.sub(v131.Text, 1, 20)
		end
	end)
	local v132 = v23("TextLabel", {
		Size = UDim2.new(1, -20, 0, 20),
		Position = UDim2.fromOffset(10, 118),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = v20.text,
		TextSize = 14,
	}, v127)
	local v133 = v31("Verify", v127, UDim2.new(1, -20, 0, 36), UDim2.fromOffset(10, 148))
	v133.Activated:Connect(function()
		v132.Text = "Checking..."
		task.spawn(function()
			local v193, v193
			local v192
			v192, v193 = v125(v131.Text)
			if v192 then
				v126:Destroy()
				v43()
			else
				v132.Text = v193 or "Access denied"
			end
		end)
	end)
end
