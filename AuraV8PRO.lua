-- AURA SCRIPT V8 | ULTRA-MODERN EDITION
-- Interface Profissional 100% Funcional

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local CoreGui = game:GetService("CoreGui")

-- Configurações Globais
local Settings = {
    Aim = { Enabled = false, FOV = 150, Smooth = 0.15, TeamCheck = true },
    Visual = { Enabled = false, Names = true, Distance = true, Health = true, TeamCheck = true, MaxDistance = 500 },
    Page = "Aim"
}

-- Limpeza
if CoreGui:FindFirstChild("AuraV8Pro") then CoreGui.AuraV8Pro:Destroy() end

-- ==========================================
-- FUNÇÕES DE ANIMAÇÃO
-- ==========================================
local function Tween(obj, props, duration)
    TweenService:Create(obj, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad), props):Play()
end

-- ==========================================
-- INTERFACE MODERNA
-- ==========================================
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "AuraV8Pro"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Botão Flutuante (Mobile/PC)
local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 60, 0, 60)
OpenBtn.Position = UDim2.new(0, 15, 0.45, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(139, 0, 139)
OpenBtn.Text = ""
OpenBtn.AutoButtonColor = false
local OpenCorner = Instance.new("UICorner", OpenBtn)
OpenCorner.CornerRadius = UDim.new(0, 15)
local OpenStroke = Instance.new("UIStroke", OpenBtn)
OpenStroke.Color = Color3.fromRGB(200, 0, 200)
OpenStroke.Thickness = 2

local Icon = Instance.new("TextLabel", OpenBtn)
Icon.Size = UDim2.new(1, 0, 1, 0)
Icon.BackgroundTransparency = 1
Icon.Text = "⚡"
Icon.TextColor3 = Color3.new(1,1,1)
Icon.Font = Enum.Font.GothamBold
Icon.TextSize = 30

-- Círculo FOV Premium
local FOVFrame = Instance.new("Frame", ScreenGui)
FOVFrame.Name = "FOV"
FOVFrame.BackgroundColor3 = Color3.fromRGB(139, 0, 139)
FOVFrame.BackgroundTransparency = 0.95
FOVFrame.Visible = false
FOVFrame.ZIndex = 10
local FOVCorner = Instance.new("UICorner", FOVFrame)
FOVCorner.CornerRadius = UDim.new(1, 0)
local FOVStroke = Instance.new("UIStroke", FOVFrame)
FOVStroke.Color = Color3.fromRGB(200, 0, 200)
FOVStroke.Thickness = 2
FOVStroke.Transparency = 0.3

-- Painel Principal
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 420, 0, 480)
Main.Position = UDim2.new(0.5, -210, 0.5, -240)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.Active = true
Main.Draggable = true
Main.Visible = false
Main.ZIndex = 2
local MainCorner = Instance.new("UICorner", Main)
MainCorner.CornerRadius = UDim.new(0, 12)
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(139, 0, 139)
MainStroke.Thickness = 2

-- Barra de Título
local TitleBar = Instance.new("Frame", Main)
TitleBar.Size = UDim2.new(1, 0, 0, 50)
TitleBar.BackgroundColor3 = Color3.fromRGB(139, 0, 139)
TitleBar.ZIndex = 3
local TitleCorner = Instance.new("UICorner", TitleBar)
TitleCorner.CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", TitleBar)
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "⚡ AURA V8 PRO"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 4

