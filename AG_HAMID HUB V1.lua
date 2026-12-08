--[[
    🍭 ██╗██████╗ ██╗  ██╗ █████╗ ██████╗ ████████╗██╗ 🍭
       ██║██╔══██╗██║  ██║██╔══██╗██╔══██╗╚══██╔══╝██║
       ██║██████╔╝███████║███████║██████╔╝   ██║   ██║
       ██║██╔══██╗██╔══██║██╔══██║██╔══██╗   ██║   ██║
       ██║██████╔╝██║  ██║██║  ██║██║  ██║   ██║   ██║
       ╚═╝╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ╚═╝ ✨

    🦄 AG_HAMID HUB v1.6 — candy edition
    owner : AG_HAMID 🎀   dev : samrajyah 🫧   gang : AG gang 💥
    rebuilt from VALOR Hub · intro + utilities ported from Rubo v1
    sus mirrored from Vantix · dev anti-bang by WOLF 🐺
]]

local Players    = game:GetService("Players")
local UIS        = game:GetService("UserInputService")
local RS         = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TCS        = game:GetService("TextChatService")
local Tween      = game:GetService("TweenService")
local Lighting   = game:GetService("Lighting")
local VirtualUser= game:GetService("VirtualUser")
local Teleport   = game:GetService("TeleportService")
local lp         = Players.LocalPlayer

local CFG = {
    name = "AG_HAMID HUB", ver = "v1.6 RGB",
    owner = "AG_HAMID", dev = "samrajyah", gang = "AG gang",
    pink  = Color3.fromRGB(150, 40, 255),
    cyan  = Color3.fromRGB(0, 220, 255),
    lilac = Color3.fromRGB(190, 90, 255),
    base  = Color3.fromRGB(8, 10, 18),
    panel = Color3.fromRGB(17, 20, 32),
    btn   = Color3.fromRGB(24, 28, 44),
    btnHi = Color3.fromRGB(38, 44, 68),
}

local INTRO = "script by AG_HAMID x dev @@@@@@ samrajyah he hamara, asan nhi wazood mitana @@@@@ -"

local LOGO_ID = "rbxassetid://135086143053625"

--// ---------- helpers ----------
local function C(r, g, b) return Color3.fromRGB(r, g, b) end
local function corner(o, r)
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r); c.Parent = o; return c
end
local function stroke(o, col, a, th)
    local s = Instance.new("UIStroke"); s.Color = col; s.Thickness = th or 1.5
    s.Transparency = a or 0.35; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = o; return s
end
local function grad(o, c1, c2, rot)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new(c1, c2); g.Rotation = rot or 0; g.Parent = o; return g
end
local function new(cls, props, parent)
    local i = Instance.new(cls)
    for k, v in pairs(props) do i[k] = v end
    if parent then i.Parent = parent end
    return i
end
local function myHRP()
    local c = lp.Character; return c and c:FindFirstChild("HumanoidRootPart")
end

--// ---------- chat ----------
local function say(msg)
    if TCS.ChatVersion == Enum.ChatVersion.TextChatService then
        pcall(function() TCS.TextChannels.RBXGeneral:SendAsync(msg) end)
    else
        pcall(function() RS.DefaultDefaultChatSystemChatEvents.SayMessageRequest:FireServer(msg, "All") end)
        pcall(function() RS.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(msg, "All") end)
    end
end

--// ---------- chat spam filter ----------
local filterOn, filterHooked = true, false
local BLOCK = { "toxic life", "toxiclife", "toxic hub", "toxic-life" }

local function installFilter()
    if filterHooked then return end
    local ev = RS:FindFirstChild("DefaultChatSystemChatEvents")
    local sayEv = ev and ev:FindFirstChild("SayMessageRequest")
    if not sayEv or type(hookfunction) ~= "function" then return end
    local ok = pcall(function()
        local old
        old = hookfunction(sayEv.FireServer, function(self, msg, ch)
            if filterOn then
                local low = tostring(msg):lower()
                for _, b in ipairs(BLOCK) do
                    if low:find(b, 1, true) then return end
                end
            end
            return old(self, msg, ch)
        end)
    end)
    filterHooked = ok
end

