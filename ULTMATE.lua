-- Sskid Ult v2 hotfix: CreateSlider initialization order + early tab content.
-- SSKID ULT | Reviewed and patched edition
-- Includes the supplied UI library and the embedded Aimbot module.
-- Infinite Yield is loaded only after an explicit button click; the supplied aimbot control supports mouse and touch.
-- The game-specific callbacks still depend on the target experience's own folders,
-- remotes and settings. Static syntax was checked; in-game behavior was not runtime-tested.
-- This script was generated using the MoonVeil Obfuscator v1.4.4 [https://moonveil.cc]
local Hb=(getfenv())
local Gb,Sc,f_=(string.char),(string.byte),(bit32 .bxor)
local Nc=
function(Pb,Vb)
local Ia=''
for kc=-31712- -31806,(#Pb-(9649+-9648))+1174624/12496 do
 Ia=Ia..Gb(f_(Sc(Pb,(kc-(23605+-23511))+(11650+-11649)),Sc(Vb,(kc-(-14619- -14713))%#Vb+30390/30390)))
end return Ia end local nc,_b=(string.gsub),(string.char)
local B=(
function(wb)wb=nc(wb,'[^ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=]','')
return(wb:gsub('.',
function(Cb)
if(Cb=='=')
then
 return''
end local qa,Oa='',(('ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'):find(Cb)-1)
for oc=6,1,-1 do
 qa=qa..(Oa%2^oc-Oa%2^(oc-1)>0 and'1'or'0')
end return qa;
end):gsub('%d%d%d?%d?%d?%d?%d?%d?',
function(da)
if(#da~=8)
then
 return''
end local Nb=0 for tb=1,8 do
 Nb=Nb+(da:sub(tb,tb)=='1'and 2^(8-tb)or 0)
end return _b(Nb)
end))
end)
return(
function(Ib,...)
local function r_(Y)
return Ib[Y-(-15469+12094)]
end;
if not(not Hb["game"]["IsLoaded"](Hb["game"]))
then
 else
 Hb["game"]["Loaded"]["Wait"](Hb["game"]["Loaded"])
end local na,O,ec,Xa,Db=Hb["game"]["GetService"](Hb["game"],"MarketplaceService"),Hb["game"]["GetService"](Hb["game"],"ReplicatedStorage"),Hb["game"]["GetService"](Hb["game"],"Players"),Hb["game"]["GetService"](Hb["game"],"RunService"),Hb["game"]["GetService"](Hb["game"],"UserInputService")
local ic=ec["LocalPlayer"]
local Bb=ic["Character"]or ic["CharacterAdded"]["Wait"](ic["CharacterAdded"])
local a_,pc,Qc=Bb["WaitForChild"](Bb,"HumanoidRootPart"),Hb["game"]["PlaceId"],"Loading...";
Hb["pcall"](
function()
local c=na["GetProductInfo"](na,pc)Qc=c["Name"]
end)
-- Embedded UI library | Sskid Ult crimson theme
local d_ = (function()
local UILibrary = {}

local Players = game:GetService("Players") or game.Players
local TweenService = game:GetService("TweenService") or game.TweenService
local UserInputService = game:GetService("UserInputService") or game.UserInputService
local RunService = game:GetService("RunService") or game.RunService
local TextService = game:GetService("TextService")

local function findFirstDescendant(parent, className)
    for _, child in pairs(parent:GetChildren()) do
        if child:IsA(className) then
            return child
        end
        local descendant = findFirstDescendant(child, className)
        if descendant then
            return descendant
        end
    end
    return nil
end


local Player = Players.LocalPlayer
local PlayerGui = Player:FindFirstChild("PlayerGui") or Player:WaitForChild("PlayerGui")

local isExecutor = not game:GetService("RunService"):IsStudio()

local function getSafeFont()
    local success = pcall(function()
        local test = Instance.new("TextLabel")
        test.Font = Enum.Font.Gotham
        test:Destroy()
    end)
    return success and Enum.Font.Gotham or Enum.Font.SourceSans
end

local SAFE_FONT = getSafeFont()

local CONFIG = {
    WindowSize = UDim2.new(0, 640, 0, 440),
    MobileWindowSize = UDim2.new(0, 340, 0, 390),
    CornerRadius = UDim.new(0, 12),
    AnimationTime = 0.22,
    Colors = {
        Background = Color3.fromRGB(8, 9, 14),
        Secondary = Color3.fromRGB(18, 19, 27),
        Accent = Color3.fromRGB(229, 40, 70),
        Text = Color3.fromRGB(250, 250, 253),
        SubText = Color3.fromRGB(169, 172, 186),
        Border = Color3.fromRGB(48, 50, 64),
        White = Color3.fromRGB(255, 255, 255),
        Red = Color3.fromRGB(255, 76, 98),
        Muted = Color3.fromRGB(108, 111, 124),
        Surface = Color3.fromRGB(13, 14, 21)
    },
}

local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local function createCorner(parent, radius)
    local success, corner = pcall(function()
        local c = Instance.new("UICorner")
        c.CornerRadius = radius or CONFIG.CornerRadius
        c.Parent = parent
        return c
    end)
    return success and corner or nil
end

local function createStroke(parent, thickness, color)
    local success, stroke = pcall(function()
        local s = Instance.new("UIStroke")
        s.Thickness = thickness or 1
        s.Color = color or CONFIG.Colors.Border
        s.Parent = parent
        return s
    end)
    return success and stroke or nil
end

local function animate(object, properties, time)
    local success, tween = pcall(function()
        local t = TweenService:Create(object, TweenInfo.new(time or CONFIG.AnimationTime), properties)
        t:Play()
        return t
    end)
    
    if not success then
        for property, value in pairs(properties) do
            object[property] = value
        end
    end
    
    return success and tween or nil
end

local function safeInvoke(callback, ...)
    if type(callback) ~= "function" then
        return true
    end

    local ok, result = pcall(callback, ...)
    if not ok then
        warn("[Sskid Ult] UI callback failed: " .. tostring(result))
    end
    return ok, result
end

local function getViewportSize()
    local camera = workspace.CurrentCamera
    return camera and camera.ViewportSize or Vector2.new(1280, 720)
end

local Window = {}
Window.__index = Window

function Window.new(title, minimizeKey)
    local self = setmetatable({}, Window)
    self._connections = {}
    self._destroyed = false
    
    self.minimizeKey = minimizeKey or Enum.KeyCode.Insert

    for _, guiName in ipairs({"SskidUlt_UI", "SskidUlt_Launcher", "SskidUlt_AimControl"}) do
        for _, oldGui in ipairs(PlayerGui:GetChildren()) do
            if oldGui.Name == guiName then
                pcall(function() oldGui:Destroy() end)
            end
        end
    end
    
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "SskidUlt_UI"
    self.ScreenGui.Parent = PlayerGui
    
    pcall(function()
        self.ScreenGui.ResetOnSpawn = false
    end)
    
    pcall(function()
        self.ScreenGui.DisplayOrder = 100
    end)
    
    local viewport = getViewportSize()
    local baseWidth = isMobile and CONFIG.MobileWindowSize.X.Offset or CONFIG.WindowSize.X.Offset
    local baseHeight = isMobile and CONFIG.MobileWindowSize.Y.Offset or CONFIG.WindowSize.Y.Offset
    local minWidth = math.min(180, viewport.X)
    local minHeight = math.min(180, viewport.Y)
    local windowWidth = math.max(minWidth, math.min(baseWidth, viewport.X - 16))
    local windowHeight = math.max(minHeight, math.min(baseHeight, viewport.Y - 20))
    local windowSize = UDim2.fromOffset(windowWidth, windowHeight)

    self.MainFrame = Instance.new("Frame")
    self.MainFrame.Size = windowSize
    self.MainFrame.Position = UDim2.new(0.5, -windowSize.X.Offset/2, 0, 10)
    self.MainFrame.BackgroundColor3 = CONFIG.Colors.Background
    self.MainFrame.BorderSizePixel = 0
    self.MainFrame.Parent = self.ScreenGui
    createCorner(self.MainFrame, UDim.new(0, 13))
    local mainStroke = createStroke(self.MainFrame, 1.4, CONFIG.Colors.Accent)
    if mainStroke then mainStroke.Transparency = 0.25 end
    local mainGradient = Instance.new("UIGradient")
    mainGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(19, 20, 28)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 11, 16))
    })
    mainGradient.Rotation = 90
    mainGradient.Parent = self.MainFrame

    self.TitleBar = Instance.new("Frame")
    self.TitleBar.Size = UDim2.new(1, 0, 0, 48)
    self.TitleBar.BackgroundColor3 = CONFIG.Colors.Secondary
    self.TitleBar.BorderSizePixel = 0
    self.TitleBar.Parent = self.MainFrame
    createCorner(self.TitleBar, UDim.new(0, 13))
    local headerGradient = Instance.new("UIGradient")
    headerGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(53, 20, 32)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(27, 21, 30)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 21, 29))
    })
    headerGradient.Rotation = 0
    headerGradient.Parent = self.TitleBar

    local logoBadge = Instance.new("Frame")
    logoBadge.Name = "SskidLogoBadge"
    logoBadge.Size = UDim2.new(0, 30, 0, 30)
    logoBadge.Position = UDim2.new(0, 10, 0, 9)
    logoBadge.BackgroundColor3 = CONFIG.Colors.Accent
    logoBadge.BorderSizePixel = 0
    logoBadge.Parent = self.TitleBar
    createCorner(logoBadge, UDim.new(0, 9))
    local logoGradient = Instance.new("UIGradient")
    logoGradient.Color = ColorSequence.new(Color3.fromRGB(255, 82, 103), Color3.fromRGB(154, 22, 48))
    logoGradient.Rotation = 45
    logoGradient.Parent = logoBadge

    local logoText = Instance.new("TextLabel")
    logoText.Size = UDim2.new(1, 0, 1, 0)
    logoText.BackgroundTransparency = 1
    logoText.Text = "S"
    logoText.TextColor3 = CONFIG.Colors.White
    logoText.TextSize = 20
    logoText.Font = Enum.Font.SourceSansBold
    logoText.Parent = logoBadge

    self.TitleLabel = Instance.new("TextLabel")
    self.TitleLabel.Size = UDim2.new(1, -160, 0, 22)
    self.TitleLabel.Position = UDim2.new(0, 49, 0, 4)
    self.TitleLabel.BackgroundTransparency = 1
    self.TitleLabel.Text = title or "Sskid Ult"
    self.TitleLabel.TextColor3 = CONFIG.Colors.Text
    self.TitleLabel.TextSize = 17
    self.TitleLabel.Font = Enum.Font.SourceSansBold
    self.TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    self.TitleLabel.Parent = self.TitleBar

    local subtitleLabel = Instance.new("TextLabel")
    subtitleLabel.Name = "Subtitle"
    subtitleLabel.Size = UDim2.new(1, -160, 0, 14)
    subtitleLabel.Position = UDim2.new(0, 50, 0, 26)
    subtitleLabel.BackgroundTransparency = 1
    subtitleLabel.Text = "SSKID ULT  |  OFFICIAL CONTROL HUB"
    subtitleLabel.TextColor3 = CONFIG.Colors.SubText
    subtitleLabel.TextSize = 9
    subtitleLabel.Font = SAFE_FONT
    subtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    subtitleLabel.Parent = self.TitleBar

    local headerAccent = Instance.new("Frame")
    headerAccent.Name = "HeaderAccent"
    headerAccent.Size = UDim2.new(1, -20, 0, 2)
    headerAccent.Position = UDim2.new(0, 10, 1, -2)
    headerAccent.BackgroundColor3 = CONFIG.Colors.Accent
    headerAccent.BorderSizePixel = 0
    headerAccent.Parent = self.TitleBar
    createCorner(headerAccent, UDim.new(1, 0))
    
    self.CloseButton = Instance.new("TextButton")
    self.CloseButton.Size = UDim2.new(0, 27, 0, 27)
    self.CloseButton.Position = UDim2.new(1, -36, 0, 10)
    self.CloseButton.BackgroundColor3 = CONFIG.Colors.Red
    self.CloseButton.Text = "×"
    self.CloseButton.TextColor3 = CONFIG.Colors.White
    self.CloseButton.TextSize = 16
    self.CloseButton.Font = SAFE_FONT
    self.CloseButton.BorderSizePixel = 0
    self.CloseButton.Parent = self.TitleBar
    createCorner(self.CloseButton, UDim.new(0, 4))
    
    self.ToggleTabsButton = Instance.new("TextButton")
    self.ToggleTabsButton.Size = UDim2.new(0, 27, 0, 27)
    self.ToggleTabsButton.Position = UDim2.new(1, -69, 0, 10)
    self.ToggleTabsButton.BackgroundColor3 = CONFIG.Colors.Secondary
    self.ToggleTabsButton.Text = "≡"
    self.ToggleTabsButton.TextColor3 = CONFIG.Colors.White
    self.ToggleTabsButton.TextSize = 16
    self.ToggleTabsButton.Font = SAFE_FONT
    self.ToggleTabsButton.BorderSizePixel = 0
    self.ToggleTabsButton.Parent = self.TitleBar
    createCorner(self.ToggleTabsButton, UDim.new(0, 4))

    self.CloseButton.Activated:Connect(function()
        self:ShowCloseConfirm()
    end)
    
    self.ToggleTabsButton.Activated:Connect(function()
        self:SetTabsVisible(not self.TabContainer.Visible)
    end)
    
    self.TabContainer = Instance.new("Frame")
    self.TabContainer.Size = UDim2.new(1, -20, 0, 31)
    self.TabContainer.Position = UDim2.new(0, 10, 0, 57)
    self.TabContainer.BackgroundTransparency = 1
    self.TabContainer.Parent = self.MainFrame
    
    self.TabGrid = Instance.new("UIGridLayout")
    self.TabGrid.FillDirection = Enum.FillDirection.Horizontal
    self.TabGrid.CellPadding = UDim2.new(0, 5, 0, 5)
    local tabCellWidth
    if isMobile then
        tabCellWidth = math.max(70, math.floor((windowWidth - 50) / 3))
    else
        tabCellWidth = math.max(70, math.floor((windowWidth - 45) / 6))
    end
    self.TabGrid.CellSize = UDim2.new(0, tabCellWidth, 0, 30)
    self.TabGrid.SortOrder = Enum.SortOrder.LayoutOrder
    self.TabGrid.Parent = self.TabContainer
    
    self.ContentContainer = Instance.new("Frame")
    self.ContentContainer.Size = UDim2.new(1, -20, 1, -107)
    self.ContentContainer.Position = UDim2.new(0, 10, 0, 97)
    self.ContentContainer.BackgroundColor3 = CONFIG.Colors.Surface
    self.ContentContainer.BorderSizePixel = 0
    self.ContentContainer.Parent = self.MainFrame
    createCorner(self.ContentContainer, UDim.new(0, 10))
    local contentStroke = createStroke(self.ContentContainer, 1, CONFIG.Colors.Border)
    if contentStroke then contentStroke.Transparency = 0.35 end
    
    self.Tabs = {}
    self.ActiveTab = nil
    
    self.ConfirmOverlay = Instance.new("Frame")
    self.ConfirmOverlay.Size = UDim2.new(1, 0, 1, 0)
    self.ConfirmOverlay.Position = UDim2.new(0, 0, 0, 0)
    self.ConfirmOverlay.BackgroundColor3 = Color3.new(0, 0, 0)
    self.ConfirmOverlay.BackgroundTransparency = 0.4
    self.ConfirmOverlay.BorderSizePixel = 0
    self.ConfirmOverlay.Visible = false
    self.ConfirmOverlay.ZIndex = 10000
    self.ConfirmOverlay.Parent = self.MainFrame

    local confirmBox = Instance.new("Frame")
    local confirmWidth = math.max(150, math.min(280, windowWidth - 20))
    confirmBox.Size = UDim2.new(0, confirmWidth, 0, 140)
    confirmBox.Position = UDim2.new(0.5, -confirmWidth / 2, 0.5, -70)
    confirmBox.BackgroundColor3 = CONFIG.Colors.Secondary
    confirmBox.BorderSizePixel = 0
    confirmBox.ZIndex = 10001
    confirmBox.Parent = self.ConfirmOverlay
    createCorner(confirmBox, UDim.new(0, 8))
    createStroke(confirmBox, 1, CONFIG.Colors.Accent)

    local confirmTitle = Instance.new("TextLabel")
    confirmTitle.Size = UDim2.new(1, -20, 0, 26)
    confirmTitle.Position = UDim2.new(0, 10, 0, 10)
    confirmTitle.BackgroundTransparency = 1
    confirmTitle.Text = "Confirm"
    confirmTitle.TextColor3 = CONFIG.Colors.Text
    confirmTitle.TextSize = 14
    confirmTitle.Font = SAFE_FONT
    confirmTitle.TextXAlignment = Enum.TextXAlignment.Left
    confirmTitle.ZIndex = 10002
    confirmTitle.Parent = confirmBox

    local confirmText = Instance.new("TextLabel")
    confirmText.Size = UDim2.new(1, -20, 0, 40)
    confirmText.Position = UDim2.new(0, 10, 0, 42)
    confirmText.BackgroundTransparency = 1
    confirmText.Text = "Are you sure you want to close?"
    confirmText.TextWrapped = true
    confirmText.TextColor3 = CONFIG.Colors.Text
    confirmText.TextSize = 12
    confirmText.Font = SAFE_FONT
    confirmText.TextXAlignment = Enum.TextXAlignment.Left
    confirmText.TextYAlignment = Enum.TextYAlignment.Top
    confirmText.ZIndex = 10002
    confirmText.Parent = confirmBox

    local yesButton = Instance.new("TextButton")
    yesButton.Size = UDim2.new(0.5, -15, 0, 28)
    yesButton.Position = UDim2.new(0, 10, 1, -38)
    yesButton.BackgroundColor3 = CONFIG.Colors.Accent
    yesButton.Text = "Yes"
    yesButton.TextColor3 = CONFIG.Colors.Text
    yesButton.TextSize = 12
    yesButton.Font = SAFE_FONT
    yesButton.BorderSizePixel = 0
    yesButton.ZIndex = 10002
    yesButton.Parent = confirmBox
    createCorner(yesButton, UDim.new(0, 6))

    local noButton = Instance.new("TextButton")
    noButton.Size = UDim2.new(0.5, -15, 0, 28)
    noButton.Position = UDim2.new(0.5, 5, 1, -38)
    noButton.BackgroundColor3 = CONFIG.Colors.Background
    noButton.Text = "No"
    noButton.TextColor3 = CONFIG.Colors.Text
    noButton.TextSize = 12
    noButton.Font = SAFE_FONT
    noButton.BorderSizePixel = 0
    noButton.ZIndex = 10002
    noButton.Parent = confirmBox
    createCorner(noButton, UDim.new(0, 6))

    yesButton.Activated:Connect(function()
        self:Destroy()
    end)
    
    noButton.Activated:Connect(function()
        self.ConfirmOverlay.Visible = false
    end)
    
    self.ConfirmOverlay.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            self.ConfirmOverlay.Visible = false
        end
    end)
    
    confirmBox.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
        end
    end)

    function self:ShowCloseConfirm()
        self.ConfirmOverlay.Visible = true
    end
    
    local function recalcTabLayout()
        local tabHeight = 0
        if self.TabContainer.Visible then
            tabHeight = math.max(30, self.TabGrid.AbsoluteContentSize.Y)
        end
        self.TabContainer.Size = UDim2.new(1, -20, 0, tabHeight)
        local contentTop = 65 + tabHeight
        self.ContentContainer.Position = UDim2.new(0, 10, 0, contentTop)
        self.ContentContainer.Size = UDim2.new(1, -20, 1, -(contentTop + 10))
    end
    
    self.TabGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        recalcTabLayout()
    end)
    
    function self:RecalcTabLayout()
        recalcTabLayout()
    end
    
    function self:SetTabsVisible(visible)
        self.TabContainer.Visible = visible and true or false
        recalcTabLayout()
    end
    
    recalcTabLayout()
    
    self:SetupDragging()
    self:SetupMinimize()
    
    return self