-- Botão Fechar
local CloseBtn = Instance.new("TextButton", TitleBar)
CloseBtn.Size = UDim2.new(0, 40, 0, 40)
CloseBtn.Position = UDim2.new(1, -45, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 24
CloseBtn.ZIndex = 4
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

-- Sistema de Abas
local TabBar = Instance.new("Frame", Main)
TabBar.Size = UDim2.new(1, -20, 0, 45)
TabBar.Position = UDim2.new(0, 10, 0, 60)
TabBar.BackgroundTransparency = 1
TabBar.ZIndex = 3

local activeTab = nil

local function CreateTab(name, icon, xPos, targetPage)
    local btn = Instance.new("TextButton", TabBar)
    btn.Size = UDim2.new(0.5, -7, 1, 0)
    btn.Position = UDim2.new(0, xPos, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.ZIndex = 4
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    
    local label = Instance.new("TextLabel", btn)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = icon .. " " .. name
    label.TextColor3 = Color3.fromRGB(150, 150, 150)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.ZIndex = 5
    
    btn.MouseButton1Click:Connect(function()
        Settings.Page = targetPage
        
        -- Desativar todas as abas
        for _, child in pairs(TabBar:GetChildren()) do
            if child:IsA("TextButton") then
                Tween(child, {BackgroundColor3 = Color3.fromRGB(25, 25, 30)}, 0.2)
                if child:FindFirstChild("TextLabel") then
                    child.TextLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
                end
            end
        end
        
        -- Ativar aba clicada
        Tween(btn, {BackgroundColor3 = Color3.fromRGB(139, 0, 139)}, 0.2)
        label.TextColor3 = Color3.new(1,1,1)
    end)
    
    if targetPage == "Aim" then
        btn.BackgroundColor3 = Color3.fromRGB(139, 0, 139)
        label.TextColor3 = Color3.new(1,1,1)
        activeTab = btn
    end
    
    return btn
end

CreateTab("AIMBOT", "🎯", 0, "Aim")
CreateTab("VISUAL", "👁️", 210, "Visual")

-- Containers das Páginas
local AimPage = Instance.new("ScrollingFrame", Main)
AimPage.Size = UDim2.new(1, -20, 1, -125)
AimPage.Position = UDim2.new(0, 10, 0, 115)
AimPage.BackgroundTransparency = 1
AimPage.ScrollBarThickness = 4
AimPage.ScrollBarImageColor3 = Color3.fromRGB(139, 0, 139)
AimPage.BorderSizePixel = 0
AimPage.ZIndex = 3

local VisualPage = Instance.new("ScrollingFrame", Main)
VisualPage.Size = UDim2.new(1, -20, 1, -125)
VisualPage.Position = UDim2.new(0, 10, 0, 115)
VisualPage.BackgroundTransparency = 1
VisualPage.ScrollBarThickness = 4
VisualPage.ScrollBarImageColor3 = Color3.fromRGB(139, 0, 139)
VisualPage.BorderSizePixel = 0
VisualPage.Visible = false
VisualPage.ZIndex = 3

-- Layout das Páginas
local AimLayout = Instance.new("UIListLayout", AimPage)
AimLayout.Padding = UDim.new(0, 8)

local VisualLayout = Instance.new("UIListLayout", VisualPage)
VisualLayout.Padding = UDim.new(0, 8)

-- ==========================================
-- COMPONENTES MODERNOS
-- ==========================================
local function AddToggle(parent, text, icon, callback, defaultState)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, 0, 0, 50)
    container.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    container.ZIndex = 4
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 10)
    
    local label = Instance.new("TextLabel", container)
    label.Size = UDim2.new(1, -70, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = icon .. " " .. text
    label.TextColor3 = Color3.new(1,1,1)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 5
    
    local toggle = Instance.new("Frame", container)
    toggle.Size = UDim2.new(0, 45, 0, 25)
    toggle.Position = UDim2.new(1, -55, 0.5, -12.5)
    toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    toggle.ZIndex = 5
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)
    
    local circle = Instance.new("Frame", toggle)
    circle.Size = UDim2.new(0, 21, 0, 21)
    circle.Position = UDim2.new(0, 2, 0.5, -10.5)
    circle.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    circle.ZIndex = 6
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)
    
    local state = defaultState or false
    if state then
        toggle.BackgroundColor3 = Color3.fromRGB(139, 0, 139)
        circle.Position = UDim2.new(1, -23, 0.5, -10.5)
        callback(state)
    end
    
    local btn = Instance.new("TextButton", container)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 7
    
    btn.MouseButton1Click:Connect(function()
        state = not state
        callback(state)
        
        if state then
            Tween(toggle, {BackgroundColor3 = Color3.fromRGB(139, 0, 139)}, 0.2)
            Tween(circle, {Position = UDim2.new(1, -23, 0.5, -10.5)}, 0.2)
        else
            Tween(toggle, {BackgroundColor3 = Color3.fromRGB(40, 40, 45)}, 0.2)
            Tween(circle, {Position = UDim2.new(0, 2, 0.5, -10.5)}, 0.2)
        end
    end)