--// ---------- shell ----------
local gui = new("ScreenGui", {
    Name = "AG_HAMID_hub", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999,
}, (gethui and gethui()) or lp:WaitForChild("PlayerGui"))

local win = new("Frame", {
    Size = UDim2.fromOffset(580, 380), Position = UDim2.new(0, 40, 0, 60),
    BackgroundColor3 = CFG.base, BorderSizePixel = 0, Active = true,
}, gui)
corner(win, 16)
local winStroke = stroke(win, CFG.pink, 0.2, 2)

local shadow = new("Frame", {
    Size = UDim2.fromOffset(590, 390), Position = UDim2.fromOffset(35, 55),
    BackgroundColor3 = C(10, 6, 18), BackgroundTransparency = 0.5,
    BorderSizePixel = 0, ZIndex = 0,
}, gui)
corner(shadow, 18)
win.ZIndex = 1

local head = new("Frame", {
    Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = CFG.pink, BorderSizePixel = 0, ZIndex = 2,
}, win)
corner(head, 16)
grad(head, CFG.pink, CFG.cyan, 25)

--// ---------- logo ----------
local logo = new("ImageLabel", {
    Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(12, 8),
    BackgroundColor3 = CFG.base, BorderSizePixel = 0,
    Image = LOGO_ID, ScaleType = Enum.ScaleType.Fit, ZIndex = 4,
}, head)
corner(logo, 9)
stroke(logo, C(255, 255, 255), 0.5, 1)

local title = new("TextLabel", {
    Size = UDim2.new(0, 260, 1, 0), Position = UDim2.fromOffset(50, 0),
    BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 17,
    TextColor3 = C(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3,
    Text = "🍭 " .. CFG.name .. "  " .. CFG.ver,
}, head)
grad(title, C(255, 255, 255), C(220, 240, 255), 90)

local sub = new("TextLabel", {
    Size = UDim2.new(0, 220, 1, 0), Position = UDim2.new(1, -350, 0, 0),
    BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 11,
    TextColor3 = C(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 3,
    Text = "🫧 " .. CFG.gang .. "  ·  dev " .. CFG.dev .. " 🦄",
}, head)

local star = new("TextLabel", {
    Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -66, 0, 8),
    BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 20,
    TextColor3 = C(255, 255, 255), Text = "✨", ZIndex = 3,
}, head)

task.spawn(function()
    local rot = 0
    while star.Parent do
        rot = (rot + 4) % 360
        star.Rotation = rot
        RunService.Heartbeat:Wait()
    end
end)

local minBtn = new("TextButton", {
    Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -98, 0, 9),
    BackgroundColor3 = C(255, 255, 255), BackgroundTransparency = 0.25,
    Text = "—", Font = Enum.Font.GothamBlack, TextSize = 15,
    TextColor3 = C(255, 255, 255), BorderSizePixel = 0, ZIndex = 4,
}, head)
corner(minBtn, 8)

local close = new("TextButton", {
    Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -34, 0, 9),
    BackgroundColor3 = C(255, 255, 255), BackgroundTransparency = 0.25,
    Text = "✖", Font = Enum.Font.GothamBlack, TextSize = 13,
    TextColor3 = C(255, 255, 255), BorderSizePixel = 0, ZIndex = 4,
}, head)
corner(close, 8)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local drag, dStart, wStart
head.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        drag, dStart, wStart = true, i.Position, win.Position
    end
end)
UIS.InputChanged:Connect(function(i)
    if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - dStart
        win.Position = UDim2.new(wStart.X.Scale, wStart.X.Offset + d.X, wStart.Y.Scale, wStart.Y.Offset + d.Y)
        shadow.Position = win.Position + UDim2.fromOffset(-5, -5)
    end
end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
end)

--// ---------- tabs ----------
local rail = new("Frame", {
    Size = UDim2.fromOffset(136, 318), Position = UDim2.fromOffset(10, 54),
    BackgroundTransparency = 1, ZIndex = 2,
}, win)
new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, rail)

local pages, tabButtons = {}, {}
local currentTab = "🌟 Main"