end

function Window:SetupDragging()
    local dragging = false
    local dragStart = nil
    local startPos = nil
    
    local function startDrag(inputPosition)
        dragging = true
        dragStart = inputPosition
        startPos = self.MainFrame.Position
    end
    
    local function stopDrag()
        dragging = false
    end
    
    pcall(function()
        self.TitleBar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                startDrag(input.Position)
            elseif input.UserInputType == Enum.UserInputType.Touch then
                startDrag(input.Position)
            end
        end)
        
        self.TitleBar.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                stopDrag()
            end
        end)
    end)
    
    table.insert(self._connections, UserInputService.InputChanged:Connect(function(input)
        if dragging then
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local delta = input.Position - dragStart
                local viewport = getViewportSize()
                local frameSize = self.MainFrame.AbsoluteSize
                local absoluteX = startPos.X.Scale * viewport.X + startPos.X.Offset + delta.X
                local absoluteY = startPos.Y.Scale * viewport.Y + startPos.Y.Offset + delta.Y
                absoluteX = math.clamp(absoluteX, 0, math.max(0, viewport.X - frameSize.X))
                absoluteY = math.clamp(absoluteY, 0, math.max(0, viewport.Y - frameSize.Y))
                self.MainFrame.Position = UDim2.fromOffset(absoluteX, absoluteY)
            end
        end
    end))
    
    table.insert(self._connections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            stopDrag()
        end
    end))
    
    table.insert(self._connections, UserInputService.TouchEnded:Connect(function()
        stopDrag()
    end))
end

function Window:CreateConfigTab()
    local configTab = self:CreateTab("Config")

    local keybindFrame = Instance.new("Frame")
    keybindFrame.Size = UDim2.new(1, 0, 0, 35)
    keybindFrame.BackgroundColor3 = CONFIG.Colors.Background
    keybindFrame.BorderSizePixel = 0
    keybindFrame.Parent = configTab.Content
    createCorner(keybindFrame, UDim.new(0, 6))

    local keybindLabel = Instance.new("TextLabel")
    keybindLabel.Size = UDim2.new(0.6, 0, 1, 0)
    keybindLabel.Position = UDim2.new(0, 10, 0, 0)
    keybindLabel.BackgroundTransparency = 1
    keybindLabel.Text = "Minimize Key"
    keybindLabel.TextColor3 = CONFIG.Colors.Text
    keybindLabel.TextSize = 12
    keybindLabel.Font = SAFE_FONT
    keybindLabel.TextXAlignment = Enum.TextXAlignment.Left
    keybindLabel.Parent = keybindFrame

    local keybindButton = Instance.new("TextButton")
    keybindButton.Size = UDim2.new(0.4, -15, 0, 25)
    keybindButton.Position = UDim2.new(0.6, 5, 0.5, -12.5)
    keybindButton.BackgroundColor3 = CONFIG.Colors.Secondary
    keybindButton.Text = (self.minimizeKey and self.minimizeKey.Name) or "None"
    keybindButton.TextColor3 = CONFIG.Colors.Text
    keybindButton.TextSize = 11
    keybindButton.Font = SAFE_FONT
    keybindButton.BorderSizePixel = 0
    keybindButton.Parent = keybindFrame
    createCorner(keybindButton, UDim.new(0, 4))

    local bindingConnection = nil
    local isBinding = false

    local function startBinding()
        if isBinding then return end
        isBinding = true
        keybindButton.Text = "Press a key..."
        keybindButton.BackgroundColor3 = CONFIG.Colors.Accent
        if bindingConnection then bindingConnection:Disconnect() end
        bindingConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                self.minimizeKey = input.KeyCode
                keybindButton.Text = input.KeyCode.Name
                isBinding = false
                keybindButton.BackgroundColor3 = CONFIG.Colors.Secondary
                if bindingConnection then bindingConnection:Disconnect() bindingConnection = nil end
            end
        end)
    end

    keybindButton.Activated:Connect(function()
        startBinding()
    end)

    keybindFrame.AncestryChanged:Connect(function()
        if not keybindFrame.Parent and bindingConnection then
            bindingConnection:Disconnect()
            bindingConnection = nil
        end
    end)

    return configTab
end

function Window:CreateTab(name)
    local tab = {}
    
    tab.Button = Instance.new("TextButton")
    tab.Button.Size = UDim2.new(0, self.TabGrid.CellSize.X.Offset, 1, 0)
    tab.Button.BackgroundColor3 = CONFIG.Colors.Secondary
    tab.Button.Text = name
    tab.Button.TextTruncate = Enum.TextTruncate.AtEnd
    tab.Button.TextColor3 = CONFIG.Colors.SubText
    tab.Button.TextSize = 12
    tab.Button.Font = Enum.Font.SourceSansBold
    tab.Button.BorderSizePixel = 0
    tab.Button.Parent = self.TabContainer
    createCorner(tab.Button, UDim.new(0, 8))
    tab._stroke = createStroke(tab.Button, 1, CONFIG.Colors.Border)
    tab.Button.AutoButtonColor = false
    tab.Button.MouseEnter:Connect(function()
        if self.ActiveTab ~= tab then
            animate(tab.Button, {BackgroundColor3 = Color3.fromRGB(35, 22, 31)})
        end
    end)
    tab.Button.MouseLeave:Connect(function()
        if self.ActiveTab ~= tab then
            animate(tab.Button, {BackgroundColor3 = CONFIG.Colors.Secondary})
        end
    end)
    
    tab.Content = Instance.new("ScrollingFrame")
    tab.Content.Size = UDim2.new(1, -10, 1, -10)
    tab.Content.Position = UDim2.new(0, 5, 0, 5)
    tab.Content.BackgroundTransparency = 1
    tab.Content.BorderSizePixel = 0
    tab.Content.ScrollBarThickness = 3
    tab.Content.ScrollBarImageColor3 = CONFIG.Colors.Accent
    tab.Content.Parent = self.ContentContainer
    tab.Content.Visible = false
    
    tab.Layout = Instance.new("UIListLayout")
    tab.Layout.Padding = UDim.new(0, 8)
    tab.Layout.Parent = tab.Content
    
    tab.Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        tab.Content.CanvasSize = UDim2.new(0, 0, 0, tab.Layout.AbsoluteContentSize.Y + 10)
    end)
    
    tab.Button.Activated:Connect(function()
        self:SelectTab(tab)
    end)
    
    table.insert(self.Tabs, tab)
    
    if #self.Tabs == 1 then
        self:SelectTab(tab)
    end
    
    return tab
end

function Window:SelectTab(selectedTab)
    for _, tab in pairs(self.Tabs) do
        tab.Content.Visible = false
        animate(tab.Button, {BackgroundColor3 = CONFIG.Colors.Secondary})
        tab.Button.TextColor3 = CONFIG.Colors.SubText
        if tab._stroke then
            tab._stroke.Color = CONFIG.Colors.Border
            tab._stroke.Transparency = 0.2
        end
    end
    
    selectedTab.Content.Visible = true
    animate(selectedTab.Button, {BackgroundColor3 = CONFIG.Colors.Accent})
    selectedTab.Button.TextColor3 = CONFIG.Colors.Text
    if selectedTab._stroke then
        selectedTab._stroke.Color = Color3.fromRGB(255, 115, 132)
        selectedTab._stroke.Transparency = 0
    end
    self.ActiveTab = selectedTab
end

function Window:SetupMinimize()
    self.isMinimized = false
    self.originalSize = self.MainFrame.Size
    
    table.insert(self._connections, UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        
        if input.KeyCode == self.minimizeKey then
            self:ToggleMinimize()
        end
    end))
    
    pcall(function()
        self.TitleBar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                local currentTime = tick()
                if not self.lastClickTime then
                    self.lastClickTime = currentTime
                elseif currentTime - self.lastClickTime < 0.5 then
                    self:ToggleMinimize()
                    self.lastClickTime = nil
                else
                    self.lastClickTime = currentTime
                end
            end
        end)
    end)
end

function Window:ToggleMinimize()
    if self._destroyed or not self.MainFrame or not self.MainFrame.Parent then return end
	self.isMinimized = not self.isMinimized
	
	if self.isMinimized then
        self.lastPosition = self.MainFrame.Position
		self.prevTabsVisible = self.TabContainer.Visible
		if self.ConfirmOverlay then
			self.ConfirmOverlay.Visible = false
		end
		self.MainFrame.Visible = false
	else
		self.MainFrame.Size = self.originalSize
        self.MainFrame.Position = self.lastPosition or UDim2.new(0.5, -self.originalSize.X.Offset/2, 0, 10)
		self.MainFrame.Visible = true
		self.TabContainer.Visible = (self.prevTabsVisible == nil) and true or self.prevTabsVisible
		self.ContentContainer.Visible = true
		self:RecalcTabLayout()
	end
end

function Window:Destroy(preserveNotifications)
    if self._destroyed then return end
    self._destroyed = true

    if self.OnDestroy then
        safeInvoke(self.OnDestroy)
    end

    for _, connection in ipairs(self._connections or {}) do
        pcall(function() connection:Disconnect() end)
    end
    self._connections = {}

    for _, guiName in ipairs({"SskidUlt_Launcher", "SskidUlt_AimControl", "SskidUlt_UI"}) do
        for _, gui in ipairs(PlayerGui:GetChildren()) do
            if gui.Name == guiName then
                pcall(function() gui:Destroy() end)
            end
        end
    end

    if not preserveNotifications and UILibrary and type(UILibrary.ClearAllNotifications) == "function" then
        pcall(function() UILibrary:ClearAllNotifications() end)
    end
end

local Tab = {}

function Tab:CreateToggle(name, default, callback)
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = UDim2.new(1, 0, 0, 35)
    toggleFrame.BackgroundColor3 = CONFIG.Colors.Background
    toggleFrame.BorderSizePixel = 0
    toggleFrame.Parent = self.Content
    createCorner(toggleFrame, UDim.new(0, 6))
    
    local toggleLabel = Instance.new("TextLabel")
    toggleLabel.Size = UDim2.new(1, -50, 1, 0)
    toggleLabel.Position = UDim2.new(0, 10, 0, 0)
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.Text = name
    toggleLabel.TextColor3 = CONFIG.Colors.Text
    toggleLabel.TextSize = 12
    toggleLabel.Font = SAFE_FONT
    toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    toggleLabel.Parent = toggleFrame
    
    local toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 35, 0, 20)
    toggleButton.Position = UDim2.new(1, -40, 0.5, -10)
    toggleButton.BackgroundColor3 = default and CONFIG.Colors.Accent or CONFIG.Colors.Border
    toggleButton.Text = ""
    toggleButton.BorderSizePixel = 0
    toggleButton.Parent = toggleFrame
    createCorner(toggleButton, UDim.new(0, 10))
    
    local toggleCircle = Instance.new("Frame")
    toggleCircle.Size = UDim2.new(0, 16, 0, 16)
    toggleCircle.Position = default and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    toggleCircle.BackgroundColor3 = CONFIG.Colors.White
    toggleCircle.BorderSizePixel = 0
    toggleCircle.Parent = toggleButton
    createCorner(toggleCircle, UDim.new(0, 8))
    
    local toggled = default or false
    
    toggleButton.Activated:Connect(function()
        toggled = not toggled
        
        animate(toggleButton, {
            BackgroundColor3 = toggled and CONFIG.Colors.Accent or CONFIG.Colors.Border
        })
        
        animate(toggleCircle, {
            Position = toggled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        })
        
        if callback then
            safeInvoke(callback, toggled)
        end
    end)
    
    toggleButton.MouseEnter:Connect(function()
        animate(toggleButton, {BackgroundColor3 = toggled and CONFIG.Colors.Accent or Color3.new(0.3, 0.3, 0.4)})
    end)
    
    toggleButton.MouseLeave:Connect(function()
        animate(toggleButton, {BackgroundColor3 = toggled and CONFIG.Colors.Accent or CONFIG.Colors.Border})
    end)
    
    return toggleFrame
end

function Tab:CreateSlider(name, min, max, default, callback, increment)
    min = tonumber(min) or 0
    max = tonumber(max) or min
    if max < min then min, max = max, min end
    local range = max - min
    local step = tonumber(increment) or (range > 0 and range / 100 or 1)
    if step <= 0 then step = 1 end
    
    local sliderFrame = Instance.new("Frame")
    sliderFrame.Size = UDim2.new(1, 0, 0, 50)
    sliderFrame.BackgroundColor3 = CONFIG.Colors.Background
    sliderFrame.BorderSizePixel = 0
    sliderFrame.Parent = self.Content
    createCorner(sliderFrame, UDim.new(0, 6))
    
    local sliderLabel = Instance.new("TextLabel")
    sliderLabel.Size = UDim2.new(0.7, 0, 0, 20)
    sliderLabel.Position = UDim2.new(0, 10, 0, 5)
    sliderLabel.BackgroundTransparency = 1
    sliderLabel.Text = name
    sliderLabel.TextColor3 = CONFIG.Colors.Text
    sliderLabel.TextSize = 12
    sliderLabel.Font = SAFE_FONT
    sliderLabel.TextXAlignment = Enum.TextXAlignment.Left
    sliderLabel.Parent = sliderFrame
    
    local valueBox = Instance.new("TextBox")
    valueBox.Size = UDim2.new(0.3, -10, 0, 20)
    valueBox.Position = UDim2.new(0.7, 0, 0, 5)
    valueBox.BackgroundColor3 = CONFIG.Colors.Accent
    valueBox.BackgroundTransparency = 0
    valueBox.Text = tostring(default or min)
    valueBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    valueBox.TextSize = 12
    valueBox.Font = SAFE_FONT
    valueBox.TextXAlignment = Enum.TextXAlignment.Center
    valueBox.ClearTextOnFocus = false
    valueBox.Parent = sliderFrame
    createCorner(valueBox, UDim.new(0, 4))
    
    local sliderTrack = Instance.new("Frame")
    sliderTrack.Size = UDim2.new(1, -20, 0, 4)
    sliderTrack.Position = UDim2.new(0, 10, 1, -15)
    sliderTrack.BackgroundColor3 = CONFIG.Colors.Border
    sliderTrack.BorderSizePixel = 0
    sliderTrack.Parent = sliderFrame
    createCorner(sliderTrack, UDim.new(0, 2))
    
    -- Initialize the value before calculating the slider's initial fill.
    -- Previously `value` was declared later, so this expression read a nil global
    -- and raised: attempt to perform arithmetic (sub) on nil and number.
    local value = math.clamp(tonumber(default) or min, min, max)
    local sliderFill = Instance.new("Frame")
    local initialPercent = range > 0 and math.clamp((value - min) / range, 0, 1) or 0
    sliderFill.Size = UDim2.new(initialPercent, 0, 1, 0)
    sliderFill.BackgroundColor3 = CONFIG.Colors.Accent
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderTrack
    createCorner(sliderFill, UDim.new(0, 2))
    
    local sliderButton = Instance.new("TextButton")
    sliderButton.Size = UDim2.new(0, 12, 0, 12)
    sliderButton.Position = UDim2.new(initialPercent, -6, 0.5, -6)
    sliderButton.BackgroundColor3 = CONFIG.Colors.White
    sliderButton.Text = ""
    sliderButton.BorderSizePixel = 0
    sliderButton.Parent = sliderTrack
    createCorner(sliderButton, UDim.new(0, 6))
    
    local dragging = false
    
    local function roundToStep(num)
        return min + math.floor(((num - min) / step) + 0.5) * step
    end
    
    local function updateSliderVisual(newValue)
        value = math.clamp(newValue, min, max)
        local actualPercent = range > 0 and math.clamp((value - min) / range, 0, 1) or 0
        
        sliderFill.Size = UDim2.new(actualPercent, 0, 1, 0)
        sliderButton.Position = UDim2.new(actualPercent, -6, 0.5, -6)
        valueBox.Text = tostring(value)
        
        if callback then
            safeInvoke(callback, value)
        end
    end
    
    local function updateSlider(inputPosition)
        local mousePos = inputPosition.X
        local trackPos = sliderTrack.AbsolutePosition.X
        local trackSize = sliderTrack.AbsoluteSize.X
        if trackSize <= 0 or range <= 0 then return end
        
        local percent = math.clamp((mousePos - trackPos) / trackSize, 0, 1)
        local rawValue = min + (max - min) * percent
        local newValue = roundToStep(rawValue)
        
        updateSliderVisual(newValue)
    end
    
    valueBox.FocusLost:Connect(function(enterPressed)
        local inputValue = tonumber(valueBox.Text)
        if inputValue then
            local clampedValue = math.clamp(inputValue, min, max)
            updateSliderVisual(clampedValue)
        else
            valueBox.Text = tostring(value)
        end
    end)
    
    sliderButton.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    pcall(function()
        sliderButton.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
            end
        end)
        
        sliderButton.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
    end)
    
    pcall(function()
        sliderTrack.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                updateSlider(input.Position)
                dragging = true
            end
        end)
    end)
    
    local sliderInputEnded = UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    local sliderInputChanged = UserInputService.InputChanged:Connect(function(input)
        if dragging then
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                updateSlider(input.Position)
            end
        end
    end)

    sliderFrame.AncestryChanged:Connect(function()
        if not sliderFrame.Parent then
            dragging = false
            sliderInputEnded:Disconnect()
            sliderInputChanged:Disconnect()
        end
    end)
    
    return sliderFrame
