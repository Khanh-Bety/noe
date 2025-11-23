{\rtf1\ansi\deff0\nouicompat{\fonttbl{\f0\fnil\fcharset128 \'82\'6c\'82\'72 \'96\'be\'92\'a9;}{\f1\fnil\fcharset163 Calibri;}{\f2\fnil\fcharset238 ?? ??;}{\f3\fnil\fcharset238 Arial;}}
{\*\generator Riched20 10.0.19041}\viewkind4\uc1 
\pard\sa200\sl276\slmult1\f0\fs22\lang17 -- SERVICES\par
local UserInputService = game:GetService("UserInputService")\par
local TweenService = game:GetService("TweenService")\par
local PlayersService = game:GetService("Players")\par
local RunService = game:GetService("RunService")\par
local LocalPlayer = PlayersService.LocalPlayer\par
local playerGUI = LocalPlayer:WaitForChild("PlayerGui")\par
\par
-- UTILITY FUNCTION\par
local function Create(ClassName, Props)\par
\tab local object = Instance.new(ClassName)\par
\tab for key, value in pairs(Props or \{\}) do\par
\tab\tab object[key] = value\par
\tab end\par
\tab return object\par
end\par
\par
-- =============================\par
-- KEY SYSTEM\par
-- =============================\par
local KEY_CODE = "ABC123" -- key m\f1\u7851?\f0\lang1033 u, b\f1\lang1066\u7841?\f0\lang1033 n c\u243? th\f1\lang1066\u7875?\f0\lang1033  thay \f2\'f0\f1\lang1066\u7893?\f0\lang1033 i\par
local KEY_DURATION = 24 * 60 * 60 -- 24h in seconds\par
local keyDataValue = Instance.new("NumberValue") -- l\f3\u432?\f0 u th\f1\lang1066\u7901?\f0\lang1033 i gian key expire local\par
keyDataValue.Value = 0\par
keyDataValue.Parent = LocalPlayer\par
\par
local function PromptKey()\par
\tab local gui = Create("ScreenGui", \{Parent = playerGUI, ResetOnSpawn = false\})\par
\tab local frame = Create("Frame", \{\par
\tab\tab Size = UDim2.new(0, 400, 0, 150),\par
\tab\tab Position = UDim2.new(0.5,0,0.5,0),\par
\tab\tab AnchorPoint = Vector2.new(0.5,0.5),\par
\tab\tab BackgroundColor3 = Color3.fromRGB(30,30,30),\par
\tab\tab Parent = gui\par
\tab\})\par
\tab Create("UICorner", \{CornerRadius = UDim.new(0,8), Parent = frame\})\par
\par
\tab local textbox = Create("TextBox", \{\par
\tab\tab Size = UDim2.new(0, 300, 0, 50),\par
\tab\tab Position = UDim2.new(0.5,0,0.3,0),\par
\tab\tab AnchorPoint = Vector2.new(0.5,0.5),\par
\tab\tab Text = "",\par
\tab\tab PlaceholderText = "Enter Key",\par
\tab\tab TextScaled = true,\par
\tab\tab BackgroundColor3 = Color3.fromRGB(50,50,50),\par
\tab\tab TextColor3 = Color3.new(1,1,1),\par
\tab\tab Parent = frame\par
\tab\})\par
\tab Create("UICorner", \{CornerRadius = UDim.new(0,6), Parent = textbox\})\par
\par
\tab local button = Create("TextButton", \{\par
\tab\tab Size = UDim2.new(0, 200, 0, 50),\par
\tab\tab Position = UDim2.new(0.5,0,0.7,0),\par
\tab\tab AnchorPoint = Vector2.new(0.5,0.5),\par
\tab\tab Text = "Submit",\par
\tab\tab TextScaled = true,\par
\tab\tab BackgroundColor3 = Color3.fromRGB(0,150,0),\par
\tab\tab TextColor3 = Color3.new(1,1,1),\par
\tab\tab Parent = frame\par
\tab\})\par
\tab Create("UICorner", \{CornerRadius = UDim.new(0,6), Parent = button\})\par
\par
\tab local function submitKey()\par
\tab\tab if textbox.Text == KEY_CODE then\par
\tab\tab\tab keyDataValue.Value = os.time() + KEY_DURATION\par
\tab\tab\tab gui:Destroy()\par
\tab\tab else\par
\tab\tab\tab textbox.Text = ""\par
\tab\tab\tab textbox.PlaceholderText = "Key invalid!"\par
\tab\tab end\par
\tab end\par
\par
\tab button.MouseButton1Click:Connect(submitKey)\par
\tab textbox.FocusLost:Connect(function(enterPressed)\par
\tab\tab if enterPressed then submitKey() end\par
\tab end)\par
end\par
\par
-- CHECK KEY\par
if os.time() > keyDataValue.Value then\par
\tab PromptKey()\par
\tab repeat task.wait() until os.time() <= keyDataValue.Value -- ch\f1\lang1066\u7863?\f0\lang1033 n ti\f1\lang1066\u7871?\f0\lang1033 p t\f1\lang1066\u7909?\f0\lang1033 c n\f1\lang1066\u7871?\f0\lang1033 u key ch\f3\u432?\f0 a h\f1\lang1066\u7907?\f0\lang1033 p l\f1\lang1066\u7879?\f0\lang1033\par
end\par
\par
-- // ==================== -- // CONFIG -- // ==================== // --\par
local FOLLOW_DISTANCE = 17         -- How far behind the target the player should follow\par
local VERTICAL_OFFSET = 1          -- Vertical height offset relative to the target\par
local FOLLOW_SPEED = 12            -- How fast the player follows the target\par
local RETURN_TWEEN_TIME = 0.25     -- Tween time for returning to default position\par
local RETURN_DISTANCE = 500        -- Distance at which the player will return\par
local HEALTH_LOW = 0.3             -- Health threshold to trigger retreat/fly up\par
local HEALTH_RECOVER = 0.5         -- Health threshold to stop retreat and follow again\par
local SAFE_TELE_DIST = 1000 \tab    -- Maximum safe distance to teleport to another player\par
local SAFE_PART_HEIGHT = 300       -- Height to place the safe part when retreating\par
local SAFE_PART_SIZE = Vector3.new(10,0.5,10) -- Size of the safe part\par
\par
-- [ SCREEN GUI ] --\par
local ScreenGui = Create("ScreenGui", \{ResetOnSpawn = false, Parent = playerGUI\})\par
\par
-- [ BAR FRAME ] --\par
local Bar = Create("Frame", \{BackgroundColor3 = Color3.new(1,1,1), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.2, 0), BorderSizePixel = 0, Size = UDim2.new(0.246,0,0.099,0), ZIndex = 9001, Parent = ScreenGui\})\par
-- Frame\par
local Background = Create("Frame", \{BackgroundColor3 = Color3.new(0.0588235, 0.0588235, 0.0588235), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 2.3, 0), BackgroundTransparency = 0.9, Visible = false, BorderSizePixel = 0, Size = UDim2.new(1,0,2,0), ZIndex = 9001, Parent = Bar\})\par
local FrameTE = Create("Frame", \{BackgroundColor3 = Color3.new(0.00392157, 0.0235294, 0.117647), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 0.6, Visible = false, BorderSizePixel = 0, Position = UDim2.new(0.5,0,0.659,0),  Size = UDim2.new(0.184,0,0.332,0), ZIndex = 9001, Parent = ScreenGui\})\par
\par
-- [ OPEN _ BACKGROUND ] --\par
local Open = Create("TextButton", \{Text ="+", Font = Enum.Font.SourceSans, BackgroundTransparency = 1, TextColor3 = Color3.new(1, 1, 1), TextScaled = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), BorderSizePixel = 0, Size = UDim2.new(0.5,0,1,0), ZIndex = 9002, Parent = Bar\})\par
\par
-- // UIGradient // --\par
-- Bar\par
Create("UIGradient", \{Parent = Bar, Rotation = 90, Color = ColorSequence.new\{ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 0, 0))\}, Transparency = NumberSequence.new\{NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)\}\})\par
Create("UIStroke", \{Color = Color3.fromRGB(255, 255, 255), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, BorderOffset = UDim.new(0,2), Thickness = 3, Parent = Bar\})\par
Create("UICorner", \{CornerRadius = UDim.new(0, 8), Parent = Bar\})\par
\par
-- Background\par
Create("UIStroke", \{Color = Color3.fromRGB(255, 255, 255), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, BorderOffset = UDim.new(0,1), Thickness = 3, Transparency = 0.9, Parent = Background\})\par
-- FrameTE\par
Create("UIStroke", \{Color = Color3.fromRGB(255, 255, 255), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, BorderOffset = UDim.new(0,0), Thickness = 1, Transparency = 0.7, Parent = FrameTE\})\par
\par
-- [ BUTTON ] --\par
local Refresh = Create("ImageButton", \{Image = "rbxassetid://6433106861", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1.207,0,0.5,0), Size = UDim2.new(0.337,0,0.297,0), ZIndex = 9001, Parent = FrameTE\})\par
local Teleport = Create("ImageButton", \{ Image = "rbxassetid://8763582315", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1.607,0,0.5,0), Size = UDim2.new(0.337,0,0.297,0), ZIndex = 9001, Parent = FrameTE\})\par
local Lock = Create("TextButton", \{Text ="Lock", BackgroundColor3 = Color3.new(1, 0, 0), TextColor3 = Color3.new(1, 1, 1), TextScaled = true, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1.413,0,0.853,0), Size = UDim2.new(0,74,0.294,0), ZIndex = 9001, Parent = FrameTE\})\par
local SelectedLabel = Create("TextLabel", \{Text ="", BackgroundTransparency = 0.5, TextScaled = true, BackgroundColor3 = Color3.new(0, 0, 0), TextColor3 = Color3.new(1, 1, 1), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1.413,0,0.147,0), Size = UDim2.new(0.743,0,0.296,0), BorderSizePixel = 0, ZIndex = 9001, Parent = FrameTE\})\par
-- BUTTON IN BACKGROUND\par
local TELEPORT = Create("TextButton", \{Text ="TELEPORT", Font = Enum.Font.Fantasy, Size = UDim2.new(1,0,0.5,0), BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0), TextColor3 = Color3.new(1, 1, 1), TextScaled = true, ZIndex = 9002, Parent = Background\})\par
local PART = Create("TextButton", \{Text ="Part", Font = Enum.Font.Fantasy, Size = UDim2.new(1,0,0.5,0), BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0), TextColor3 = Color3.new(1, 1, 1), TextScaled = true, ZIndex = 9002, Parent = Background\})\par
\par
-- [ UIListLayout ] --\par
local layout = Create("UIListLayout", \{Padding = UDim.new(0,0), FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Top, Parent = Background\})\par
Create("UICorner", \{CornerRadius = UDim.new(1, 0), Parent = Lock\})\par
-- [ ScrollingFrame ] --\par
local scrollFrame  = Create("ScrollingFrame", \{Size = UDim2.new(0.948, 0, 0.943, 0), Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, BackgroundTransparency = 1, ScrollBarThickness = 4, ZIndex = 11, Parent = FrameTE\})\par
local layoutH = Create("UIListLayout", \{Padding = UDim.new(0,2), FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Top, Parent = scrollFrame\})\par
layoutH:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()\par
\tab scrollFrame.CanvasSize = UDim2.new(0, 0, 0, layoutH.AbsoluteContentSize.Y + 5)\par
end)\par
\par
local buttons = \{TELEPORT, PART\}\par
\par
local function randomColor()\par
\tab return Color3.fromRGB(\par
\tab\tab math.random(0,255),\par
\tab\tab math.random(0,255),\par
\tab\tab math.random(0,255)\par
\tab )\par
end\par
\par
spawn(function()\par
\tab while true do\par
\tab\tab for _, btn in ipairs(buttons) do\par
\tab\tab\tab btn.TextColor3 = randomColor()\par
\tab\tab end\par
\tab\tab task.wait(0.3)\par
\tab end\par
end)\par
\par
-- SOUND BUTTON\par
local AllSound = \{\par
\tab [TELEPORT] = \{SoundId = "rbxassetid://6678806964", Cooldown = 0.5\},\par
\tab [PART]     = \{SoundId = "rbxassetid://6678806964", Cooldown = 2\},\par
\tab [Teleport] = \{SoundId = "rbxassetid://5066021887", Cooldown = 0.2\},\par
\tab [Refresh]  = \{SoundId = "rbxassetid://9125626281", Cooldown = 2.3\}\par
\}\par
\par
local buttonCooldowns = \{\}\par
\par
local function PlayButtonSound(button)\par
\par
\tab if buttonCooldowns[button] then return end\par
\tab buttonCooldowns[button] = true\par
\par
\tab local data = AllSound[button]\par
\tab if data and data.SoundId then\par
\tab\tab local snd = Instance.new("Sound")\par
\tab\tab snd.SoundId = data.SoundId\par
\tab\tab snd.Volume = 1\par
\tab\tab snd.Parent = ScreenGui\par
\tab\tab snd:Play()\par
\tab\tab snd.Ended:Connect(function()\par
\tab\tab\tab snd:Destroy()\par
\tab\tab end)\par
\tab end\par
\par
\tab task.delay(data.Cooldown, function()\par
\tab\tab buttonCooldowns[button] = nil\par
\tab end)\par
end\par
\par
for btn, _ in pairs(AllSound) do\par
\tab btn.MouseButton1Click:Connect(function()\par
\tab\tab PlayButtonSound(btn)\par
\tab end)\par
end\par
\par
-- [ Animate Button Refresh ] --\par
local canClick = true\par
local cooldown = 2.3 -- 2.3 seconds\par
\par
Refresh.MouseButton1Click:Connect(function()\par
\tab if not canClick then return end\par
\tab canClick = false\par
\par
\tab local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Linear)\par
\tab local tween = TweenService:Create(Refresh, tweenInfo, \{Rotation = Refresh.Rotation + 360\})\par
\tab tween:Play()\par
\par
\tab task.delay(cooldown, function()\par
\tab\tab canClick = true\par
\tab end)\par
end)\par
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------\par
Open.MouseButton1Click:Connect(function()\par
\tab Background.Visible = not Background.Visible\par
\par
\tab if Background.Visible then\par
\tab\tab Open.Text = "-"\par
\tab else\par
\tab\tab Open.Text = "+"\par
\tab end\par
end)\par
\par
TELEPORT.MouseButton1Click:Connect(function() -- TELEPORT\par
\tab FrameTE.Visible = not FrameTE.Visible\par
end)\par
\par
local dragging = false\par
local dragInput, dragStart, startPos\par
\par
local function update(input)\par
\tab local delta = input.Position - dragStart\par
\tab Bar.Position = UDim2.new(\par
\tab\tab startPos.X.Scale,\par
\tab\tab startPos.X.Offset + delta.X,\par
\tab\tab startPos.Y.Scale,\par
\tab\tab startPos.Y.Offset + delta.Y\par
\tab )\par
end\par
\par
Bar.InputBegan:Connect(function(input) -- Drag Bar\par
\tab if input.UserInputType == Enum.UserInputType.MouseButton1 or\par
\tab\tab input.UserInputType == Enum.UserInputType.Touch then\par
\tab\tab dragging = true\par
\tab\tab dragStart = input.Position\par
\tab\tab startPos = Bar.Position\par
\par
\tab\tab input.Changed:Connect(function()\par
\tab\tab\tab if input.UserInputState == Enum.UserInputState.End then\par
\tab\tab\tab\tab dragging = false\par
\tab\tab\tab end\par
\tab\tab end)\par
\tab end\par
end)\par
\par
Bar.InputChanged:Connect(function(input)\par
\tab if input.UserInputType == Enum.UserInputType.MouseMovement or\par
\tab\tab input.UserInputType == Enum.UserInputType.Touch then\par
\tab\tab dragInput = input\par
\tab end\par
end)\par
\par
UserInputService.InputChanged:Connect(function(input)\par
\tab if input == dragInput and dragging then\par
\tab\tab update(input)\par
\tab end\par
end)\par
\par
-- // PART Button: Kh\u244?i ph\f1\lang1066\u7909?\f0\lang1033 c m\u224?u v\u224? text sau khi ho\u224?n th\u224?nh cooldown\par
local existingPart\par
local partCooldownFlag = false\par
local partCooldownTime = 2\par
local partDefaultColor = PART.BackgroundColor3\par
local partDefaultText = PART.Text\par
\par
PART.MouseButton1Click:Connect(function()\par
\tab if partCooldownFlag then return end\par
\tab local player = game.Players.LocalPlayer\par
\tab local char = player.Character\par
\tab if char and char:FindFirstChild("HumanoidRootPart") then\par
\tab\tab if existingPart then existingPart:Destroy() end\par
\tab\tab local root = char.HumanoidRootPart\par
\tab\tab local humanoid = char:FindFirstChildOfClass("Humanoid")\par
\tab\tab local part = Instance.new("Part")\par
\tab\tab part.Size = Vector3.new(50, 1, 50)\par
\tab\tab part.Anchored = true\par
\tab\tab part.Transparency = 0.9\par
\tab\tab part.CastShadow = false\par
\tab\tab part.Color = Color3.new(0, 0, 0)\par
\tab\tab part.Position = root.Position - Vector3.new(0, humanoid.HipHeight + part.Size.Y / 2, 0)\par
\tab\tab part.Parent = workspace\par
\tab\tab existingPart = part\par
\tab end\par
\tab -- Cooldown\par
\tab partCooldownFlag = true\par
\tab PART.BackgroundColor3 = Color3.fromRGB(130, 0, 2)\par
\tab for i = partCooldownTime, 1, -1 do\par
\tab\tab PART.Text = i .. "s"\par
\tab\tab task.wait(1)\par
\tab end\par
\tab PART.BackgroundColor3 = partDefaultColor\par
\tab PART.Text = partDefaultText\par
\tab partCooldownFlag = false\par
end)\par
\par
--//=========================\par
--// STATE\par
--//=========================\par
local IsLocked = false\par
local IsRetreating = false\par
local PrevCFrame = nil\par
local SafePart = nil\par
local LockedPlayer = nil\par
local originalColor = Lock.BackgroundColor3\par
local lockedColor = Color3.fromRGB(0,130,0)\par
\par
--//=========================\par
--// HELPERS\par
--//=========================\par
local function safeDestroy(part)\par
\tab if part and part.Parent then\par
\tab\tab pcall(function() part:Destroy() end)\par
\tab end\par
end\par
\par
local function playerIsAlive(plr)\par
\tab if not plr then return false end\par
\tab if not plr.Character then return false end\par
\tab local hum = plr.Character:FindFirstChildOfClass("Humanoid")\par
\tab return hum and hum.Health > 0\par
end\par
\par
-- ==========================\par
-- MANAGING TARGET CONNECTIONS\par
-- ==========================\par
local targetCharacterConn = nil\par
local targetHumanoidDiedConn = nil\par
\par
local function clearTargetConnections()\par
\tab if targetCharacterConn then\par
\tab\tab pcall(function() targetCharacterConn:Disconnect() end)\par
\tab\tab targetCharacterConn = nil\par
\tab end\par
\tab if targetHumanoidDiedConn then\par
\tab\tab pcall(function() targetHumanoidDiedConn:Disconnect() end)\par
\tab\tab targetHumanoidDiedConn = nil\par
\tab end\par
end\par
\par
-- Toggle lock\par
Lock.MouseButton1Click:Connect(function()\par
\tab if not LockedPlayer then return end\par
\tab -- If target dead, do not enable lock; instead auto-off\par
\tab if not playerIsAlive(LockedPlayer) then\par
\tab\tab IsLocked = false\par
\tab\tab Lock.Text = "Lock: OFF"\par
\tab\tab Lock.BackgroundColor3 = originalColor\par
\tab\tab safeDestroy(SafePart)\par
\tab\tab SafePart = nil\par
\tab\tab return\par
\tab end\par
\par
\tab IsLocked = not IsLocked\par
\tab Lock.Text = "Lock: " .. (IsLocked and "ON" or "OFF")\par
\tab Lock.BackgroundColor3 = IsLocked and Color3.fromRGB(0, 130, 0) or originalColor\par
\par
\tab local myChar = LocalPlayer.Character\par
\tab local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")\par
\tab if myHum then\par
\tab\tab myHum.PlatformStand = IsLocked\par
\tab end\par
\par
\tab -- Cleanup safe part when unlocking + reset velocity\par
\tab if not IsLocked and SafePart then\par
\tab\tab safeDestroy(SafePart)\par
\tab\tab SafePart = nil\par
\tab\tab local myChar = LocalPlayer.Character\par
\tab\tab local root = myChar and myChar:FindFirstChild("HumanoidRootPart")\par
\tab\tab if root then\par
\tab\tab\tab root.AssemblyLinearVelocity = Vector3.zero\par
\tab\tab\tab root.AssemblyAngularVelocity = Vector3.zero\par
\tab\tab end\par
\tab end\par
end)\par
\par
-- When the local player respawns, re-apply PlatformStand if lock is still active\par
LocalPlayer.CharacterAdded:Connect(function(char)\par
\tab local hum = char:WaitForChild("Humanoid", 5)\par
\tab if not hum then return end\par
\tab if IsLocked and LockedPlayer and playerIsAlive(LockedPlayer) then\par
\tab\tab task.delay(0.3, function()\par
\tab\tab\tab if hum and hum.Parent then\par
\tab\tab\tab\tab hum.PlatformStand = true\par
\tab\tab\tab end\par
\tab\tab end)\par
\tab else\par
\tab\tab task.delay(0.15, function()\par
\tab\tab\tab if hum and hum.Parent then\par
\tab\tab\tab\tab hum.PlatformStand = false\par
\tab\tab\tab end\par
\tab\tab end)\par
\tab end\par
end)\par
\par
PlayersService.PlayerRemoving:Connect(function(plr)\par
\tab if LockedPlayer == plr then\par
\tab\tab IsLocked = false\par
\tab\tab Lock.Text = "Lock: OFF"\par
\tab\tab Lock.BackgroundColor3 = originalColor\par
\tab\tab safeDestroy(SafePart)\par
\tab\tab SafePart = nil\par
\tab end\par
end)\par
\par
-- ==========================\par
-- BIND TARGET CHARACTER\par
-- ==========================\par
local function bindTargetCharacter(plr)\par
\tab clearTargetConnections()\par
\tab if not plr then return end\par
\par
\tab local function onCharacter(char)\par
\tab\tab if targetHumanoidDiedConn then\par
\tab\tab\tab pcall(function() targetHumanoidDiedConn:Disconnect() end)\par
\tab\tab\tab targetHumanoidDiedConn = nil\par
\tab\tab end\par
\par
\tab\tab local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)\par
\tab\tab if not hum then return end\par
\par
\tab\tab targetHumanoidDiedConn = hum.Died:Connect(function()\par
\tab\tab\tab if IsLocked and LockedPlayer == plr then\par
\tab\tab\tab\tab IsLocked = false\par
\tab\tab\tab\tab Lock.Text = "Lock : OFF"\par
\tab\tab\tab\tab Lock.BackgroundColor3 = originalColor\par
\par
\tab\tab\tab\tab local myChar = LocalPlayer.Character\par
\tab\tab\tab\tab local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")\par
\tab\tab\tab\tab if myHum then\par
\tab\tab\tab\tab\tab pcall(function()\par
\tab\tab\tab\tab\tab\tab myHum.PlatformStand = false\par
\tab\tab\tab\tab\tab\tab task.delay(0.1, function()\par
\tab\tab\tab\tab\tab\tab\tab if myHum and myHum.Parent then\par
\tab\tab\tab\tab\tab\tab\tab\tab myHum.PlatformStand = false\par
\tab\tab\tab\tab\tab\tab\tab end\par
\tab\tab\tab\tab\tab\tab end)\par
\par
\tab\tab\tab\tab\tab\tab local root = myChar:FindFirstChild("HumanoidRootPart")\par
\tab\tab\tab\tab\tab\tab if root then\par
\tab\tab\tab\tab\tab\tab\tab root.AssemblyLinearVelocity = Vector3.zero\par
\tab\tab\tab\tab\tab\tab\tab root.AssemblyAngularVelocity = Vector3.zero\par
\tab\tab\tab\tab\tab\tab end\par
\tab\tab\tab\tab\tab end)\par
\tab\tab\tab\tab end\par
\par
\tab\tab\tab\tab safeDestroy(SafePart)\par
\tab\tab\tab\tab SafePart = nil\par
\tab\tab\tab\tab LockedPlayer = nil\par
\tab\tab\tab\tab SelectedLabel.Text = "Selected: None"\par
\tab\tab\tab\tab clearTargetConnections()\par
\tab\tab\tab end\par
\tab\tab end)\par
\tab end\par
\par
\tab targetCharacterConn = plr.CharacterAdded:Connect(function(newChar)\par
\tab\tab onCharacter(newChar)\par
\tab end)\par
\par
\tab if plr.Character then\par
\tab\tab onCharacter(plr.Character)\par
\tab end\par
end\par
\par
-- compute behind\par
local function computeBehindPosition(rootPart)\par
\tab local rootCFrame = rootPart.CFrame\par
\tab local forwardDirection = rootCFrame.LookVector\par
\tab return Vector3.new(rootPart.Position.X, rootPart.Position.Y + VERTICAL_OFFSET, rootPart.Position.Z) - forwardDirection * FOLLOW_DISTANCE\par
end\par
\par
-- Teleport Button\par
Teleport.MouseButton1Click:Connect(function()\par
\tab if LockedPlayer and LockedPlayer.Character then\par
\tab\tab local targetCharacter = LockedPlayer.Character\par
\tab\tab local myCharacter = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()\par
\tab\tab local myHumanoidRootPart = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")\par
\par
\tab\tab if targetCharacter and myHumanoidRootPart then\par
\tab\tab\tab local targetHead = targetCharacter:FindFirstChild("Head")\par
\tab\tab\tab local teleportPosition = targetHead \par
\tab\tab\tab\tab and (targetHead.Position + Vector3.new(0, 2, 0)) \par
\tab\tab\tab\tab or (targetCharacter:FindFirstChild("HumanoidRootPart") and targetCharacter.HumanoidRootPart.Position + Vector3.new(0, 3, 0))\par
\par
\tab\tab\tab if teleportPosition then\par
\tab\tab\tab\tab myHumanoidRootPart.CFrame = CFrame.new(teleportPosition)\par
\tab\tab\tab end\par
\tab\tab end\par
\tab end\par
end)\par
\par
-- FOLLOW\par
RunService.RenderStepped:Connect(function(dt)\par
\tab if IsLocked and (not LockedPlayer or not playerIsAlive(LockedPlayer)) then\par
\tab\tab IsLocked = false\par
\tab\tab Lock.Text = "Lock : OFF"\par
\tab\tab Lock.BackgroundColor3 = originalColor\par
\tab\tab safeDestroy(SafePart)\par
\tab\tab SafePart = nil\par
\tab\tab clearTargetConnections()\par
\tab\tab LockedPlayer = nil\par
\tab\tab SelectedLabel.Text = "Selected: None"\par
\tab\tab return\par
\tab end\par
\par
\tab if IsLocked and LockedPlayer and LockedPlayer.Character and not IsRetreating then\par
\tab\tab local targetRoot = LockedPlayer.Character:FindFirstChild("HumanoidRootPart")\par
\tab\tab local myChar = LocalPlayer.Character\par
\tab\tab local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")\par
\par
\tab\tab if targetRoot and myRoot then\par
\tab\tab\tab local newPos = myRoot.Position:Lerp(\par
\tab\tab\tab\tab computeBehindPosition(targetRoot),\par
\tab\tab\tab\tab math.clamp(FOLLOW_SPEED * dt, 0, 1)\par
\tab\tab\tab )\par
\tab\tab\tab myRoot.CFrame = CFrame.lookAt(newPos, targetRoot.Position)\par
\tab\tab\tab myRoot.AssemblyLinearVelocity = Vector3.zero\par
\tab\tab\tab myRoot.AssemblyAngularVelocity = Vector3.zero\par
\tab\tab end\par
\tab end\par
end)\par
\par
RunService.Heartbeat:Connect(function()\par
\tab local MyChar = LocalPlayer.Character\par
\tab if not MyChar then return end\par
\tab local hum = MyChar:FindFirstChildOfClass("Humanoid")\par
\tab local root = MyChar:FindFirstChild("HumanoidRootPart")\par
\tab if not (hum and root) or not LockedPlayer or not LockedPlayer.Character then return end\par
\tab if not IsLocked then return end\par
\par
\tab local HealthRatio = hum.Health / hum.MaxHealth\par
\tab local TargetRoot = LockedPlayer.Character:FindFirstChild("HumanoidRootPart")\par
\par
\tab if HealthRatio <= HEALTH_LOW then\par
\tab\tab IsRetreating = true\par
\par
\tab\tab local riseSpeed = 200\par
\tab\tab root.CFrame = root.CFrame + Vector3.new(0, riseSpeed, 0)\par
\par
\tab elseif IsRetreating and HealthRatio >= HEALTH_RECOVER then\par
\tab\tab IsRetreating = false\par
\par
\tab\tab if TargetRoot then\par
\tab\tab\tab local behindPos = TargetRoot.Position - TargetRoot.CFrame.LookVector * FOLLOW_DISTANCE\par
\tab\tab\tab behindPos = behindPos + Vector3.new(0, VERTICAL_OFFSET, 0)\par
\par
\tab\tab\tab root.CFrame = CFrame.new(behindPos, TargetRoot.Position)\par
\tab\tab end\par
\tab end\par
end)\par
\par
-- ==========================\par
-- UPDATE PLAYER LIST\par
-- ==========================\par
local function UpdatePlayerList()\par
\tab for _, childObject in ipairs(scrollFrame:GetChildren()) do\par
\tab\tab if childObject:IsA("TextButton") then\par
\tab\tab\tab childObject:Destroy()\par
\tab\tab end\par
\tab end\par
\tab local allPlayers = PlayersService:GetPlayers()\par
\tab if #allPlayers <= 1 then\par
\tab\tab Create("TextButton", \{\par
\tab\tab\tab Size = UDim2.new(1, -5, 0, 40),\par
\tab\tab\tab Text = "No other players online",\par
\tab\tab\tab TextScaled = true,\par
\tab\tab\tab TextColor3 = Color3.new(1,1,1),\par
\tab\tab\tab BackgroundTransparency = 1,\par
\tab\tab\tab ZIndex = 9002,\par
\tab\tab\tab Parent = scrollFrame\par
\tab\tab\})\par
\tab\tab return\par
\tab end\par
\tab for _, playerInstance in ipairs(allPlayers) do\par
\tab\tab if playerInstance ~= LocalPlayer then\par
\tab\tab\tab local playerButton = Create("TextButton", \{\par
\tab\tab\tab\tab Size = UDim2.new(1, -5, 0, 40),\par
\tab\tab\tab\tab Text = playerInstance.Name,\par
\tab\tab\tab\tab TextScaled = true,\par
\tab\tab\tab\tab TextColor3 = Color3.new(0.7, 0.7, 0.7),\par
\tab\tab\tab\tab Font = Enum.Font.Arcade,\par
\tab\tab\tab\tab BackgroundColor3 = Color3.fromRGB(40, 40, 40),\par
\tab\tab\tab\tab BorderSizePixel = 0,\par
\tab\tab\tab\tab ZIndex = 9002,\par
\tab\tab\tab\tab Parent = scrollFrame\par
\tab\tab\tab\})\par
\tab\tab\tab Create("UICorner", \{CornerRadius = UDim.new(0, 6), Parent = playerButton\})\par
\par
\tab\tab\tab playerButton.MouseButton1Click:Connect(function()\par
\tab\tab\tab\tab LockedPlayer = playerInstance\par
\tab\tab\tab\tab SelectedLabel.Text = playerInstance.Name\par
\tab\tab\tab\tab bindTargetCharacter(LockedPlayer)\par
\tab\tab\tab end)\par
\tab\tab end\par
\tab end\par
end\par
\par
Refresh.MouseButton1Click:Connect(UpdatePlayerList)\par
UpdatePlayerList()\par
\par
PlayersService.PlayerRemoving:Connect(function(plr)\par
\tab if plr == LocalPlayer and SafePart then\par
\tab\tab safeDestroy(SafePart)\par
\tab end\par
end)\par
\par
RunService.RenderStepped:Connect(function()\par
\tab if not IsLocked then\par
\tab\tab local char = LocalPlayer.Character\par
\tab\tab local hum = char and char:FindFirstChildOfClass("Humanoid")\par
\tab\tab if hum and hum.PlatformStand then\par
\tab\tab\tab hum.PlatformStand = false\par
\tab\tab end\par
\tab end\par
end)\lang17\par
}
 