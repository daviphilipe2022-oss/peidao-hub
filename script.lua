if game.CoreGui:FindFirstChild("PeidaoHub") then
    game.CoreGui.PeidaoHub:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PeidaoHub"
ScreenGui.Parent = game.CoreGui

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 250, 0, 150)
Frame.Position = UDim2.new(0.4, 0, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)

local Title = Instance.new("TextLabel")
Title.Parent = Frame
Title.Size = UDim2.new(1, 0, 0.3, 0)
Title.Text = "PEIDÃO HUB 💨"
Title.TextColor3 = Color3.new(1, 0, 0)
Title.BackgroundTransparency = 1
Title.TextScaled = true

local Button = Instance.new("TextButton")
Button.Parent = Frame
Button.Size = UDim2.new(0.8, 0, 0.3, 0)
Button.Position = UDim2.new(0.1, 0, 0.5, 0)
Button.Text = "Ativar Boost"
Button.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
Button.TextColor3 = Color3.new(1,1,1)

local ativo = false

Button.MouseButton1Click:Connect(function()
    ativo = not ativo

    if ativo then
        Button.Text = "DESATIVAR"
    else
        Button.Text = "ATIVAR"
    end
end)

-- Loop simples
task.spawn(function()
    while task.wait(1) do
        if ativo then
            local player = game.Players.LocalPlayer
            local char = player.Character

            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid.WalkSpeed = 30
            end
        end
    end
end)