end

function Tab:CreateDropdown(name, options, callback)
    options = type(options) == "table" and options or {}
    local dropdownFrame = Instance.new("Frame")
    dropdownFrame.Size = UDim2.new(1, 0, 0, 35)
    dropdownFrame.BackgroundColor3 = CONFIG.Colors.Background
    dropdownFrame.BorderSizePixel = 0
    dropdownFrame.Parent = self.Content
    createCorner(dropdownFrame, UDim.new(0, 6))
    
    local dropdownLabel = Instance.new("TextLabel")
    dropdownLabel.Size = UDim2.new(0.5, 0, 1, 0)
    dropdownLabel.Position = UDim2.new(0, 10, 0, 0)
    dropdownLabel.BackgroundTransparency = 1
    dropdownLabel.Text = name
    dropdownLabel.TextColor3 = CONFIG.Colors.Text
    dropdownLabel.TextSize = 12
    dropdownLabel.Font = SAFE_FONT
    dropdownLabel.TextXAlignment = Enum.TextXAlignment.Left
    dropdownLabel.Parent = dropdownFrame
    
    local dropdownButton = Instance.new("TextButton")
    dropdownButton.Size = UDim2.new(0.5, -15, 0, 25)
    dropdownButton.Position = UDim2.new(0.5, 5, 0.5, -12.5)
    dropdownButton.BackgroundColor3 = CONFIG.Colors.Secondary
    dropdownButton.Text = "Select..."
    dropdownButton.TextColor3 = CONFIG.Colors.Text
    dropdownButton.TextSize = 11
    dropdownButton.Font = SAFE_FONT
    dropdownButton.BorderSizePixel = 0
    dropdownButton.Parent = dropdownFrame
    createCorner(dropdownButton, UDim.new(0, 4))
    
    local maxHeight = math.min(#options * 25, 100)
    local optionsContainer = Instance.new("Frame")
    optionsContainer.Size = UDim2.new(0, dropdownButton.AbsoluteSize.X, 0, maxHeight + 30)
    optionsContainer.BackgroundColor3 = CONFIG.Colors.Secondary
    optionsContainer.BorderSizePixel = 0
    optionsContainer.Visible = false
    optionsContainer.ZIndex = 1000
    createCorner(optionsContainer, UDim.new(0, 4))
    local containerStroke = createStroke(optionsContainer, 1, CONFIG.Colors.Accent)
    
    local searchBox = Instance.new("TextBox")
    searchBox.Size = UDim2.new(1, -10, 0, 25)
    searchBox.Position = UDim2.new(0, 5, 0, 2.5)
    searchBox.BackgroundColor3 = CONFIG.Colors.Background
    searchBox.Text = ""
    searchBox.PlaceholderText = "Search..."
    searchBox.TextColor3 = CONFIG.Colors.Text
    searchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
    searchBox.TextSize = 11
    searchBox.Font = SAFE_FONT
    searchBox.BorderSizePixel = 0
    searchBox.ClearTextOnFocus = false
    searchBox.ZIndex = 1001
    searchBox.Parent = optionsContainer
    createCorner(searchBox, UDim.new(0, 4))
    
    local function updateDropdownPosition()
        if dropdownButton.Parent and optionsContainer.Parent then
            local buttonPos = dropdownButton.AbsolutePosition
            local containerPos = self.Content.Parent.AbsolutePosition
            local relativeX = buttonPos.X - containerPos.X
            local relativeY = buttonPos.Y - containerPos.Y + dropdownButton.AbsoluteSize.Y
            
            optionsContainer.Position = UDim2.new(0, relativeX, 0, relativeY)
            optionsContainer.Size = UDim2.new(0, dropdownButton.AbsoluteSize.X, 0, maxHeight + 30)
        end
    end
    
    optionsContainer.Parent = self.Content.Parent
    
    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Size = UDim2.new(1, 0, 1, -30)
    scrollFrame.Position = UDim2.new(0, 0, 0, 30)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.BorderSizePixel = 0
    scrollFrame.ScrollBarThickness = 3
    scrollFrame.ScrollBarImageColor3 = CONFIG.Colors.Accent
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, #options * 25)
    scrollFrame.Parent = optionsContainer
    scrollFrame.ZIndex = 1001
    
    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 0)
    listLayout.Parent = scrollFrame
    
    local currentOptions = options
    local filteredOptions = options
    local selectedOption = nil
    
    local function createOptions()
        for _, child in pairs(scrollFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end
        
        maxHeight = math.min(#filteredOptions * 25, 100)
        scrollFrame.CanvasSize = UDim2.new(0, 0, 0, #filteredOptions * 25)
        optionsContainer.Size = UDim2.new(0, dropdownButton.AbsoluteSize.X, 0, maxHeight + 30)
    
        for i = 1, #filteredOptions do
            local option = filteredOptions[i]
            
            local optionButton = Instance.new("TextButton")
            optionButton.Name = "Option" .. i
            optionButton.Size = UDim2.new(1, 0, 0, 25)
            optionButton.BackgroundColor3 = CONFIG.Colors.Secondary
            optionButton.Text = tostring(option)
            optionButton.TextColor3 = CONFIG.Colors.Text
            optionButton.TextSize = 11
            optionButton.Font = SAFE_FONT
            optionButton.BorderSizePixel = 0
            optionButton.ZIndex = 1002
            optionButton.LayoutOrder = i
            optionButton.Parent = scrollFrame
            
            optionButton.MouseEnter:Connect(function()
                optionButton.BackgroundColor3 = CONFIG.Colors.Background
            end)
            
            optionButton.MouseLeave:Connect(function()
                optionButton.BackgroundColor3 = CONFIG.Colors.Secondary
            end)
            
            optionButton.Activated:Connect(function()
                selectedOption = option
                dropdownButton.Text = tostring(option)
                optionsContainer.Visible = false
                
                if callback then
                    safeInvoke(callback, option)
                end
            end)
        end
    end
    
    local function filterOptions(searchText)
        filteredOptions = {}
        local lowerSearch = string.lower(searchText)
        
        for _, option in pairs(currentOptions) do
            local optionText = string.lower(tostring(option))
            if string.find(optionText, lowerSearch, 1, true) then
                table.insert(filteredOptions, option)
            end
        end
        
        createOptions()
    end
    
    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        filterOptions(searchBox.Text)
    end)
    
    createOptions()
    
    dropdownButton.Activated:Connect(function()
        optionsContainer.Visible = not optionsContainer.Visible
        
        if optionsContainer.Visible then
            updateDropdownPosition()
        end
    end)
    
    local outsideClickConnection
    local function disconnectOutsideClick()
        if outsideClickConnection then
            outsideClickConnection:Disconnect()
            outsideClickConnection = nil
        end
    end

    local function closeDropdownOnOutsideClick()
        if outsideClickConnection then return end
        outsideClickConnection = UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
            if not optionsContainer.Visible then
                disconnectOutsideClick()
                return
            end
            local mousePos = input.Position
            local buttonPos = dropdownButton.AbsolutePosition
            local buttonSize = dropdownButton.AbsoluteSize
            local containerPos = optionsContainer.AbsolutePosition
            local containerSize = optionsContainer.AbsoluteSize
            local clickedOnButton = mousePos.X >= buttonPos.X and mousePos.X <= buttonPos.X + buttonSize.X and
                                   mousePos.Y >= buttonPos.Y and mousePos.Y <= buttonPos.Y + buttonSize.Y
            local clickedOnContainer = mousePos.X >= containerPos.X and mousePos.X <= containerPos.X + containerSize.X and
                                      mousePos.Y >= containerPos.Y and mousePos.Y <= containerPos.Y + containerSize.Y
            if not clickedOnButton and not clickedOnContainer then
                optionsContainer.Visible = false
            end
        end)
    end

    optionsContainer:GetPropertyChangedSignal("Visible"):Connect(function()
        if optionsContainer.Visible then
            closeDropdownOnOutsideClick()
        else
            disconnectOutsideClick()
        end
    end)
    
    dropdownButton:GetPropertyChangedSignal("AbsolutePosition"):Connect(updateDropdownPosition)
    dropdownButton:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateDropdownPosition)
    
    local dropdownObject = {}
    
    function dropdownObject:Refresh(newOptions)
        if newOptions and type(newOptions) == "table" then
            currentOptions = newOptions
            filteredOptions = newOptions
            
            local optionExists = false
            for _, option in pairs(currentOptions) do
                if tostring(option) == tostring(selectedOption) then
                    optionExists = true
                    break
                end
            end
            
            if not optionExists then
                selectedOption = nil
                dropdownButton.Text = "Select..."
            end

            searchBox.Text = ""
            createOptions()
            
            optionsContainer.Visible = false
        end
    end
    
    function dropdownObject:GetSelected()
        return selectedOption
    end
    
    function dropdownObject:SetSelected(option)
        if option == nil or tostring(option) == "" then
            selectedOption = nil
            dropdownButton.Text = "Select..."
            return
        end

        for _, opt in pairs(currentOptions) do
            if tostring(opt) == tostring(option) then
                selectedOption = opt
                dropdownButton.Text = tostring(opt)
                return
            end
        end
    end
    
    dropdownFrame.AncestryChanged:Connect(function()
        if not dropdownFrame.Parent then
            disconnectOutsideClick()
            if optionsContainer then
                optionsContainer:Destroy()
            end
        end
    end)
    
    dropdownObject.Frame = dropdownFrame
    
    return dropdownObject
end

function Tab:CreateDiscordInfo(inviteCode, assetId)
    local discordFrame = Instance.new("Frame")
    discordFrame.Size = UDim2.new(1, 0, 0, 80)
    discordFrame.BackgroundColor3 = CONFIG.Colors.Background
    discordFrame.BorderSizePixel = 0
    discordFrame.Parent = self.Content
    createCorner(discordFrame, UDim.new(0, 6))

    local iconFrame = Instance.new("Frame")
    iconFrame.Size = UDim2.new(0, 60, 0, 60)
    iconFrame.Position = UDim2.new(0, 10, 0, 10)
    iconFrame.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    iconFrame.BorderSizePixel = 0
    iconFrame.ClipsDescendants = true
    iconFrame.Parent = discordFrame
    createCorner(iconFrame, UDim.new(0, 8))

    if assetId then
        local iconImage = Instance.new("ImageLabel")
        iconImage.Size = UDim2.new(1, 0, 1, 0)
        iconImage.Position = UDim2.new(0, 0, 0, 0)
        iconImage.BackgroundTransparency = 1
        iconImage.BorderSizePixel = 0
        iconImage.Image = "rbxassetid://" .. tostring(assetId)
        iconImage.ScaleType = Enum.ScaleType.Fit
        iconImage.Parent = iconFrame
    else
        local iconLabel = Instance.new("TextLabel")
        iconLabel.Size = UDim2.new(1, 0, 1, 0)
        iconLabel.BackgroundTransparency = 1
        iconLabel.Text = "Discord"
        iconLabel.TextColor3 = CONFIG.Colors.White
        iconLabel.TextSize = 11
        iconLabel.Font = Enum.Font.SourceSansBold
        iconLabel.Parent = iconFrame
    end

    local serverName = Instance.new("TextLabel")
    serverName.Size = UDim2.new(1, -85, 0, 20)
    serverName.Position = UDim2.new(0, 80, 0, 8)
    serverName.BackgroundTransparency = 1
    serverName.Text = "Loading..."
    serverName.TextColor3 = CONFIG.Colors.Text
    serverName.TextSize = 14
    serverName.Font = Enum.Font.SourceSansBold
    serverName.TextXAlignment = Enum.TextXAlignment.Left
    serverName.TextTruncate = Enum.TextTruncate.AtEnd
    serverName.Parent = discordFrame

    local onlineLabel = Instance.new("TextLabel")
    onlineLabel.Size = UDim2.new(0.5, -85, 0, 16)
    onlineLabel.Position = UDim2.new(0, 80, 0, 32)
    onlineLabel.BackgroundTransparency = 1
    onlineLabel.Text = "🟢 Online: --"
    onlineLabel.TextColor3 = CONFIG.Colors.SubText
    onlineLabel.TextSize = 11
    onlineLabel.Font = SAFE_FONT
    onlineLabel.TextXAlignment = Enum.TextXAlignment.Left
    onlineLabel.Parent = discordFrame

    local membersLabel = Instance.new("TextLabel")
    membersLabel.Size = UDim2.new(0.5, -85, 0, 16)
    membersLabel.Position = UDim2.new(0, 80, 0, 50)
    membersLabel.BackgroundTransparency = 1
    membersLabel.Text = "👥 Members: --"
    membersLabel.TextColor3 = CONFIG.Colors.SubText
    membersLabel.TextSize = 11
    membersLabel.Font = SAFE_FONT
    membersLabel.TextXAlignment = Enum.TextXAlignment.Left
    membersLabel.Parent = discordFrame

    local joinButton = Instance.new("TextButton")
    joinButton.Size = UDim2.new(0, 80, 0, 25)
    joinButton.Position = UDim2.new(1, -90, 0, 45)
    joinButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    joinButton.Text = "Join"
    joinButton.TextColor3 = CONFIG.Colors.White
    joinButton.TextSize = 12
    joinButton.Font = SAFE_FONT
    joinButton.BorderSizePixel = 0
    joinButton.Parent = discordFrame
    createCorner(joinButton, UDim.new(0, 4))

    joinButton.MouseEnter:Connect(function()
        animate(joinButton, {BackgroundColor3 = Color3.fromRGB(105, 118, 255)})
    end)

    joinButton.MouseLeave:Connect(function()
        animate(joinButton, {BackgroundColor3 = Color3.fromRGB(88, 101, 242)})
    end)

    -- This optional card is deliberately offline: it never requests Discord data.
    serverName.Text = "Sskid Community"
    onlineLabel.Text = "Live status: unavailable"
    membersLabel.Text = "Use Join to copy the invite"

    joinButton.Activated:Connect(function()
        local code = inviteCode
        if string.find(code, "discord.gg/") then
            code = string.match(code, "discord%.gg/([^/?]+)") or code
        elseif string.find(code, "discord.com/invite/") then
            code = string.match(code, "invite/([^/?]+)") or code
        end
        
        local inviteUrl = "https://discord.gg/" .. code
        local copied = false
        if type(setclipboard) == "function" then
            copied = pcall(setclipboard, inviteUrl)
        end
        if not copied and syn and type(syn.write_clipboard) == "function" then
            copied = pcall(syn.write_clipboard, inviteUrl)
        end
        if copied then
            UILibrary:NotifySuccess("Discord", "Invite link copied to clipboard!", 3)
        else
            UILibrary:NotifyInfo("Discord", "Invite: " .. inviteUrl, 5)
        end
    end)
    
    return discordFrame
end