end

local function AddSlider(parent, text, icon, min, max, default, callback)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, 0, 0, 65)
    container.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    container.ZIndex = 4
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 10)
    
    local label = Instance.new("TextLabel", container)
    label.Size = UDim2.new(1, -20, 0, 25)
    label.Position = UDim2.new(0, 10, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = icon .. " " .. text .. ": " .. default
    label.TextColor3 = Color3.new(1,1,1)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 5
    
    local sliderBg = Instance.new("Frame", container)
    sliderBg.Size = UDim2.new(1, -20, 0, 6)
    sliderBg.Position = UDim2.new(0, 10, 1, -15)
    sliderBg.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    sliderBg.ZIndex = 5
    Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(1, 0)
    
    local sliderFill = Instance.new("Frame", sliderBg)
    sliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    sliderFill.BackgroundColor3 = Color3.fromRGB(139, 0, 139)
    sliderFill.ZIndex = 6
    Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)
    
    local dragging = false
    
    local function update(input)
        local pos = math.clamp((input.Position.X - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + (max - min) * pos)
        sliderFill.Size = UDim2.new(pos, 0, 1, 0)
        label.Text = icon .. " " .. text .. ": " .. value
        callback(value)
    end
    
    sliderBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)
    
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
    
    -- Inicializar valor
    callback(default)
end

-- ==========================================
-- CONFIGURAÇÕES - AIMBOT
-- ==========================================
AddToggle(AimPage, "Ativar Aimbot", "🎯", function(v) Settings.Aim.Enabled = v end)
AddToggle(AimPage, "Mostrar FOV", "⭕", function(v) FOVFrame.Visible = v end)
AddToggle(AimPage, "Team Check", "👥", function(v) Settings.Aim.TeamCheck = v end, true)
AddSlider(AimPage, "FOV Size", "📐", 50, 400, 150, function(v) Settings.Aim.FOV = v end)
AddSlider(AimPage, "Smoothness", "🎚️", 1, 50, 15, function(v) Settings.Aim.Smooth = v / 100 end)

wait(0.1)
AimPage.CanvasSize = UDim2.new(0, 0, 0, AimLayout.AbsoluteContentSize.Y + 10)

-- ==========================================
-- CONFIGURAÇÕES - VISUAL
-- ==========================================
AddToggle(VisualPage, "Ativar ESP", "👁️", function(v) Settings.Visual.Enabled = v end)
AddToggle(VisualPage, "Mostrar Nomes", "📛", function(v) Settings.Visual.Names = v end, true)
AddToggle(VisualPage, "Mostrar Distância", "📏", function(v) Settings.Visual.Distance = v end, true)
AddToggle(VisualPage, "Mostrar Vida", "❤️", function(v) Settings.Visual.Health = v end, true)
AddToggle(VisualPage, "Team Check", "👥", function(v) Settings.Visual.TeamCheck = v end, true)
AddSlider(VisualPage, "Distância Máxima", "🔭", 100, 1000, 500, function(v) Settings.Visual.MaxDistance = v end)