local function tab(name, order)
    local b = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 27), BackgroundColor3 = CFG.panel, BorderSizePixel = 0,
        Text = name, Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = C(198, 178, 230), TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = order, AutoButtonColor = false, ZIndex = 2,
    }, rail)
    new("UIPadding", { PaddingLeft = UDim.new(0, 9) }, b)
    corner(b, 8)

    local page = new("ScrollingFrame", {
        Size = UDim2.new(1, -160, 1, -70), Position = UDim2.fromOffset(148, 54),
        BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
        ScrollBarThickness = 4, ScrollBarImageColor3 = CFG.pink,
        CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 2,
    }, win)
    new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, page)

    pages[name] = page
    table.insert(tabButtons, { b = b, name = name })
    b.MouseButton1Click:Connect(function()
        currentTab = name
        for n, p in pairs(pages) do p.Visible = (n == name) end
        for _, o in ipairs(tabButtons) do
            o.b.TextColor3 = C(198, 178, 230)
            o.b.BackgroundColor3 = CFG.panel
        end
        b.TextColor3 = C(255, 255, 255)
        b.BackgroundColor3 = CFG.pink
    end)
    return page
end

local function header(page, text)
    return new("TextLabel", {
        Size = UDim2.new(1, -6, 0, 21), BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack, TextSize = 10, TextColor3 = CFG.cyan,
        TextXAlignment = Enum.TextXAlignment.Left, Text = string.upper(text),
    }, page)
end

local function label(page, text, colour, size)
    return new("TextLabel", {
        Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = size or 11,
        TextColor3 = colour or C(176, 156, 206), TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left, Text = text,
    }, page)
end

local function button(page, text, cb)
    local b = new("TextButton", {
        Size = UDim2.new(1, -6, 0, 27), BackgroundColor3 = CFG.btn, BorderSizePixel = 0,
        Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C(240, 232, 255),
        Text = text, AutoButtonColor = false, ZIndex = 2,
    }, page)
    corner(b, 8)
    local s = stroke(b, CFG.lilac, 0.75, 1)
    b.MouseEnter:Connect(function()
        if b:GetAttribute("on") then return end
        Tween:Create(b, TweenInfo.new(0.12), { BackgroundColor3 = CFG.btnHi }):Play()
        s.Transparency = 0.3
    end)
    b.MouseLeave:Connect(function()
        if b:GetAttribute("on") then return end
        Tween:Create(b, TweenInfo.new(0.12), { BackgroundColor3 = CFG.btn }):Play()
        s.Transparency = 0.75
    end)
    b.MouseButton1Click:Connect(cb)
    return b
end

local function toggle(page, text, cb)
    local on = false
    local b = button(page, text .. "   ⬜", function()
        on = not on
        b:SetAttribute("on", on)
        b.Text = text .. (on and "   🟩" or "   ⬜")
        b.BackgroundColor3 = on and C(46, 120, 96) or CFG.btn
        b.TextColor3 = on and C(190, 255, 220) or C(240, 232, 255)
        cb(on)
    end)
    b:SetAttribute("on", false)
    return b
end

--// ---------- utilities ----------
local afkConn
local function setAntiAFK(v)
    if v then
        if afkConn then return end
        afkConn = lp.Idled:Connect(function()
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end)
    elseif afkConn then
        afkConn:Disconnect(); afkConn = nil
    end
end

local function fpsBoost()
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    pcall(function() Lighting.GlobalShadows = false end)
    for _, v in ipairs(Lighting:GetChildren()) do
        if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("BloomEffect")
            or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect")
            or v:IsA("ColorCorrectionEffect") then
            pcall(function() v.Enabled = false end)
        end
    end
    local n = 0
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ParticleEmitter") or d:IsA("Smoke") or d:IsA("Fire")
            or d:IsA("Sparkles") or d:IsA("Trail") then
            pcall(function() d.Enabled = false end)
        elseif d:IsA("BasePart") then
            d.CastShadow = false
        end
        n = n + 1
        if n % 400 == 0 then task.wait() end
    end
end

local function rejoin()
    if #Players:GetPlayers() <= 1 then
        pcall(function() Teleport:Teleport(game.PlaceId) end)
    else
        pcall(function() Teleport:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp) end)
    end
