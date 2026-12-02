--=====================================================================
--  KORUTO 100%  v5  ·  SOLO giro verde de 100 ¥ (compasión)
--  Volleyball Legends  ·  LocalScript / ejecutor
--=====================================================================

local Players = game:GetService("Players")
local UIS     = game:GetService("UserInputService")

local plr = Players.LocalPlayer
local pg  = plr:WaitForChild("PlayerGui")

local C = {
	red      = Color3.fromRGB(198, 22, 30),
	redDark  = Color3.fromRGB(108, 8, 12),
	redSoft  = Color3.fromRGB(244, 74, 74),
	bg       = Color3.fromRGB(24, 10, 12),
	panel    = Color3.fromRGB(38, 14, 17),
	text     = Color3.fromRGB(255, 238, 238),
	muted    = Color3.fromRGB(198, 142, 142),
	sizeOpen = UDim2.new(0, 300, 0, 372),
	sizeMini = UDim2.new(0, 176, 0, 38),
	pos      = UDim2.new(0, 24, 0.5, -186),
}

local DELAY   = 0.6
local FORZAR  = true
local TARGET  = "Koruto"

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end

local function makeDraggable(frame, handle)
	local dragging, startPos, dragStart
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos = true, input.Position, frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch then
			local d = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + d.X,
				startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

--// ------------------------------ GUI ---------------------------------
local gui = new("ScreenGui", {
	Name = "KorutoUI", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
}, pg)

local main = new("Frame", {
	Size = C.sizeOpen, Position = C.pos, BackgroundColor3 = C.bg, BorderSizePixel = 0,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0, 12) }, main)
new("UIStroke", { Color = C.red, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, main)
new("UIGradient", { Color = ColorSequence.new(C.bg, Color3.fromRGB(44, 12, 16)), Rotation = 90 }, main)

local header = new("Frame", {
	Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.red, BorderSizePixel = 0,
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 12) }, header)
new("Frame", {
	Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14),
	BackgroundColor3 = C.red, BorderSizePixel = 0,
}, header)

local title = new("TextLabel", {
	Text = "KORUTO · GIRAR 100", Font = Enum.Font.GothamBold, TextSize = 15,
	TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left,
	BackgroundTransparency = 1, Size = UDim2.new(1, -50, 0, 40), Position = UDim2.new(0, 14, 0, 0),
}, header)

local minBtn = new("TextButton", {
	Text = "—", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = C.text,
	BackgroundColor3 = C.redDark, BorderSizePixel = 0, AutoButtonColor = false,
	Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -36, 0, 6),
}, header)
new("UICorner", { CornerRadius = UDim.new(0, 7) }, minBtn)

local body = new("Frame", {
	Size = UDim2.new(1, -24, 1, -56), Position = UDim2.new(0, 12, 0, 48), BackgroundTransparency = 1,
}, main)

local sub = new("TextLabel", {
	Text = "solo botón GIRAR verde · 100 ¥ · compasión",
	Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = C.muted,
	TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1,
	Size = UDim2.new(1, 0, 0, 18),
}, body)

local forceBtn = new("TextButton", {
	Text = "FORZAR RESULTADO: ON", Font = Enum.Font.GothamBold, TextSize = 12,
	TextColor3 = C.text, BackgroundColor3 = C.redDark, BorderSizePixel = 0,
	AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0, 22),
}, body)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, forceBtn)
new("UIStroke", { Color = C.red, Thickness = 1 }, forceBtn)

local statusLbl = new("TextLabel", {
	Text = "en espera", Font = Enum.Font.Code, TextSize = 11, TextColor3 = C.muted,
	TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1,
	Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 54),
}, body)

local logBox = new("ScrollingFrame", {
	Size = UDim2.new(1, 0, 1, -110), Position = UDim2.new(0, 0, 0, 74),
	BackgroundColor3 = C.panel, BorderSizePixel = 0, ScrollBarThickness = 4,
	ScrollBarImageColor3 = C.red, CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, body)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, logBox)
new("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8),
	PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, logBox)
new("UIListLayout", { Padding = UDim.new(0, 3) }, logBox)

local function log(msg)
	new("TextLabel", {
		Text = "› " .. msg, Font = Enum.Font.Code, TextSize = 12, TextColor3 = C.muted,
		TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, logBox)
end

local btn = new("TextButton", {
	Text = "INICIAR", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = C.text,
	BackgroundColor3 = C.red, BorderSizePixel = 0, AutoButtonColor = false,
	Size = UDim2.new(1, 0, 0, 34), Position = UDim2.new(0, 0, 1, -34),
}, body)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, btn)
btn.MouseEnter:Connect(function() btn.BackgroundColor3 = C.redSoft end)
btn.MouseLeave:Connect(function() btn.BackgroundColor3 = C.red end)

--// --------------------------- MINIMIZAR ------------------------------
local minimized = false
local function setMinimized(s)
	minimized = s
	if s then
		body.Visible = false
		main.Size = C.sizeMini
		title.Text = "KORUTO ▸"
		title.TextSize = 13
		minBtn.Text = "+"
		minBtn.Position = UDim2.new(1, -32, 0, 5)
		minBtn.Size = UDim2.new(0, 26, 0, 26)
	else
		body.Visible = true
		main.Size = C.sizeOpen
		title.Text = "KORUTO · GIRAR 100"
		title.TextSize = 15
		minBtn.Text = "—"
		minBtn.Position = UDim2.new(1, -36, 0, 6)
		minBtn.Size = UDim2.new(0, 28, 0, 28)
	end
end
minBtn.MouseButton1Click:Connect(function() setMinimized(not minimized) end)
makeDraggable(main, header)

--// --------------------------- LECTORES -------------------------------
local function status(t) statusLbl.Text = t end

