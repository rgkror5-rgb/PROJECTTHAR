-- ===== LOADING =====
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local RS=game:GetService("RunService")
local TS=game:GetService("TweenService")
local p=Players.LocalPlayer

local S={Rng=15,Cd=0.5,Egg=true,Steal=true}
local cdE,cdS=0,0
local tE,tS=0,0

-- ===== GUI =====
local sg=Instance.new("ScreenGui")
sg.Name="LabaLabaGui"; sg.ResetOnSpawn=false; sg.Parent=p:WaitForChild("PlayerGui")

local frame=Instance.new("Frame")
frame.Size=UDim2.new(0,220,0,180)
frame.Position=UDim2.new(0,20,0,200)
frame.BackgroundColor3=Color3.fromRGB(30,30,40)
frame.BorderSizePixel=0
frame.Active=true; frame.Draggable=true
frame.Parent=sg
Instance.new("UICorner",frame).CornerRadius=UDim.new(0,12)

-- judul
local title=Instance.new("TextLabel")
title.Size=UDim2.new(1,0,0,35)
title.BackgroundTransparency=1
title.Text="🕷️ Laba-Laba"
title.TextColor3=Color3.new(1,1,1)
title.Font=Enum.Font.GothamBold
title.TextSize=18
title.Parent=frame

-- info counter
local info=Instance.new("TextLabel")
info.Size=UDim2.new(1,0,0,25)
info.Position=UDim2.new(0,0,0,35)
info.BackgroundTransparency=1
info.Text="🥚 0   🕸️ 0"
info.TextColor3=Color3.fromRGB(255,220,100)
info.Font=Enum.Font.Gotham
info.TextSize=14
info.Parent=frame

-- tombol bikin helper
local function buatTombol(text, y, warna)
    local b=Instance.new("TextButton")
    b.Size=UDim2.new(0.9,0,0,38)
    b.Position=UDim2.new(0.05,0,0,y)
    b.BackgroundColor3=warna
    b.Text=text
    b.TextColor3=Color3.new(1,1,1)
    b.Font=Enum.Font.GothamBold
    b.TextSize=14
    b.BorderSizePixel=0
    b.Parent=frame
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    return b
end

local btnEgg=buatTombol("🥚 Auto Egg: ON",85,Color3.fromRGB(60,180,90))
local btnSteal=buatTombol("🕸️ Auto Steal: ON",130,Color3.fromRGB(200,80,80))

-- ===== FUNGSI =====
local function jar(pos)
    local q=Instance.new("Part")
    q.Shape=Enum.PartType.Ball; q.Size=Vector3.new(1,1,1)
    q.Material=Enum.Material.Neon; q.Color=Color3.new(1,1,1)
    q.Anchored=true; q.CanCollide=false; q.Position=pos; q.Parent=workspace
    local t=TS:Create(q,TweenInfo.new(.4),{Size=Vector3.new(.1,.1,.1),Transparency=1})
    t:Play(); t.Completed:Connect(function()q:Destroy()end)
end

local function cari(f)
    local h=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    if not h then return end
    local best,dist=nil,math.huge
    for _,o in pairs(workspace:GetDescendants())do
        if o:IsA("BasePart")and o.Parent then
            if string.find(string.lower(o.Parent.Name),f)then
                local d=(o.Position-h.Position).Magnitude
                if d<dist and d<=S.Rng then dist=d;best=o end
            end
        end
    end
    return best
end

-- ===== TOMBOL =====
btnEgg.MouseButton1Click:Connect(function()
    S.Egg=not S.Egg
    btnEgg.Text="🥚 Auto Egg: "..(S.Egg and "ON" or "OFF")
    btnEgg.BackgroundColor3=S.Egg and Color3.fromRGB(60,180,90) or Color3.fromRGB(80,80,80)
end)
btnSteal.MouseButton1Click:Connect(function()
    S.Steal=not S.Steal
    btnSteal.Text="🕸️ Auto Steal: "..(S.Steal and "ON" or "OFF")
    btnSteal.BackgroundColor3=S.Steal and Color3.fromRGB(200,80,80) or Color3.fromRGB(80,80,80)
end)

-- ===== LOOP =====
RS.Heartbeat:Connect(function()
    local now=os.clock()
    if S.Egg and now-cdE>=S.Cd then
        local t=cari("egg")
        if t then cdE=now; jar(t.Position); t.Transparency=1; t.CanCollide=false
            tE+=1; info.Text="🥚 "..tE.."   🕸️ "..tS
        end
    end
    if S.Steal and now-cdS>=S.Cd then
        local t=cari("steal")
        if t then cdS=now; jar(t.Position); t.Transparency=1; t.CanCollide=false
            tS+=1; info.Text="🥚 "..tE.."   🕸️ "..tS
        end
    end
end)

print("🕷️ Siap! Cek pojok kiri layar.")