end
local function leaveServer() lp:Kick("left via AG_HAMID hub 🍭") end

--// ---------- size ----------
local function setSize(h, w)
    local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    hum.BodyHeightScale = h; hum.BodyWidthScale = w; hum.BodyDepthScale = w
end

--// ---------- loader ----------
local loaded = {}
local function load(url, name)
    if loaded[url] then say(name .. " already running 🍬") return end
    loaded[url] = true
    local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
    if not ok then loaded[url] = nil; warn(name, err) end
end

--// ---------- build ----------
local mainTab = tab("🌟 Main", 1)
header(mainTab, "💥 fe scripts")
button(mainTab, "🐺 AG_dev fe", function()
    load("https://scriptblox.com/raw/Universal-Script-Fly-script-and-more!-231727", "AG_dev fe")
    task.wait(0.4)
    say("AG_dev fe 🐺")
end)
button(mainTab, "😛 know what speed means?", function()
    load("https://scriptblox.com/raw/Universal-Script-FE-R15-Sonic-The-Hedgehog-63923", "know what speed means")
end)
button(mainTab, "🐸 thraggs", function()
    load("https://scriptblox.com/raw/Universal-Script-Invincible-v8-229385", "thraggs")
end)
label(mainTab, "🐸 external FEs — each one opens its own window 🍭")

header(mainTab, "💬 chat")
toggle(mainTab, "🔇 Filter foreign hub chat", function(v) filterOn = v end)
button(mainTab, "📣 Say AG gang line", function() say(CFG.gang .. " | " .. CFG.name .. " 🍭") end)

local foTab = tab("🌀 Fakeout", 2)
header(foTab, "🛡️ anti")
button(foTab, "🛡️ AG_HAMID Fakeout + Anti-Bang", function()
    load("https://scriptblox.com/raw/Universal-Script-ANTI-BANG-(BY-WOLF)-230103", "Dev Anti-Bang")
end)
button(foTab, "🕳️ AG Void Walker", function()
    local me = myHRP(); if not me then return end
    me.CFrame = CFrame.new(me.Position.X, -120, me.Position.Z)
end)

header(foTab, "🧪 more")
button(foTab, "🅣 myres txr", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-TXR-BANG-233812", "myres txr")
end)
button(foTab, "🥊 mini banger", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-Drx-Bang-237478", "mini banger")
end)
button(foTab, "🖥️ panel ui", function()
    load("https://scriptblox.com/raw/Universal-Script-XD-ADMIN-V1-82586", "panel ui")
end)
button(foTab, "🐈 itmeanz is back (bbz catalog)", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-ITMEANS-CATALOG-HUB-Upload-Your-Fits-or-Check-Others-Fits-237475", "bbz catalog")
end)
button(foTab, "💨 multi velocity fling", function()
    load("https://scriptblox.com/raw/Universal-Script-MultiFling-OPEN-SOURCE-222809", "multi velocity fling")
end)
button(foTab, "🥔 ultra potato fps booster", function()
    load("https://scriptblox.com/raw/Universal-Script-ULTRA-POTATO-FPS-BOOSTER-or-EXTREME-EDITION-236511", "ultra potato")
    task.wait(0.3)
    say("overlay it with fps fe 🥔")
end)
button(foTab, "🎞️ fps fe", function()
    load("https://scriptblox.com/raw/Universal-Script-Fps-booster-3-238797", "fps fe")
end)
button(foTab, "🧤 dev/arjun - coustm fling", function()
    load("https://scriptblox.com/raw/Universal-Script-Fling-GUI-By-Arjun-235198", "coustm fling")
    task.wait(0.4)
    say("coustm fling · made by atomic x arjun @notslaying_anymore 💥")
end)
label(foTab, "🤝 coustm fling — made by atomic x arjun @notslaying_anymore")
button(foTab, "💃 gaze emotes", function()
    load("https://scriptblox.com/raw/Universal-Script-Gaze-emotes-V1-54374", "gaze emotes")
end)
button(foTab, "??️ web swinger", function()
    load("https://scriptblox.com/raw/Universal-Script-Spider-Man-44900", "web swinger")
end)
button(foTab, "💡 buld uI", function()
    load("https://scriptblox.com/raw/Universal-Script-Bulb-HUB-Keyless-OP-Script-234735", "bulb ui")
end)
label(foTab, "💡 buld uI — all credits goes to 💡 bulb")

