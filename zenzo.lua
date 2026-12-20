-- ZENZO HUB - Murder Mystery 2 (Auto-Grab Gun Added)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local function getGuiParent()
	local ok, g = pcall(function()
		return gethui and gethui()
	end)
	if ok and g then return g end
	return player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui")
end

local rootGui = getGuiParent()
if rootGui:FindFirstChild("ZenzoMM2Stable") then
	pcall(function() rootGui.ZenzoMM2Stable:Destroy() end)
end

local gui = Instance.new("ScreenGui")
gui.Name = "ZenzoMM2Stable"
gui.ResetOnSpawn = false
gui.Parent = rootGui

-- ปุ่ม Z
local zBtn = Instance.new("TextButton")
zBtn.Size = UDim2.new(0, 44, 0, 44)
zBtn.Position = UDim2.new(0.02, 0, 0.2, 0)
zBtn.BackgroundColor3 = Color3.fromRGB(242, 244, 248)
zBtn.Text = "Z"
zBtn.TextColor3 = Color3.fromRGB(10, 10, 10)
zBtn.Font = Enum.Font.GothamBlack
zBtn.TextSize = 20
zBtn.Active = true
zBtn.Draggable = true
zBtn.Parent = gui
Instance.new("UICorner", zBtn).CornerRadius = UDim.new(1, 0)

-- ปุ่มล็อคเป้าแยกบนหน้าจอ
local lockBtn = Instance.new("TextButton")
lockBtn.Size = UDim2.new(0, 114, 0, 40)
lockBtn.Position = UDim2.new(0.78, 0, 0.45, 0)
lockBtn.BackgroundColor3 = Color3.fromRGB(245, 247, 250)
lockBtn.Text = "🎯 LOCK: OFF"
lockBtn.TextColor3 = Color3.fromRGB(10, 10, 10)
lockBtn.Font = Enum.Font.GothamBlack
lockBtn.TextSize = 12
lockBtn.Visible = false
lockBtn.Active = true
lockBtn.Draggable = true
lockBtn.Parent = gui
Instance.new("UICorner", lockBtn).CornerRadius = UDim.new(0, 10)

-- กรอบหลักโทนขาวจาง ๆ ตัวอักษรดำ
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 244, 0, 405)
frame.Position = UDim2.new(0.08, 0, 0.14, 0)
frame.BackgroundColor3 = Color3.fromRGB(246, 248, 252)
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Active = true
frame.Draggable = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local emojiBox = Instance.new("Frame")
emojiBox.Size = UDim2.new(1, 0, 1, 0)
emojiBox.BackgroundTransparency = 1
emojiBox.ZIndex = 1
emojiBox.Parent = frame

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, 0, 1, 0)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.CanvasSize = UDim2.new(0, 0, 0, 680)
scroll.ZIndex = 3
scroll.Parent = frame

zBtn.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

local hdr = Instance.new("TextLabel")
hdr.Size = UDim2.new(0.92, 0, 0, 32)
hdr.Position = UDim2.new(0.04, 0, 0, 8)
hdr.BackgroundColor3 = Color3.fromRGB(230, 235, 244)
hdr.Text = "ZENZO HUB • MM2 PRO"
hdr.TextColor3 = Color3.fromRGB(10, 10, 10)
hdr.Font = Enum.Font.GothamBlack
hdr.TextSize = 13
hdr.ZIndex = 4
hdr.Parent = scroll
Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 8)

-- เลือกผู้เล่นรายบุคคล
local targetPlr = nil
local plrIdx = 0
local targetBtn = Instance.new("TextButton")
targetBtn.Size = UDim2.new(0.92, 0, 0, 32)
targetBtn.Position = UDim2.new(0.04, 0, 0, 46)
targetBtn.BackgroundColor3 = Color3.fromRGB(236, 242, 250)
targetBtn.Text = "Target: [เลือกคนในเซิร์ฟ]"
targetBtn.TextColor3 = Color3.fromRGB(10, 10, 10)
targetBtn.Font = Enum.Font.GothamBold
targetBtn.TextSize = 11
targetBtn.ZIndex = 4
targetBtn.Parent = scroll
Instance.new("UICorner", targetBtn).CornerRadius = UDim.new(0, 8)

