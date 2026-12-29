--izHub discontinued becuz the game is too flop, AI slop and trash
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local GUI_NAME = "izHub_Twilight_Discontinued"
if playerGui:FindFirstChild(GUI_NAME) then
	playerGui[GUI_NAME]:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = GUI_NAME
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

-- Nút bật/tắt khi ẩn bảng
local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleBtn"
toggleBtn.Size = UDim2.fromOffset(126, 32)
toggleBtn.Position = UDim2.new(0, 16, 0.5, -16)
toggleBtn.BackgroundColor3 = Color3.fromRGB(22, 16, 38)
toggleBtn.TextColor3 = Color3.fromRGB(216, 196, 255)
toggleBtn.Text = "izHub"
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 13
toggleBtn.Visible = false
toggleBtn.Parent = gui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleBtn

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(130, 82, 220)
toggleStroke.Thickness = 1.2
toggleStroke.Parent = toggleBtn

-- Bảng chính Twilight
local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.fromOffset(360, 190)
frame.Position = UDim2.fromScale(0.5, 0.5)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(18, 13, 31)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(138, 86, 232)
stroke.Thickness = 1.5
stroke.Parent = frame

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 20, 62)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(18, 13, 31)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 24, 48)),
})
gradient.Rotation = 135
gradient.Parent = frame

-- Thanh kéo tối giản (chỉ tên + nút ẩn)
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 34)
topBar.BackgroundTransparency = 1
topBar.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -46, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "izHub"
title.TextColor3 = Color3.fromRGB(195, 170, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamSemibold
title.TextSize = 13
title.Parent = topBar

local hideBtn = Instance.new("TextButton")
hideBtn.Name = "HideBtn"
hideBtn.Size = UDim2.fromOffset(26, 26)
hideBtn.Position = UDim2.new(1, -32, 0, 4)
hideBtn.BackgroundColor3 = Color3.fromRGB(36, 26, 60)
hideBtn.TextColor3 = Color3.fromRGB(225, 210, 255)
hideBtn.Text = "–"
hideBtn.Font = Enum.Font.GothamBold
hideBtn.TextSize = 16
hideBtn.Parent = topBar

local hideCorner = Instance.new("UICorner")
hideCorner.CornerRadius = UDim.new(0, 6)
hideCorner.Parent = hideBtn

-- Chữ chính giữa bảng
local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.Size = UDim2.new(1, -24, 1, -34)
statusLabel.Position = UDim2.fromOffset(12, 34)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "discontinued"
statusLabel.TextColor3 = Color3.fromRGB(238, 226, 255)
statusLabel.TextScaled = false
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 24
statusLabel.Parent = frame

-- Kéo di chuyển bảng
local dragging = false
local dragStart = Vector2.zero
local startPos = UDim2.fromScale(0.5, 0.5)

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

-- Ẩn / hiện bằng nút hoặc phím RightShift
local function setVisible(visible)
	frame.Visible = visible
	toggleBtn.Visible = not visible
end

hideBtn.MouseButton1Click:Connect(function()
	setVisible(false)
end)

toggleBtn.MouseButton1Click:Connect(function()
	setVisible(true)
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.RightShift then
		setVisible(not frame.Visible)
	end
end)
