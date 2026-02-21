local P, LP = game:GetService("Players"), game:GetService("Players").LocalPlayer
local G = Instance.new("ScreenGui", game:GetService("CoreGui"))
local F = Instance.new("Frame", G)
F.Size, F.Position, F.BackgroundColor3, F.Active, F.Draggable = UDim2.new(0,210,0,320), UDim2.new(0.05,0,0.3,0), Color3.fromRGB(15,15,15), true, true
Instance.new("UICorner", F)

local function AddB(txt, pos, f)
    local b = Instance.new("TextButton", F)
    b.Size, b.Position, b.Text = UDim2.new(0.9,0,0,35), pos, txt
    b.BackgroundColor3, b.TextColor3 = Color3.fromRGB(40,40,40), Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.MouseButton1Click:Connect(f)
    Instance.new("UICorner", b)
end

-- 🔴 KIRMIZI KATİL ESP (Otomatik)
AddB("ESP (Katil Red)", UDim2.new(0.05,0,0.05,0), function()
    task.spawn(function()
        while task.wait(1) do
            for _, v in pairs(P:GetPlayers()) do
                if v ~= LP and v.Character then
                    local h = v.Character:FindFirstChild("Highlight") or Instance.new("Highlight", v.Character)
                    local k = v.Backpack:FindFirstChild("Knife") or v.Character:FindFirstChild("Knife")
                    local g = v.Backpack:FindFirstChild("Gun") or v.Character:FindFirstChild("Gun")
                    h.FillColor = k and Color3.new(1,0,0) or (g and Color3.new(0,0,1) or Color3.new(0,1,0))
                end
            end
        end
    end)
end)

-- 🎯 ŞERİF AİMBOT
AddB("Sheriff Aimbot", UDim2.new(0.05,0,0.2,0), function()
    task.spawn(function()
        while task.wait() do
            for _, v in pairs(P:GetPlayers()) do
                if v.Character and (v.Backpack:FindFirstChild("Knife") or v.Character:FindFirstChild("Knife")) then
                    workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, v.Character.HumanoidRootPart.Position)
                end
            end
        end
    end)
end)

-- 🚀 SURİYE FLY (Joystick)
AddB("Suriye Fly", UDim2.new(0.05,0,0.35,0), function()
    local r = LP.Character.HumanoidRootPart
    local bv = Instance.new("BodyVelocity", r); bv.maxForce = Vector3.new(9e9,9e9,9e9)
    local bg = Instance.new("BodyGyro", r); bg.maxTorque = Vector3.new(9e9,9e9,9e9)
    task.spawn(function()
        while task.wait() do
            bv.velocity = LP.Character.Humanoid.MoveDirection * 75
            bg.cframe = workspace.CurrentCamera.CFrame
            task.wait()
        end
    end)
end)

AddB("Görünmezlik", UDim2.new(0.05,0,0.5,0), function() LP.Character.LowerTorso.Root:Destroy() end)
AddB("Hız (95)", UDim2.new(0.05,0,0.65,0), function() LP.Character.Humanoid.WalkSpeed = 95 end)
AddB("Kapat", UDim2.new(0.05,0,0.8,0), function() G:Destroy() end)
