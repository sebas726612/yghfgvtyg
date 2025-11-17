-- Crear el GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 200, 0, 100)
Frame.Position = UDim2.new(0.5, -100, 0.5, -50)
Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Frame.BorderSizePixel = 1
Frame.Active = true
Frame.Parent = ScreenGui

local Button = Instance.new("TextButton")
Button.Size = UDim2.new(1, 0, 0, 50)
Button.Position = UDim2.new(0, 0, 0, 50)
Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Button.BorderSizePixel = 1
Button.Text = "sebas hub"
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.Parent = Frame

local function createFakePlayer()
    local fakePlayer = game.Players.LocalPlayer.Character:Clone()
    fakePlayer:SetPrimaryPartCFrame(game.Players.LocalPlayer.Character.PrimaryPart.CFrame)
    fakePlayer.Parent = workspace
    fakePlayer.Name = "FakePlayer"
    fakePlayer.HumanoidRootPart.Anchored = true
    fakePlayer.HumanoidRootPart.CanCollide = false
    fakePlayer.Humanoid:Destroy()
end

local function onButtonClicked()
    createFakePlayer()
end

Button.MouseButton1Click:Connect(onButtonClicked)

-- Hacer que el Frame y el Button sean movibles
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Detectar cuando el jugador toma el Brainrot
local function onCharacterAdded(character)
    local humanoid = character:WaitForChild("Humanoid")
    local tool = Instance.new("Tool")
    tool.Name = "Brainrot"
    tool.Parent = character

    tool.Equipped:Connect(function()
        createFakePlayer()
    end)
end

game.Players.LocalPlayer.CharacterAdded:Connect(onCharacterAdded)

-- Función para detectar cuando el jugador toma el Brainrot
local function onToolEquipped(tool)
    if tool.Name == "Brainrot" then
        createFakePlayer()
    end
end

game.Players.LocalPlayer.Character:WaitForChild("Humanoid").ToolEquipped:Connect(onToolEquipped)