function Tab:CreateColorPicker(name, defaultColor, callback)
    if type(defaultColor) == "function" then
        callback = defaultColor
        defaultColor = nil
    end

    local Players = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local colorPickerFrame = Instance.new("Frame")
    colorPickerFrame.Size = UDim2.new(1, 0, 0, 35)
    colorPickerFrame.BackgroundColor3 = CONFIG.Colors.Background
    colorPickerFrame.BorderSizePixel = 0
    colorPickerFrame.Parent = self.Content
    createCorner(colorPickerFrame, UDim.new(0, 6))

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name or "Color Picker"
    label.TextColor3 = CONFIG.Colors.Text
    label.TextSize = 12
    label.Font = SAFE_FONT
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = colorPickerFrame

    local currentColor = defaultColor or Color3.fromRGB(255, 255, 255)
    local h, s, v = Color3.toHSV(currentColor)

    local colorButton = Instance.new("TextButton")
    colorButton.Size = UDim2.new(0, 50, 0, 25)
    colorButton.Position = UDim2.new(1, -55, 0.5, -12.5)
    colorButton.BackgroundColor3 = currentColor
    colorButton.Text = ""
    colorButton.BorderSizePixel = 0
    colorButton.Parent = colorPickerFrame
    createCorner(colorButton, UDim.new(0, 4))
    createStroke(colorButton, 2, CONFIG.Colors.Border)

    local pickerContainer = Instance.new("Frame")
    pickerContainer.Size = UDim2.new(0, 250, 0, 280)
    pickerContainer.BackgroundColor3 = CONFIG.Colors.Secondary
    pickerContainer.BorderSizePixel = 0
    pickerContainer.Visible = false
    pickerContainer.ZIndex = 2000
    createCorner(pickerContainer, UDim.new(0, 6))
    createStroke(pickerContainer, 2, CONFIG.Colors.Accent)

    local function getScreenParent()
        local screenGui = self.Content:FindFirstAncestorOfClass("ScreenGui")
        if screenGui then return screenGui end
        if LocalPlayer then
            local pg = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 2)
            if pg then
                local holder = pg:FindFirstChild("__PickerHolder")
                if not holder then
                    holder = Instance.new("ScreenGui")
                    holder.Name = "__PickerHolder"
                    holder.ResetOnSpawn = false
                    holder.Parent = pg
                end
                return holder
            end
        end
        return game:GetService("CoreGui")
    end

    pickerContainer.Parent = getScreenParent()

    local function updatePickerPosition()
        if not colorButton.Parent or not pickerContainer.Parent then return end
        RunService.Heartbeat:Wait()

        local buttonPos = colorButton.AbsolutePosition
        local buttonSize = colorButton.AbsoluteSize
        local cam = workspace.CurrentCamera
        local viewport = cam and cam.ViewportSize or Vector2.new(1920, 1080)

        local containerSize = pickerContainer.AbsoluteSize
        if containerSize.X == 0 or containerSize.Y == 0 then
            containerSize = Vector2.new(250, 280)
        end

        local desiredX = buttonPos.X + buttonSize.X + 10
        if desiredX + containerSize.X > viewport.X - 10 then
            desiredX = math.max(10, buttonPos.X - containerSize.X - 10)
        end

        local desiredY = buttonPos.Y - (containerSize.Y/2) + (buttonSize.Y/2)
        desiredY = math.clamp(desiredY, 10, viewport.Y - containerSize.Y - 10)

        pickerContainer.Position = UDim2.fromOffset(math.floor(desiredX), math.floor(desiredY))
    end

    local satValCanvas = Instance.new("Frame")
    satValCanvas.Size = UDim2.new(0, 230, 0, 170)
    satValCanvas.Position = UDim2.new(0, 10, 0, 10)
    satValCanvas.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    satValCanvas.BorderSizePixel = 0
    satValCanvas.ZIndex = 2001
    satValCanvas.Parent = pickerContainer
    createCorner(satValCanvas, UDim.new(0, 4))

    local satOverlay = Instance.new("Frame")
    satOverlay.Size = UDim2.new(1, 0, 1, 0)
    satOverlay.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
    satOverlay.BorderSizePixel = 0
    satOverlay.ZIndex = 2002
    satOverlay.Parent = satValCanvas
    createCorner(satOverlay, UDim.new(0, 4))

    local satGradient = Instance.new("UIGradient")
    satGradient.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0)
    }
    satGradient.Rotation = 0
    satGradient.Parent = satOverlay

    local valOverlay = Instance.new("Frame")
    valOverlay.Size = UDim2.new(1, 0, 1, 0)
    valOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    valOverlay.BorderSizePixel = 0
    valOverlay.ZIndex = 2003
    valOverlay.Parent = satValCanvas
    createCorner(valOverlay, UDim.new(0, 4))

    local valGradient = Instance.new("UIGradient")
    valGradient.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0)
    }
    valGradient.Rotation = 90
    valGradient.Parent = valOverlay

    local svCursor = Instance.new("Frame")
    svCursor.Size = UDim2.new(0, 12, 0, 12)
    svCursor.Position = UDim2.new(s, -6, 1 - v, -6)
    svCursor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    svCursor.BorderSizePixel = 0
    svCursor.ZIndex = 2004
    svCursor.Parent = satValCanvas
    createCorner(svCursor, UDim.new(1, 0))
    createStroke(svCursor, 2, Color3.fromRGB(0, 0, 0))

    local hueSlider = Instance.new("Frame")
    hueSlider.Size = UDim2.new(0, 230, 0, 15)
    hueSlider.Position = UDim2.new(0, 10, 0, 190)
    hueSlider.BorderSizePixel = 0
    hueSlider.ZIndex = 2001
    hueSlider.Parent = pickerContainer
    createCorner(hueSlider, UDim.new(0, 7.5))

    local hueGradient = Instance.new("UIGradient")
    hueGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
    }
    hueGradient.Rotation = 0
    hueGradient.Parent = hueSlider

    local hueCursor = Instance.new("Frame")
    hueCursor.Size = UDim2.new(0, 4, 1, 4)
    hueCursor.Position = UDim2.new(h, -2, 0, -2)
    hueCursor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    hueCursor.BorderSizePixel = 0
    hueCursor.ZIndex = 2002
    hueCursor.Parent = hueSlider
    createCorner(hueCursor, UDim.new(1, 0))
    createStroke(hueCursor, 2, Color3.fromRGB(0, 0, 0))

    local rgbFrame = Instance.new("Frame")
    rgbFrame.Size = UDim2.new(1, -20, 0, 60)
    rgbFrame.Position = UDim2.new(0, 10, 0, 215)
    rgbFrame.BackgroundTransparency = 1
    rgbFrame.ZIndex = 2001
    rgbFrame.Parent = pickerContainer

    local rInput, gInput, bInput, hexInput

    local function updateFromRGB()
        if not rInput or not gInput or not bInput then return end

        local r = tonumber(rInput.Text) or 255
        local g = tonumber(gInput.Text) or 255
        local b = tonumber(bInput.Text) or 255
        currentColor = Color3.fromRGB(r, g, b)
        h, s, v = Color3.toHSV(currentColor)

        svCursor.Position = UDim2.new(s, -6, 1 - v, -6)
        hueCursor.Position = UDim2.new(h, -2, 0, -2)

        colorButton.BackgroundColor3 = currentColor
        satOverlay.BackgroundColor3 = Color3.fromHSV(h, 1, 1)

        if hexInput then
            hexInput.Text = string.format("#%02X%02X%02X", r, g, b)
        end

        if callback then
            safeInvoke(callback, currentColor)
        end
    end

    local function createRGBInput(labelText, xPos, colorComponent)
        local inputLabel = Instance.new("TextLabel")
        inputLabel.Size = UDim2.new(0, 15, 0, 25)
        inputLabel.Position = UDim2.new(0, xPos, 0, 0)
        inputLabel.BackgroundTransparency = 1
        inputLabel.Text = labelText
        inputLabel.TextColor3 = CONFIG.Colors.Text
        inputLabel.TextSize = 11
        inputLabel.Font = SAFE_FONT
        inputLabel.ZIndex = 2002
        inputLabel.Parent = rgbFrame

        local inputBox = Instance.new("TextBox")
        inputBox.Size = UDim2.new(0, 50, 0, 25)
        inputBox.Position = UDim2.new(0, xPos + 20, 0, 0)
        inputBox.BackgroundColor3 = CONFIG.Colors.Background
        inputBox.Text = tostring(math.floor(currentColor[colorComponent] * 255))
        inputBox.TextColor3 = CONFIG.Colors.Text
        inputBox.TextSize = 11
        inputBox.Font = SAFE_FONT
        inputBox.BorderSizePixel = 0
        inputBox.ClearTextOnFocus = false
        inputBox.ZIndex = 2002
        inputBox.Parent = rgbFrame
        createCorner(inputBox, UDim.new(0, 4))

        inputBox.FocusLost:Connect(function()
            local value = tonumber(inputBox.Text)
            if value then
                local clampedValue = math.clamp(math.floor(value), 0, 255)
                inputBox.Text = tostring(clampedValue)
                updateFromRGB()
            else
                inputBox.Text = tostring(math.floor(currentColor[colorComponent] * 255))
            end
        end)

        return inputBox
    end

    rInput = createRGBInput("R:", 0, "R")
    gInput = createRGBInput("G:", 75, "G")
    bInput = createRGBInput("B:", 150, "B")

    gInput.Position = UDim2.new(0, 75, 0, 0)
    bInput.Position = UDim2.new(0, 150, 0, 0)

    local hexLabel = Instance.new("TextLabel")
    hexLabel.Size = UDim2.new(0, 30, 0, 25)
    hexLabel.Position = UDim2.new(0, 0, 0, 30)
    hexLabel.BackgroundTransparency = 1
    hexLabel.Text = "HEX:"
    hexLabel.TextColor3 = CONFIG.Colors.Text
    hexLabel.TextSize = 11
    hexLabel.Font = SAFE_FONT
    hexLabel.ZIndex = 2002
    hexLabel.Parent = rgbFrame

    hexInput = Instance.new("TextBox")
    hexInput.Size = UDim2.new(0, 135, 0, 25)
    hexInput.Position = UDim2.new(0, 35, 0, 30)
    hexInput.BackgroundColor3 = CONFIG.Colors.Background
    hexInput.Text = string.format("#%02X%02X%02X", math.floor(currentColor.R*255), math.floor(currentColor.G*255), math.floor(currentColor.B*255))
    hexInput.TextColor3 = CONFIG.Colors.Text
    hexInput.TextSize = 11
    hexInput.Font = SAFE_FONT
    hexInput.BorderSizePixel = 0
    hexInput.ClearTextOnFocus = false
    hexInput.ZIndex = 2002
    hexInput.Parent = rgbFrame
    createCorner(hexInput, UDim.new(0, 4))

    local confirmButton = Instance.new("TextButton")
    confirmButton.Size = UDim2.new(0, 60, 0, 25)
    confirmButton.Position = UDim2.new(1, -65, 0, 30)
    confirmButton.BackgroundColor3 = CONFIG.Colors.Accent
    confirmButton.Text = "OK"
    confirmButton.TextColor3 = CONFIG.Colors.Text
    confirmButton.TextSize = 11
    confirmButton.Font = SAFE_FONT
    confirmButton.BorderSizePixel = 0
    confirmButton.ZIndex = 2002
    confirmButton.Parent = rgbFrame
    createCorner(confirmButton, UDim.new(0, 4))

    local draggingSV = false
    local draggingHue = false

    local function updateColor(newH, newS, newV)
        h, s, v = newH or h, newS or s, newV or v
        currentColor = Color3.fromHSV(h, s, v)

        colorButton.BackgroundColor3 = currentColor
        satOverlay.BackgroundColor3 = Color3.fromHSV(h, 1, 1)

        rInput.Text = tostring(math.floor(currentColor.R * 255))
        gInput.Text = tostring(math.floor(currentColor.G * 255))
        bInput.Text = tostring(math.floor(currentColor.B * 255))
        hexInput.Text = string.format("#%02X%02X%02X",
            math.floor(currentColor.R * 255),
            math.floor(currentColor.G * 255),
            math.floor(currentColor.B * 255))

        if callback then
            safeInvoke(callback, currentColor)
        end
    end

    local function updateSVFromPosition(inputPos)
        local pos = satValCanvas.AbsolutePosition
        local size = satValCanvas.AbsoluteSize
        if size.X <= 0 or size.Y <= 0 then return end
        local relX = math.clamp((inputPos.X - pos.X) / size.X, 0, 1)
        local relY = math.clamp((inputPos.Y - pos.Y) / size.Y, 0, 1)

        svCursor.Position = UDim2.new(relX, -6, relY, -6)
        updateColor(nil, relX, 1 - relY)
    end

    local function updateHueFromPosition(inputPos)
        local pos = hueSlider.AbsolutePosition
        local size = hueSlider.AbsoluteSize
        if size.X <= 0 then return end
        local relX = math.clamp((inputPos.X - pos.X) / size.X, 0, 1)

        hueCursor.Position = UDim2.new(relX, -2, 0, -2)
        updateColor(relX, nil, nil)
    end

    satValCanvas.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSV = true
            updateSVFromPosition(input.Position)
        end
    end)

    satValCanvas.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSV = false
        end
    end)

    hueSlider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingHue = true
            updateHueFromPosition(input.Position)
        end
    end)

    hueSlider.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingHue = false
        end
    end)

    local colorDragConnection = UserInputService.InputChanged:Connect(function(input)
        if draggingSV and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSVFromPosition(input.Position)
        end
        if draggingHue and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateHueFromPosition(input.Position)
        end
    end)

    hexInput.FocusLost:Connect(function()
        local hex = hexInput.Text:gsub("#", "")
        if #hex == 6 and hex:match("^%x%x%x%x%x%x$") then
            local r = tonumber(hex:sub(1,2), 16) or 255
            local g = tonumber(hex:sub(3,4), 16) or 255
            local b = tonumber(hex:sub(5,6), 16) or 255
            currentColor = Color3.fromRGB(r, g, b)
            h, s, v = Color3.toHSV(currentColor)
            svCursor.Position = UDim2.new(s, -6, 1 - v, -6)
            hueCursor.Position = UDim2.new(h, -2, 0, -2)
            updateColor(h, s, v)
        else
            hexInput.Text = string.format("#%02X%02X%02X",
                math.floor(currentColor.R * 255),
                math.floor(currentColor.G * 255),
                math.floor(currentColor.B * 255))
        end
    end)

    confirmButton.Activated:Connect(function()
        pickerContainer.Visible = false
    end)

    colorButton.Activated:Connect(function()
        pickerContainer.Visible = not pickerContainer.Visible
        if pickerContainer.Visible then
            updatePickerPosition()
        end
    end)

    local closeConnection
    closeConnection = UserInputService.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if not pickerContainer.Visible then return end

            local mousePos = input.Position
            local buttonPos = colorButton.AbsolutePosition
            local buttonSize = colorButton.AbsoluteSize
            local containerPos = pickerContainer.AbsolutePosition
            local containerSize = pickerContainer.AbsoluteSize

            local clickedButton = mousePos.X >= buttonPos.X and mousePos.X <= buttonPos.X + buttonSize.X and
                                 mousePos.Y >= buttonPos.Y and mousePos.Y <= buttonPos.Y + buttonSize.Y
            local clickedContainer = mousePos.X >= containerPos.X and mousePos.X <= containerPos.X + containerSize.X and
                                    mousePos.Y >= containerPos.Y and mousePos.Y <= containerPos.Y + containerSize.Y

            if not clickedButton and not clickedContainer then
                pickerContainer.Visible = false
            end
        end
    end)

    colorButton:GetPropertyChangedSignal("AbsolutePosition"):Connect(updatePickerPosition)
    colorButton:GetPropertyChangedSignal("AbsoluteSize"):Connect(updatePickerPosition)

    colorPickerFrame.AncestryChanged:Connect(function()
        if not colorPickerFrame.Parent then
            if pickerContainer then
                pickerContainer:Destroy()
            end
            if closeConnection then
                closeConnection:Disconnect()
            end
            if colorDragConnection then
                colorDragConnection:Disconnect()
            end
        end
    end)

    local colorPickerObject = {}

    function colorPickerObject:SetColor(color)
        currentColor = color
        h, s, v = Color3.toHSV(color)
        svCursor.Position = UDim2.new(s, -6, 1 - v, -6)
        hueCursor.Position = UDim2.new(h, -2, 0, -2)
        updateColor(h, s, v)
    end

    function colorPickerObject:GetColor()
        return currentColor
    end

    colorPickerObject.Frame = colorPickerFrame

    return colorPickerObject
end