wait(0.1)
VisualPage.CanvasSize = UDim2.new(0, 0, 0, VisualLayout.AbsoluteContentSize.Y + 10)

-- ==========================================
-- LÓGICA DE CONTROLE
-- ==========================================
OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

-- Alternar Páginas
RunService.RenderStepped:Connect(function()
    if Settings.Page == "Aim" then
        AimPage.Visible = true
        VisualPage.Visible = false
    else
        AimPage.Visible = false
        VisualPage.Visible = true
    end
end)

-- ==========================================
-- LÓGICA DE JOGO - AIMBOT (STABLE VERSION)
-- ==========================================
local function GetClosestEnemy()
    local target, shortest = nil, Settings.Aim.FOV
    local center = UIS.TouchEnabled and Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2) or UIS:GetMouseLocation()

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
            if Settings.Aim.TeamCheck and p.Team == LocalPlayer.Team then continue end
            
            local pos, onScreen = Camera:WorldToViewportPoint(p.Character.Head.Position)
            if onScreen then
                local dist = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                if dist < shortest then
                    shortest = dist
                    target = p.Character.Head
                end
            end
        end
    end
    return target
end

-- ==========================================
-- LÓGICA DE JOGO - ESP (STABLE VERSION)
-- ==========================================
local function CreateTag(p)
    RunService.RenderStepped:Connect(function()
        local tagName = "Tag_" .. p.Name
        local existing = CoreGui:FindFirstChild(tagName)

        if Settings.Visual.Enabled and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p ~= LocalPlayer then
            if Settings.Visual.TeamCheck and p.Team == LocalPlayer.Team then 
                if existing then existing:Destroy() end
                return 
            end

            local pos, onScreen = Camera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
            if onScreen then
                if not existing then
                    existing = Instance.new("BillboardGui", CoreGui)
                    existing.Name = tagName
                    existing.Size = UDim2.new(0, 200, 0, 50)
                    existing.AlwaysOnTop = true
                    local l = Instance.new("TextLabel", existing)
                    l.Size = UDim2.new(1, 0, 1, 0)
                    l.BackgroundTransparency = 1
                    l.TextColor3 = Color3.new(1,1,1)
                    l.Font = Enum.Font.GothamBold
                    l.TextSize = 14
                    Instance.new("UIStroke", l).Color = Color3.new(0,0,0)
                end
                existing.Adornee = p.Character.HumanoidRootPart
                
                local text = ""
                if Settings.Visual.Names then text = p.Name end
                if Settings.Visual.Health and p.Character:FindFirstChild("Humanoid") then
                    text = text .. "\n❤️ " .. math.floor(p.Character.Humanoid.Health)
                end
                if Settings.Visual.Distance and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    local distance = (LocalPlayer.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude
                    text = text .. "\n📏 " .. math.floor(distance) .. "m"
                end
                existing.TextLabel.Text = text
            elseif existing then existing:Destroy() end
        elseif existing then existing:Destroy() end
    end)
end

-- ==========================================
-- LOOP PRINCIPAL (STABLE VERSION)
-- ==========================================
RunService.RenderStepped:Connect(function()
    -- Atualizar FOV Frame
    if FOVFrame.Visible then
        FOVFrame.Size = UDim2.new(0, Settings.Aim.FOV * 2, 0, Settings.Aim.FOV * 2)
        FOVFrame.Position = UDim2.new(0.5, -Settings.Aim.FOV, 0.5, -Settings.Aim.FOV)
    end

    -- Aimbot
    if Settings.Aim.Enabled then
        local t = GetClosestEnemy()
        if t then
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, t.Position), Settings.Aim.Smooth)
        end
    end
end)

-- ==========================================
-- INICIALIZAÇÃO
-- ==========================================
for _, p in pairs(Players:GetPlayers()) do
    CreateTag(p)
end

Players.PlayerAdded:Connect(CreateTag)

print("✅ Aura V8 Pro - 100% Funcional Carregado!")