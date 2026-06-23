-- === NAGI-HUB V7: ANTI-KICK & ANTI-AFK ===
local Players = game:GetService("Players"); local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser"); local LocalPlayer = Players.LocalPlayer

local UI = Instance.new("ScreenGui", game.CoreGui)
local Frame = Instance.new("Frame", UI)
Frame.Size = UDim2.new(0, 180, 0, 400); Frame.Position = UDim2.new(0.05, 0, 0.1, 0)
Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10); Frame.Active = true; Frame.Draggable = true

_G.Nagi = {Farm = false, Skip = false, AntiAFK = true, Opt = false}

local function CreateBtn(name, callback)
    local btn = Instance.new("TextButton", Frame)
    btn.Size = UDim2.new(0.9, 0, 0, 30); btn.Position = UDim2.new(0.05, 0, 0, 0)
    btn.Text = name; btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40); btn.TextColor3 = Color3.new(1,1,1)
    btn.MouseButton1Click:Connect(callback)
    Instance.new("UIListLayout", Frame).Padding = UDim.new(0, 4)
end

CreateBtn("Safe-Farm [ANTI-KICK]", function() _G.Nagi.Farm = not _G.Nagi.Farm end)
CreateBtn("Anti-AFK [ACTIVE]", function() _G.Nagi.AntiAFK = not _G.Nagi.AntiAFK end)
CreateBtn("Auto-Skip", function() _G.Nagi.Skip = not _G.Nagi.Skip end)
CreateBtn("Ultra-Opt", function() _G.Nagi.Opt = not _G.Nagi.Opt end)

-- ЯДРО
RunService.RenderStepped:Connect(function()
    local Char = LocalPlayer.Character
    if not Char or not Char:FindFirstChild("HumanoidRootPart") then return end
    
    -- 1. Anti-AFK (Имитация активности)
    if _G.Nagi.AntiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end

    -- 2. Safe-Farm (Приземляется каждые 2 секунды, чтобы античит не кикал)
    if _G.Nagi.Farm then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Name:lower():find("apple") then
                Char.HumanoidRootPart.CFrame = v.CFrame + Vector3.new(0, 2, 0)
                task.wait(1.5) -- Собираем
                Char.HumanoidRootPart.CFrame = CFrame.new(0, 5, 0) -- Прыжок на "землю" (сброс таймера)
                task.wait(0.5)
                break
            end
        end
    end

    -- 3. Optimization
    if _G.Nagi.Opt then
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Decal") or v:IsA("ParticleEmitter") then v:Destroy() end
        end
    end

    -- 4. Auto-Skip
    if _G.Nagi.Skip then
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("TextButton") and (v.Text:lower():find("skip") or v.Text:lower():find("next")) then
                pcall(function() v.MouseButton1Click:Invoke() end)
            end
        end
    end
end)
