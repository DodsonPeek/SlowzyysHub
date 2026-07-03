local Player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")

local gui = Instance.new("ScreenGui")
gui.Name = "SlowzyysHub"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = Player:WaitForChild("PlayerGui")

local bg = Instance.new("Frame")
bg.Size = UDim2.fromScale(1,1)
bg.BackgroundColor3 = Color3.new(0,0,0)
bg.Parent = gui

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Size = UDim2.new(1,0,0,50)
title.Position = UDim2.new(0,0,0.15,0)
title.Font = Enum.Font.GothamBold
title.Text = "Slowzyys Hub"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Parent = bg

local status = Instance.new("TextLabel")
status.BackgroundTransparency = 1
status.Size = UDim2.new(.8,0,0,40)
status.Position = UDim2.new(.1,0,.42,0)
status.Font = Enum.Font.Code
status.TextColor3 = Color3.new(1,1,1)
status.TextScaled = true
status.Parent = bg

local percent = Instance.new("TextLabel")
percent.BackgroundTransparency = 1
percent.Size = UDim2.new(1,0,0,40)
percent.Position = UDim2.new(0,0,.50,0)
percent.Font = Enum.Font.GothamBold
percent.TextColor3 = Color3.new(1,1,1)
percent.TextScaled = true
percent.Parent = bg

local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(.6,0,0,16)
barBack.Position = UDim2.new(.2,0,.60,0)
barBack.BackgroundColor3 = Color3.fromRGB(40,40,40)
barBack.BorderSizePixel = 0
barBack.Parent = bg

local corner = Instance.new("UICorner")
corner.Parent = barBack

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0,0,1,0)
bar.BackgroundColor3 = Color3.fromRGB(0,170,255)
bar.BorderSizePixel = 0
bar.Parent = barBack

local corner2 = Instance.new("UICorner")
corner2.Parent = bar

local messages = {
	"Initializing...",
	"Loading assets...",
	"Checking resources...",
	"Building interface...",
	"Compiling modules...",
	"Verifying integrity...",
	"Loading configuration...",
	"Preparing cache...",
	"Connecting...",
	"Syncing data...",
	"Finalizing..."
}

local msg = 1

for i = 0,100 do
	if i % 10 == 0 and msg < #messages then
		msg += 1
	end

	status.Text = messages[msg]
	percent.Text = i.."%"

	TweenService:Create(
		bar,
		TweenInfo.new(0.2, Enum.EasingStyle.Linear),
		{Size = UDim2.new(i/100,0,1,0)}
	):Play()

	task.wait(math.random(8,22)/100)
end

status.Text = "u've got ratted for trying to cheat we've got ur data"
percent.Text = "Nothing was downloaded or collected."

task.wait(3)

TweenService:Create(
	bg,
	TweenInfo.new(1),
	{BackgroundTransparency = 1}
):Play()

for _,v in ipairs(bg:GetDescendants()) do
	if v:IsA("TextLabel") then
		TweenService:Create(v,TweenInfo.new(1),{TextTransparency = 1}):Play()
	elseif v:IsA("Frame") then
		TweenService:Create(v,TweenInfo.new(1),{BackgroundTransparency = 1}):Play()
	end
end

task.wait(1.2)
gui:Destroy()