local spamTab = tab("🤡 Spams", 3)
header(spamTab, "🤡 spammers")
button(spamTab, "🍬 AG_HAMID x AG · TRB Spam v4", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-TRB-Spammer-v4-by-zeno-only-v4-cuz-Common-so-V-123-are-pvt-238249", "TRB Spam")
end)
button(spamTab, "🐚 AG Vishnu Spam V5", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-LORD-VISHNU-SPAMMER-V5-238879", "Vishnu Spam")
end)
button(spamTab, "💅 AG_HAMID CQ Spam X", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-CQ-SPAMMER-X-NEW-245219", "CQ Spam")
end)
button(spamTab, "🦓 AG Zane Spam", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-Zane-spammer-239383", "Zane Spam")
end)
button(spamTab, "🌈 AG_HAMID VALK Spam V3", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-VALK-SPAMMER-V3-226263", "VALK Spam")
end)
label(spamTab, "🤡 Each spammer opens its own window. Run one at a time or the chat floods 🍭")

local bakTab = tab("🤬 Bakcodi", 4)
header(bakTab, "🤬 loadouts")
button(bakTab, "⚡ AG Ultra Instinct (Nexus Omega)", function()
    load("https://scriptblox.com/raw/Universal-Script-ULTRA-INSTINCT-orIor-Nexus-Omega-236480", "Ultra Instinct")
end)
button(bakTab, "🤡 AG_HAMID Trollface Fling FE", function()
    load("https://scriptblox.com/raw/Universal-Script-OG-TROLLFACE-FLING-FE-175043", "Trollface Fling")
end)
button(bakTab, "💬 AG Ctx Rechat", function()
    load("https://scriptblox.com/raw/Brookhaven-RP-Ctx-rechat-237556", "Ctx Rechat")
end)
label(bakTab, "🤬 Full external hubs. Their own chat intros still fire — toggle the filter on Main if they get noisy 🔇")

local susTab = tab("😳 Sus lol", 5)
header(susTab, "😳 sus")
button(susTab, "🗿 Big Head", function()
    local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.HeadScale = 3 end
end)
button(susTab, "🐜 Tiny", function() setSize(0.4, 0.4) end)
button(susTab, "🧍 Normal", function() setSize(1, 1) end)
button(susTab, "🥴 Ragdoll", function()
    local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum:ChangeState(Enum.HumanoidStateType.Ragdoll) end
end)
button(susTab, "🙂 Unragdoll", function()
    local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
end)
local spinOn = false
button(susTab, "🌀 Spin (toggle)", function()
    spinOn = not spinOn
    if not spinOn then return end
    task.spawn(function()
        while spinOn do
            local h = myHRP()
            if h then h.AssemblyAngularVelocity = Vector3.new(0, 900, 0) end
            RunService.Heartbeat:Wait()
        end
    end)
end)
button(susTab, "😳 Load Vantix (sus source)", function()
    load("https://scriptblox.com/raw/Universal-Script-Vantix-Universal-232887", "Vantix")
end)

local credTab = tab("💖 Credits", 6)
header(credTab, "💖 AG_HAMID hub")
label(credTab, "🎀 owner  ·  " .. CFG.owner)
label(credTab, "🫧 dev  ·  " .. CFG.dev)
label(credTab, "💥 gang  ·  " .. CFG.gang)
label(credTab, "🍬 feature set rebuilt from VALOR Hub.")
label(credTab, "🕊️ intro + utilities ported from Rubo v1.")
label(credTab, "🤝 coustm fling — made by atomic x arjun @notslaying_anymore.")
label(credTab, "💡 buld uI — all credits goes to 💡 bulb.")
label(credTab, "🐺 dev anti-bang by WOLF.")
label(credTab, "😳 sus mirrored from Vantix Universal.")
label(credTab, "🌈 spammers + loadouts credited to their original authors.")
label(credTab, "✨ " .. CFG.ver .. " · " .. os.date("%d %b %Y") .. " 🍭")

