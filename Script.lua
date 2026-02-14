--// UNIVERSAL CORE FRAMEWORK

local Core = {}
Core.Modules = {}
Core.Player = game:GetService("Players").LocalPlayer
Core.Services = {
	Players = game:GetService("Players"),
	RunService = game:GetService("RunService"),
	UserInputService = game:GetService("UserInputService")
}

--============================
-- PLAYER MANAGER
--============================

Core.Modules.PlayerManager = {}

function Core.Modules.PlayerManager:GetCharacter()
	return Core.Player.Character or Core.Player.CharacterAdded:Wait()
end

function Core.Modules.PlayerManager:GetHumanoid()
	return self:GetCharacter():WaitForChild("Humanoid")
end

--============================
-- UI SYSTEM
--============================

Core.Modules.UI = {}

function Core.Modules.UI:CreateMain()
	local gui = Instance.new("ScreenGui")
	gui.Name = "UniversalCore"
	gui.Parent = Core.Player.PlayerGui
	
	local frame = Instance.new("Frame", gui)
	frame.Size = UDim2.new(0,300,0,350)
	frame.Position = UDim2.new(0.5,-150,0.5,-175)
	frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
	frame.Active = true
	frame.Draggable = true
	
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)
	
	self.Frame = frame
end

function Core.Modules.UI:CreateButton(text, callback)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1,-20,0,40)
	button.Position = UDim2.new(0,10,0,#self.Frame:GetChildren()*45)
	button.BackgroundColor3 = Color3.fromRGB(35,35,35)
	button.TextColor3 = Color3.new(1,1,1)
	button.Text = text
	button.Parent = self.Frame
	
	Instance.new("UICorner", button).CornerRadius = UDim.new(0,8)
	
	button.MouseButton1Click:Connect(callback)
end

--============================
-- POWERS SYSTEM
--============================

Core.Modules.Powers = {}

function Core.Modules.Powers:Speed(amount)
	local hum = Core.Modules.PlayerManager:GetHumanoid()
	hum.WalkSpeed = amount
end

function Core.Modules.Powers:Jump(amount)
	local hum = Core.Modules.PlayerManager:GetHumanoid()
	hum.JumpPower = amount
end

function Core.Modules.Powers:Reset()
	Core.Modules.PlayerManager:GetCharacter():BreakJoints()
end

--============================
-- INITIALIZE
--============================

function Core:Init()
	self.Modules.UI:CreateMain()
	
	self.Modules.UI:CreateButton("Speed 50", function()
		self.Modules.Powers:Speed(50)
	end)
	
	self.Modules.UI:CreateButton("Super Jump", function()
		self.Modules.Powers:Jump(100)
	end)
	
	self.Modules.UI:CreateButton("Reset", function()
		self.Modules.Powers:Reset()
	end)
end

Core:Init()