targetBtn.MouseButton1Click:Connect(function()
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then table.insert(list, p) end
	end
	if #list == 0 then
		targetPlr = nil
		plrIdx = 0
		targetBtn.Text = "Target: [ไม่มีคนอื่น]"
		return
	end
	plrIdx = (plrIdx % #list) + 1
	targetPlr = list[plrIdx]
	targetBtn.Text = "Target: " .. targetPlr.DisplayName
end)

Players.PlayerRemoving:Connect(function(p)
	if targetPlr == p then
		targetPlr = nil
		plrIdx = 0
		targetBtn.Text = "Target: [เลือกคนในเซิร์ฟ]"
	end
end)

local function addBtn(txt, y, isToggle, cb)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.92, 0, 0, 32)
	b.Position = UDim2.new(0.04, 0, 0, y)
	b.BackgroundColor3 = Color3.fromRGB(252, 253, 255)
	b.Text = isToggle and (txt .. " : OFF") or txt
	b.TextColor3 = Color3.fromRGB(12, 12, 12)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 11
	b.ZIndex = 4
	b.Parent = scroll
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)

	local on = false
	b.MouseButton1Click:Connect(function()
		if isToggle then
			on = not on
			b.Text = txt .. (on and " : ON" or " : OFF")
			b.BackgroundColor3 = on and Color3.fromRGB(205, 232, 255) or Color3.fromRGB(252, 253, 255)
			pcall(cb, on)
		else
			pcall(cb)
		end
	end)
	return b
end