header(credTab, "🧰 utilities")
toggle(credTab, "🛌 Anti-AFK", function(v) setAntiAFK(v) end)
button(credTab, "⚙️ FPS Boost", fpsBoost)
button(credTab, "🔁 Rejoin server", rejoin)
button(credTab, "🚪 Leave server", leaveServer)

--// ---------- footer strip ----------
local footer = new("TextLabel", {
    Size = UDim2.new(1, -20, 0, 16), Position = UDim2.new(0, 10, 1, -20),
    BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10,
    TextColor3 = C(140, 112, 180), Text = "🍭 ✨ 🫧 💖 🦄 🎀 🐸 🌈 🍓 🧸",
}, win)

--// ---------- watermark ----------
local watermark = new("TextLabel", {
    Size = UDim2.fromOffset(260, 18), Position = UDim2.new(1, -272, 1, 4),
    BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 11,
    TextColor3 = CFG.pink, TextXAlignment = Enum.TextXAlignment.Right,
    Text = "🍬 " .. CFG.owner .. " hub · " .. CFG.gang .. " 🫧",
}, gui)

--// ---------- minimise -> floating launcher ----------
local minimized, lMoved = false, false

local launcher = new("ImageButton", {
    Size = UDim2.fromOffset(46, 46), Visible = false,
    BackgroundColor3 = CFG.panel, BorderSizePixel = 0,
    Image = LOGO_ID, ScaleType = Enum.ScaleType.Fit,
    AutoButtonColor = false, ZIndex = 950,
}, gui)
corner(launcher, 23)
local launcherStroke = stroke(launcher, CFG.pink, 0.15, 2)

--// ---------- RGB neon theme ----------
local rgbHue = 0
local function rgbColor(h)
    return Color3.fromHSV(h % 1, 0.88, 1)
end

task.spawn(function()
    while gui.Parent do
        rgbHue = (rgbHue + 0.004) % 1
        local col = rgbColor(rgbHue)

        -- Animate every border, including the main window and floating launcher.
        for _, obj in ipairs(gui:GetDescendants()) do
            if obj:IsA("UIStroke") then
                obj.Color = col
            elseif obj:IsA("TextLabel") and (
                obj.TextColor3 == CFG.cyan or obj.TextColor3 == CFG.pink
            ) then
                obj.TextColor3 = col
            end
        end

        -- Keep the header gradient in a shifting RGB spectrum.
        local headerGradient = head:FindFirstChildOfClass("UIGradient")
        if headerGradient then
            local c1 = rgbColor(rgbHue)
            local c2 = rgbColor(rgbHue + 0.33)
            local c3 = rgbColor(rgbHue + 0.66)
            headerGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, c1),
                ColorSequenceKeypoint.new(0.5, c2),
                ColorSequenceKeypoint.new(1, c3),
            })
        end

        task.wait(0.04)
    end
end)

new("UIPadding", {
    PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6),
    PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6),
}, launcher)

task.spawn(function()
    while launcherStroke.Parent do
        if launcher.Visible then
            Tween:Create(launcherStroke, TweenInfo.new(1.3, Enum.EasingStyle.Sine), { Transparency = 0.7 }):Play()
            task.wait(1.3)
            Tween:Create(launcherStroke, TweenInfo.new(1.3, Enum.EasingStyle.Sine), { Transparency = 0.1 }):Play()
            task.wait(1.3)
        else
            task.wait(0.25)
        end
    end
end)

local function setMinimized(v)
    if minimized == v then return end
    minimized = v
    if v then
        launcher.Position = win.Position
        rail.Visible = false
        footer.Visible = false
        watermark.Visible = false
        for _, p in pairs(pages) do p.Visible = false end
        win.Visible = false
        shadow.Visible = false
        launcher.Visible = true
    else
        launcher.Visible = false
        win.Visible = true
        shadow.Visible = true
        rail.Visible = true
        footer.Visible = true
        watermark.Visible = true
        for n, p in pairs(pages) do p.Visible = (n == currentTab) end
    end
end

minBtn.MouseButton1Click:Connect(function() setMinimized(true) end)

local lDrag, lStart, lPos
launcher.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        lDrag, lMoved, lStart, lPos = true, false, i.Position, launcher.Position
    end