function Tab:CreateDropdownmul(name, options, callback)
    options = type(options) == "table" and options or {}
    local dropdownFrame = Instance.new("Frame")
    dropdownFrame.Size = UDim2.new(1, 0, 0, 35)
    dropdownFrame.BackgroundColor3 = CONFIG.Colors.Background
    dropdownFrame.BorderSizePixel = 0
    dropdownFrame.Parent = self.Content
    createCorner(dropdownFrame, UDim.new(0, 6))

    local dropdownLabel = Instance.new("TextLabel")
    dropdownLabel.Size = UDim2.new(0.5, 0, 1, 0)
    dropdownLabel.Position = UDim2.new(0, 10, 0, 0)
    dropdownLabel.BackgroundTransparency = 1
    dropdownLabel.Text = name
    dropdownLabel.TextColor3 = CONFIG.Colors.Text
    dropdownLabel.TextSize = 12
    dropdownLabel.Font = SAFE_FONT
    dropdownLabel.TextXAlignment = Enum.TextXAlignment.Left
    dropdownLabel.Parent = dropdownFrame

    local dropdownButton = Instance.new("TextButton")
    dropdownButton.Size = UDim2.new(0.5, -15, 0, 25)
    dropdownButton.Position = UDim2.new(0.5, 5, 0.5, -12.5)
    dropdownButton.BackgroundColor3 = CONFIG.Colors.Secondary
    dropdownButton.Text = "Select..."
    dropdownButton.TextColor3 = CONFIG.Colors.Text
    dropdownButton.TextSize = 11
    dropdownButton.Font = SAFE_FONT
    dropdownButton.BorderSizePixel = 0
    dropdownButton.Parent = dropdownFrame
    createCorner(dropdownButton, UDim.new(0, 4))

    local maxHeight = math.min(#options * 25, 100)
    local optionsContainer = Instance.new("Frame")
    optionsContainer.Size = UDim2.new(0, dropdownButton.AbsoluteSize.X, 0, maxHeight + 30)
    optionsContainer.BackgroundColor3 = CONFIG.Colors.Secondary
    optionsContainer.BorderSizePixel = 0
    optionsContainer.Visible = false
    optionsContainer.ZIndex = 1000
    createCorner(optionsContainer, UDim.new(0, 4))
    createStroke(optionsContainer, 1, CONFIG.Colors.Accent)

    local searchBox = Instance.new("TextBox")
    searchBox.Size = UDim2.new(1, -10, 0, 25)
    searchBox.Position = UDim2.new(0, 5, 0, 2.5)
    searchBox.BackgroundColor3 = CONFIG.Colors.Background
    searchBox.Text = ""
    searchBox.PlaceholderText = "Search..."
    searchBox.TextColor3 = CONFIG.Colors.Text
    searchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
    searchBox.TextSize = 11
    searchBox.Font = SAFE_FONT
    searchBox.BorderSizePixel = 0
    searchBox.ClearTextOnFocus = false
    searchBox.ZIndex = 1001
    searchBox.Parent = optionsContainer
    createCorner(searchBox, UDim.new(0, 4))

    local function updateDropdownPosition()
        if dropdownButton.Parent and optionsContainer.Parent then
            local buttonPos = dropdownButton.AbsolutePosition
            local containerPos = self.Content.Parent.AbsolutePosition
            local relativeX = buttonPos.X - containerPos.X
            local relativeY = buttonPos.Y - containerPos.Y + dropdownButton.AbsoluteSize.Y
            optionsContainer.Position = UDim2.new(0, relativeX, 0, relativeY)
            optionsContainer.Size = UDim2.new(0, dropdownButton.AbsoluteSize.X, 0, maxHeight + 30)
        end
    end

    optionsContainer.Parent = self.Content.Parent

    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Size = UDim2.new(1, 0, 1, -30)
    scrollFrame.Position = UDim2.new(0, 0, 0, 30)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.BorderSizePixel = 0
    scrollFrame.ScrollBarThickness = 3
    scrollFrame.ScrollBarImageColor3 = CONFIG.Colors.Accent
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, #options * 25)
    scrollFrame.Parent = optionsContainer
    scrollFrame.ZIndex = 1001

    local listLayout = Instance.new("UIListLayout")
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 0)
    listLayout.Parent = scrollFrame

    local currentOptions = options
    local filteredOptions = options
    local selectedOptions = {}

    local function updateButtonText()
        if #selectedOptions == 0 then
            dropdownButton.Text = "Select..."
        else
            dropdownButton.Text = table.concat(selectedOptions, ", ")
        end
    end

    local function getOptionColor(option)
        local optionText = tostring(option)
        if optionText:find("%(Whitelist%)") then
            return Color3.fromRGB(0, 255, 0)
        elseif optionText:find("%(Blacklist%)") then
            return Color3.fromRGB(255, 0, 0)
        else
            return CONFIG.Colors.Secondary
        end
    end

    local function createOptions()
        for _, child in pairs(scrollFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end

        maxHeight = math.min(#filteredOptions * 25, 100)
        scrollFrame.CanvasSize = UDim2.new(0, 0, 0, #filteredOptions * 25)
        optionsContainer.Size = UDim2.new(0, dropdownButton.AbsoluteSize.X, 0, maxHeight + 30)

        for i = 1, #filteredOptions do
            local option = filteredOptions[i]
            local optionButton = Instance.new("TextButton")
            optionButton.Name = "Option" .. i
            optionButton.Size = UDim2.new(1, 0, 0, 25)
            optionButton.BackgroundColor3 = getOptionColor(option)
            optionButton.Text = tostring(option)
            optionButton.TextColor3 = CONFIG.Colors.Text
            optionButton.TextSize = 11
            optionButton.Font = SAFE_FONT
            optionButton.BorderSizePixel = 0
            optionButton.ZIndex = 1002
            optionButton.LayoutOrder = i
            optionButton.Parent = scrollFrame

            local function isSelected(opt)
                for _, v in pairs(selectedOptions) do
                    if v == opt then return true end
                end
                return false
            end

            local function updateOptionColor()
                if isSelected(option) then
                    optionButton.BackgroundColor3 = CONFIG.Colors.Accent
                else
                    optionButton.BackgroundColor3 = getOptionColor(option)
                end
            end

            updateOptionColor()

            optionButton.MouseEnter:Connect(function()
                optionButton.BackgroundColor3 = CONFIG.Colors.Background
            end)
            optionButton.MouseLeave:Connect(function()
                updateOptionColor()
            end)
            optionButton.Activated:Connect(function()
                if isSelected(option) then
                    for i, v in pairs(selectedOptions) do
                        if v == option then
                            table.remove(selectedOptions, i)
                            break
                        end
                    end
                else
                    table.insert(selectedOptions, option)
                end
                updateOptionColor()
                updateButtonText()
                if callback then
                    safeInvoke(callback, selectedOptions)
                end
            end)
        end
    end

    local function filterOptions(searchText)
        filteredOptions = {}
        local lowerSearch = string.lower(searchText)
        for _, option in pairs(currentOptions) do
            if string.find(string.lower(tostring(option)), lowerSearch, 1, true) then
                table.insert(filteredOptions, option)
            end
        end
        createOptions()
    end

    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        filterOptions(searchBox.Text)
    end)

    createOptions()

    dropdownButton.Activated:Connect(function()
        optionsContainer.Visible = not optionsContainer.Visible
        if optionsContainer.Visible then
            updateDropdownPosition()
        end
    end)

    local mouseDownConnection
    local function stopOutsideClickListener()
        if mouseDownConnection then
            mouseDownConnection:Disconnect()
            mouseDownConnection = nil
        end
    end
    local function startOutsideClickListener()
        if mouseDownConnection then return end
        mouseDownConnection = UserInputService.InputBegan:Connect(function(input, processed)
            if processed then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
            if not optionsContainer.Visible then
                stopOutsideClickListener()
                return
            end
            local mousePos = input.Position
            local buttonPos = dropdownButton.AbsolutePosition
            local buttonSize = dropdownButton.AbsoluteSize
            local containerPos = optionsContainer.AbsolutePosition
            local containerSize = optionsContainer.AbsoluteSize
            local clickedOnButton = mousePos.X >= buttonPos.X and mousePos.X <= buttonPos.X + buttonSize.X and
                                    mousePos.Y >= buttonPos.Y and mousePos.Y <= buttonPos.Y + buttonSize.Y
            local clickedOnContainer = mousePos.X >= containerPos.X and mousePos.X <= containerPos.X + containerSize.X and
                                      mousePos.Y >= containerPos.Y and mousePos.Y <= containerPos.Y + containerSize.Y
            if not clickedOnButton and not clickedOnContainer then
                optionsContainer.Visible = false
            end
        end)
    end
    optionsContainer:GetPropertyChangedSignal("Visible"):Connect(function()
        if optionsContainer.Visible then
            startOutsideClickListener()
        else
            stopOutsideClickListener()
        end
    end)

    dropdownButton:GetPropertyChangedSignal("AbsolutePosition"):Connect(updateDropdownPosition)
    dropdownButton:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateDropdownPosition)

    local dropdownObject = {}

    function dropdownObject:Refresh(newOptions)
        if newOptions and type(newOptions) == "table" then
            currentOptions = newOptions
            filteredOptions = newOptions
            selectedOptions = {}
            searchBox.Text = ""
            createOptions()
            updateButtonText()
            optionsContainer.Visible = false
        end
    end

    function dropdownObject:GetSelected()
        return selectedOptions
    end

    function dropdownObject:SetSelected(optionList)
        selectedOptions = {}
        if type(optionList) == "table" then
            for _, option in pairs(optionList) do
                table.insert(selectedOptions, option)
            end
        end
        createOptions()
        updateButtonText()
    end

    dropdownFrame.AncestryChanged:Connect(function()
        if not dropdownFrame.Parent then
            stopOutsideClickListener()
            if optionsContainer then
                optionsContainer:Destroy()
            end
        end
    end)

    dropdownObject.Frame = dropdownFrame
    return dropdownObject
end

function Tab:CreateToggleKeybind(name, default, defaultKey, param4, param5)
    local description, callback

    if type(param4) == "function" then
        callback = param4
    else
        description = param4
        callback = param5
    end

    local frameHeight = description and 50 or 35
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = UDim2.new(1, 0, 0, frameHeight)
    toggleFrame.BackgroundColor3 = CONFIG.Colors.Background
    toggleFrame.BorderSizePixel = 0
    toggleFrame.Parent = self.Content
    createCorner(toggleFrame, UDim.new(0, 6))

    local toggleLabel = Instance.new("TextLabel")
    toggleLabel.Size = description and UDim2.new(0.6, 0, 0, 20) or UDim2.new(0.6, 0, 1, 0)
    toggleLabel.Position = description and UDim2.new(0, 10, 0, 8) or UDim2.new(0, 10, 0, 0)
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.Text = name
    toggleLabel.TextColor3 = CONFIG.Colors.Text
    toggleLabel.TextSize = 12
    toggleLabel.Font = SAFE_FONT
    toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    toggleLabel.TextYAlignment = description and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
    toggleLabel.Parent = toggleFrame

    if description then
        local descLabel = Instance.new("TextLabel")
        descLabel.Size = UDim2.new(0.95, 0, 0, 16)
        descLabel.Position = UDim2.new(0, 10, 0, 28)
        descLabel.BackgroundTransparency = 1
        descLabel.Text = description
        descLabel.TextColor3 = CONFIG.Colors.Text
        descLabel.TextSize = 10
        descLabel.Font = SAFE_FONT
        descLabel.TextXAlignment = Enum.TextXAlignment.Left
        descLabel.TextYAlignment = Enum.TextYAlignment.Top
        descLabel.Parent = toggleFrame
    end

    local keybindButton = Instance.new("TextButton")
    keybindButton.Size = UDim2.new(0, 80, 0, 25)
    keybindButton.Position = UDim2.new(1, -125, 0.5, -12.5)
    keybindButton.BackgroundColor3 = CONFIG.Colors.Secondary
    keybindButton.Text = (defaultKey and defaultKey.Name) or "None"
    keybindButton.TextColor3 = CONFIG.Colors.Text
    keybindButton.TextSize = 10
    keybindButton.Font = SAFE_FONT
    keybindButton.BorderSizePixel = 0
    keybindButton.Parent = toggleFrame
    createCorner(keybindButton, UDim.new(0, 4))

    local toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 35, 0, 20)
    toggleButton.Position = UDim2.new(1, -40, 0.5, -10)
    toggleButton.BackgroundColor3 = default and CONFIG.Colors.Accent or CONFIG.Colors.Border
    toggleButton.Text = ""
    toggleButton.BorderSizePixel = 0
    toggleButton.Name = "ToggleButton"
    toggleButton.Parent = toggleFrame
    createCorner(toggleButton, UDim.new(0, 10))

    local toggleCircle = Instance.new("Frame")
    toggleCircle.Size = UDim2.new(0, 16, 0, 16)
    toggleCircle.Position = default and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    toggleCircle.BackgroundColor3 = CONFIG.Colors.White
    toggleCircle.BorderSizePixel = 0
    toggleCircle.Parent = toggleButton
    createCorner(toggleCircle, UDim.new(0, 8))

    local toggled = default or false
    local currentKey = defaultKey
    local isBinding = false
    local bindingConnection = nil
    local keyConnection = nil
    local lastRightClickTime = 0

    local function toggleState()
        toggled = not toggled
        animate(toggleButton, {BackgroundColor3 = toggled and CONFIG.Colors.Accent or CONFIG.Colors.Border})
        animate(toggleCircle, {Position = toggled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)})
        safeInvoke(callback, toggled)
    end

    local function updateKeyListener()
        if keyConnection then keyConnection:Disconnect() keyConnection = nil end
        if currentKey then
            keyConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == currentKey then
                    toggleState()
                end
            end)
        end
    end

    local function startBinding()
        if isBinding then return end
        isBinding = true
        keybindButton.Text = "Press..."
        keybindButton.BackgroundColor3 = CONFIG.Colors.Accent

        if bindingConnection then bindingConnection:Disconnect() end

        bindingConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                currentKey = input.KeyCode
                keybindButton.Text = input.KeyCode.Name
                isBinding = false
                keybindButton.BackgroundColor3 = CONFIG.Colors.Secondary
                if bindingConnection then bindingConnection:Disconnect() bindingConnection = nil end
                updateKeyListener()
            end
        end)
    end

    toggleButton.Activated:Connect(toggleState)
    toggleButton.MouseEnter:Connect(function()
        animate(toggleButton, {BackgroundColor3 = toggled and CONFIG.Colors.Accent or Color3.new(0.3, 0.3, 0.4)})
    end)
    toggleButton.MouseLeave:Connect(function()
        animate(toggleButton, {BackgroundColor3 = toggled and CONFIG.Colors.Accent or CONFIG.Colors.Border})
    end)
    keybindButton.Activated:Connect(startBinding)
    keybindButton.MouseButton2Click:Connect(function()
        local currentTime = tick()
        if currentTime - lastRightClickTime < 0.5 then
            currentKey = nil
            keybindButton.Text = "None"
            updateKeyListener()
        end
        lastRightClickTime = currentTime
    end)
    keybindButton.MouseEnter:Connect(function()
        if not isBinding then animate(keybindButton, {BackgroundColor3 = Color3.new(0.2, 0.2, 0.3)}) end
    end)
    keybindButton.MouseLeave:Connect(function()
        if not isBinding then animate(keybindButton, {BackgroundColor3 = CONFIG.Colors.Secondary}) end
    end)

    updateKeyListener()

    toggleFrame.AncestryChanged:Connect(function()
        if not toggleFrame.Parent then
            if keyConnection then keyConnection:Disconnect() keyConnection = nil end
            if bindingConnection then bindingConnection:Disconnect() bindingConnection = nil end
        end
    end)

    return {
        Frame = toggleFrame,
        _toggled = toggled,

        GetState = function()
            return toggled
        end,

        SetState = function(state, callCallback)
            toggled = state
            animate(toggleButton, {BackgroundColor3 = toggled and CONFIG.Colors.Accent or CONFIG.Colors.Border})
            animate(toggleCircle, {Position = toggled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)})
            if callCallback ~= false then safeInvoke(callback, toggled) end
        end
    }
end


function Tab:CreateTextBox(name, placeholder, callback)
    local textBoxFrame = Instance.new("Frame")
    textBoxFrame.Size = UDim2.new(1, 0, 0, 35)
    textBoxFrame.BackgroundColor3 = CONFIG.Colors.Background
    textBoxFrame.BorderSizePixel = 0
    textBoxFrame.Parent = self.Content
    createCorner(textBoxFrame, UDim.new(0, 6))

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.4, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = CONFIG.Colors.Text
    label.TextSize = 12
    label.Font = SAFE_FONT
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = textBoxFrame

    local inputBox = Instance.new("TextBox")
    inputBox.Size = UDim2.new(0.6, -15, 0, 25)
    inputBox.Position = UDim2.new(0.4, 5, 0.5, -12.5)
    inputBox.BackgroundColor3 = CONFIG.Colors.Secondary
    inputBox.PlaceholderText = placeholder or ""
    inputBox.Text = ""
    inputBox.TextColor3 = CONFIG.Colors.Text
    inputBox.TextSize = 12
    inputBox.Font = SAFE_FONT
    inputBox.BorderSizePixel = 0
    inputBox.ClearTextOnFocus = false
    inputBox.Parent = textBoxFrame
    createCorner(inputBox, UDim.new(0, 4))

    inputBox.Focused:Connect(function()
        animate(inputBox, {BackgroundColor3 = CONFIG.Colors.Accent})
    end)

    inputBox.FocusLost:Connect(function(enterPressed)
        animate(inputBox, {BackgroundColor3 = CONFIG.Colors.Secondary})
        if enterPressed and callback then
            safeInvoke(callback, inputBox.Text)
        end
    end)

    return textBoxFrame
end

function Tab:CreateButtonKeybind(name, defaultKey, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 35)
    frame.BackgroundColor3 = CONFIG.Colors.Background
    frame.BorderSizePixel = 0
    frame.Parent = self.Content
    createCorner(frame, UDim.new(0, 6))

    local actionButton = Instance.new("TextButton")
    actionButton.Size = UDim2.new(1, -135, 1, -10)
    actionButton.Position = UDim2.new(0, 10, 0, 5)
    actionButton.BackgroundColor3 = CONFIG.Colors.Accent
    actionButton.Text = name
    actionButton.TextColor3 = CONFIG.Colors.Text
    actionButton.TextSize = 12
    actionButton.Font = SAFE_FONT
    actionButton.BorderSizePixel = 0
    actionButton.Parent = frame
    createCorner(actionButton, UDim.new(0, 4))

    local keybindButton = Instance.new("TextButton")
    keybindButton.Size = UDim2.new(0, 110, 0, 25)
    keybindButton.Position = UDim2.new(1, -120, 0.5, -12.5)
    keybindButton.BackgroundColor3 = CONFIG.Colors.Secondary
    keybindButton.Text = (defaultKey and defaultKey.Name) or "None"
    keybindButton.TextColor3 = CONFIG.Colors.Text
    keybindButton.TextSize = 11
    keybindButton.Font = SAFE_FONT
    keybindButton.BorderSizePixel = 0
    keybindButton.Parent = frame
    createCorner(keybindButton, UDim.new(0, 4))

    local currentKey = defaultKey
    local isBinding = false
    local bindingConnection = nil
    local keyConnection = nil
    local lastRightClickTime = 0

    local function trigger()
        if callback then
            local ok, _ = pcall(callback)
        end
    end

    local function updateKeyListener()
        if keyConnection then
            keyConnection:Disconnect()
            keyConnection = nil
        end
        if currentKey then
            keyConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == currentKey then
                    trigger()
                end
            end)
        end
    end

    local function startBinding()
        if isBinding then return end
        isBinding = true
        keybindButton.Text = "Press..."
        keybindButton.BackgroundColor3 = CONFIG.Colors.Accent
        if bindingConnection then bindingConnection:Disconnect() end
        bindingConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                currentKey = input.KeyCode
                keybindButton.Text = input.KeyCode.Name
                isBinding = false
                keybindButton.BackgroundColor3 = CONFIG.Colors.Secondary
                if bindingConnection then bindingConnection:Disconnect() bindingConnection = nil end
                updateKeyListener()
            end
        end)
    end

    actionButton.MouseEnter:Connect(function()
        animate(actionButton, {BackgroundColor3 = Color3.fromRGB(255, 76, 98)})
    end)
    actionButton.MouseLeave:Connect(function()
        animate(actionButton, {BackgroundColor3 = CONFIG.Colors.Accent})
    end)
    actionButton.MouseButton1Down:Connect(function()
        animate(actionButton, {BackgroundColor3 = Color3.fromRGB(151, 24, 48)})
    end)
    actionButton.MouseButton1Up:Connect(function()
        animate(actionButton, {BackgroundColor3 = Color3.fromRGB(255, 76, 98)})
    end)
    actionButton.Activated:Connect(function()
        trigger()
    end)

    keybindButton.Activated:Connect(function()
        startBinding()
    end)

    keybindButton.MouseButton2Click:Connect(function()
        local t = tick()
        if t - lastRightClickTime < 0.5 then
            currentKey = nil
            keybindButton.Text = "None"
            updateKeyListener()
        end
        lastRightClickTime = t
    end)

    updateKeyListener()

    frame.AncestryChanged:Connect(function()
        if not frame.Parent then
            if keyConnection then keyConnection:Disconnect() keyConnection = nil end
            if bindingConnection then bindingConnection:Disconnect() bindingConnection = nil end
        end
    end)

    return frame
