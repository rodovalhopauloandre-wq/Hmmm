--==============================
-- SCRIPT PRINCIPAL (Raise a Floppa 2)
--==============================

game:GetService("StarterGui"):SetCore("SendNotification", {
	Title = "Floppa Hub",
	Text = "Script carregado com sucesso",
	Duration = 4
})

local Player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")

local AutoFloppa = true
local AutoBaby = true
local AutoMoney = true
local AutoGems = true
local ESPMoney = true
local ESPGems = true

local SuperSpeed, SuperJump, Noclip, Fly = true, true, true, true

local GemColors = {
	Esmeralda = Color3.fromRGB(0,255,0),
	Safira = Color3.fromRGB(0,170,255),
	Rubi = Color3.fromRGB(255,0,0),
	Diamante = Color3.fromRGB(255,255,255)
}

local DetectedGems = {}

local function HRP() return Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") end
local function Hum() return Player.Character and Player.Character:FindFirstChildOfClass("Humanoid") end

local function anyPart(obj)
	if obj:IsA("BasePart") then return obj end
	return obj:FindFirstChildWhichIsA("BasePart", true)
end

local function getClickDetectors(key)
	local list = {}
	for _,v in pairs(workspace:GetDescendants()) do
		if v:IsA("ClickDetector") and v.Parent and v.Parent.Name:lower():find(key) then
			table.insert(list, v)
		end
	end
	return list
end

local function makeESP(part, text, color, name)
	if part:FindFirstChild(name) then return end
	local gui = Instance.new("BillboardGui", part)
	gui.Name = name
	gui.Adornee = part
	gui.Size = UDim2.new(0, 120, 0, 40)
	gui.AlwaysOnTop = true
	gui.StudsOffset = Vector3.new(0, 2, 0)

	local label = Instance.new("TextLabel", gui)
	label.Size = UDim2.new(1,0,1,0)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextScaled = true
	label.Font = Enum.Font.SourceSansBold
	label.TextColor3 = color
end

local function findGemHitbox(model)
	for _,v in pairs(model:GetDescendants()) do
		if v:IsA("BasePart") then
			return v
		end
	end
end

-- AUTO CLICK FLOPPA
task.spawn(function()
	while true do
		if AutoFloppa then
			for _,cd in pairs(getClickDetectors("floppa")) do
				pcall(function() fireclickdetector(cd) end)
			end
		end
		task.wait(0.15)
	end
end)

-- AUTO CLICK ALL BABY
task.spawn(function()
	while true do
		if AutoBaby then
			for _,cd in pairs(getClickDetectors("baby")) do
				pcall(function() fireclickdetector(cd) end)
			end
		end
		task.wait(0.15)
	end
end)

-- AUTO COLETAR MONEY
task.spawn(function()
	while true do
		if AutoMoney and HRP() then
			local hrp = HRP()
			for _,obj in pairs(workspace:GetDescendants()) do
				if obj.Name:lower():find("money") then
					local p = anyPart(obj)
					if p then
						pcall(function()
							firetouchinterest(hrp, p, 0)
							firetouchinterest(hrp, p, 1)
						end)
					end
				end
			end
		end
		task.wait(0.25)
	end
end)

-- ESP MONEY
task.spawn(function()
	while true do
		if ESPMoney then
			for _,obj in pairs(workspace:GetDescendants()) do
				if obj.Name:lower():find("money") then
					local p = anyPart(obj)
					if p then
						makeESP(p, "MONEY", Color3.fromRGB(255,255,0), "MoneyESP")
					end
				end
			end
		end
		task.wait(1)
	end
end)

-- ESP GEMAS
task.spawn(function()
	while true do
		if ESPGems then
			for _,gem in pairs(workspace:GetChildren()) do
				if gem:IsA("Model") and GemColors[gem.Name] then
					local part = findGemHitbox(gem)
					if part then
						DetectedGems[part] = gem.Name
						makeESP(part, gem.Name, GemColors[gem.Name], "GemESP")
					end
				end
			end
		end
		task.wait(1)
	end
end)

-- AUTO COLETAR GEMAS
task.spawn(function()
	while true do
		if AutoGems and HRP() then
			local hrp = HRP()
			for part,name in pairs(DetectedGems) do
				if part and part.Parent then
					local dist = (hrp.Position - part.Position).Magnitude
					if dist > 3 then
						hrp.CFrame = hrp.CFrame:Lerp(CFrame.new(part.Position + Vector3.new(0,2,0)), 0.35)
					else
						pcall(function()
							firetouchinterest(hrp, part, 0)
							firetouchinterest(hrp, part, 1)
						end)
					end
					RunService.Heartbeat:Wait()
				end
			end
		end
		task.wait(0.3)
	end
end)
