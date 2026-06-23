-- سكربت واجهة الإدارة - نسخة معدلة للتوافق مع المحقنات الخارجية (Xeno)
local player = game.Players.LocalPlayer
if not player then return end

-- محاولة استخدام CoreGui أولاً، وإذا فشلت نستخدم PlayerGui
local parentGui
local success, err = pcall(function()
    parentGui = game:GetService("CoreGui")
end)
if not success or not parentGui then
    parentGui = player:WaitForChild("PlayerGui")
end

-- منع تكرار الواجهة
if parentGui:FindFirstChild("AdminOptimizationMenu") then
    parentGui.AdminOptimizationMenu:Destroy()
end

-- إنشاء الواجهة الرئيسية
local sg = Instance.new("ScreenGui")
sg.Name = "AdminOptimizationMenu"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true -- تجاهل حدود الشاشة العلوية (شريط روبلوكس)
sg.Parent = parentGui

-- ==========================================
-- إنشاء مربع الزر (Toggle Button) في الزاوية
-- ==========================================
-- لتجنب تداخل الزر مع شريط الصحة في image_0.png، قمت بوضعه في الزاوية العلوية اليسرى
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 50, 0, 50) -- مربع بحجم مناسب
toggleBtn.Position = UDim2.new(0, 10, 0, 10) -- مسافة 10 بكسل من الحافة العليا واليسرى
toggleBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219) -- لون أزرق
toggleBtn.Text = "Menu"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextSize = 14
toggleBtn.ZIndex = 100 -- ترتيب الظهور على باقي العناصر
toggleBtn.Parent = sg

-- حواف دائرية للزر
local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = toggleBtn

-- ==========================================
-- اللوحة الرئيسية للمنيو (Main Frame)
-- ==========================================
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 450, 0, 350)
mainFrame.Position = UDim2.new(0.5, -225, 0.5, -175) -- توسيط في منتصف الشاشة
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true -- يمكنك تحريك القائمة بسحبها من شريط العنوان
mainFrame.Visible = false -- تبدأ مخفية
mainFrame.Parent = sg

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = mainFrame

-- ربط المربع بفتح وإغلاق المنيو
toggleBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

-- شريط العنوان (Top Bar)
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 40)
topBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 8)
topCorner.Parent = topBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Admin Optimization Menu"
title.TextColor3 = Color3.fromRGB(240, 240, 240)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18
title.Parent = topBar

-- زر الإغلاق الداخلي
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.TextSize = 14
closeBtn.Parent = topBar

closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

-- قائمة الأزرار الداخلية (Scrolling Frame)
local container = Instance.new("ScrollingFrame")
container.Size = UDim2.new(1, -20, 1, -50)
container.Position = UDim2.new(0, 10, 0, 45)
container.BackgroundTransparency = 1
container.CanvasSize = UDim2.new(0, 0, 0, 400)
container.ScrollBarThickness = 6
container.Parent = mainFrame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = container

-- دالة مساعدة لإنشاء التوجل (Toggle)
local function createToggle(name, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 45)
    frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    frame.BorderSizePixel = 0
    frame.Parent = container
    
    local fCorner = Instance.new("UICorner")
    fCorner.CornerRadius = UDim.new(0, 5)
    fCorner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.SourceSans
    label.TextSize = 16
    label.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 80, 0, 30)
    btn.Position = UDim2.new(1, -90, 0, 7)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 14
    btn.Parent = frame
    
    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 5)
    bCorner.Parent = btn

    local enabled = default
    local function update()
        if enabled then
            btn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
            btn.Text = "ON"
        else
            btn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
            btn.Text = "OFF"
        end
        callback(enabled)
    end
    
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        update()
    end)
    update()
end

-- دالة مساعدة لإنشاء أزرار الأوامر
local function createButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 40)
    btn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 16
    btn.Parent = container
    
    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 5)
    bCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(callback)
end

-- ==========================================
-- 1. Automatic Farming (النقر التلقائي)
-- ==========================================
local autoFarmActive = false
createToggle("Automatic Farming (Auto-Click)", false, function(state)
    autoFarmActive = state
    if autoFarmActive then
        task.spawn(function()
            while autoFarmActive do
                pcall(function()
                    local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")
                    if tool then 
                        tool:Activate() 
                    end
                end)
                task.wait(0.1)
            end
        end)
    end
end)

-- ==========================================
-- 2. Hitbox Expansion (تكبير الهيت بوكس)
-- ==========================================
local hitboxActive = false
createToggle("Hitbox Expansion", false, function(state)
    hitboxActive = state
    task.spawn(function()
        while hitboxActive do
            for _, v in pairs(game.Players:GetPlayers()) do
                if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                    pcall(function()
                        v.Character.HumanoidRootPart.Size = Vector3.new(10, 10, 10)
                        v.Character.HumanoidRootPart.Transparency = 0.7
                        v.Character.HumanoidRootPart.CanCollide = false
                    end)
                end
            end
            task.wait(1)
        end
        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                pcall(function()
                    v.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                    v.Character.HumanoidRootPart.Transparency = 1
                end)
            end
        end
    end)
end)

-- ==========================================
-- 3. Player Tracking (ESP التتبع)
-- ==========================================
local trackingActive = false
local espBoxName = "XenoESP"
createToggle("Player Tracking (ESP)", false, function(state)
    trackingActive = state
    if not trackingActive then
        for _, v in pairs(game.Players:GetPlayers()) do
            if v.Character and v.Character:FindFirstChild(espBoxName) then
                v.Character[espBoxName]:Destroy()
            end
        end
    else
        task.spawn(function()
            while trackingActive do
                for _, v in pairs(game.Players:GetPlayers()) do
                    if v ~= player and v.Character and not v.Character:FindFirstChild(espBoxName) then
                        pcall(function()
                            local box = Instance.new("Highlight")
                            box.Name = espBoxName
                            box.FillColor = Color3.fromRGB(255, 0, 0)
                            box.OutlineColor = Color3.fromRGB(255, 255, 255)
                            box.FillTransparency = 0.5
                            box.Parent = v.Character
                        end)
                    end
                end
                task.wait(1)
            end
        end)
    end
end)

-- ==========================================
-- 4. Teleportation Tools (الانتقال العشوائي)
-- ==========================================
createButton("Teleport to Random Player", function()
    local targets = {}
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            table.insert(targets, v)
        end
    end
    if #targets > 0 then
        local randomPlayer = targets[math.random(1, #targets)]
        player.Character.HumanoidRootPart.CFrame = randomPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
    end
end)

-- ==========================================
-- 5. Coordinate Management (مركز الماب)
-- ==========================================
createButton("Teleport to Map Center", function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
    end
end)