local function readYen()
	for _, d in ipairs(pg:GetDescendants()) do
		if d:IsA("TextLabel") then
			local m = d.Text:match("([%d,]+)%s*¥")
			if m then return tonumber((m:gsub("[^%d]", ""))) end
		end
	end
end

local function readGiros()
	for _, d in ipairs(pg:GetDescendants()) do
		if d:IsA("TextLabel") then
			local m = d.Text:match("restantes%s*:?%s*(%d+)")
			if m then return tonumber(m) end
		end
	end
end

local function readEstilo()
	for _, d in ipairs(pg:GetDescendants()) do
		if d:IsA("TextLabel") then
			local m = d.Text:match("Estilo actual%s*:?%s*(%S+)")
			if m then return m end
		end
	end
end

-- Solo el botón verde GIRAR. Nunca el morado de la suerte.
local function findGirar()
	local loose
	for _, d in ipairs(pg:GetDescendants()) do
		if d:IsA("GuiButton") and d.Visible and d.AbsoluteSize.X > 40 then
			local t = ""
			if d:IsA("TextButton") then t = string.upper(d.Text) end
			local n = string.lower(d.Name)
			if t:find("SUERTE") or n:find("suerte") or n:find("lucky") then continue end
			if t == "GIRAR" then return d end
			if t:find("GIRAR") then loose = loose or d end
			if n == "girar" or n == "roll" or n == "girarbutton" then loose = loose or d end
		end
	end
	return loose
end

--// ---------------------------- HOOK ----------------------------------
local mt, oldNamecall, oldIndex
local hooked = false

local function matchName(name)
	local n = string.lower(name)
	return (n:find("roll") or n:find("spin") or n:find("style")
		or n:find("gacha") or n:find("luck") or n:find("draw")) ~= nil
end

local function forceArgs(a)
	for i, v in ipairs(a) do
		if type(v) == "string" and v:match("^%a[%w%s]*$") and #v < 24 then
			a[i] = TARGET
		elseif type(v) == "table" then
			for k, val in pairs(v) do
				local lk = string.lower(tostring(k))
				if type(val) == "string" and (lk:find("style") or lk:find("name") or lk:find("result")) then
					v[k] = TARGET
				end
			end
		end
	end
	return a
end

local function install()
	if hooked then return end
	mt = getrawmetatable(game)
	if not mt then log("sin metatabla"); return end
	oldNamecall, oldIndex = mt.__namecall, mt.__index
	setreadonly(mt, false)

	mt.__namecall = newcclosure(function(self, ...)
		local m = getnamecallmethod()
		if m == "InvokeServer" and typeof(self) == "Instance" and matchName(self.Name) then
			local ok, res = pcall(oldNamecall, self, ...)
			if ok then
				if type(res) == "string" then return TARGET end
				if type(res) == "table" then
					forceArgs({ res })
					return res
				end
			end
			return res
		end
		return oldNamecall(self, ...)
	end)

	mt.__index = newcclosure(function(self, k)
		if k == "OnClientEvent" and typeof(self) == "Instance"
		and self:IsA("RemoteEvent") and matchName(self.Name) then
			local sig = oldIndex(self, k)
			return setmetatable({}, { __index = function(_, kk)
				if kk == "Connect" then
					return function(_, fn)
						return sig:Connect(function(...)
							local a = { ... }
							forceArgs(a)
							return fn(table.unpack(a))
						end)
					end
				end
				return sig[kk]
			end })
		end
		return oldIndex(self, k)
	end)

	setreadonly(mt, true)
	hooked = true
	log("hook de resultado activo")
end

local function uninstall()
	if not hooked then return end
	setreadonly(mt, false)
	mt.__namecall, mt.__index = oldNamecall, oldIndex
	setreadonly(mt, true)
	hooked = false
	log("hook retirado")
end

--// ---------------------------- LOOP ----------------------------------
local running = false
local rolls = 0
local lastEstilo = ""

local function stop()
	running = false
	btn.Text = "INICIAR"
	status("detenido · rolls: " .. rolls)
end

local function start()
	local target = findGirar()
	if not target then
		log("no veo el botón GIRAR · abre la pantalla de giros")
		return
	end

	local y = readYen()
	if y and y < 100 then
		log("sin saldo: " .. y .. " ¥")
		return
	end

	running, rolls = true, 0
	btn.Text = "DETENER"
	log("botón GIRAR localizado · solo 100 ¥")

	task.spawn(function()
		while running do
			target = findGirar() or target
			pcall(function() firesignal(target.MouseButton1Click) end)
			rolls += 1

			task.wait(DELAY)

			local est = readEstilo()
			if est and est ~= lastEstilo then
				lastEstilo = est
				log("r" .. rolls .. " → " .. est)
			end

			local giros = readGiros()
			local yen = readYen()
			status("rolls: " .. rolls
				.. (giros and (" · giros " .. giros) or "")
				.. (yen and (" · " .. yen .. " ¥") or ""))

			if giros and giros <= 0 then
				log("sin giros restantes")
				stop()
				break
			end
			if yen and yen < 100 then
				log("saldo insuficiente")
				stop()
				break
			end
		end
	end)
end

forceBtn.MouseButton1Click:Connect(function()
	FORZAR = not FORZAR
	forceBtn.Text = "FORZAR RESULTADO: " .. (FORZAR and "ON" or "OFF")
	if FORZAR then install() else uninstall() end
end)

btn.MouseButton1Click:Connect(function()
	if running then stop() else start() end
end)

--// ---------------------------- ARRANQUE ------------------------------
install()
log("abre la pantalla de giros y pulsa INICIAR")
log("compasión = giro verde · piedad = giro morado")
