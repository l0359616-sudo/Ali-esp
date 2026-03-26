-- Мини-игра Helper GUI - работает сразу при запуске
-- Auto Popcorn + Candy ESP

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Создаём GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MiniGameHelper"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 290, 0, 190)
Frame.Position = UDim2.new(0.5, -145, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true  -- можно перетаскивать окно
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
Title.Text = "Mini Game Helper"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local PopcornBtn = Instance.new("TextButton")
PopcornBtn.Size = UDim2.new(0.9, 0, 0, 50)
PopcornBtn.Position = UDim2.new(0.05, 0, 0, 60)
PopcornBtn.BackgroundColor3 = Color3.fromRGB(0, 190, 0)
PopcornBtn.Text = "Auto Popcorn: OFF"
PopcornBtn.TextColor3 = Color3.new(1,1,1)
PopcornBtn.TextScaled = true
PopcornBtn.Font = Enum.Font.GothamSemibold
PopcornBtn.Parent = Frame

local CandyESPBtn = Instance.new("TextButton")
CandyESPBtn.Size = UDim2.new(0.9, 0, 0, 50)
CandyESPBtn.Position = UDim2.new(0.05, 0, 0, 120)
CandyESPBtn.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
CandyESPBtn.Text = "Candy ESP: OFF"
CandyESPBtn.TextColor3 = Color3.new(1,1,1)
CandyESPBtn.TextScaled = true
CandyESPBtn.Font = Enum.Font.GothamSemibold
CandyESPBtn.Parent = Frame

-- Переменные
local autoPopcornEnabled = false
local candyESPEnabled = false

-- === Auto Popcorn ===
PopcornBtn.MouseButton1Click:Connect(function()
    autoPopcornEnabled = not autoPopcornEnabled
    PopcornBtn.Text = "Auto Popcorn: " .. (autoPopcornEnabled and "ON ✅" or "OFF")
    
    if autoPopcornEnabled then
        spawn(function()
            while autoPopcornEnabled do
                local vim = game:GetService("VirtualInputManager")
                vim:SendMouseButtonEvent(500, 500, 0, true, game, 1)
                task.wait(0.04)
                vim:SendMouseButtonEvent(500, 500, 0, false, game, 1)
                task.wait(0.28)  -- меняй эту цифру если слишком быстро/медленно
            end
        end)
    end
end)

-- === Candy ESP ===
CandyESPBtn.MouseButton1Click:Connect(function()
    candyESPEnabled = not candyESPEnabled
    CandyESPBtn.Text = "Candy ESP: " .. (candyESPEnabled and "ON ✅" or "OFF")
    
    if candyESPEnabled then
        spawn(function()
            while candyESPEnabled do
                for _, v in ipairs(workspace:GetDescendants()) do
                    if v:IsA("BasePart") then
                        local name = v.Name:lower()
                        if name:find("candy") or name:find("bomb") or name:find("pop") then
                            if not v:FindFirstChild("CandyESP") then
                                local hl = Instance.new("Highlight")
                                hl.Name = "CandyESP"
                                hl.Adornee = v
                                hl.FillColor = Color3.fromRGB(0, 255, 80)
                                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                                hl.FillTransparency = 0.4
                                hl.OutlineTransparency = 0
                                hl.Parent = v
                            end
                        end
                    end
                end
                task.wait(0.6)
            end
        end)
    else
        -- Выключаем подсветку
        for _, v in ipairs(workspace:GetDescendants()) do
            local hl = v:FindFirstChild("CandyESP")
            if hl then hl:Destroy() end
        end
    end
end)

print("✅ GUI открыт! Теперь можно включать Auto Popcorn и Candy ESP.")
print("Запусти мини-игру — функции начнут работать автоматически.")
