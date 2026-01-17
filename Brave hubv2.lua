--// Brave Hub //--
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

-- UI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "BraveHub"

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(300, 350)
main.Position = UDim2.fromScale(0.35, 0.25)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.Active, main.Draggable = true, true

-- X minimizar
local close = Instance.new("TextButton", main)
close.Text = "X"
close.Size = UDim2.fromOffset(30,30)
close.Position = UDim2.fromOffset(5,5)
close.BackgroundColor3 = Color3.fromRGB(150,0,0)

local circle = Instance.new("TextButton", gui)
circle.Size = UDim2.fromOffset(50,50)
circle.Position = UDim2.fromOffset(20,20)
circle.Text = "Brave"
circle.Visible = false
circle.BackgroundColor3 = Color3.fromRGB(20,20,20)
circle.AutoButtonColor = true

close.MouseButton1Click:Connect(function()
	main.Visible = false
	circle.Visible = true
end)

circle.MouseButton1Click:Connect(function()
	main.Visible = true
	circle.Visible = false
end)

-- Crear botones
local function makeButton(txt, y)
	local b = Instance.new("TextButton", main)
	b.Text = txt
	b.Size = UDim2.fromOffset(260,30)
	b.Position = UDim2.fromOffset(20,y)
	b.BackgroundColor3 = Color3.fromRGB(40,40,40)
	return b
end

-- TP6 Infinite Jump (FE)
local infJump = false
UIS.JumpRequest:Connect(function()
	if infJump then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

makeButton("TP6 - Infinite Jump",50).MouseButton1Click:Connect(function()
	infJump = not infJump
end)

-- TP1 Fly (semi-FE)
local flying = false
makeButton("TP1 - Fly",90).MouseButton1Click:Connect(function()
	flying = not flying
	if flying then
		RunService:BindToRenderStep("Fly",0,function()
			root.Velocity = Vector3.new(0,50,0)
		end)
	else
		RunService:UnbindFromRenderStep("Fly")
	end
end)

-- TP2 Noclip (visual)
local noclip = false
makeButton("TP2 - Noclip",130).MouseButton1Click:Connect(function()
	noclip = not noclip
	RunService.Stepped:Connect(function()
		if noclip then
			for _,v in pairs(char:GetDescendants()) do
				if v:IsA("BasePart") then v.CanCollide = false end
			end
		end
	end)
end)

-- TP3 Invisible (visual)
makeButton("TP3 - Invisible",170).MouseButton1Click:Connect(function()
	for _,v in pairs(char:GetDescendants()) do
		if v:IsA("BasePart") then v.Transparency = 1 end
	end
end)

-- TP4 Emotes (FE parcial)
makeButton("TP4 - Emotes",210).MouseButton1Click:Connect(function()
	hum:LoadAnimation(Instance.new("Animation",hum)).AnimationId =
	"rbxassetid://507771019":Play()
end)

-- TP7 Aura (visual)
makeButton("TP7 - Aura",250).MouseButton1Click:Connect(function()
	local p = Instance.new("ParticleEmitter",root)
	p.Texture = "rbxassetid://243660364"
	p.Rate = 50
end)

-- TP9 Martillo (visual)
makeButton("TP9 - Ban Hammer",290).MouseButton1Click:Connect(function()
	local h = Instance.new("Part",char)
	h.Size = Vector3.new(1,5,1)
	h.Name = "BanHammer"
	h.BrickColor = BrickColor.new("Really black")
	h.CFrame = root.CFrame * CFrame.new(0,0,2)
	h.Anchored = false
end)