end

function Tab:CreateButton(name, callback)
    local buttonFrame = Instance.new("Frame")
    buttonFrame.Size = UDim2.new(1, 0, 0, 35)
    buttonFrame.BackgroundColor3 = CONFIG.Colors.Background
    buttonFrame.BorderSizePixel = 0
    buttonFrame.Parent = self.Content
    createCorner(buttonFrame, UDim.new(0, 6))
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 1, -10)
    button.Position = UDim2.new(0, 10, 0, 5)
    button.BackgroundColor3 = CONFIG.Colors.Accent
    button.Text = name
    button.TextColor3 = CONFIG.Colors.Text
    button.TextSize = 12
    button.Font = SAFE_FONT
    button.BorderSizePixel = 0
    button.Parent = buttonFrame
    createCorner(button, UDim.new(0, 7))
    button.AutoButtonColor = false
    local buttonStroke = createStroke(button, 1, Color3.fromRGB(255, 113, 132))
    if buttonStroke then buttonStroke.Transparency = 0.3 end
    local buttonGradient = Instance.new("UIGradient")
    buttonGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(244, 67, 91)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(164, 25, 54))
    })
    buttonGradient.Rotation = 0
    buttonGradient.Parent = button
    
    button.MouseEnter:Connect(function()
        animate(button, {BackgroundColor3 = Color3.fromRGB(255, 86, 108)})
    end)
    
    button.MouseLeave:Connect(function()
        animate(button, {BackgroundColor3 = CONFIG.Colors.Accent})
    end)
    
    button.MouseButton1Down:Connect(function()
        animate(button, {BackgroundColor3 = Color3.fromRGB(151, 24, 48)})
    end)
    
    button.MouseButton1Up:Connect(function()
        animate(button, {BackgroundColor3 = Color3.fromRGB(255, 76, 98)})
    end)
    
    button.Activated:Connect(function()
        safeInvoke(callback)
    end)
    
    return buttonFrame
end

function Tab:CreateDivider(text)
    local dividerFrame = Instance.new("Frame")
    dividerFrame.Size = UDim2.new(1, 0, 0, 20)
    dividerFrame.BackgroundTransparency = 1
    dividerFrame.Parent = self.Content

    local line = Instance.new("Frame")
    line.Size = UDim2.new(1, 0, 0, 2)
    line.Position = UDim2.new(0, 0, 0.5, -1)
    line.BackgroundColor3 = CONFIG.Colors.Border
    line.BorderSizePixel = 0
    line.Parent = dividerFrame
    createCorner(line, UDim.new(0, 1))

    if text then
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0, #text * 7 + 20, 0, 20)
        label.Position = UDim2.new(0.5, -label.Size.X.Offset/2, 0, 0)
        label.BackgroundColor3 = CONFIG.Colors.Secondary
        label.Text = " " .. text .. " "
        label.TextColor3 = CONFIG.Colors.Text
        label.TextSize = 12
        label.Font = SAFE_FONT
        label.BorderSizePixel = 0
        label.Parent = dividerFrame
        createCorner(label, UDim.new(0, 4))
    end

    return dividerFrame
end

function Tab:CreateParagraph(title, text)
    local paragraphFrame = Instance.new("Frame")
    paragraphFrame.Name = "InfoCard"
    paragraphFrame.BackgroundColor3 = CONFIG.Colors.Background
    paragraphFrame.BorderSizePixel = 0
    paragraphFrame.Parent = self.Content
    createCorner(paragraphFrame, UDim.new(0, 10))
    local cardStroke = createStroke(paragraphFrame, 1, CONFIG.Colors.Border)
    if cardStroke then cardStroke.Transparency = 0.25 end

    local availableWidth = self.Content.AbsoluteSize.X
    local preferredWidth = isMobile and 280 or 540
    local maxWidth = math.max(190, math.min(preferredWidth, (availableWidth > 0 and availableWidth - 20 or preferredWidth)))
    local maxHeight = isMobile and 180 or 210
    local padding = 10

    local accentBar = Instance.new("Frame")
    accentBar.Name = "AccentBar"
    accentBar.Size = UDim2.new(0, 3, 1, -18)
    accentBar.Position = UDim2.new(0, 0, 0, 9)
    accentBar.BackgroundColor3 = CONFIG.Colors.Accent
    accentBar.BorderSizePixel = 0
    accentBar.Parent = paragraphFrame
    createCorner(accentBar, UDim.new(1, 0))

    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Name = "TextContent"
    scrollFrame.Size = UDim2.new(0, maxWidth + padding*2, 0, 0)
    scrollFrame.Position = UDim2.new(0, 4, 0, 0)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.BorderSizePixel = 0
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollFrame.ScrollBarThickness = 2
    scrollFrame.ScrollBarImageColor3 = CONFIG.Colors.Accent
    scrollFrame.Parent = paragraphFrame

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(0, maxWidth, 0, 0)
    titleLabel.Position = UDim2.new(0, padding, 0, padding)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title or ""
    titleLabel.TextColor3 = Color3.fromRGB(255, 111, 132)
    titleLabel.TextSize = 14
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextWrapped = true
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.TextYAlignment = Enum.TextYAlignment.Top
    titleLabel.Parent = scrollFrame

    local titleSize = TextService:GetTextSize(titleLabel.Text, titleLabel.TextSize, titleLabel.Font, Vector2.new(maxWidth, math.huge))
    titleLabel.Size = UDim2.new(0, maxWidth, 0, math.max(18, titleSize.Y))

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(0, maxWidth, 0, 0)
    textLabel.Position = UDim2.new(0, padding, 0, titleLabel.Size.Y.Offset + padding*2)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = text or ""
    textLabel.TextColor3 = CONFIG.Colors.SubText
    textLabel.TextSize = 12
    textLabel.Font = SAFE_FONT
    textLabel.TextWrapped = true
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.TextYAlignment = Enum.TextYAlignment.Top
    textLabel.Parent = scrollFrame

    local textSize = TextService:GetTextSize(textLabel.Text, textLabel.TextSize, textLabel.Font, Vector2.new(maxWidth, math.huge))
    textLabel.Size = UDim2.new(0, maxWidth, 0, math.max(16, textSize.Y))

    local totalHeight = titleLabel.Size.Y.Offset + textLabel.Size.Y.Offset + padding*3
    local actualHeight = math.min(totalHeight, maxHeight)
    scrollFrame.Size = UDim2.new(0, maxWidth + padding*2, 0, actualHeight)
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, totalHeight)
    paragraphFrame.Size = UDim2.new(0, maxWidth + padding*2 + 4, 0, actualHeight)
    scrollFrame.Active = totalHeight > maxHeight

    return paragraphFrame
end

function UILibrary:CreateWindow(title, minimizeKey)
    local window = Window.new(title, minimizeKey)
    local originalCreateTab = window.CreateTab
    function window:CreateTab(name)
        local tab = originalCreateTab(self, name)
        for methodName, method in pairs(Tab) do
            tab[methodName] = method
        end
        return tab
    end
    
    return window
end

local NotificationManager = {
    notifications = {},
    maxNotifications = 2,
    notificationHeight = 66,
    spacing = 9,
    animationTime = 0.22
}

local ALLOWED_ANNOUNCEMENTS = {
    ["اسکریپت توسط Sskid ساخته شده است"] = true,
    ["لینک تلگرام https://t.me/Sskidteam"] = true
}

local function createNotificationContainer()
    if NotificationManager.container and NotificationManager.container.Parent then
        return NotificationManager.container
    end

    local previous = PlayerGui:FindFirstChild("SskidUlt_Announcements")
    if previous then previous:Destroy() end

    local container = Instance.new("ScreenGui")
    container.Name = "SskidUlt_Announcements"
    container.ResetOnSpawn = false
    container.IgnoreGuiInset = true
    container.DisplayOrder = 500
    container.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    container.Parent = PlayerGui
    NotificationManager.container = container
    return container
end

function UILibrary:CreateNotification(title, message, notificationType, duration)
    -- All internal status/error toasts are intentionally silent. Only the two
    -- owner-provided announcements below are permitted to appear on screen.
    if type(message) ~= "string" or not ALLOWED_ANNOUNCEMENTS[message] then
        return nil
    end

    for _, existing in ipairs(NotificationManager.notifications) do
        if existing.message == message and not existing.isDestroyed then
            return existing
        end
    end

    duration = math.max(2, tonumber(duration) or 8)
    local viewport = getViewportSize()
    local notificationWidth = math.max(230, math.min(390, viewport.X - 24))
    local container = createNotificationContainer()

    while #NotificationManager.notifications >= NotificationManager.maxNotifications do
        local oldest = table.remove(NotificationManager.notifications, 1)
        if oldest then
            oldest.isDestroyed = true
            if oldest.frame and oldest.frame.Parent then oldest.frame:Destroy() end
        end
    end

    local notificationFrame = Instance.new("Frame")
    notificationFrame.Name = "AnnouncementCard"
    notificationFrame.Size = UDim2.fromOffset(notificationWidth, NotificationManager.notificationHeight)
    notificationFrame.Position = UDim2.new(0.5, -notificationWidth/2, 0, -NotificationManager.notificationHeight)
    notificationFrame.BackgroundColor3 = CONFIG.Colors.Secondary
    notificationFrame.BorderSizePixel = 0
    notificationFrame.ClipsDescendants = true
    notificationFrame.Parent = container
    createCorner(notificationFrame, UDim.new(0, 12))
    local frameStroke = createStroke(notificationFrame, 1.3, CONFIG.Colors.Accent)
    if frameStroke then frameStroke.Transparency = 0.12 end

    local cardGradient = Instance.new("UIGradient")
    cardGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(37, 17, 27)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 16, 23))
    })
    cardGradient.Rotation = 0
    cardGradient.Parent = notificationFrame

    local accent = Instance.new("Frame")
    accent.Name = "AccentLine"
    accent.Size = UDim2.new(1, -24, 0, 3)
    accent.Position = UDim2.new(0, 12, 0, 0)
    accent.BackgroundColor3 = CONFIG.Colors.Accent
    accent.BorderSizePixel = 0
    accent.Parent = notificationFrame
    createCorner(accent, UDim.new(1, 0))

    local messageLabel = Instance.new("TextLabel")
    messageLabel.Name = "AnnouncementText"
    messageLabel.Size = UDim2.new(1, -24, 1, -14)
    messageLabel.Position = UDim2.new(0, 12, 0, 8)
    messageLabel.BackgroundTransparency = 1
    messageLabel.Text = message
    messageLabel.TextColor3 = CONFIG.Colors.Text
    messageLabel.TextSize = 14
    messageLabel.Font = Enum.Font.GothamBold
    messageLabel.TextWrapped = true
    messageLabel.TextXAlignment = Enum.TextXAlignment.Center
    messageLabel.TextYAlignment = Enum.TextYAlignment.Center
    messageLabel.Parent = notificationFrame
    pcall(function() messageLabel.TextDirection = Enum.TextDirection.RightToLeft end)

    local notification = {
        frame = notificationFrame,
        message = message,
        startTime = tick(),
        duration = duration,
        isDestroyed = false
    }
    table.insert(NotificationManager.notifications, notification)

    local function updatePositions()
        for index, item in ipairs(NotificationManager.notifications) do
            if item.frame and item.frame.Parent and not item.isDestroyed then
                local targetY = 16 + ((index - 1) * (NotificationManager.notificationHeight + NotificationManager.spacing))
                animate(item.frame, {
                    Position = UDim2.new(0.5, -notificationWidth/2, 0, targetY)
                }, NotificationManager.animationTime)
            end
        end
    end
    updatePositions()

    local function removeNotification()
        if notification.isDestroyed then return end
        notification.isDestroyed = true
        for index, item in ipairs(NotificationManager.notifications) do
            if item == notification then
                table.remove(NotificationManager.notifications, index)
                break
            end
        end
        if notificationFrame and notificationFrame.Parent then
            animate(notificationFrame, {
                Position = UDim2.new(0.5, -notificationWidth/2, 0, -NotificationManager.notificationHeight)
            }, NotificationManager.animationTime)
            task.delay(NotificationManager.animationTime, function()
                if notificationFrame and notificationFrame.Parent then
                    notificationFrame:Destroy()
                end
            end)
        end
        updatePositions()
    end

    task.delay(duration, removeNotification)
    notification.Remove = removeNotification
    return notification
end

function UILibrary:NotifyInfo(title, message, duration)
    return self:CreateNotification(title, message, "info", duration or 8)
end

function UILibrary:NotifySuccess(title, message, duration)
    return self:CreateNotification(title, message, "success", duration or 8)
end

function UILibrary:NotifyWarning(title, message, duration)
    return self:CreateNotification(title, message, "warning", duration or 8)
end

function UILibrary:NotifyError(title, message, duration)
    return self:CreateNotification(title, message, "error", duration or 8)
end

function UILibrary:ClearAllNotifications()
    for _, notification in ipairs(NotificationManager.notifications) do
        notification.isDestroyed = true
        if notification.frame and notification.frame.Parent then
            notification.frame:Destroy()
        end
    end
    NotificationManager.notifications = {}
    if NotificationManager.container then
        NotificationManager.container:Destroy()
        NotificationManager.container = nil
    end
end

local WatermarkManager = {}

function WatermarkManager:Create(config)
    config = config or {}
    
    local watermarkGui = Instance.new("ScreenGui")
    watermarkGui.Name = "Watermark_" .. tostring(math.random(1000, 9999))
    watermarkGui.Parent = PlayerGui
    pcall(function()
        watermarkGui.ResetOnSpawn = false
        watermarkGui.DisplayOrder = 150
    end)
    
    local watermarkFrame = Instance.new("Frame")
    watermarkFrame.Size = UDim2.new(0, 250, 0, 35)
    watermarkFrame.Position = config.Position or UDim2.new(0, 10, 0, 10)
    watermarkFrame.BackgroundColor3 = config.BackgroundColor or CONFIG.Colors.Background
    watermarkFrame.BorderSizePixel = 0
    watermarkFrame.Parent = watermarkGui
    createCorner(watermarkFrame, UDim.new(0, 8))
    createStroke(watermarkFrame, 1, config.BorderColor or CONFIG.Colors.Accent)
    
    local accentLine = Instance.new("Frame")
    accentLine.Size = UDim2.new(1, 0, 0, 3)
    accentLine.Position = UDim2.new(0, 0, 0, 0)
    accentLine.BackgroundColor3 = config.AccentColor or CONFIG.Colors.Accent
    accentLine.BorderSizePixel = 0
    accentLine.Parent = watermarkFrame
    createCorner(accentLine, UDim.new(0, 8))
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -20, 0, 25)
    titleLabel.Position = UDim2.new(0, 10, 0, 5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = config.Title or "Script Name"
    titleLabel.TextColor3 = config.TitleColor or CONFIG.Colors.Text
    titleLabel.TextSize = config.TitleSize or 14
    titleLabel.Font = config.TitleFont or Enum.Font.SourceSansBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = watermarkFrame
    
    local infoContainer = Instance.new("Frame")
    infoContainer.Size = UDim2.new(1, -20, 0, 0)
    infoContainer.Position = UDim2.new(0, 10, 0, 30)
    infoContainer.BackgroundTransparency = 1
    infoContainer.Parent = watermarkFrame
    
    local infoLayout = Instance.new("UIListLayout")
    infoLayout.Padding = UDim.new(0, 3)
    infoLayout.FillDirection = Enum.FillDirection.Vertical
    infoLayout.SortOrder = Enum.SortOrder.LayoutOrder
    infoLayout.Parent = infoContainer
    
    local infoLabels = {}
    local infoCount = 0
    
    local dragging = false
    local dragStart = nil
    local startPos = nil
    
    watermarkFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = watermarkFrame.Position
        end
    end)
    
    watermarkFrame.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    local watermarkDragConnection = UserInputService.InputChanged:Connect(function(input)
        if dragging then
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local delta = input.Position - dragStart
                watermarkFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end
    end)
    
    local watermarkObject = {
        Gui = watermarkGui,
        Frame = watermarkFrame,
        TitleLabel = titleLabel,
        InfoLabels = infoLabels,
        Container = infoContainer,
        Layout = infoLayout
    }
    
    function watermarkObject:UpdateSize()
        local contentHeight = infoLayout.AbsoluteContentSize.Y
        infoContainer.Size = UDim2.new(1, -20, 0, contentHeight)
        watermarkFrame.Size = UDim2.new(0, 250, 0, 35 + contentHeight + (contentHeight > 0 and 5 or 0))
    end
    
    function watermarkObject:AddInfo(name, defaultValue, updateFunction)
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 0, 15)
        label.BackgroundTransparency = 1
        label.Text = name .. ": " .. tostring(defaultValue)
        label.TextColor3 = config.InfoColor or CONFIG.Colors.SubText
        label.TextSize = config.InfoSize or 11
        label.Font = SAFE_FONT
        label.TextXAlignment = Enum.TextXAlignment.Left
        infoCount = infoCount + 1
        label.LayoutOrder = infoCount
        label.Parent = infoContainer
        
        infoLabels[name] = {
            label = label,
            updateFunction = updateFunction
        }
        
        task.wait()
        self:UpdateSize()
        
        return label
    end
    
    function watermarkObject:UpdateInfo(name, value)
        if infoLabels[name] then
            infoLabels[name].label.Text = name .. ": " .. tostring(value)
        end
    end
    
    function watermarkObject:RemoveInfo(name)
        if infoLabels[name] then
            infoLabels[name].label:Destroy()
            infoLabels[name] = nil
            task.wait()
            self:UpdateSize()
        end
    end
    
    function watermarkObject:SetTitle(text)
        titleLabel.Text = text
    end
    
    function watermarkObject:SetPosition(position)
        watermarkFrame.Position = position
    end
    
    function watermarkObject:SetVisible(visible)
        watermarkFrame.Visible = visible
    end
    
    function watermarkObject:Destroy()
        if watermarkDragConnection then
            watermarkDragConnection:Disconnect()
            watermarkDragConnection = nil
        end
        if watermarkGui then
            watermarkGui:Destroy()
        end
    end
    
    function watermarkObject:SetBackgroundColor(color)
        watermarkFrame.BackgroundColor3 = color
    end
    
    function watermarkObject:SetAccentColor(color)
        accentLine.BackgroundColor3 = color
        local stroke = watermarkFrame:FindFirstChildOfClass("UIStroke")
        if stroke then
            stroke.Color = color
        end
    end
    
    local watermarkUpdateInterval = math.max(0.1, tonumber(config.UpdateInterval) or 1)
    task.spawn(function()
        while watermarkGui and watermarkGui.Parent do
            for name, data in pairs(infoLabels) do
                if data.updateFunction then
                    local success, result = pcall(data.updateFunction)
                    if success and result ~= nil then
                        data.label.Text = name .. ": " .. tostring(result)
                    end
                end
            end
            task.wait(watermarkUpdateInterval)
        end
    end)
    
    return watermarkObject