end)
UIS.InputChanged:Connect(function(i)
    if not lDrag then return end
    if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
    local d = i.Position - lStart
    if math.abs(d.X) + math.abs(d.Y) > 8 then lMoved = true end
    launcher.Position = UDim2.new(lPos.X.Scale, lPos.X.Offset + d.X, lPos.Y.Scale, lPos.Y.Offset + d.Y)
end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        lDrag = false
    end
end)

launcher.MouseButton1Click:Connect(function()
    if lMoved then lMoved = false return end
    setMinimized(false)
end)

--// ---------- pulse on the border ----------
task.spawn(function()
    while winStroke.Parent do
        Tween:Create(winStroke, TweenInfo.new(1.6, Enum.EasingStyle.Sine), { Transparency = 0.55 }):Play()
        task.wait(1.6)
        Tween:Create(winStroke, TweenInfo.new(1.6, Enum.EasingStyle.Sine), { Transparency = 0.2 }):Play()
        task.wait(1.6)
    end
end)

--// ---------- intro splash ----------
local function playIntro(onDone)
    local layer = new("Frame", {
        Name = "AG_HAMID_intro", Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = C(4, 2, 8), BackgroundTransparency = 1,
        BorderSizePixel = 0, ZIndex = 900,
    }, gui)

    local skip = false
    local tap = new("TextButton", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 901,
    }, layer)
    tap.MouseButton1Click:Connect(function() skip = true end)

    local function iw(sec)
        local t = os.clock() + sec
        while os.clock() < t do
            if skip then return end
            task.wait(0.02)
        end
    end

    local top = new("Frame", {
        Size = UDim2.new(0.5, 0, 0, 2), Position = UDim2.new(0.5, 0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = CFG.pink,
        BorderSizePixel = 0, ZIndex = 902,
    }, layer)
    grad(top, CFG.pink, CFG.cyan, 0)
    local bot = top:Clone()
    bot.Position = UDim2.new(0.5, 0, 1, 0)
    bot.AnchorPoint = Vector2.new(0.5, 1)
    bot.Parent = layer

    local field = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 902 }, layer)
    local bits = {}
    for i = 1, 44 do
        local s = math.random(2, 4)
        local b = new("Frame", {
            Size = UDim2.fromOffset(s, s), Position = UDim2.new(math.random(), 0, math.random(), 0),
            BackgroundColor3 = (i % 2 == 0) and CFG.pink or CFG.cyan,
            BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 902,
        }, field)
        corner(b, 4)
        bits[i] = { f = b, x = math.random(), y = math.random(), sp = 0.02 + math.random() * 0.05, ph = math.random() * 6.28 }
    end

    local typed = new("TextLabel", {
        Size = UDim2.new(1, -80, 0, 120), Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1,
        RichText = true, Text = "", TextColor3 = C(226, 216, 244),
        Font = Enum.Font.GothamMedium, TextSize = 22, TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = 905, MaxVisibleGraphemes = 0,
    }, layer)

    local center = new("Frame", {
        Size = UDim2.new(1, 0, 0, 150), Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 903,
    }, layer)

    local big = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, Text = "",
        TextColor3 = C(255, 255, 255), Font = Enum.Font.GothamBlack, TextSize = 54,
        ZIndex = 903, MaxVisibleGraphemes = -1,
    }, center)
    grad(big, CFG.pink, CFG.cyan, 0)

    local subLine = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20), Position = UDim2.fromOffset(0, 64), BackgroundTransparency = 1,
        Text = "AG_HAMID hub  (ag samrajhya)", TextColor3 = CFG.cyan,
        Font = Enum.Font.GothamBold, TextSize = 14, TextTransparency = 1, ZIndex = 903,
    }, center)

    local cred = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16), Position = UDim2.fromOffset(0, 90), BackgroundTransparency = 1,
        Text = "from · i am not to remember me", TextColor3 = C(150, 130, 180),
        Font = Enum.Font.GothamMedium, TextSize = 11, TextTransparency = 1, ZIndex = 903,
    }, center)

    local sweep = new("Frame", {
        Size = UDim2.new(0, 0, 0, 2), Position = UDim2.new(0.5, 0, 0.5, 34),
        AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = CFG.lilac,
        BorderSizePixel = 0, ZIndex = 904,
    }, center)

    local hint = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -22), BackgroundTransparency = 1,
        Text = "click to skip", TextColor3 = C(120, 100, 150),
        Font = Enum.Font.GothamMedium, TextSize = 10, TextTransparency = 1, ZIndex = 903,
    }, layer)

    local conn = RunService.RenderStepped:Connect(function(dt)
        local now = os.clock()
        for _, b in ipairs(bits) do
            b.y = b.y - b.sp * dt * 3
            if b.y < -0.03 then b.y = 1.03; b.x = math.random() end
            b.f.Position = UDim2.new(b.x + math.sin(now * 0.6 + b.ph) * 0.012, 0, b.y, 0)
        end
    end)

    local function typeLine(rich, hold)
        typed.Text = rich
        typed.MaxVisibleGraphemes = 0
        local plain = rich:gsub("<[^>]->", "")
        local total = #plain
        for i = 1, total do
            if skip then break end
            typed.MaxVisibleGraphemes = i
            iw(0.026)
        end
        typed.MaxVisibleGraphemes = -1
        iw(hold)
    end

    task.spawn(function()
        Tween:Create(layer, TweenInfo.new(0.4), { BackgroundTransparency = 0.02 }):Play()
        Tween:Create(top, TweenInfo.new(0.7, Enum.EasingStyle.Quint), { Size = UDim2.new(0.72, 0, 0, 2) }):Play()
        Tween:Create(bot, TweenInfo.new(0.7, Enum.EasingStyle.Quint), { Size = UDim2.new(0.72, 0, 0, 2) }):Play()
        iw(0.8)

        typeLine('I’M NOT A <font color="#FF4AA8">GLITCH</font>\nIN YOUR <font color="#56E8FF">SYSTEM</font>.', 0.9)
        typed.Text = ""
        iw(0.2)
        typeLine('I’M THE REASON\nYOUR <font color="#56E8FF">SYSTEM</font>\n<font color="#FF4AA8">REMEMBERS</font> ME.', 1.1)
        Tween:Create(typed, TweenInfo.new(0.4), { TextTransparency = 1 }):Play()
        iw(0.45)

        local word, pool = "AG_HAMID", "AGXZQ#"
        for i = 1, #word do
            if skip then break end
            big.Text = string.sub(word, 1, i - 1) .. string.sub(pool, math.random(#pool), math.random(#pool))
            iw(0.04)
            big.Text = string.sub(word, 1, i)
            iw(0.06)
        end
        big.Text = word
        iw(0.25)

        Tween:Create(subLine, TweenInfo.new(0.5), { TextTransparency = 0 }):Play()
        iw(0.45)
        Tween:Create(cred, TweenInfo.new(0.5), { TextTransparency = 0.15 }):Play()
        Tween:Create(sweep, TweenInfo.new(0.8, Enum.EasingStyle.Quint), { Size = UDim2.new(0.6, 0, 0, 2) }):Play()
        iw(0.7)
        Tween:Create(sweep, TweenInfo.new(0.7), { Size = UDim2.new(0, 0, 0, 2), BackgroundTransparency = 0.6 }):Play()
        Tween:Create(hint, TweenInfo.new(0.6), { TextTransparency = 0.5 }):Play()
        iw(1.1)

        conn:Disconnect()
        local fade = skip and 0.25 or 0.6
        Tween:Create(layer, TweenInfo.new(fade), { BackgroundTransparency = 1 }):Play()
        iw(fade)
        layer:Destroy()
        if onDone then onDone() end
    end)
end

--// ---------- boot ----------
installFilter()
pages["🌟 Main"].Visible = true
tabButtons[1].b.TextColor3 = C(255, 255, 255)
tabButtons[1].b.BackgroundColor3 = CFG.pink

playIntro(function()
    task.wait(0.3)
    say(INTRO)
    task.wait(1.8)
    say(CFG.name .. " " .. CFG.ver .. " 🍭 | " .. CFG.gang .. " 💥 | tap — to hide me ✨")
end)