-- อิโมจิล่วงเฉพาะในกรอบสคริปต์
local emList = { "🔪", "🔫", "🎯", "🪙" }
task.spawn(function()
	while gui.Parent do
		if frame.Visible then
			pcall(function()
				local e = Instance.new("TextLabel")
				e.Size = UDim2.new(0, 20, 0, 20)
				e.Position = UDim2.new(math.random(5, 85) / 100, 0, -0.05, 0)
				e.BackgroundTransparency = 1
				e.Text = emList[math.random(1, #emList)]
				e.TextSize = 15
				e.ZIndex = 2
				e.Parent = emojiBox

				local x0 = e.Position.X.Scale
				local spd = math.random(25, 36) / 100
				task.spawn(function()
					local t = 0
					while e.Parent and (-0.05 + t * spd) < 1.05 do
						t = t + RunService.RenderStepped:Wait()
						pcall(function()
							e.Position = UDim2.new(x0 + math.sin(t * 3) * 0.02, 0, -0.05 + t * spd, 0)
						end)
					end
					if e.Parent then pcall(function() e:Destroy() end) end
				end)
			end)
		end
		task.wait(0.5)
	end
end)

local function roleOf(p)
	local bp = p:FindFirstChildOfClass("Backpack")
	local ch = p.Character
	local function has(c, w)
		if not c then return false end
		for _, i in ipairs(c:GetChildren()) do
			if i:IsA("Tool") and string.find(string.lower(i.Name), w, 1, true) then return true end
		end
		return false
	end
	if has(bp, "knife") or has(ch, "knife") then
		return "Murderer", Color3.fromRGB(220, 38, 38)
	elseif has(bp, "gun") or has(bp, "revolver") or has(ch, "gun") or has(ch, "revolver") then
		return "Sheriff", Color3.fromRGB(37, 99, 235)
	end
	return "Innocent", Color3.fromRGB(22, 163, 74)
end

local function findRolePart(targetRole)
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character and roleOf(p) == targetRole then
			local h = p.Character:FindFirstChildOfClass("Humanoid")
			local pt = p.Character:FindFirstChild("Head") or p.Character:FindFirstChild("HumanoidRootPart")
			if h and h.Health > 0 and pt then
				return pt
			end
		end
	end
	return nil
end

local function hasGun()
	local ch = player.Character
	local bp = player:FindFirstChildOfClass("Backpack")
	local function check(container)
		if not container then return false end
		for _, i in ipairs(container:GetChildren()) do
			if i:IsA("Tool") and (string.find(string.lower(i.Name), "gun", 1, true) or string.find(string.lower(i.Name), "revolver", 1, true)) then
				return true
			end
		end
		return false
	end
	return check(ch) or check(bp)
end

local function findDroppedGun()
	local direct = workspace:FindFirstChild("GunDrop", true)
	if direct and direct:IsA("BasePart") then
		return direct
	end
	for _, v in ipairs(workspace:GetDescendants()) do
		if v:IsA("BasePart") and string.find(string.lower(v.Name), "gundrop", 1, true) then
			return v
		end
	end
	return nil
end

-- โหมดล็อกเป้า: "Murderer" / "Sheriff" / "Selected"
local lockModes = { "Murderer", "Sheriff", "Selected" }
local lockModeIdx = 1

local function getAimPart()
	local mode = lockModes[lockModeIdx]
	if mode == "Murderer" then
		return findRolePart("Murderer")
	elseif mode == "Sheriff" then
		return findRolePart("Sheriff")
	elseif mode == "Selected" and targetPlr and targetPlr.Character then
		local h = targetPlr.Character:FindFirstChildOfClass("Humanoid")
		local pt = targetPlr.Character:FindFirstChild("Head") or targetPlr.Character:FindFirstChild("HumanoidRootPart")
		if h and h.Health > 0 and pt then
			return pt
		end
	end
	return nil
end

-- สถานะฟีเจอร์หลัก
local lockMenuOpen = false
local locking = false
local runSpds = { 24, 32, 45, 60, 16 }
local runIdx = 1
local runOn = false
local flyOn = false
local coinFlyOn = false
local coinSpds = { 25, 40, 55, 75 }
local coinIdx = 2
local autoShoot = false
local autoGrabGun = false
local espOn = false
local noclipOn = false

local moveBV, moveBG

local function clearMover()
	if moveBV then pcall(function() moveBV:Destroy() end) moveBV = nil end
	if moveBG then pcall(function() moveBG:Destroy() end) moveBG = nil end
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if h then pcall(function() h.PlatformStand = false end) end
end

local function ensureMover(root)
	if not root or not root.Parent then return nil, nil end
	if not moveBV or not moveBV.Parent then
		moveBV = Instance.new("BodyVelocity")
		moveBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
		moveBV.Velocity = Vector3.zero
		moveBV.Parent = root
	end
	if not moveBG or not moveBG.Parent then
		moveBG = Instance.new("BodyGyro")
		moveBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
		moveBG.P = 9e4
		moveBG.CFrame = root.CFrame
		moveBG.Parent = root
	end
	return moveBV, moveBG
end

player.CharacterAdded:Connect(function()
	clearMover()
end)

local function refreshLockBtn()
	local tag = lockModes[lockModeIdx] == "Murderer" and "ฆาตกร"
		or (lockModes[lockModeIdx] == "Sheriff" and "นายอำเภอ" or "คนเลือก")
	lockBtn.Text = locking and ("🎯 " .. tag .. ": ON") or ("🎯 " .. tag .. ": OFF")
	lockBtn.BackgroundColor3 = locking and Color3.fromRGB(205, 232, 255) or Color3.fromRGB(245, 247, 250)
end

lockBtn.MouseButton1Click:Connect(function()
	locking = not locking
	refreshLockBtn()
end)

local cachedCoins = {}
local lastScan = 0

local function getNearestCoin(fromPos)
	local now = os.clock()
	if now - lastScan > 0.75 or #cachedCoins == 0 then
		lastScan = now
		cachedCoins = {}
		for _, v in ipairs(workspace:GetDescendants()) do
			if v:IsA("BasePart") and v.Transparency < 0.95 then
				local n = string.lower(v.Name)
				if n == "coin_server" or n == "coin" or string.find(n, "coin", 1, true) or string.find(n, "token", 1, true) then
					table.insert(cachedCoins, v)
				end
			end
		end
	end

	local bestCoin, bestDist = nil, math.huge
	for _, c in ipairs(cachedCoins) do
		if c and c.Parent and c.Transparency < 0.95 then
			local d = (c.Position - fromPos).Magnitude
			if d < bestDist then
				bestDist = d
				bestCoin = c
			end
		end
	end
	return bestCoin
end

-- ระบบทะลุ (Noclip)
RunService.Stepped:Connect(function()
	if (noclipOn or coinFlyOn) and player.Character then
		pcall(function()
			for _, part in ipairs(player.Character:GetDescendants()) do
				if part:IsA("BasePart") and part.CanCollide then
					part.CanCollide = false
				end
			end
		end)
	end
end)

-- ลูปหลักจุดเดียว (ล็อกเป้า + วิ่งเร็ว + บิน/บินเก็บเหรียญ)
RunService.RenderStepped:Connect(function()
	pcall(function()
		local ch = player.Character
		local root = ch and ch:FindFirstChild("HumanoidRootPart")
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local cam = workspace.CurrentCamera

		if runOn and hum and hum.Health > 0 and not flyOn and not coinFlyOn then
			if hum.WalkSpeed ~= runSpds[runIdx] then
				hum.WalkSpeed = runSpds[runIdx]
			end
		end

		if lockMenuOpen and locking and root and cam then
			local pt = getAimPart()
			if pt then
				cam.CFrame = CFrame.lookAt(cam.CFrame.Position, pt.Position)
				root.CFrame = CFrame.lookAt(root.Position, Vector3.new(pt.Position.X, root.Position.Y, pt.Position.Z))
			end
		end

		if coinFlyOn and root and hum and hum.Health > 0 then
			hum.PlatformStand = true
			local bv, bg = ensureMover(root)
			local coin = getNearestCoin(root.Position)
			if coin and bv and bg then
				local diff = coin.Position - root.Position
				bv.Velocity = diff.Magnitude > 1.2 and (diff.Unit * coinSpds[coinIdx]) or Vector3.zero
				bg.CFrame = CFrame.lookAt(root.Position, coin.Position)
			elseif bv then
				bv.Velocity = Vector3.zero
			end
		elseif flyOn and root and hum and hum.Health > 0 and cam then
			hum.PlatformStand = true
			local bv, bg = ensureMover(root)
			local dir = hum.MoveDirection
			if bv and bg then
				if dir.Magnitude > 0 then
					local fwd = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
					local rgt = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z)
					local v = (cam.CFrame.LookVector * dir:Dot(fwd.Magnitude > 0 and fwd.Unit or Vector3.zero))
						+ (cam.CFrame.RightVector * dir:Dot(rgt.Magnitude > 0 and rgt.Unit or Vector3.zero))
					bv.Velocity = v.Magnitude > 0 and v.Unit * 52 or Vector3.zero
				else
					bv.Velocity = Vector3.zero
				end
				bg.CFrame = cam.CFrame
			end
		else
			clearMover()
		end
	end)
end)

-- ลูปเก็บปืนอัตโนมัติ (Auto-Grab Gun)
task.spawn(function()
	while gui.Parent do
		if autoGrabGun and not hasGun() and player.Character then
			pcall(function()
				local root = player.Character:FindFirstChild("HumanoidRootPart")
				local hum = player.Character:FindFirstChildOfClass("Humanoid")
				local gunPart = findDroppedGun()
				if root and hum and hum.Health > 0 and gunPart and gunPart.Parent then
					local oldCF = root.CFrame
					root.CFrame = gunPart.CFrame + Vector3.new(0, 1.2, 0)
					task.wait(0.14)
					if root and root.Parent then
						root.CFrame = oldCF
					end
				end
			end)
		end
		task.wait(0.22)
	end
end)

-- ลูปยิงอัตโนมัติ
task.spawn(function()
	while gui.Parent do
		if autoShoot then
			pcall(function()
				local pt = getAimPart()
				local ch = player.Character
				local root = ch and ch:FindFirstChild("HumanoidRootPart")
				local cam = workspace.CurrentCamera
				if pt and root and cam then
					local gun = ch:FindFirstChildOfClass("Tool")
					if not gun and player:FindFirstChild("Backpack") then
						for _, i in ipairs(player.Backpack:GetChildren()) do
							if i:IsA("Tool") and (string.find(string.lower(i.Name), "gun", 1, true) or string.find(string.lower(i.Name), "revolver", 1, true)) then
								gun = i
								i.Parent = ch
								break
							end
						end
					end
					if gun then
						cam.CFrame = CFrame.lookAt(cam.CFrame.Position, pt.Position)
						root.CFrame = CFrame.lookAt(root.Position, Vector3.new(pt.Position.X, root.Position.Y, pt.Position.Z))
						gun:Activate()
					end
				end
			end)
		end
		task.wait(0.15)
	end
end)

-- ลูป Role ESP
task.spawn(function()
	while gui.Parent do
		if espOn then
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= player and p.Character then
					pcall(function()
						local _, col = roleOf(p)
						local hl = p.Character:FindFirstChild("ZESP") or Instance.new("Highlight")
						hl.Name = "ZESP"
						hl.FillColor = col
						hl.OutlineColor = col
						hl.FillTransparency = 0.5
						hl.Parent = p.Character
					end)
				end
			end
		end
		task.wait(0.55)
	end
end)

-- ปุ่มเลือกโหมดล็อก (ฆาตกร / นายอำเภอ / คนที่เลือก)
local modeBtn
local function modeText()
	if lockModes[lockModeIdx] == "Murderer" then
		return "🔪 โหมดล็อก: ฆาตกร"
	elseif lockModes[lockModeIdx] == "Sheriff" then
		return "🔫 โหมดล็อก: นายอำเภอ"
	else
		return "👤 โหมดล็อก: คนที่เลือก"
	end
end

modeBtn = addBtn(modeText(), 84, false, function()
	lockModeIdx = (lockModeIdx % #lockModes) + 1
	modeBtn.Text = modeText()
	refreshLockBtn()
end)

addBtn("🎯 ล็อคเป้า (ปุ่มแยก)", 122, true, function(on)
	lockMenuOpen = on
	lockBtn.Visible = on
	locking = on
	refreshLockBtn()
end)

addBtn("💥 ยิงอัตโนมัติ (Auto-Shoot)", 160, true, function(on)
	autoShoot = on
end)

addBtn("🧲 เก็บปืนอัตโนมัติ", 198, true, function(on)
	autoGrabGun = on
end)

local cSpdBtn
cSpdBtn = addBtn("⚡ ความเร็วบินเก็บเหรียญ: " .. coinSpds[coinIdx], 236, false, function()
	coinIdx = (coinIdx % #coinSpds) + 1
	cSpdBtn.Text = "⚡ ความเร็วบินเก็บเหรียญ: " .. coinSpds[coinIdx]
end)

addBtn("🪙 บินเก็บเหรียญ", 274, true, function(on)
	coinFlyOn = on
	if on then flyOn = false end
	if not on and not flyOn then clearMover() end
end)

local rSpdBtn
rSpdBtn = addBtn("⚙️ ปรับความวิ่ง: " .. runSpds[runIdx], 312, false, function()
	runIdx = (runIdx % #runSpds) + 1
	rSpdBtn.Text = "⚙️ ปรับความวิ่ง: " .. runSpds[runIdx]
end)

addBtn("🏃 วิ่งเร็วตามที่ปรับ", 350, true, function(on)
	runOn = on
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if h then h.WalkSpeed = on and runSpds[runIdx] or 16 end
end)

addBtn("🕊️ บิน (Fly)", 388, true, function(on)
	flyOn = on
	if on then coinFlyOn = false end
	if not on and not coinFlyOn then clearMover() end
end)

addBtn("⚡ วาร์ปหาคนที่เลือก", 426, false, function()
	if not targetPlr or not targetPlr.Character then return end
	local tRoot = targetPlr.Character:FindFirstChild("HumanoidRootPart")
	local mRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if tRoot and mRoot then
		mRoot.CFrame = tRoot.CFrame * CFrame.new(0, 0, 3.5)
	end
end)

addBtn("👁️ Role ESP", 464, true, function(on)
	espOn = on
	if not on then
		for _, p in ipairs(Players:GetPlayers()) do
			if p.Character and p.Character:FindFirstChild("ZESP") then
				p.Character.ZESP:Destroy()
			end
		end
	end
end)

addBtn("👻 ทะลุ (Noclip)", 502, true, function(on)
	noclipOn = on
end)