end

function UILibrary:CreateWatermark(config)
    return WatermarkManager:Create(config)
end
return UILibrary
end)()
local N=d_["CreateWindow"](d_,"Sskid Ult",Hb["Enum"]["KeyCode"]["LeftControl"])
local ma,Fa,za,xc,p,ka=N["CreateTab"](N,"Home"),N["CreateTab"](N,"Combat"),N["CreateTab"](N,"Movement"),N["CreateTab"](N,"PvP"),N["CreateTab"](N,"Misc"),Hb["game"]["Players"]["LocalPlayer"]["WaitForChild"](Hb["game"]["Players"]["LocalPlayer"],"PlayerGui")
d_["NotifyInfo"](d_, "", "اسکریپت توسط Sskid ساخته شده است", 8)
d_["NotifyInfo"](d_, "", "لینک تلگرام https://t.me/Sskidteam", 10)
-- Populate the tabs immediately so the interface is never presented as blank.
ma["CreateParagraph"](ma,"SSKID ULT | CONTROL CENTER","A clean control hub with a dark crimson interface. Select a section above to view its available controls.")
ma["CreateDivider"](ma,"QUICK ACCESS")
ma["CreateParagraph"](ma,"SECTIONS","Combat  •  Movement  •  PvP  •  Misc  •  Config")
ma["CreateButton"](ma,"Copy Telegram Link",function()
    local telegramLink="https://t.me/Sskidteam"
    local clipboard=Hb["setclipboard"]
    if type(clipboard)=="function" then
        pcall(clipboard,telegramLink)
        return
    end
    local synApi=Hb["syn"]
    if synApi and type(synApi["write_clipboard"])=="function" then
        pcall(synApi["write_clipboard"],telegramLink)
    end
end)
Fa["CreateParagraph"](Fa,"COMBAT","Combat configuration options are listed below.")
za["CreateParagraph"](za,"MOVEMENT","Adjust movement-related settings using the sliders and toggle below.")
xc["CreateParagraph"](xc,"PVP UTILITIES","Select a player or NPC, refresh the target list, and configure the available player utilities.")
p["CreateParagraph"](p,"MISCELLANEOUS","Infinite Yield loads on click. The built-in aimbot control supports both mouse and touch. The embedded Aimbot module is available from this section.")

local e_=Hb["Instance"]["new"]("ScreenGui",ka)e_["Name"]="SskidUlt_Launcher"e_["ResetOnSpawn"]=false e_["ZIndexBehavior"]=Hb["Enum"]["ZIndexBehavior"]["Sibling"]e_["DisplayOrder"]=250 local xa=Hb["Instance"]["new"]("TextButton",e_)xa["Name"]="SskidUltLauncher"xa["Size"]=Hb["UDim2"]["new"](0,50.0,0,50.0)xa["Position"]=UDim2.new(0,16,0.5,-25)xa["Text"]="S"xa["TextColor3"]=Color3.fromRGB(255,245,247)xa["TextSize"]=21 xa["Font"]=Enum.Font.GothamBold xa["BackgroundColor3"]=Color3.fromRGB(31,18,27)xa["BackgroundTransparency"]=0 xa["AutoButtonColor"]=false xa["Active"]=true xa["ZIndex"]=100 Hb["Instance"]["new"]("UICorner",xa)["CornerRadius"]=Hb["UDim"]["new"](1.0,0);local launcherStroke=Hb["Instance"]["new"]("UIStroke",xa)launcherStroke["Color"]=Color3.fromRGB(226,42,68)launcherStroke["Thickness"]=2
local launcherGradient=Hb["Instance"]["new"]("UIGradient",xa)
launcherGradient["Color"]=ColorSequence.new(Color3.fromRGB(238,67,96),Color3.fromRGB(80,17,39))
launcherGradient["Rotation"]=45
local launcherDragged = false
xa.Activated:Connect(function()
    if launcherDragged then
        launcherDragged = false
        return
    end
    if N._destroyed or not N.MainFrame or not N.MainFrame.Parent then
        if e_ and e_.Parent then e_:Destroy() end
        return
    end
    N.isMinimized = not N.MainFrame.Visible
    N:ToggleMinimize()
end)
local function Va(rb)
local ja,yc,Pc;
rb["InputBegan"]["Connect"](rb["InputBegan"],
function(u_)
if u_["UserInputType"]==Hb["Enum"]["UserInputType"]["MouseButton1"]or u_["UserInputType"]==Hb["Enum"]["UserInputType"]["Touch"]
then
 ja=true launcherDragged=false yc=u_["Position"]Pc=rb["Position"]
local D D=u_["Changed"]["Connect"](u_["Changed"],
function()
if u_["UserInputState"]==Hb["Enum"]["UserInputState"]["End"]
then
 ja=false;
D["Disconnect"](D)
end end)
end end);
rb["InputChanged"]["Connect"](rb["InputChanged"],
function(A)
if ja and(A["UserInputType"]==Hb["Enum"]["UserInputType"]["MouseMovement"]or A["UserInputType"]==Hb["Enum"]["UserInputType"]["Touch"])
then
 local Za=A["Position"]-yc
 if Za["Magnitude"]>8 then launcherDragged=true end
 local camera=Hb["workspace"]["CurrentCamera"]
 local viewport=camera and camera["ViewportSize"] or Hb["Vector2"]["new"](1280,720)
 local absX=Pc["X"]["Scale"]*viewport["X"]+Pc["X"]["Offset"]+Za["X"]
 local absY=Pc["Y"]["Scale"]*viewport["Y"]+Pc["Y"]["Offset"]+Za["Y"]
 absX=Hb["math"]["clamp"](absX,0,Hb["math"]["max"](0,viewport["X"]-rb["AbsoluteSize"]["X"]))
 absY=Hb["math"]["clamp"](absY,0,Hb["math"]["max"](0,viewport["Y"]-rb["AbsoluteSize"]["Y"]))
 rb["Position"]=Hb["UDim2"]["fromOffset"](absX,absY)
end end)
end;
Va(xa);
xa["MouseButton1Down"]["Connect"](xa["MouseButton1Down"],
function()xa["Size"]=Hb["UDim2"]["new"](0,13537+-13492,0,-1270755/-28239)
end);
xa["MouseButton1Up"]["Connect"](xa["MouseButton1Up"],
function()xa["Size"]=Hb["UDim2"]["new"](0,12286+-12236,0,245400/4908)
end)
local Ua,Rc,ua={['KillAura']=false,['IgnoreFriends']=false,['MaxDistance']=100.0,['Damage']=-94131000000000/-10459,['AttackDelay']=0.25,['MaxTargets']=5},{},{}
local K=O["WaitForChild"](O,"Characters",10)
local Wb=O["WaitForChild"](O,"Remotes",10)
if not K or not Wb then
    d_["NotifyError"](d_,"Unsupported experience","Required Characters/Remotes folders were not found in ReplicatedStorage.",8)
    N:Destroy(true)
    return
end
local abilitiesFolder=Wb["WaitForChild"](Wb,"Abilities",10)
local combatFolder=Wb["WaitForChild"](Wb,"Combat",10)
local ub=abilitiesFolder and abilitiesFolder["WaitForChild"](abilitiesFolder,"Ability",10)
local hb=combatFolder and combatFolder["WaitForChild"](combatFolder,"Action",10)
local blockRemote=combatFolder and combatFolder:FindFirstChild("Block")
if not ub or not hb then
    d_["NotifyError"](d_,"Unsupported experience","Required Ability/Action remotes were not found.",8)
    N:Destroy(true)
    return
end
local Rb,H,db,J
local function fa_()
    Rb, H, db, J = nil, nil, nil, nil
    local character=ic["Character"] or ic["CharacterAdded"]["Wait"](ic["CharacterAdded"])
    local root=character and character["WaitForChild"](character,"HumanoidRootPart",10)
    local data=ic["WaitForChild"](ic,"Data",10)
    local characterValue=data and data["WaitForChild"](data,"Character",10)
    if not root or not characterValue or not characterValue["Value"] then
        return false
    end
    J=characterValue["Value"]
    H=K["WaitForChild"](K,J,10)
    db=H and H["WaitForChild"](H,"WallCombo",10)
    if not db then return false end
    Rb=character
    return true
end
if not fa_() then
    d_["NotifyError"](d_,"Character data unavailable","Character, HumanoidRootPart or WallCombo data did not load in time.",8)
    N:Destroy(true)
    return
end
local characterAddedConnection=ic["CharacterAdded"]["Connect"](ic["CharacterAdded"],function()
    Hb["task"]["spawn"](function()
        for attempt = 1, 5 do
            if N._destroyed then return end
            if fa_() then return end
            Hb["task"]["wait"](1)
        end
        warn("[Sskid Ult] Character data did not load after respawn.")
    end)
end)
local function x(n_)
return(
function(Gc)
local function Qa(Fc)
return Gc[Fc- -258572706/9506]
end;
if not(n_==Rb)
then
 else
 return false end local Xb,aa=n_["FindFirstChild"](n_,Qa(0.56357368236531491*-17114)),n_["FindFirstChild"](n_,"HumanoidRootPart")
if not Xb or not aa then
 return false end if not(Xb["Health"]<=Qa(1.3759355596576608*-29795-229276124/-8954))
then
 else
 return Qa(-63374- -28050)
end if not((Rb["HumanoidRootPart"]["Position"]-aa["Position"])["Magnitude"]>Ua["MaxDistance"])
then
 else
 return false end local Lc=ec["GetPlayerFromCharacter"](ec,n_)
if Lc then
 if not(Ua["IgnoreFriends"]and ic["IsFriendsWith"](ic,Lc["UserId"]))
then
 else
 return false end if not(Hb["table"]["find"](Rc,Lc["Name"]))
then
 else
 return false end if not(#ua>0 and not Hb["table"]["find"](ua,Lc["Name"]))
then
 else
 return false end else
 if not(Hb["table"]["find"](Rc,n_["Name"]))
then
 else
 return false end if#ua>0 and not Hb["table"]["find"](ua,n_["Name"])
then
 return Qa(-30171+-28373)
end end return Qa(-84929- -28683)
end){[0.69586586864322808*25229]="Humanoid",[-30687+-656]=false,[0.95643440463645946*-30368]=true,[-794-7329]=false,[-0.43464340914109073*-27174]=3889/3889}
end local function La()
local sc,E={},Hb["workspace"]["FindFirstChild"](Hb["workspace"],"Characters")
if not(not E)
then
 else
 return{}
end for Jb,xb in Hb["pairs"]{"Players","NPCs"}
do
 local yb=E["FindFirstChild"](E,xb)
if yb then
 for ba,Ob in Hb["pairs"](yb["GetChildren"](yb))
do
 if x(Ob)
then
 local R=(Rb["HumanoidRootPart"]["Position"]-Ob["HumanoidRootPart"]["Position"])["Magnitude"];
Hb["table"]["insert"](sc,{["Obj"]=Ob,["Dist"]=R})
end end end end;
Hb["table"]["sort"](sc,
function(tc,C)
return tc["Dist"]<C["Dist"]
end)
local Fb={}
for oa=-4420- -4582,(Hb["math"]["min"](Ua["MaxTargets"],#sc))+(-11585+11746)
do
 Hb["table"]["insert"](Fb,sc[(oa-(7998+-7837))]["Obj"])
end return Fb end local va=0;
local killAuraConnection=Xa["RenderStepped"]["Connect"](Xa["RenderStepped"],
function(Ea)
return(
function(bb)
local function zc(ca)
return bb[ca-95263308/8806]
end;
if N._destroyed or not Ua["KillAura"]or not Rb or not Rb["FindFirstChild"](Rb,"HumanoidRootPart")
then
 return end va=va+Ea if va<math.max(0.25, tonumber(Ua["AttackDelay"]) or 0.25)
then
 return end va=0 local b_=La()
for P,Pa in Hb["ipairs"](b_)
do
 if not(Pa and Pa["FindFirstChild"](Pa,"HumanoidRootPart"))
then
 else
 local dc=Pa["HumanoidRootPart"]
local fb={db,Ua["Damage"],{},dc["Position"]};
pcall(function() ub["FireServer"](ub,Hb["unpack"](fb)) end)
local Ka=Hb["tostring"](Rb["HumanoidRootPart"]["CFrame"])
local Ha={db,J..":WallCombo",-0.00039215686274509802*-5100,Ua["Damage"],{["HitboxCFrames"]={dc["CFrame"],dc["CFrame"]},["BestHitCharacter"]=Pa,["HitCharacters"]={Pa},["Ignore"]={},["DeathInfo"]={},[zc(53376-10670)]={},["HitInfo"]={["IsFacing"]=false,["IsInFront"]=zc(-1.076628752304428*-28749)},[zc(-32973233/-16061)]=Hb["os"]["time"](),["Actions"]={["ActionNumber1"]={[Pa["Name"]]={[zc(193014920/-10366)]=Ka,["Local"]=true,["Collision"]=zc(-37458306/4707),["Animation"]="Punch1Hit",["Preset"]="Punch",["Velocity"]=Hb["Vector3"]["zero"],["FromPosition"]=dc["Position"],["Seed"]=Hb["math"]["random"](zc(8265- -11780),980099- -19900)}}},["FromCFrame"]=dc["CFrame"]},"Action150",0};
pcall(function() hb["FireServer"](hb,Hb["unpack"](Ha)) end)
end end end){[-1.2502646539894138*-25505]="BlockedCharacters",[1317- -7910]=4026-4025,[-286422670/32678]="ServerTime",[1.2574967962409227*-23410]="StartCFrameStr",[-323303944/17219]=false,[-9.5286322763842879*-2113]=true}
end)
local function k()
return(
function(ob)
local function qc(lb)
return ob[lb-239456084/-19958]
end;
local pa,wc={},Hb["workspace"]["FindFirstChild"](Hb["workspace"],"Characters")
if not(not wc)
then
 else
 return pa end for Bc,pb in Hb["pairs"]{"Players","NPCs"}
do
 local y=wc["FindFirstChild"](wc,pb)
if not(y)
then
 else
 for jc,mc in Hb["pairs"](y["GetChildren"](y))
do
 if mc["IsA"](mc,qc(-7525+26206))and mc["FindFirstChild"](mc,"HumanoidRootPart")and mc["Name"]~=ic["Name"]
then
 local Ya=pb=="Players"and "Player"or qc(3.7921812452090964*-11741)
local ab=Hb["string"]["format"]("[%s] %s",Ya,mc["Name"])
if not(Hb["table"]["find"](Rc,mc["Name"]))
then
 if Hb["table"]["find"](ua,mc["Name"])
then
 ab=ab.." (Blacklist)"
end else
 ab=ab..qc(448321599/-12861)
end;
Hb["table"]["insert"](pa,ab)
end end end end return pa end){[-601676548/-19612]="Model",[-32955- -429]="NPC",[-37321+14460]=" (Whitelist)"}
end local function lc(Kc)
return(
function(Eb)
local function o_(U)
return Eb[U+-316353441/14767]
end;
if not(not Kc)
then
 else
 return nil end local Qb=Hb["workspace"]["FindFirstChild"](Hb["workspace"],"Characters")
if not Qb then
 return nil end local X,uc if Kc["find"](Kc,"%[Player%] ")
then
 X=Kc["gsub"](Kc,"%[Player%] ",'')uc="Players"
elseif Kc["find"](Kc,"%[NPC%] ")
then
 X=Kc["gsub"](Kc,"%[NPC%] ",o_(18572- -8158))uc="NPCs"
end X=X["gsub"](X," %(Whitelist%)",o_(-1.6747425093632959*-17088))X=X["gsub"](X," %(Blacklist%)",'')
local t_=Qb["FindFirstChild"](Qb,uc)
return t_ and t_["FindFirstChild"](t_,X)
end){[6516+-1209]='',[108738035/15113]=''}
end;
Fa["CreateToggleKeybind"](Fa,"Ignore Friends",false,nil,
function(Ac)Ua["IgnoreFriends"]=Ac end);
Fa["CreateToggleKeybind"](Fa,"Kill Aura",false,nil,
function(Wc)Ua["KillAura"]=Wc end)
local S={ ["AutoBlock"]=false }
local ta
Fa["CreateToggleKeybind"](Fa,"Auto Block",false,nil,function(enabled)
    if not blockRemote then
        S["AutoBlock"] = false
        d_["NotifyWarning"](d_, "Auto Block unavailable", "This experience does not expose the expected Block remote.", 5)
        return
    end

    S["AutoBlock"] = enabled
    if enabled then
        ta = Hb["task"]["spawn"](function()
            while S["AutoBlock"] and not N._destroyed do
                pcall(function() blockRemote:FireServer(true) end)
                Hb["task"]["wait"](0.5)
            end
        end)
    else
        pcall(function() blockRemote:FireServer(false) end)
        ta = nil
    end
end)
Fa["CreateToggleKeybind"](Fa,"Disable Hit Stun",false,nil,
function(Ba)O["Settings"]["Toggles"]["DisableHitStun"]["Value"]=Ba end);
Fa["CreateToggleKeybind"](Fa,"Instant Transformation",false,nil,
function(V)O["Settings"]["Toggles"]["InstantTransformation"]["Value"]=V end);
Fa["CreateToggleKeybind"](Fa,"Multi Use Cutscenes",false,nil,
function(Hc)O["Settings"]["Toggles"]["MultiUseCutscenes"]["Value"]=Hc end);
Fa["CreateToggleKeybind"](Fa,"Disable Finishers",false,nil,
function(Ja)O["Settings"]["Toggles"]["DisableFinishers"]["Value"]=Ja end);
Fa["CreateToggleKeybind"](Fa,"No Jump Fatigue",false,nil,
function(Dc)O["Settings"]["Toggles"]["NoJumpFatigue"]["Value"]=Dc end);
Fa["CreateToggleKeybind"](Fa,"No Stun On Miss",false,nil,
function(Ta)O["Settings"]["Toggles"]["NoStunOnMiss"]["Value"]=Ta end);
Fa["CreateToggleKeybind"](Fa,"Longer Ultimate Time",false,nil,
function(cb)O["Settings"]["Toggles"]["Endless"]["Value"]=cb end);
Fa["CreateSlider"](Fa,"Melee Cooldown",0,3014800/15074,18015+-17915,
function(w_)O["Settings"]["Cooldowns"]["Melee"]["Value"]=w_ end);
za["CreateSlider"](za,"Ragdoll Power",0,43320+-23320,-5623+5723,
function(Ca)O["Settings"]["Multipliers"]["RagdollPower"]["Value"]=Ca end);
za["CreateSlider"](za,"Dash Cooldown",0,1139-939,1365700/13657,
function(L)O["Settings"]["Cooldowns"]["Dash"]["Value"]=L end);
za["CreateSlider"](za,"Dash Speed",0,1000.0,20287-20187,
function(Na)O["Settings"]["Multipliers"]["DashSpeed"]["Value"]=Na end);
za["CreateSlider"](za,"Melee Speed",0,1000,10097+-9997,
function(eb)O["Settings"]["Multipliers"]["MeleeSpeed"]["Value"]=eb end);
za["CreateSlider"](za,"Jump Height",0,0.039105271390583451*25572,0.0059357749154152076*16847,
function(Ec)O["Settings"]["Multipliers"]["JumpHeight"]["Value"]=Ec end);
za["CreateSlider"](za,"Run Speed",0,1000.0,-0.0093083868565577588*-10743,
function(Jc)O["Settings"]["Multipliers"]["RunSpeed"]["Value"]=Jc end);
za["CreateSlider"](za,"Walk Speed",0,1000,587400/5874,
function(qb)O["Settings"]["Multipliers"]["WalkSpeed"]["Value"]=qb end)
local Mb,vc,cc,Ub=Xa["Heartbeat"],ec["LocalPlayer"],false,0;
za["CreateToggleKeybind"](za,"Enable Tp Walk",false,nil,
function(Ma)cc=Ma end);
za["CreateSlider"](za,"Tp Walk Speed",0,15988+-15488,-0.006276675872457946*-3983,
function(M)Ub=Hb["tonumber"](M)or 0 end)
local nb=vc["Character"]
local ha=nb and nb["FindFirstChildWhichIsA"](nb,"Humanoid");
vc["CharacterAdded"]["Connect"](vc["CharacterAdded"],
function(s_)nb=s_ ha=s_["WaitForChild"](s_,"Humanoid")
end);
Hb["task"]["spawn"](
function()
return(
function(_a)
local function Yb(sa)
return _a[sa-(-7323- -4622)]
end;
while not N._destroyed do
 local Z=Mb["Wait"](Mb)
if cc and Ub>Yb(37000+-10913)and nb and ha and ha["Parent"]
then
 if not(ha["MoveDirection"]["Magnitude"]>0)
then
 else
 nb["TranslateBy"](nb,ha["MoveDirection"]*Ub*Z)
end end end end){[60843-32055]=0}
end)
local m,Cc,wa,Tb,Ab=nil,false,0,0,-28638+28633 local function q()
return(
function(Kb)
local function Uc(zb)
return Kb[zb-(25197+-704)]
end;
local l_,gc={},Hb["workspace"]["FindFirstChild"](Hb["workspace"],"Characters")
if gc then
 for sb,Lb in Hb["pairs"]{Uc(35380-28403),"NPCs"}
do
 local rc=gc["FindFirstChild"](gc,Lb)
if rc then
 for la,ia in Hb["pairs"](rc["GetChildren"](rc))
do
 if not(ia["IsA"](ia,Uc((1258413301188/28228)/(-28712628/-8036)))and ia["FindFirstChild"](ia,Uc((-80300.76571224902/-26530)*(-4127+20961)))and ia["Name"]~=ic["Name"])
then
 else
 Hb["table"]["insert"](l_,Hb["string"]["format"](Uc(-0.56805145141665214*-11506),Lb==Uc(25435+7405)and "Player"or "NPC",ia["Name"]))
end end end end end return l_ end){[1.09375*24192]="HumanoidRootPart",[-34787+22771]="Model",[0.59291855663123694*-29542]="Players",[-9523- -17870]="Players",[9311+-27268]="[%s] %s"}
end local function i_(ib)
return(
function(z)
local function ra(ya)
return z[ya+1.0959438739952609*21523]
end;
if not(not ib)
then
 else
 return nil end local Vc=Hb["workspace"]["FindFirstChild"](Hb["workspace"],ra(-65521+26315))
if not(not Vc)
then
 else
 return nil end local kb,Wa if ib["find"](ib,ra(-31206+-18905))
then
 kb=ib["gsub"](ib,"%[Player%] ",'')Wa="Players"
elseif not(ib["find"](ib,"%[NPC%] "))
then
 else
 kb=ib["gsub"](ib,"%[NPC%] ",'')Wa=ra(3072-23725)
end local fc=Vc["FindFirstChild"](Vc,Wa)
return fc and fc["FindFirstChild"](fc,kb)
end){[410815872/-26304]="Characters",[-1.3250564334085779*-2215]="NPCs",[-13435-13088]="%[Player%] "}
end local bc=xc["CreateDropdown"](xc,"Select Target",q(),
function(Sb)m=Sb end);
xc["CreateButtonKeybind"](xc,"Teleport to Target",nil,
function()
if not(not m or m=='')
then
 else
 return end local jb,v=i_(m),ic["Character"]
if jb and v then
 local Ic,Da=jb["FindFirstChild"](jb,"HumanoidRootPart"),v["FindFirstChild"](v,"HumanoidRootPart")
if Ic and Da then
 Da["CFrame"]=Ic["CFrame"]+Ic["CFrame"]["LookVector"]*(17196-17201)
end end end);
xc["CreateButtonKeybind"](xc,"Refresh Targets",nil,
function()
local I=q();
bc["Refresh"](bc,I)m='';
bc["SetSelected"](bc,'')
end)
local T;
xc["CreateToggleKeybind"](xc,"Follow Target",false,nil,
function(W)Cc=W if not(T)
then
 else
 T["Disconnect"](T)
end if Cc and m and m~=''
then
 T=Xa["RenderStepped"]["Connect"](Xa["RenderStepped"],
function()
local j,vb=i_(m),ic["Character"]
if not(j and vb)
then
 else
 local _c,Q=j["FindFirstChild"](j,"HumanoidRootPart"),vb["FindFirstChild"](vb,"HumanoidRootPart")
if not(_c and Q)
then
 else
 Q["CFrame"]=_c["CFrame"]+Hb["Vector3"]["new"](wa,Tb,Ab)
end end end)
end end);
xc["CreateSlider"](xc,"Offset X",-1271750/25435,1339300/26786,0,
function(Oc)wa=Oc end);
xc["CreateSlider"](xc,"Offset Y",0.0077675935995028741*-6437,-4035- -4085,0,
function(ea)Tb=ea end);
xc["CreateSlider"](xc,"Offset Z",-16114+16064,-1077950/-21559,5,
function(Mc)Ab=Mc end);
N.OnDestroy=function()
    Ua["KillAura"]=false
    S["AutoBlock"]=false
    cc=false
    Cc=false
    if T then
        T["Disconnect"](T)
        T=nil
    end
    if characterAddedConnection then
        characterAddedConnection:Disconnect()
        characterAddedConnection=nil
    end
    if killAuraConnection then
        killAuraConnection:Disconnect()
        killAuraConnection=nil
    end
    if blockRemote then
        pcall(function() blockRemote:FireServer(false) end)
    end
end
p["CreateButton"](p,"Infinite Yield | Load",function()
    -- Fetch and run Infinite Yield only after the user presses this button.
    local url = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"
    d_["NotifyInfo"](d_, "Infinite Yield", "Downloading the public source...", 3)

    local requestOK, source = pcall(function()
        return Hb["game"]["HttpGet"](Hb["game"], url)
    end)
    if not requestOK or type(source) ~= "string" or #source < 1000 then
        d_["NotifyError"](d_, "Infinite Yield", "Download failed or the response was not a Lua source file.", 6)
        return
    end

    local compiler = Hb["loadstring"] or loadstring
    if type(compiler) ~= "function" then
        d_["NotifyError"](d_, "Infinite Yield", "This environment does not provide loadstring.", 6)
        return
    end

    local compileOK, chunk, compileError = pcall(compiler, source)
    if not compileOK or type(chunk) ~= "function" then
        d_["NotifyError"](d_, "Infinite Yield", "Compilation failed: " .. tostring(compileError or chunk), 7)
        return
    end

    local runOK, runError = pcall(chunk)
    if not runOK then
        d_["NotifyError"](d_, "Infinite Yield", "Startup failed: " .. tostring(runError), 7)
        return
    end
    d_["NotifySuccess"](d_, "Infinite Yield", "The loader was started.", 4)
end)
p["CreateButton"](p,"Aimbot",
function()
-- Embedded Aimbot module (based on the supplied readable mobile source)
if PlayerGui:FindFirstChild("SskidUlt_AimControl") then
    d_["NotifyInfo"](d_,"Aimbot","The control is already open.",3)
    return
end
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
-- Resolve CurrentCamera at use time because Roblox may replace it after respawn.
local aimbotOn = false
local currentTarget = nil

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SskidUlt_AimControl"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999999999
ScreenGui.Parent = PlayerGui

local ControlButton = Instance.new("TextButton")
ControlButton.Name = "ControlButton"
ControlButton.Size = UDim2.new(0, 58, 0, 58)
ControlButton.Position = UDim2.new(0.10, -10, 0.22, -1)
ControlButton.BackgroundColor3 = Color3.fromRGB(24, 18, 27)
ControlButton.Text = "AIM\nOFF"
ControlButton.TextColor3 = Color3.fromRGB(255, 238, 242)
ControlButton.TextSize = 13
ControlButton.TextWrapped = true
ControlButton.Font = Enum.Font.GothamBold
ControlButton.AutoButtonColor = false
ControlButton.BackgroundTransparency = 0
ControlButton.ZIndex = 999999999
ControlButton.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = ControlButton

local AimStroke = Instance.new("UIStroke")
AimStroke.Color = Color3.fromRGB(226, 42, 68)
AimStroke.Thickness = 2
AimStroke.Parent = ControlButton

local AimGradient = Instance.new("UIGradient")
AimGradient.Color = ColorSequence.new(
    Color3.fromRGB(53, 22, 35),
    Color3.fromRGB(17, 15, 22)
)
AimGradient.Rotation = 45
AimGradient.Parent = ControlButton

-- Função para detectar inimigo mais próximo
local function getClosestEnemy()
    local closest = nil
    local shortestDistance = math.huge
    local myChar = player.Character
    if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end
    local myPos = myChar.HumanoidRootPart.Position

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") then
            local hrp = p.Character.HumanoidRootPart
            local humanoid = p.Character.Humanoid
            if humanoid.Health > 0 then
                local dist = (myPos - hrp.Position).Magnitude
                if dist < shortestDistance then
                    shortestDistance = dist
                    closest = hrp
                end
            end
        end
    end
    return closest
end

-- Loop do aimbot
local aimRenderConnection = RunService.RenderStepped:Connect(function()
    if not aimbotOn then return end

    local targetCharacter = currentTarget and currentTarget.Parent
    local targetHumanoid = targetCharacter and targetCharacter:FindFirstChildOfClass("Humanoid")
    if not currentTarget or not currentTarget:IsDescendantOf(workspace) or not targetHumanoid or targetHumanoid.Health <= 0 then
        currentTarget = getClosestEnemy()
    end

    local camera = workspace.CurrentCamera
    if camera and currentTarget and currentTarget.Parent then
        camera.CFrame = CFrame.lookAt(camera.CFrame.Position, currentTarget.Position)
    end
end)

-- Clique liga/desliga
local aimWasDragged = false
ControlButton.Activated:Connect(function()
    if aimWasDragged then
        aimWasDragged = false
        return
    end
    aimbotOn = not aimbotOn
    if aimbotOn then
        currentTarget = getClosestEnemy()
        if not currentTarget then
            aimbotOn = false
            ControlButton.Text = "AIM\nOFF"
            ControlButton.BackgroundColor3 = Color3.fromRGB(24, 18, 27)
            AimStroke.Color = Color3.fromRGB(226, 42, 68)
            d_["NotifyInfo"](d_, "Aimbot", "No valid target is available right now.", 3)
            return
        end
        ControlButton.Text = "AIM\nON"
        ControlButton.BackgroundColor3 = Color3.fromRGB(75, 23, 39)
        AimStroke.Color = Color3.fromRGB(255, 83, 109)
    else
        currentTarget = nil
        ControlButton.Text = "AIM\nOFF"
        ControlButton.BackgroundColor3 = Color3.fromRGB(24, 18, 27)
        AimStroke.Color = Color3.fromRGB(226, 42, 68)
    end
end)

-- Drag
local function makeDraggable(guiObject)
    local dragging = false
    local dragInput, dragStart, startPos

    local function update(input)
        local delta = input.Position - dragStart
        if delta.Magnitude > 8 then aimWasDragged = true end
        local camera = workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
        local absoluteX = startPos.X.Scale * viewport.X + startPos.X.Offset + delta.X
        local absoluteY = startPos.Y.Scale * viewport.Y + startPos.Y.Offset + delta.Y
        absoluteX = math.clamp(absoluteX, 0, math.max(0, viewport.X - guiObject.AbsoluteSize.X))
        absoluteY = math.clamp(absoluteY, 0, math.max(0, viewport.Y - guiObject.AbsoluteSize.Y))
        guiObject.Position = UDim2.fromOffset(absoluteX, absoluteY)
    end

    guiObject.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            aimWasDragged = false
            dragStart = input.Position
            startPos = guiObject.Position

            local conn
            conn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    conn:Disconnect()
                end
            end)
        end
    end)

    guiObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    return UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            update(input)
        end
    end)
end

local aimDragConnection = makeDraggable(ControlButton)
ScreenGui.Destroying:Connect(function()
    aimbotOn = false
    currentTarget = nil
    if aimRenderConnection then aimRenderConnection:Disconnect() end
    if aimDragConnection then aimDragConnection:Disconnect() end
end)

-- Efeito clique
ControlButton.MouseButton1Down:Connect(function()
    ControlButton.Size = UDim2.new(0, 54, 0, 54)
end)
ControlButton.MouseButton1Up:Connect(function()
    ControlButton.Size = UDim2.new(0, 58, 0, 58)
end)
end);
-- The embedded Aimbot control uses Activated and supports touch input,
-- with a draggable on-screen control.
local ga=N["CreateConfigTab"](N);
end)({[1.6042608902642228*16804]=-0.052192066805845511*-19160,[-771914492/-24499]="Teleport to Target",[521037/-57]=0,[-1.3162076913744996*16486]="Players",[10160+-321]=false,[-0.36635262449528938*7430]=23408-23433,[37989+-15546]=4321-4316,[-29824- -15022]=-8.7350115143333594e-06*-25186,[-3.8656537385045984*2501]=nil,[0.28569445408481986*-14407]=0,[13204-27443]=-18450- -19450,[-12037+-18176]="IgnoreFriends",[5.4168892541606741*4867]="Auto Block",[99940600/-11621]=false,[758553480/29010]="Jump Height",[-38972+31815]=-4699440/-26108,[1.1518487157775896*-24801]="No Stun On Miss",[6213739/-601]=-252100/-25210,[-423618300/-19950]=27355+-26355,[-13524+-12757]="Humanoid",[-33804- -24335]=nil,[1.0252743598270702*15035]=1395800/27916,[-0.26967067639518832*30426]=-4.8316181089046722e-05*-20697,[-1316+11931]=2100.5/21005,[1.0820440693858415*-27729]=-0.0040761423388904743*-24533,[26660+-23001]="Script and UI by Elton",[587+-20687]=-25614000/-25614,[881643720/-27320]=0,[637135590/-27235]=nil,[32920+-19155]=nil},...)