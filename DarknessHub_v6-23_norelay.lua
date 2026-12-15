local __env = (getgenv and getgenv()) or _G
local function __DarknessMain()
__dk = function(t)
	local o = {}
	for i = 1, #t do o[i] = string.char(bit32.bxor(t[i], 93)) end
	return table.concat(o)
end
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local ReplicatedStorage, GuiService, VIM, ProximityPromptService, Workspace, PathfindingService, lp, isMobile, CFG, env, conns, alive, track, guiParent, cam, calcScale, rgb, THEMES, T, curTheme, regs, spinners, effectSpeed, effectsHidden, buildFx, refreshAll, reg, applyTheme, tr, new, paint, mkCorner, mkRound, mkStroke, mkSpinStroke, mkGrad, tween, isPointer, isMove, esc, clampToScreen, Gui, notify, Watermark, WmFps, WmPing, WmDot, WmScale, Window, WScale, FXW, FXH, FX, TabList, HeaderTitle, CloseBtn, PageHolder, fxObjs, fxStep, fxClear, fxNew
do
local TweenService = game:GetService("TweenService")
ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
GuiService = game:GetService("GuiService")
VIM = game:GetService("VirtualInputManager")
ProximityPromptService = game:GetService("ProximityPromptService")
Workspace = game:GetService("Workspace")
PathfindingService = game:GetService("PathfindingService")
lp = Players.LocalPlayer
isMobile = UIS.TouchEnabled and not UIS.KeyboardEnabled
CFG = {
	RobotFolder   = "RobosEnergia",
	BatName       = "Baseball Bat",
	RobotOffset   = CFrame.new(0, 0, 4),
	TapInterval   = 0.0005,
	CellInterval  = 0.5 / 3,
	DigInterval   = 0.5,
	DesertSpot    = CFrame.new(-31, 3, 1848),
	DigFinalSpot  = CFrame.new(3007, -1798, 2024),
	DigDesertTrip = false,
	CellPatterns  = { "celula", "cell" },
	DenjiImage    = "rbxassetid://0",
	OwnerName     = __dk({42,55,56,63,55,56,63,56}),
	OwnerUserIds  = {},
	HelperName    = __dk({57,47,60,62,40,49,56,2,48,52,53,60,42,54,111,100,108,105}),
	PanelImage    = "",
}
env = (getgenv and getgenv()) or _G
if env.__DarknessHubBanUntil and os.clock() < env.__DarknessHubBanUntil then
	warn("[DarknessHub] hub banido nesta sessao do executor (trava em getgenv). Reinicie o executor para limpar.")
	return
end
do
end
do
local GALAXY_BG_ID = "111009049921918"
local galaxyBgState = { status = nil, url = nil, kind = nil, waiters = {} }
galaxyBgResolve = function(cb)
	if galaxyBgState.status == "ok" then cb(galaxyBgState.url, galaxyBgState.kind) return end
	if galaxyBgState.status == "fail" then cb(nil) return end
	galaxyBgState.waiters[#galaxyBgState.waiters + 1] = cb
	if galaxyBgState.status == "loading" then return end
	galaxyBgState.status = "loading"
	task.spawn(function()
		local CP = game:GetService("ContentProvider")
		local candidates = {
			{ "asset", "rbxassetid://" .. GALAXY_BG_ID },
			{ "thumb", "rbxthumb://type=Asset&id=" .. GALAXY_BG_ID .. "&w=420&h=420" },
			{ "asset", "https://www.roblox.com/asset/?id=" .. GALAXY_BG_ID },
		}
		local foundUrl, foundKind
		for _, c in ipairs(candidates) do
			local probe = Instance.new("ImageLabel")
			probe.Size, probe.BackgroundTransparency, probe.ImageTransparency, probe.Image = UDim2.fromOffset(2, 2), 1, 1, c[2]
			task.spawn(function() pcall(function() CP:PreloadAsync({ probe }) end) end)
			local t0 = os.clock()
			repeat task.wait(.1) until probe.IsLoaded or os.clock() - t0 > 4
			local ok = probe.IsLoaded
			probe:Destroy()
			if ok then foundUrl, foundKind = c[2], c[1] break end
		end
		galaxyBgState.status = foundUrl and "ok" or "fail"
		galaxyBgState.url, galaxyBgState.kind = foundUrl, foundKind
		local waiters = galaxyBgState.waiters
		galaxyBgState.waiters = {}
		for _, w in ipairs(waiters) do pcall(w, foundUrl, foundKind) end
	end)
end
	function __nx7qw(m, a, b, c)
		local K = { 3941674357, 4081062985, 2328001707, 2548284527 }
		local function hs(s)
			local h = 5381
			for i = 1, #s do h = (h * 33 + s:byte(i)) % 4294967296 end
			return h
		end
		local function ls(t)
			local o = {}
			for k, v in pairs(t) do o[#o + 1] = (type(k) == "string" and v == true) and k or tostring(v) end
			table.sort(o)
			return table.concat(o, ",")
		end
		local function col(x)
			return string.format("%d.%d.%d", math.floor(x.R * 255 + .5), math.floor(x.G * 255 + .5), math.floor(x.B * 255 + .5))
		end
		local got
		if m == 1 then
			got = hs(tostring(a.OwnerName):lower() .. "|" .. tostring(a.HelperName):lower())
		elseif m == 2 then
			local sp = {}
			for i = 1, 4 do
				local s = a[i]
				sp[i] = table.concat({ tostring(s.title), tostring(s.sub), tostring(s.icon), tostring(s.flag), tostring(s.hole), tostring(s.fixedScale), col(s.a), col(s.b), col(s.top), col(s.bottom) }, "~")
			end
			got = hs(ls(a[1].names) .. "|" .. ls(a[2].names) .. "|" .. ls(b) .. "|" .. tostring((c(__dk({42,55,56,63,55,56,63,56})))) .. tostring((c(__dk({49,52,43,2,50,54,36,63,111,108,111,101})))) .. tostring((c("x"))) .. "|" .. table.concat(sp, "^"))
		elseif m == 3 then
			local real = lp
			local okp, res = pcall(function()
				local parts, mx = {}, {}
				for _, th in ipairs(a) do
					parts[#parts + 1] = table.concat({ th.n, th.fx, th.fxName, tostring(th.exclusive), col(th.a), col(th.b), col(th.bg), col(th.panel), col(th.item), col(th.text), col(th.dim) }, "~")
				end
				for _, nm in ipairs({ __dk({42,55,56,63,55,56,63,56}), __dk({49,52,43,2,50,54,36,63,111,108,111,101}), __dk({49,52,43,2,50,54,36,54,111,108,111,101}), __dk({48,60,62,60,44,40,52,41,50,48,56,46,46,52,107}), __dk({57,47,60,62,40,49,56,2,48,52,53,60,42,54,111,100,108,105}), "zzz_x" }) do
					lp = { Name = nm }
					for _, th in ipairs(a) do mx[#mx + 1] = b(th) and "1" or "0" end
				end
				return hs(table.concat(parts, "^") .. "#" .. table.concat(mx))
			end)
			lp = real
			if not okp then return true end
			got = res
		else
			got = hs(tostring(a.Name) .. "|" .. tostring(b.Text))
		end
		if got ~= bit32.bxor(0x5A5A5A5A, K[m]) then
			warn("[DarknessHub] verificacao de integridade falhou (modo " .. tostring(m) .. ")")
			env.__DarknessHubBanUntil = math.huge
			return false
		end
		return true
	end
end
do local __okA, __rA = pcall(__nx7qw, 1, CFG) if __okA and __rA == false then return end end
if env.__DarknessHub then pcall(function() env.__DarknessHub() end) end
conns, alive = {}, true
function track(c) conns[#conns + 1] = c return c end
function guiParent()
	local ok, h = pcall(function() return gethui and gethui() end)
	if ok and h then return h end
	if pcall(function() return CoreGui.Name end) then return CoreGui end
	return lp:WaitForChild("PlayerGui")
end
for _, n in ipairs({ "DarknessHub", "DarknessPainel" }) do
	local old = guiParent():FindFirstChild(n)
	if old then pcall(function() old:Destroy() end) end
end
function cam() return Workspace.CurrentCamera end
function calcScale()
	local vp = cam().ViewportSize
	return math.clamp(math.min(vp.X / 640, vp.Y / 420), 0.6, 1.15)
end
function rgb(r, g, b) return Color3.fromRGB(r, g, b) end
THEMES = {
	{ n = "Matrix", fx = "matrix", fxName = "3D Digital Rain", bg = rgb(1, 7, 4), panel = rgb(3, 18, 10), item = rgb(6, 29, 15), a = rgb(0, 255, 105), b = rgb(0, 105, 48), text = rgb(218, 255, 229), dim = rgb(80, 170, 115) },
	{ n = "Galaxy", fx = "galaxy", fxName = "Deep Space Nebula", bg = rgb(3, 2, 13), panel = rgb(10, 7, 30), item = rgb(18, 13, 48), a = rgb(115, 175, 255), b = rgb(220, 105, 255), text = rgb(240, 240, 255), dim = rgb(135, 135, 195), exclusive = "galaxy" },
	{ n = "Blackhole", fx = "gargantua", fxName = "Accretion Disk & Event Horizon", bg = rgb(3, 2, 3), panel = rgb(14, 8, 8), item = rgb(25, 13, 12), a = rgb(255, 145, 65), b = rgb(255, 205, 125), text = rgb(255, 240, 225), dim = rgb(170, 125, 105) },
	{ n = "Halloween", fx = "halloween", fxName = "Haunted Night & Floating Embers", bg = rgb(13, 5, 18), panel = rgb(28, 10, 27), item = rgb(43, 15, 35), a = rgb(255, 112, 25), b = rgb(150, 55, 220), text = rgb(255, 232, 215), dim = rgb(175, 120, 155), exclusive = "halloween" },
	{ n = "Christmas", fx = "christmas", fxName = "Winter Lights & Falling Snow", bg = rgb(7, 19, 27), panel = rgb(10, 35, 43), item = rgb(15, 49, 55), a = rgb(225, 45, 65), b = rgb(55, 205, 130), text = rgb(245, 255, 250), dim = rgb(130, 180, 170) },
	{ n = "Brazil", fx = "brazil", fxName = "Brazilian Flag & Celebration", bg = rgb(2, 24, 15), panel = rgb(5, 48, 29), item = rgb(8, 65, 36), a = rgb(255, 218, 35), b = rgb(35, 155, 80), text = rgb(255, 250, 220), dim = rgb(145, 205, 150), exclusive = "brazil", brazilTag = true },
{ n = "EUA", fx = "usa", fxName = "Stars, Stripes & Fireworks", bg = rgb(4, 9, 24), panel = rgb(8, 20, 50), item = rgb(12, 30, 70), a = rgb(235, 55, 85), b = rgb(70, 130, 255), text = rgb(245, 248, 255), dim = rgb(150, 170, 210), exclusive = "eua" },
	{ n = "Admin", fx = "admin", fxName = "Blood Rain & Crimson Pulse", bg = rgb(9, 0, 1), panel = rgb(34, 2, 5), item = rgb(58, 5, 10), a = rgb(214, 14, 28), b = rgb(130, 0, 12), text = rgb(255, 226, 224), dim = rgb(178, 98, 100), exclusive = "admin" },
}
function canUseTheme(th)
	if not th or not th.exclusive then return true end
	if th.exclusive == "admin" then
		local u = string.lower(tostring(lp and lp.Name or ""))
		return u == __dk({42,55,56,63,55,56,63,56}) or u == __dk({49,52,43,2,50,54,36,63,111,108,111,101}) or u == __dk({40,57,47,60,42,48,51,36,2,109})
	end
	local username = string.lower(tostring(lp and lp.Name or ""))
	if th.exclusive == "galaxy" then
		return username == __dk({42,55,56,63,55,56,63,56}) or username == __dk({48,60,62,60,44,40,52,41,50,48,56,46,46,52,107}) or username == __dk({57,47,60,62,40,49,56,2,48,52,53,60,42,54,111,100,108,105})
	elseif th.exclusive == "brazil" then
		return username == __dk({42,55,56,63,55,56,63,56}) or username == __dk({48,60,62,60,44,40,52,41,50,48,56,46,46,52,107}) or username == __dk({57,47,60,62,40,49,56,2,48,52,53,60,42,54,111,100,108,105})
	elseif th.exclusive == "halloween" then
		return username == __dk({42,55,56,63,55,56,63,56})
elseif th.exclusive == "eua" then
	return username == __dk({42,55,56,63,55,56,63,56})
	end
	return false
end
T, curTheme, regs, spinners = {}, nil, {}, {}
local effectSpeeds = { Matrix = 105, Galaxy = 28, Blackhole = 18, Halloween = 30, Christmas = 22, Brazil = 38, EUA = 36, Admin = 26 }
effectSpeed = 70
effectsHidden = false
function refreshAll() for _, f in ipairs(regs) do pcall(f) end end
function reg(f) regs[#regs + 1] = f pcall(f) end
function applyTheme(th)
	if th and not canUseTheme(th) then
		return false
	end
	curTheme = th
	effectSpeed = effectSpeeds[th.n] or 70
	for k, v in pairs(th) do T[k] = v end
	T.off = th.item:Lerp(th.text, 0.18)
	T.line = th.item:Lerp(th.a, 0.35)
	T.hov = th.item:Lerp(th.text, 0.08)
	refreshAll()
	if buildFx then buildFx(th) end
	return true
end
applyTheme(THEMES[1])
do local ok3, r3 = pcall(__nx7qw, 3, THEMES, canUseTheme) if ok3 and r3 == false then return end end
local LocalizationService = game:GetService("LocalizationService")
local function getRobloxLocale()
	local ok, locale = pcall(function() return LocalizationService.RobloxLocaleId end)
	if ok and type(locale) == "string" and locale ~= "" then return locale:lower() end
	local okPlayer, playerLocale = pcall(function() return lp.LocaleId end)
	if okPlayer and type(playerLocale) == "string" then return playerLocale:lower() end
	return "en-us"
end
local ROBLOX_LOCALE = getRobloxLocale()
local HUB_ENGLISH = ROBLOX_LOCALE:sub(1, 2) == "en"
local UI_EN = {
	["Farm"] = "Farm", ["Events"] = "Events", ["PvP"] = "PvP", ["Speed"] = "Speed", ["Info"] = "Info",
	["Alvo: "] = "Target: ", ["Base: "] = "Base: ",
	["Automacao"] = "Automation", ["Creditos"] = "Credits", ["World Event"] = "World Event",
	["Coletar Celulas"] = "Collect Cells", ["Farm Robot"] = "Farm Robot",
	["Coletar Celulas"] = "Collect Cells", ["Ativar Speed"] = "Enable Speed",
	["Priorizar Rarity"] = "Prioritize Rarity", ["Diblar"] = "Dodge Players",
	["AREAS DO AUTO PACK"] = "AUTO PACK / AREA",
	["Selecione varias areas: o ciclo passa por cada uma e repete. All procura o pacote mais proximo."] = "Select one area: the farm stays on it. All searches for the nearest pack.",
	["Metodos: Hold 0  |  Reativar prompt  |  Atributos cooldown  |  Fallback automatico"] = "Methods: Hold 0 | Reactivate prompt | Cooldown attributes | Automatic fallback",
	["Ativado"] = "Enabled", ["Desativado"] = "Disabled",
	["Personagem ainda nao carregou"] = "Character has not loaded yet",
	["Nenhuma TreadmillSpawn encontrada entre X=-198..213 e Z=348..363"] = "No TreadmillSpawn found in the search area",
	["Remote ColetarCelula nao encontrado"] = "ColetarCelula remote not found",
	["Remote MapaDeserto nao encontrado"] = "MapaDeserto remote not found",
	["Remote Escavacao nao encontrado"] = "Escavacao remote not found",
	["workspace.Map.Pacotes nao encontrado"] = "workspace.Map.Pacotes was not found",
	["Desvios laterais ativados para jogadores no caminho"] = "Side-step avoidance for players enabled",
	["Desvios desativados"] = "Avoidance disabled",
	["Anuncios selecionados serao priorizados"] = "Selected announcements will be prioritized",
	["Prioridade de raridade desligada"] = "Rarity priority disabled",
	["Somente pacotes prioritarios serao coletados"] = "Only priority packs will be collected",
	["Coleta normal restaurada"] = "Normal collection restored",
	["Pack achado!"] = "Pack found!",
	["ManualDrop nao encontrado"] = "ManualDrop remote was not found",
	["ManualDrop nao pode ser executado"] = "ManualDrop could not be executed",
	["Farmas pausadas; aguardando renascimento e pacote prioritario"] = "Farms paused; waiting to respawn and find the priority pack",
	["Toque na watermark para abrir o hub"] = "Tap the watermark to open the hub",
	["Clique na watermark ou RightShift"] = "Click the watermark or press RightShift",
	["Em fase de desenvolvimento"] = "Under development",
}
function tr(value)
	if not HUB_ENGLISH or type(value) ~= "string" then return value end
	if UI_EN[value] then return UI_EN[value] end
	return value
end
local lo = 0
function new(cls, props, kids)
	local o = Instance.new(cls)
	if o:IsA("GuiObject") then lo += 1 o.LayoutOrder = lo end
	for k, v in pairs(props or {}) do
		if k == "Text" then v = tr(v) end
		o[k] = v
	end
	for _, k in ipairs(kids or {}) do k.Parent = o end
	return o
end
function paint(o, map)
	reg(function() for p, k in pairs(map) do o[p] = T[k] end end)
end
function mkCorner(parent, r) return new("UICorner", { Parent = parent, CornerRadius = UDim.new(0, r) }) end
function mkRound(parent) return new("UICorner", { Parent = parent, CornerRadius = UDim.new(1, 0) }) end
function mkStroke(parent, role, th)
	local s = new("UIStroke", { Parent = parent, Thickness = th or 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	paint(s, { Color = role })
	return s
end
function mkSpinStroke(parent, th)
	local s = new("UIStroke", { Parent = parent, Thickness = th, Color = Color3.new(1, 1, 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	local g = new("UIGradient", { Parent = s })
	reg(function()
		g.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, T.a), ColorSequenceKeypoint.new(0.5, T.b), ColorSequenceKeypoint.new(1, T.a) })
	end)
	spinners[#spinners + 1] = g
	return s
end
function mkGrad(parent, k1, k2, rot)
	local g = new("UIGradient", { Parent = parent, Rotation = rot or 0 })
	reg(function() g.Color = ColorSequence.new(T[k1], T[k2]) end)
	return g
end
local function mkSpinGrad(parent)
	local g = mkGrad(parent, "a", "b", 0)
	spinners[#spinners + 1] = g
	return g
end
function tween(o, t, props, style, dir)
	TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props):Play()
end
function isPointer(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
function isMove(i) return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch end
function esc(s) return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end
function clampToScreen(obj)
	local vp = cam().ViewportSize
	local ap, as = obj.AbsolutePosition, obj.AbsoluteSize
	if as.X <= 0 then return end
	local cx = math.clamp(ap.X, 0, math.max(vp.X - as.X, 0))
	local cy = math.clamp(ap.Y, 0, math.max(vp.Y - as.Y, 0))
	if math.abs(cx - ap.X) > 0.5 or math.abs(cy - ap.Y) > 0.5 then
		local p = obj.Position
		obj.Position = UDim2.new(p.X.Scale, p.X.Offset + (cx - ap.X), p.Y.Scale, p.Y.Offset + (cy - ap.Y))
	end
end
local function makeDraggable(handle, target, onClick, clamp)
	local dragging, moved, startInput, startPos = false, false, nil, nil
	track(handle.InputBegan:Connect(function(i)
		if isPointer(i) then
			dragging, moved = true, false
			startInput, startPos = i.Position, target.Position
			track(i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then
					dragging = false
					if not moved and onClick then onClick() end
				end
			end))
		end
	end))
	track(UIS.InputChanged:Connect(function(i)
		if dragging and isMove(i) then
			local d = i.Position - startInput
			if d.Magnitude > 6 then moved = true end
			if moved then
				target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
				if clamp == "center" then
					local vp = cam().ViewportSize
					local ap, as = target.AbsolutePosition, target.AbsoluteSize
					local cx, cy = ap.X + as.X / 2, ap.Y + as.Y / 2
					local nx = math.clamp(cx, vp.X * 0.12, vp.X * 0.88)
					local ny = math.clamp(cy, vp.Y * 0.12, vp.Y * 0.88)
					if nx ~= cx or ny ~= cy then
						local p2 = target.Position
						target.Position = UDim2.new(p2.X.Scale, p2.X.Offset + (nx - cx), p2.Y.Scale, p2.Y.Offset + (ny - cy))
					end
				elseif clamp then
					clampToScreen(target)
				end
			end
		end
	end))
end
Gui = new("ScreenGui", {
	Name = "DarknessHub", ResetOnSpawn = false, IgnoreGuiInset = true,
	DisplayOrder = 999999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
do
	local TXT, SUB, OFF = rgb(246, 239, 232), rgb(165, 150, 142), rgb(60, 49, 50)
	local holder = new("Frame", {
		Parent = Gui, Name = "Notifs",
		AnchorPoint = Vector2.new(1, isMobile and 0 or 1),
		Position = isMobile and UDim2.new(1, -14, 0, 58) or UDim2.new(1, -16, 1, -18),
		Size = UDim2.fromOffset(300, 420), BackgroundTransparency = 1, ZIndex = 30,
	})
	new("UIListLayout", {
		Parent = holder, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4),
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = isMobile and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom,
	})
	new("UIScale", { Parent = holder, Scale = math.clamp(calcScale(), 0.8, 1) })
	local function kindStyle(kind)
		if kind == "on" then return T.a, T.b, "ON"
		elseif kind == "off" then return rgb(150, 135, 135), rgb(80, 65, 66), "OFF"
		elseif kind == "error" then return rgb(235, 30, 50), rgb(130, 10, 25), "!"
		elseif kind == "warn" then return rgb(255, 200, 40), rgb(255, 120, 20), "!" end
		return rgb(240, 235, 230), rgb(150, 140, 135), "i"
	end
	local active, seq = {}, 0
	notify = function(title, msg, kind, dur)
		title, msg = tr(title), tr(msg)
		kind = kind or "info"
		dur = dur or 2.6
		seq += 1
		local c1, c2, badge = kindStyle(kind)
		if #active >= 5 then
			local o = table.remove(active, 1)
			o.dismiss(true)
		end
		local wrap = new("Frame", { Parent = holder, LayoutOrder = seq, Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1 })
		local card = new("TextButton", {
			Parent = wrap, Position = UDim2.new(0, 340, 0, 0), Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = Color3.new(1, 1, 1),
			AutoButtonColor = false, Text = "", BorderSizePixel = 0, ClipsDescendants = true,
		})
		mkCorner(card, 8)
		new("UIGradient", { Parent = card, Color = ColorSequence.new(rgb(30, 20, 20), rgb(11, 9, 10)) })
		local st = new("UIStroke", { Parent = card, Color = Color3.new(1, 1, 1), Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
		new("UIGradient", { Parent = st, Color = ColorSequence.new(c1, c2) })
		new("Frame", { Parent = card, Position = UDim2.fromOffset(5, 7), Size = UDim2.fromOffset(4, 38), BackgroundColor3 = c1, BorderSizePixel = 0 })
		for i = 0, 3 do
			new("Frame", {
				Parent = card, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(9, 12 + i * 10), Size = UDim2.fromOffset(7, 7),
				Rotation = 45, BackgroundColor3 = c1, BorderSizePixel = 0,
			})
		end
		new("Frame", {
			Parent = card, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.8, 0, 0.5, 0), Size = UDim2.fromOffset(170, 7),
			Rotation = -24, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.93, BorderSizePixel = 0,
		})
		local b = new("Frame", {
			Parent = card, Position = UDim2.fromOffset(22, 11), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = c1,
			BackgroundTransparency = 0.82, BorderSizePixel = 0,
		})
		mkRound(b)
		new("UIStroke", { Parent = b, Color = c1, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
		new("TextLabel", {
			Parent = b, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = badge, Font = Enum.Font.GothamBlack,
			TextSize = badge == "OFF" and 10 or 12, TextColor3 = c1,
		})
		new("TextLabel", {
			Parent = card, Position = UDim2.fromOffset(62, 7), Size = UDim2.new(1, -72, 0, 18), BackgroundTransparency = 1,
			Text = string.upper(title or ""), Font = Enum.Font.GothamBlack, TextSize = 14, TextColor3 = TXT,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		})
		new("TextLabel", {
			Parent = card, Position = UDim2.fromOffset(62, 26), Size = UDim2.new(1, -72, 0, 16), BackgroundTransparency = 1,
			Text = msg or "", Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = SUB,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		})
		local track_ = new("Frame", { Parent = card, Position = UDim2.new(0, 0, 1, -3), Size = UDim2.new(1, 0, 0, 3), BackgroundColor3 = OFF, BorderSizePixel = 0 })
		local prog = new("Frame", { Parent = track_, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
		new("UIGradient", { Parent = prog, Color = ColorSequence.new(c1, c2) })
		local dead = false
		local obj = {}
		obj.dismiss = function(fast)
			if dead then return end
			dead = true
			for i, v in ipairs(active) do
				if v == obj then table.remove(active, i) break end
			end
			tween(card, fast and 0.12 or 0.3, { Position = UDim2.new(0, 340, 0, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			task.delay(fast and 0.13 or 0.31, function()
				tween(wrap, 0.15, { Size = UDim2.new(1, 0, 0, 0) })
				task.delay(0.16, function() wrap:Destroy() end)
			end)
		end
		card.MouseButton1Click:Connect(function() obj.dismiss() end)
		table.insert(active, obj)
		task.spawn(function()
			tween(card, 0.4, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Back)
			task.wait(0.4)
			for i = 1, 4 do
				if dead then return end
				tween(card, 0.035, { Position = UDim2.new(0, (i % 2 == 0) and 4 or -4, 0, 0) })
				task.wait(0.04)
			end
			if dead then return end
			tween(card, 0.06, { Position = UDim2.new(0, 0, 0, 0) })
			tween(prog, dur, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)
			task.wait(dur)
			obj.dismiss()
		end)
	end
end
Watermark = new("TextButton", {
	Parent = Gui, Name = "Watermark", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 10),
	Size = UDim2.new(0, 0, 0, 42), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.06,
	BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Text = "", AutoButtonColor = false, Active = true,
})
mkRound(Watermark)
mkGrad(Watermark, "panel", "bg", 120)
mkSpinStroke(Watermark, 2)
local WmGlow = new("UIStroke", { Parent = Watermark, Color = Color3.new(1, 1, 1), Thickness = 3, Transparency = 0.9, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
reg(function() WmGlow.Color = T.a end)
task.spawn(function()
	while alive do
		tween(WmGlow, 1.4, { Transparency = 0.72 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(1.5)
		tween(WmGlow, 1.4, { Transparency = 0.93 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(1.5)
	end
end)
new("UIPadding", { Parent = Watermark, PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
new("UIListLayout", {
	Parent = Watermark, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7),
	VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
})
local DenjiHold = new("Frame", { Parent = Watermark, LayoutOrder = 1, Size = UDim2.fromOffset(30, 30), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
mkRound(DenjiHold)
mkGrad(DenjiHold, "a", "b", 45)
mkSpinStroke(DenjiHold, 2)
new("TextLabel", {
	Parent = DenjiHold, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "D",
	Font = Enum.Font.GothamBlack, TextSize = 17, TextColor3 = Color3.new(1, 1, 1),
})
local DenjiImg = new("ImageLabel", {
	Parent = DenjiHold, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
	Image = CFG.DenjiImage, ScaleType = Enum.ScaleType.Crop, ZIndex = 2,
	Visible = CFG.DenjiImage ~= "rbxassetid://0" and CFG.DenjiImage ~= "",
})
mkRound(DenjiImg)
WmDot = new("Frame", {
	Parent = DenjiHold, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -3, 1, -3), Size = UDim2.fromOffset(10, 10),
	BackgroundColor3 = Color3.fromRGB(70, 235, 120), BorderSizePixel = 0, ZIndex = 3,
})
mkRound(WmDot)
new("UIStroke", { Parent = WmDot, Color = Color3.fromRGB(10, 10, 12), Thickness = 2 })
local WmInfo = new("Frame", { Parent = Watermark, LayoutOrder = 2, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1 })
new("UIListLayout", { Parent = WmInfo, FillDirection = Enum.FillDirection.Vertical, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 0), SortOrder = Enum.SortOrder.LayoutOrder })
local WmTitle = new("TextLabel", {
	Parent = WmInfo, LayoutOrder = 1, Size = UDim2.new(0, 0, 0, 17), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
	Text = "DARKNESSHUB", Font = Enum.Font.GothamBlack, TextSize = 14, TextColor3 = Color3.new(1, 1, 1), TextStrokeTransparency = 0.88,
})
mkSpinGrad(WmTitle)
do local ok4, r4 = pcall(__nx7qw, 4, Gui, WmTitle) if ok4 and r4 == false then alive = false pcall(function() Gui:Destroy() end) return end end
local WmStats = new("Frame", { Parent = WmInfo, LayoutOrder = 2, Size = UDim2.new(0, 0, 0, 13), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1 })
new("UIListLayout", { Parent = WmStats, FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder })
WmFps = new("TextLabel", {
	Parent = WmStats, LayoutOrder = 1, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.82, BorderSizePixel = 0,
	Text = "60 FPS", Font = Enum.Font.GothamBold, TextSize = 10,
})
paint(WmFps, { TextColor3 = "a", BackgroundColor3 = "a" })
mkRound(WmFps)
new("UIPadding", { Parent = WmFps, PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) })
local WmSep = new("Frame", { Parent = WmStats, LayoutOrder = 2, Size = UDim2.fromOffset(1, 9), BorderSizePixel = 0 })
paint(WmSep, { BackgroundColor3 = "off" })
WmPing = new("TextLabel", {
	Parent = WmStats, LayoutOrder = 3, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.9, BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1),
	Text = "-- ms", Font = Enum.Font.GothamMedium, TextSize = 10,
})
paint(WmPing, { TextColor3 = "dim" })
mkRound(WmPing)
new("UIPadding", { Parent = WmPing, PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) })
WmSep.Visible = false
local WmHandle = new("TextButton", {
	Parent = Watermark, LayoutOrder = 4, Size = UDim2.fromOffset(18, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Active = true,
})
mkCorner(WmHandle, 8)
for cx = 0, 1 do
	for cy = 0, 2 do
		local d = new("Frame", {
			Parent = WmHandle, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, (cx - 0.5) * 7, 0.5, (cy - 1) * 7),
			Size = UDim2.fromOffset(3, 3), BorderSizePixel = 0,
		})
		mkRound(d)
		paint(d, { BackgroundColor3 = "dim" })
	end
end
WmHandle.MouseEnter:Connect(function() tween(WmHandle, 0.12, { BackgroundTransparency = 0.88, BackgroundColor3 = T.a }) end)
WmHandle.MouseLeave:Connect(function() tween(WmHandle, 0.12, { BackgroundTransparency = 1 }) end)
WmScale = new("UIScale", { Parent = Watermark, Scale = math.clamp(calcScale(), 0.7, 0.9) })
makeDraggable(WmHandle, Watermark, nil, true)
task.spawn(function()
	local Stats = game:GetService("Stats")
	while alive do
		local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
		if ok and type(v) == "number" and WmPing then
			WmPing.Text = math.floor(v + 0.5) .. " ms"
			WmPing.TextColor3 = v < 90 and Color3.fromRGB(90, 235, 130) or (v < 180 and Color3.fromRGB(255, 205, 60) or Color3.fromRGB(255, 80, 80))
		end
		task.wait(1)
	end
end)
task.spawn(function()
	while alive do
		tween(WmDot, 0.7, { Size = UDim2.fromOffset(7, 7) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(0.75)
		tween(WmDot, 0.7, { Size = UDim2.fromOffset(10, 10) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(0.75)
	end
end)
BRC = { green = Color3.fromRGB(0, 156, 59), yellow = Color3.fromRGB(255, 223, 0), blue = Color3.fromRGB(0, 39, 118), white = Color3.new(1, 1, 1) }
function mkBrazilFlag(parent, w, h, slices, z)
	local root = new("CanvasGroup", { Parent = parent, Size = UDim2.fromOffset(w, h), BackgroundColor3 = BRC.green, BorderSizePixel = 0, ZIndex = z or 1 })
	local tone = new("Frame", { Parent = root, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
	new("UIGradient", { Parent = tone, Rotation = 70, Color = ColorSequence.new(Color3.fromRGB(22, 192, 88), Color3.fromRGB(0, 118, 44)) })
	local rw, rh = w * .86, h * .74
	local top = (h - rh) / 2
	local n = math.max(6, slices or 24)
	local sh = rh / n
	for k = 1, n do
		local half = 1 - math.abs(((k - .5) / n) * 2 - 1)
		new("Frame", { Parent = root, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.fromOffset(w / 2, top + (k - 1) * sh),
			Size = UDim2.fromOffset(math.max(1.5, rw * half), sh + 1), BackgroundColor3 = BRC.yellow, BorderSizePixel = 0 })
	end
	local d = h * .46
	local sphere = new("Frame", { Parent = root, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(d, d), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
	mkRound(sphere)
	new("UIGradient", { Parent = sphere, Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(28, 98, 212), Color3.fromRGB(0, 30, 104)) })
	local sz = math.max(1, d * .045)
	for _, s in ipairs({ {-.28,-.15}, {.2,-.3}, {.32,.05}, {-.1,.3}, {-.3,.2}, {.05,-.08}, {.25,.28}, {-.18,-.34}, {.34,-.18}, {0,.14} }) do
		local st = new("Frame", { Parent = sphere, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5 + s[1], .5 + s[2]), Size = UDim2.fromOffset(sz, sz), BackgroundColor3 = BRC.white, BorderSizePixel = 0 })
		mkRound(st)
	end
	local band = new("Frame", { Parent = sphere, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(d * .92, math.max(1.5, d * .13)), Rotation = -20, BackgroundColor3 = BRC.white, BorderSizePixel = 0 })
	mkRound(band)
	return root, { sphere = sphere, band = band }
end
function mkBrazilTag(parent, W, H)
	W, H = W or 88, H or 24
	local CSK = ColorSequenceKeypoint.new
	local holder = new("Frame", { Parent = parent, Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1 })
	local auraG = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.new(1, 22, 1, 16), BackgroundColor3 = Color3.fromRGB(0, 210, 90), BackgroundTransparency = .93, BorderSizePixel = 0 })
	mkCorner(auraG, 14)
	local auraY = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.new(1, 10, 1, 8), BackgroundColor3 = BRC.yellow, BackgroundTransparency = .9, BorderSizePixel = 0 })
	mkCorner(auraY, 11)
	local body = new("CanvasGroup", { Parent = holder, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(0, 60, 30), BorderSizePixel = 0 })
	mkCorner(body, 8)
	local bg = new("Frame", { Parent = body, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
	new("UIGradient", { Parent = bg, Rotation = 0, Color = ColorSequence.new({ CSK(0, Color3.fromRGB(0, 122, 50)), CSK(.5, Color3.fromRGB(0, 90, 40)), CSK(1, Color3.fromRGB(0, 50, 27)) }) })
	new("Frame", { Parent = body, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.66, .5), Size = UDim2.new(0, 14, 2, 0), Rotation = 20, BackgroundColor3 = BRC.yellow, BackgroundTransparency = .84, BorderSizePixel = 0 })
	local fh = H - 6
	local fw = math.floor(fh * 10 / 7 + .5)
	local flag, parts = mkBrazilFlag(body, fw, fh, 14, 2)
	flag.Position = UDim2.fromOffset(3, 3)
	mkCorner(flag, 4)
	local fstroke = new("UIStroke", { Parent = flag, Color = BRC.yellow, Thickness = 1, Transparency = .4, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	new("Frame", { Parent = body, Position = UDim2.fromOffset(fw + 8, 5), Size = UDim2.new(0, 1, 1, -10), BackgroundColor3 = BRC.yellow, BackgroundTransparency = .55, BorderSizePixel = 0 })
	local label = new("TextLabel", { Parent = body, Position = UDim2.fromOffset(fw + 12, 0), Size = UDim2.new(1, -(fw + 12 + 12), 1, 0), BackgroundTransparency = 1, Text = "BR",
		Font = Enum.Font.GothamBlack, TextSize = math.floor(H * .62), TextColor3 = Color3.new(1, 1, 1), TextStrokeColor3 = Color3.fromRGB(0, 35, 16), TextStrokeTransparency = .35 })
	local tg = new("UIGradient", { Parent = label, Color = ColorSequence.new({ CSK(0, Color3.new(1, 1, 1)), CSK(.5, Color3.fromRGB(255, 236, 120)), CSK(1, Color3.new(1, 1, 1)) }) })
	local st1 = new("TextLabel", { Parent = body, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 1), Size = UDim2.fromOffset(8, 8), BackgroundTransparency = 1, Text = "★", Font = Enum.Font.GothamBold, TextSize = 7, TextColor3 = BRC.yellow })
	local st2 = new("TextLabel", { Parent = body, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -6, 1, -1), Size = UDim2.fromOffset(8, 8), BackgroundTransparency = 1, Text = "★", Font = Enum.Font.GothamBold, TextSize = 6, TextColor3 = BRC.yellow })
	local shine = new("Frame", { Parent = body, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(-14, H / 2), Size = UDim2.new(0, 10, 2, 0), Rotation = 20, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = .62, BorderSizePixel = 0 })
	local ring = new("Frame", { Parent = holder, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5 })
	mkCorner(ring, 8)
	local stroke = new("UIStroke", { Parent = ring, Color = Color3.new(1, 1, 1), Thickness = 1.5, Transparency = .05, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	local sg = new("UIGradient", { Parent = stroke, Color = ColorSequence.new({
		CSK(0, BRC.yellow), CSK(.25, Color3.new(1, 1, 1)), CSK(.5, Color3.fromRGB(0, 200, 90)), CSK(.75, Color3.fromRGB(40, 110, 255)), CSK(1, BRC.yellow),
	}) })
	local head = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(3, 3), BackgroundColor3 = Color3.fromRGB(255, 246, 170), BorderSizePixel = 0, ZIndex = 6 })
	mkRound(head)
	local tail = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(2, 2), BackgroundColor3 = BRC.yellow, BackgroundTransparency = .45, BorderSizePixel = 0, ZIndex = 6 })
	mkRound(tail)
	local perim = 2 * (W + H)
	local function onBorder(o, s)
		s = s % perim
		local x, y
		if s < W then x, y = s, 0
		elseif s < W + H then x, y = W, s - W
		elseif s < 2 * W + H then x, y = W - (s - W - H), H
		else x, y = 0, H - (s - 2 * W - H) end
		o.Position = UDim2.fromOffset(x, y)
	end
	local function step(t)
		local pulse = .5 + .5 * math.sin(t * 2.4)
		auraG.BackgroundTransparency = .94 - pulse * .07
		auraY.BackgroundTransparency = .91 - pulse * .07
		sg.Rotation = (t * 70) % 360
		tg.Offset = Vector2.new(((t * .35) % 2) - 1, 0)
		parts.band.Rotation = -20 + math.sin(t * 1.5) * 5
		fstroke.Transparency = .5 - pulse * .3
		st1.TextTransparency = .5 - .45 * (.5 + .5 * math.sin(t * 2.2))
		st2.TextTransparency = .5 - .45 * (.5 + .5 * math.sin(t * 2.2 + 2))
		local k = (t % 4) / 1.1
		shine.Visible = k <= 1
		if k <= 1 then shine.Position = UDim2.fromOffset(-14 + k * (W + 28), H / 2) end
		onBorder(head, t * 38)
		onBorder(tail, t * 38 - 8)
	end
	step(0)
	return holder, step, parts
end
function mkUSFlag(parent, w, h, z)
	local RED, BLU = Color3.fromRGB(178, 34, 52), Color3.fromRGB(10, 49, 97)
	local root = new("CanvasGroup", { Parent = parent, Size = UDim2.fromOffset(w, h), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = z or 1 })
	local sh = h / 13
	for k = 0, 12, 2 do
		new("Frame", { Parent = root, Position = UDim2.fromOffset(0, k * sh), Size = UDim2.new(1, 0, 0, sh + 1), BackgroundColor3 = RED, BorderSizePixel = 0 })
	end
	local cw, ch = w * .4, sh * 7
	new("Frame", { Parent = root, Size = UDim2.fromOffset(cw, ch), BackgroundColor3 = BLU, BorderSizePixel = 0 })
	local stars = {}
	local ss = math.max(1, h * .055)
	for r = 1, 9 do
		local odd = r % 2 == 1
		for c = 1, odd and 6 or 5 do
			local x = odd and (c - .5) / 6 * cw or c / 6 * cw
			stars[#stars + 1] = new("Frame", { Parent = root, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(x, (r - .5) / 9 * ch),
				Size = UDim2.fromOffset(ss, ss), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
		end
	end
	local fold = new("Frame", { Parent = root, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 })
	local NSK = NumberSequenceKeypoint.new
	new("UIGradient", { Parent = fold, Transparency = NumberSequence.new({ NSK(0, .8), NSK(.17, 1), NSK(.34, .78), NSK(.5, 1), NSK(.67, .8), NSK(.84, 1), NSK(1, .78) }) })
	return root, { stars = stars, fold = fold }
end
function mkTagShell(parent, W, H, o)
	local holder = new("Frame", { Parent = parent, Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1 })
	local auraA = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.new(1, 22, 1, 16), BackgroundColor3 = o.aura1, BackgroundTransparency = .93, BorderSizePixel = 0 })
	mkCorner(auraA, 14)
	local auraB = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.new(1, 10, 1, 8), BackgroundColor3 = o.aura2, BackgroundTransparency = .9, BorderSizePixel = 0 })
	mkCorner(auraB, 11)
	local body = new("CanvasGroup", { Parent = holder, Size = UDim2.fromScale(1, 1), BackgroundColor3 = o.base, BorderSizePixel = 0 })
	mkCorner(body, 8)
	local bg = new("Frame", { Parent = body, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
	new("UIGradient", { Parent = bg, Rotation = o.rot or 0, Color = o.bg })
	local shine = new("Frame", { Parent = body, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(-14, H / 2), Size = UDim2.new(0, 10, 2, 0), Rotation = 20,
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = .62, BorderSizePixel = 0, ZIndex = 4 })
	local ring = new("Frame", { Parent = holder, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5 })
	mkCorner(ring, 8)
	local stroke = new("UIStroke", { Parent = ring, Color = Color3.new(1, 1, 1), Thickness = 1.5, Transparency = .05, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	local sg = new("UIGradient", { Parent = stroke, Color = o.stroke })
	local head = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(3, 3), BackgroundColor3 = o.spark, BorderSizePixel = 0, ZIndex = 6 })
	mkRound(head)
	local tail = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(2, 2), BackgroundColor3 = o.spark, BackgroundTransparency = .45, BorderSizePixel = 0, ZIndex = 6 })
	mkRound(tail)
	local perim = 2 * (W + H)
	local function onBorder(f, s)
		s = s % perim
		local x, y
		if s < W then x, y = s, 0
		elseif s < W + H then x, y = W, s - W
		elseif s < 2 * W + H then x, y = W - (s - W - H), H
		else x, y = 0, H - (s - 2 * W - H) end
		f.Position = UDim2.fromOffset(x, y)
	end
	local function step(t)
		local pulse = .5 + .5 * math.sin(t * 2.4)
		auraA.BackgroundTransparency = .94 - pulse * .07
		auraB.BackgroundTransparency = .91 - pulse * .07
		sg.Rotation = (t * 70) % 360
		local k = (t % 4) / 1.1
		shine.Visible = k <= 1
		if k <= 1 then shine.Position = UDim2.fromOffset(-14 + k * (W + 28), H / 2) end
		onBorder(head, t * 38)
		onBorder(tail, t * 38 - 8)
	end
	return { holder = holder, body = body, step = step }
end
function mkUSATag(parent, W, H)
	W, H = W or 92, H or 26
	local CSK = ColorSequenceKeypoint.new
	local WHT, RED, BLU = Color3.new(1, 1, 1), Color3.fromRGB(235, 55, 85), Color3.fromRGB(70, 130, 255)
	local sh = mkTagShell(parent, W, H, {
		aura1 = RED, aura2 = BLU, base = Color3.fromRGB(8, 24, 60), spark = WHT,
		bg = ColorSequence.new({ CSK(0, Color3.fromRGB(16, 48, 118)), CSK(.55, Color3.fromRGB(8, 28, 72)), CSK(1, Color3.fromRGB(52, 12, 30)) }),
		stroke = ColorSequence.new({ CSK(0, RED), CSK(.25, WHT), CSK(.5, BLU), CSK(.75, WHT), CSK(1, RED) }),
	})
	local body = sh.body
	local fh = H - 6
	local fw = math.floor(fh * 1.9 + .5)
	for k = 0, 3 do
		new("Frame", { Parent = body, Position = UDim2.fromOffset(fw + 10, 2 + k * ((H - 4) / 4)), Size = UDim2.new(1, -(fw + 10), 0, (H - 4) / 8 + .5), BackgroundColor3 = RED, BackgroundTransparency = .78, BorderSizePixel = 0 })
	end
	local flag, fp = mkUSFlag(body, fw, fh, 2)
	flag.Position = UDim2.fromOffset(3, 3)
	mkCorner(flag, 3)
	local fstroke = new("UIStroke", { Parent = flag, Color = WHT, Thickness = 1, Transparency = .55, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	new("Frame", { Parent = body, Position = UDim2.fromOffset(fw + 7, 5), Size = UDim2.new(0, 1, 1, -10), BackgroundColor3 = WHT, BackgroundTransparency = .6, BorderSizePixel = 0, ZIndex = 2 })
	local label = new("TextLabel", { Parent = body, Position = UDim2.fromOffset(fw + 11, 0), Size = UDim2.new(1, -(fw + 11 + 14), 1, 0), BackgroundTransparency = 1, Text = "USA",
		Font = Enum.Font.GothamBlack, TextSize = math.floor(H * .6), TextColor3 = WHT, TextStrokeColor3 = Color3.fromRGB(6, 16, 44), TextStrokeTransparency = .3, ZIndex = 3 })
	local tg = new("UIGradient", { Parent = label, Color = ColorSequence.new({ CSK(0, WHT), CSK(.5, Color3.fromRGB(176, 204, 255)), CSK(1, WHT) }) })
	local fireCols = { RED, WHT, BLU, WHT, RED, BLU, WHT }
	local fire = {}
	for k = 1, 7 do
		local d = new("Frame", { Parent = body, AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(2, 2), BackgroundColor3 = fireCols[k], BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3 })
		mkRound(d)
		fire[k] = d
	end
	local function step(t)
		sh.step(t)
		tg.Offset = Vector2.new(((t * .35) % 2) - 1, 0)
		fstroke.Transparency = .6 - (.5 + .5 * math.sin(t * 2.4)) * .3
		fp.fold.Position = UDim2.fromScale(math.sin(t * 1.2) * .08, 0)
		local age = t % 3.4
		for k, d in ipairs(fire) do
			if age < 1.1 then
				local p = age / 1.1
				local a = (k / 7) * 6.2832
				local r = (1 - (1 - p) ^ 2) * (H * .38)
				d.Position = UDim2.fromOffset(W - 15 + math.cos(a) * r, H * .34 + math.sin(a) * r)
				d.BackgroundTransparency = p * p
			else
				d.BackgroundTransparency = 1
			end
		end
	end
	step(0)
	return sh.holder, step, fp
end
Window = new("Frame", {
	Parent = Gui, Name = "Window", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.53),
	Size = UDim2.fromOffset(560, 380), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = true, Visible = false,
})
mkCorner(Window, 10)
mkGrad(Window, "panel", "bg", 90)
mkSpinStroke(Window, 1.8)
WScale = new("UIScale", { Parent = Window, Scale = calcScale() })
FXW, FXH = 402, 380
FX = new("Frame", {
	Parent = Window, Name = "FX", Position = UDim2.fromOffset(148, 0), Size = UDim2.fromOffset(FXW, FXH),
	BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 0,
})
local Side = new("Frame", { Parent = Window, Size = UDim2.new(0, 138, 1, 0), BorderSizePixel = 0 })
mkCorner(Side, 10)
paint(Side, { BackgroundColor3 = "panel" })
local SidePatch = new("Frame", { Parent = Side, Size = UDim2.new(0, 10, 1, 0), Position = UDim2.new(1, -10, 0, 0), BorderSizePixel = 0 })
paint(SidePatch, { BackgroundColor3 = "panel" })
local SideLine = new("Frame", { Parent = Side, Size = UDim2.new(0, 1, 1, -24), Position = UDim2.new(1, 0, 0, 12), BorderSizePixel = 0 })
paint(SideLine, { BackgroundColor3 = "off" })
do
local CSK, NSK = ColorSequenceKeypoint.new, NumberSequenceKeypoint.new
local SW, SHH = 150, 380
local YEL, GRN, BLU = rgb(255, 223, 0), rgb(0, 156, 59), rgb(0, 39, 118)
local SideFlag = new("CanvasGroup", { Parent = Side, Name = "SideFlag", Size = UDim2.new(1, 12, 1, 0), BackgroundColor3 = rgb(0, 40, 20), BorderSizePixel = 0, ZIndex = 2, Visible = false })
mkCorner(SideFlag, 10)
local function box(x, y, w, h, col, tr, round, rot, parent)
	local f = new("Frame", { Parent = parent or SideFlag, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
		BackgroundColor3 = col, BackgroundTransparency = tr or 0, BorderSizePixel = 0, Rotation = rot or 0 })
	if round then mkRound(f) end
	return f
end
local base = new("Frame", { Parent = SideFlag, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
new("UIGradient", { Parent = base, Rotation = 90, Color = ColorSequence.new({ CSK(0, rgb(0, 50, 26)), CSK(.45, rgb(0, 100, 47)), CSK(1, rgb(0, 28, 16)) }) })
box(SW / 2, 10, 240, 130, YEL, .92, true)
box(SW / 2, SHH + 6, 240, 150, rgb(30, 90, 255), .9, true)
local cx, cy, dw, dh = SW / 2, 192, 214, 330
local dg = new("CanvasGroup", { Parent = SideFlag, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, GroupTransparency = .82, BorderSizePixel = 0 })
local nsl = 54
local slh = dh / nsl
for k = 1, nsl do
	local half = 1 - math.abs(((k - .5) / nsl) * 2 - 1)
	new("Frame", { Parent = dg, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.fromOffset(cx, cy - dh / 2 + (k - 1) * slh),
		Size = UDim2.fromOffset(math.max(1, dw * half), slh + 1), BackgroundColor3 = YEL, BorderSizePixel = 0 })
end
local edges = {}
local function edge(x1, y1, x2, y2, th, tr)
	local dx, dy = x2 - x1, y2 - y1
	local f = new("Frame", { Parent = SideFlag, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2),
		Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), th), Rotation = math.deg(math.atan2(dy, dx)), BackgroundColor3 = YEL, BackgroundTransparency = tr, BorderSizePixel = 0 })
	mkRound(f)
	edges[#edges + 1] = f
	return f
end
local pts = { { cx, cy - dh / 2 }, { cx + dw / 2, cy }, { cx, cy + dh / 2 }, { cx - dw / 2, cy } }
for k = 1, 4 do
	local a, b2 = pts[k], pts[k % 4 + 1]
	edge(a[1], a[2], b2[1], b2[2], 5, .86)
	edge(a[1], a[2], b2[1], b2[2], 1.6, .2)
end
local sphere = box(cx, cy, 124, 124, Color3.new(1, 1, 1), .5, true)
new("UIGradient", { Parent = sphere, Rotation = 90, Color = ColorSequence.new(rgb(30, 100, 215), rgb(0, 28, 100)) })
new("UIStroke", { Parent = sphere, Color = YEL, Thickness = 1.6, Transparency = .45, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
local band = box(62, 62, 112, 15, Color3.new(1, 1, 1), .35, true, -20, sphere)
local bandGlow = box(62, 62, 116, 22, Color3.new(1, 1, 1), .88, true, -20, sphere)
local twinkle = {}
for _, s in ipairs({ {20,34}, {40,20}, {88,28}, {100,56}, {24,90}, {58,104}, {96,92}, {70,16}, {14,64}, {82,76}, {44,80} }) do
	local z = (#twinkle % 3 == 0) and 3 or 2
	local st = box(s[1], s[2], z, z, Color3.new(1, 1, 1), .1, true, 0, sphere)
	twinkle[#twinkle + 1] = { o = st, ph = math.random() * 6.28, sp = 1 + math.random() * 2 }
end
for _, s in ipairs({ {18,300,4}, {36,318,3}, {26,340,3}, {10,326,3}, {24,324,2} }) do
	local st = box(s[1], s[2], s[3], s[3], rgb(255, 245, 190), .1, true)
	twinkle[#twinkle + 1] = { o = st, ph = math.random() * 6.28, sp = 1.5 + math.random() * 2 }
end
local glass = new("Frame", { Parent = SideFlag, Position = UDim2.fromOffset(5, 58), Size = UDim2.fromOffset(112, 286), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = .62, BorderSizePixel = 0 })
mkCorner(glass, 10)
new("UIStroke", { Parent = glass, Color = YEL, Thickness = 1, Transparency = .8, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
local strip = new("Frame", { Parent = SideFlag, Position = UDim2.fromOffset(SW - 15, 0), Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
new("UIGradient", { Parent = strip, Rotation = 90, Color = ColorSequence.new({ CSK(0, GRN), CSK(.35, YEL), CSK(.7, rgb(40, 100, 230)), CSK(1, GRN) }) })
local shine = box(-30, cy, 34, SHH * 1.6, Color3.new(1, 1, 1), .5, false, 18)
new("UIGradient", { Parent = shine, Transparency = NumberSequence.new({ NSK(0, 1), NSK(.5, .86), NSK(1, 1) }) })
shine.BackgroundTransparency = 0
local bt = 0
track(RunService.Heartbeat:Connect(function(dt)
	if not SideFlag.Visible or not Window.Visible then return end
	bt += dt
	for _, s in ipairs(twinkle) do s.o.BackgroundTransparency = math.clamp(.05 + .85 * (.5 + .5 * math.sin(bt * s.sp + s.ph)), 0, 1) end
	band.Rotation = -20 + math.sin(bt * 1.1) * 4
	bandGlow.Rotation = band.Rotation
	sphere.BackgroundTransparency = .5 + math.sin(bt * 1.3) * .05
	local e = .5 + .5 * math.sin(bt * 1.8)
	for k, f in ipairs(edges) do f.BackgroundTransparency = (k % 2 == 1) and (.88 - e * .06) or (.28 - e * .14) end
	local k = (bt % 6) / 2.2
	shine.Visible = k <= 1
	if k <= 1 then shine.Position = UDim2.fromOffset(-30 + k * (SW + 60), cy) end
end))
reg(function() SideFlag.Visible = curTheme ~= nil and curTheme.n == "Brazil" end)
end
do
local CSK = ColorSequenceKeypoint.new
local SW, SHH = 150, 380
local RED, BLU, WHT = rgb(235, 55, 85), rgb(70, 130, 255), rgb(245, 248, 255)
local SideUSA = new("CanvasGroup", { Parent = Side, Name = "SideUSA", Size = UDim2.new(1, 12, 1, 0), BackgroundColor3 = rgb(6, 14, 40), BorderSizePixel = 0, ZIndex = 2, Visible = false })
mkCorner(SideUSA, 10)
local function box(x, y, w, h, col, tr, round, rot, parent)
	local f = new("Frame", { Parent = parent or SideUSA, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
		BackgroundColor3 = col, BackgroundTransparency = tr or 0, BorderSizePixel = 0, Rotation = rot or 0 })
	if round then mkRound(f) end
	return f
end
local base = new("Frame", { Parent = SideUSA, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
new("UIGradient", { Parent = base, Rotation = 90, Color = ColorSequence.new({ CSK(0, rgb(5, 12, 36)), CSK(.45, rgb(14, 38, 88)), CSK(1, rgb(4, 9, 26)) }) })
box(SW / 2, 6, 240, 130, BLU, .9, true)
box(SW / 2, SHH + 4, 240, 150, RED, .9, true)
local sgW, sgH = SW * 2, SHH * 1.5
local stripes = new("CanvasGroup", { Parent = SideUSA, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(SW / 2, SHH / 2), Size = UDim2.fromOffset(sgW, sgH),
	BackgroundTransparency = 1, GroupTransparency = .88, Rotation = -14, BorderSizePixel = 0 })
local sth = sgH / 13
for k = 0, 12 do
	new("Frame", { Parent = stripes, Position = UDim2.fromOffset(0, k * sth), Size = UDim2.new(1, 0, 0, sth + 1), BackgroundColor3 = (k % 2 == 0) and rgb(178, 34, 52) or rgb(235, 240, 255), BorderSizePixel = 0 })
end
local cx, cy, R = 61, 190, 66
local ring1 = box(cx, cy, R * 2 + 30, R * 2 + 30, WHT, 1, true)
new("UIStroke", { Parent = ring1, Color = WHT, Thickness = 1.2, Transparency = .82 })
local ring2 = box(cx, cy, R * 2 + 54, R * 2 + 54, BLU, 1, true)
new("UIStroke", { Parent = ring2, Color = BLU, Thickness = 1, Transparency = .8 })
box(cx, cy, 74, 74, BLU, .8, true)
local lines, glows = {}, {}
for k = 1, 5 do
	lines[k] = box(0, 0, 10, 1.6, WHT, .3, true)
	glows[k] = box(0, 0, 10, 6, WHT, .9, true)
end
local function setLine(f, x1, y1, x2, y2)
	local dx, dy = x2 - x1, y2 - y1
	f.Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2)
	f.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), f.Size.Y.Offset)
	f.Rotation = math.deg(math.atan2(dy, dx))
end
local function drawStar(a0)
	local v = {}
	for k = 0, 4 do
		local a = a0 + k * 1.2566
		v[k + 1] = { cx + math.cos(a) * R, cy + math.sin(a) * R }
	end
	for k = 1, 5 do
		local p1, p2 = v[k], v[(k + 1) % 5 + 1]
		setLine(lines[k], p1[1], p1[2], p2[1], p2[2])
		setLine(glows[k], p1[1], p1[2], p2[1], p2[2])
	end
end
drawStar(-math.pi / 2)
local orbit = {}
local ocols = { RED, WHT, BLU, WHT, RED, BLU }
for k = 1, 6 do orbit[k] = box(cx, cy, 4, 4, ocols[k], 0, true) end
local twinkle = {}
for _, s in ipairs({ {14,40}, {108,52}, {22,96}, {104,120}, {12,150}, {112,176}, {18,246}, {106,262}, {30,300}, {96,318}, {12,352}, {110,346}, {58,30}, {70,350} }) do
	local z = (#twinkle % 3 == 0) and 3 or 2
	twinkle[#twinkle + 1] = { o = box(s[1], s[2], z, z, WHT, .1, true), ph = math.random() * 6.28, sp = 1 + math.random() * 2 }
end
local glass = new("Frame", { Parent = SideUSA, Position = UDim2.fromOffset(5, 58), Size = UDim2.fromOffset(112, 286), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = .62, BorderSizePixel = 0 })
mkCorner(glass, 10)
new("UIStroke", { Parent = glass, Color = WHT, Thickness = 1, Transparency = .85, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
local strip = new("Frame", { Parent = SideUSA, Position = UDim2.fromOffset(SW - 15, 0), Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
new("UIGradient", { Parent = strip, Rotation = 90, Color = ColorSequence.new({ CSK(0, RED), CSK(.33, WHT), CSK(.66, BLU), CSK(1, RED) }) })
local shine = box(-30, cy, 34, SHH * 1.6, Color3.new(1, 1, 1), 0, false, 18)
new("UIGradient", { Parent = shine, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(.5, .86), NumberSequenceKeypoint.new(1, 1) }) })
local ut = 0
track(RunService.Heartbeat:Connect(function(dt)
	if not SideUSA.Visible or not Window.Visible then return end
	ut += dt
	drawStar(-math.pi / 2 + math.sin(ut * .35) * .25 + ut * .08)
	for k, o in ipairs(orbit) do
		local a = ut * .45 + k * 1.0472
		o.Position = UDim2.fromOffset(cx + math.cos(a) * (R + 19), cy + math.sin(a) * (R + 19))
	end
	for _, s in ipairs(twinkle) do s.o.BackgroundTransparency = math.clamp(.05 + .85 * (.5 + .5 * math.sin(ut * s.sp + s.ph)), 0, 1) end
	local e = .5 + .5 * math.sin(ut * 1.8)
	for k = 1, 5 do
		lines[k].BackgroundTransparency = .35 - e * .15
		glows[k].BackgroundTransparency = .92 - e * .06
	end
	local k = (ut % 6.5) / 2.2
	shine.Visible = k <= 1
	if k <= 1 then shine.Position = UDim2.fromOffset(-30 + k * (SW + 60), cy) end
end))
reg(function() SideUSA.Visible = curTheme ~= nil and curTheme.n == "EUA" end)
end
local SideLine = new("Frame", { Parent = Side, Size = UDim2.new(0, 1, 1, -24), Position = UDim2.new(1, -1, 0, 12), BorderSizePixel = 0, ZIndex = 3 })
paint(SideLine, { BackgroundColor3 = "off" })
local Logo = new("Frame", { Parent = Side, ZIndex = 3, Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1, Active = true })
local LogoTxt = new("TextLabel", {
	Parent = Logo, Size = UDim2.new(1, 0, 0, 28), Position = UDim2.fromOffset(0, 8), BackgroundTransparency = 1,
	Text = "DARKNESS", Font = Enum.Font.GothamBlack, TextSize = 22, TextColor3 = Color3.new(1, 1, 1),
})
mkSpinGrad(LogoTxt)
local LogoSub = new("TextLabel", {
	Parent = Logo, Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 34), BackgroundTransparency = 1,
	Text = "H  U  B", Font = Enum.Font.GothamBold, TextSize = 10,
})
paint(LogoSub, { TextColor3 = "dim" })
TabList = new("ScrollingFrame", {
	Parent = Side, ZIndex = 3, Position = UDim2.new(0, 8, 0, 62), Size = UDim2.new(1, -16, 1, -96), BackgroundTransparency = 1, BorderSizePixel = 0,
	ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
})
new("UIListLayout", { Parent = TabList, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder })
local SideFoot = new("TextLabel", {
	Parent = Side, ZIndex = 3, Size = UDim2.new(1, 0, 0, 30), Position = UDim2.new(0, 0, 1, -34), BackgroundTransparency = 1,
	Text = "by DarknessHub", Font = Enum.Font.Gotham, TextSize = 11,
})
paint(SideFoot, { TextColor3 = "dim" })
local Content = new("Frame", { Parent = Window, Position = UDim2.new(0, 148, 0, 0), Size = UDim2.new(1, -158, 1, 0), BackgroundTransparency = 1 })
local Header = new("Frame", { Parent = Content, Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1, Active = true })
HeaderTitle = new("TextLabel", {
	Parent = Header, Size = UDim2.new(1, -40, 0, 36), BackgroundTransparency = 1, Text = "FARM", Font = Enum.Font.GothamBlack,
	TextSize = 19, TextXAlignment = Enum.TextXAlignment.Left,
})
paint(HeaderTitle, { TextColor3 = "text" })
local underline = new("Frame", { Parent = Header, Position = UDim2.fromOffset(0, 38), Size = UDim2.fromOffset(34, 3), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
mkCorner(underline, 2)
mkGrad(underline, "a", "b", 0)
CloseBtn = new("TextButton", {
	Parent = Header, Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -28, 0, 4),
	Text = "X", Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false,
})
mkCorner(CloseBtn, 7)
paint(CloseBtn, { BackgroundColor3 = "item", TextColor3 = "text" })
local closeScale = new("UIScale", { Parent = CloseBtn })
local closeStroke = new("UIStroke", { Parent = CloseBtn, Color = Color3.new(1, 1, 1), Thickness = 1.5, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
CloseBtn.MouseEnter:Connect(function() tween(closeStroke, 0.15, { Transparency = 0.2 }) tween(CloseBtn, 0.12, { Rotation = 90 }, Enum.EasingStyle.Back) end)
CloseBtn.MouseButton1Down:Connect(function() tween(closeScale, 0.08, { Scale = 0.86 }) end)
CloseBtn.MouseButton1Up:Connect(function() tween(closeScale, 0.18, { Scale = 1 }, Enum.EasingStyle.Back) end)
CloseBtn.MouseEnter:Connect(function() tween(CloseBtn, 0.12, { BackgroundColor3 = T.b }) end)
CloseBtn.MouseLeave:Connect(function() tween(CloseBtn, 0.12, { BackgroundColor3 = T.item, Rotation = 0 }) tween(closeStroke, 0.15, { Transparency = 1 }) end)
PageHolder = new("Frame", { Parent = Content, Position = UDim2.new(0, 0, 0, 54), Size = UDim2.new(1, 0, 1, -70), BackgroundTransparency = 1 })
makeDraggable(Header, Window, nil, "center")
makeDraggable(Logo, Window, nil, "center")
fxObjs, fxStep = {}, nil
function fxClear()
	for _, o in ipairs(fxObjs) do pcall(function() o:Destroy() end) end
	fxObjs, fxStep = {}, nil
end
function fxNew(cls, props)
	props.Parent = FX
	if props.BorderSizePixel == nil and cls == "Frame" then props.BorderSizePixel = 0 end
	local o = new(cls, props)
	fxObjs[#fxObjs + 1] = o
	return o
end
end
local function dot(size, color, tr)
	local o = fxNew("Frame", { Size = UDim2.fromOffset(size, size), BackgroundColor3 = color, BackgroundTransparency = tr or 0 })
	mkRound(o)
	return o
end
local function rnd(a, b) return a + math.random() * (b - a) end
local FXMAP = {}
local function fxGrad(obj, c1, c2, rotation, transparency)
	return new("UIGradient", { Parent = obj, Rotation = rotation or 0,
		Color = ColorSequence.new(c1, c2), Transparency = transparency })
end
local function fxStroke(obj, color, thickness, transparency)
	return new("UIStroke", { Parent = obj, Color = color, Thickness = thickness or 1, Transparency = transparency or 0.25 })
end
local function fxLine(x1, y1, x2, y2, color, thick, tr)
	local dx, dy = x2 - x1, y2 - y1
	local o = fxNew("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset((x1+x2)/2, (y1+y2)/2),
		Size = UDim2.fromOffset(math.sqrt(dx*dx+dy*dy), thick or 2), Rotation = math.deg(math.atan2(dy, dx)),
		BackgroundColor3 = color, BackgroundTransparency = tr or 0.15, BorderSizePixel = 0 })
	mkRound(o, 4)
	return o
end
local ambientFx
do
local function cl(v) return math.clamp(v, 0, 1) end
local function dot(size, color, tr)
	local o = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(size, size), BackgroundColor3 = color, BackgroundTransparency = tr or 0 })
	mkRound(o)
	return o
end
local function orb(size, color, tr, ratios)
	ratios = ratios or { 3.4, 2.0, 1 }
	local root = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1 })
	local layers = {}
	for i = 1, 3 do
		local k = ratios[i]
		local d = new("Frame", {
			Parent = root, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromScale(k, k),
			BackgroundColor3 = color, BackgroundTransparency = (i == 3) and tr or ((i == 1) and .96 or .9), BorderSizePixel = 0,
		})
		mkRound(d)
		layers[i] = d
	end
	return root, layers
end
local function rot2(dx, dy, a) return dx * math.cos(a) - dy * math.sin(a), dx * math.sin(a) + dy * math.cos(a) end
local function at(o, x, y) o.Position = UDim2.fromOffset(x, y) end
local NK, NS = NumberSequenceKeypoint.new, NumberSequence.new
FXMAP.matrix = function()
	local cols, scan = {}, {}
	local glyphs = { "0", "1", "ア", "カ", "サ", "タ", "ナ", "ハ", "マ", "ヤ", "ラ", "ワ", "Z", "7", "4" }
	local LINES = 14
	local function g() return glyphs[math.random(1, #glyphs)] end
	for i = 1, 24 do
		local depth = rnd(.5, 1.2)
		local ts = math.floor(9 + depth * 5)
		local arr = {}
		for j = 1, LINES do arr[j] = g() end
		local o = fxNew("TextLabel", { Size = UDim2.fromOffset(FXW / 24, ts * LINES), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = ts, TextColor3 = T.a, TextTransparency = cl(1.35 - depth), Text = table.concat(arr, "\n"), LineHeight = 1 })
		fxGrad(o, T.b, T.a, 90, NS({ NK(0, 1), NK(.7, .5), NK(1, 0) }))
		local head = fxNew("TextLabel", { Size = UDim2.fromOffset(FXW / 24, ts), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = ts, TextColor3 = T.text, TextTransparency = cl(1.1 - depth), Text = g() })
		cols[i] = { o = o, head = head, arr = arr, ts = ts, x = (i - 1) * FXW / 24, y = rnd(-ts * LINES, FXH), speed = rnd(35, 95) * depth, depth = depth }
	end
	for i = 1, 32 do scan[i] = fxNew("Frame", { Position = UDim2.fromOffset(0, i * 12), Size = UDim2.fromOffset(FXW, 1), BackgroundColor3 = T.bg, BackgroundTransparency = .78 }) end
	local acc = 0
	local glitch = fxNew("Frame", { Size = UDim2.fromOffset(FXW, 8), BackgroundColor3 = T.a, BackgroundTransparency = 1 })
	local gt = rnd(2, 5)
	return function(dt, t)
		acc += dt
		gt -= dt
		if gt <= 0 then gt = rnd(2, 6); glitch.Position = UDim2.fromOffset(0, rnd(0, FXH)); glitch.Size = UDim2.fromOffset(FXW, rnd(4, 18)); glitch.BackgroundTransparency = .86 else glitch.BackgroundTransparency = cl(glitch.BackgroundTransparency + dt * .5) end
		local reroll = acc > .1
		if reroll then acc = 0 end
		for _, c in ipairs(cols) do
			c.y += c.speed * dt * (effectSpeed / 125)
			if c.y > FXH then c.y = -c.ts * LINES; c.speed = rnd(35, 95) * c.depth end
			at(c.o, 0, 0); c.o.Position = UDim2.fromOffset(c.x, c.y)
			c.head.Position = UDim2.fromOffset(c.x, c.y + c.ts * (LINES - 1))
			if reroll then
				c.arr[math.random(1, LINES)] = g()
				c.o.Text = table.concat(c.arr, "\n")
				c.head.Text = g()
			end
		end
		local fl = .78 + .04 * math.sin(t * 60) + .02 * math.noise(t * 9, 2)
		for i, s in ipairs(scan) do s.BackgroundTransparency = cl(fl + .02 * math.sin(t * 2 + i)) end
	end
end
FXMAP.galaxy = function()
	local cx, cy = FXW * .5, FXH * .5
	local TILT, INC = -0.5, 0.5
	local warm, mid, cold, rose = rgb(255, 224, 168), rgb(236, 240, 255), rgb(150, 190, 255), rgb(255, 112, 190)
	local palette = { rgb(90, 65, 255), rgb(35, 175, 255), rgb(220, 70, 255), rgb(65, 245, 220) }
	local tints = { rgb(170, 195, 255), rgb(235, 240, 255), rgb(255, 244, 220), rgb(255, 214, 160) }
	local function project(r, th, inc)
		local x, y = rot2(math.cos(th) * r, math.sin(th) * r * (inc or INC), TILT)
		return cx + x, cy + y
	end
	local bgImg = fxNew("ImageLabel", { Name = "GalaxyBg", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(FXW * 1.18, FXH * 1.18),
		BackgroundTransparency = 1, Image = "", ImageTransparency = 1, ScaleType = Enum.ScaleType.Crop, Visible = false })
	local pendingUrl, readyAt, imgMode = nil, nil, false
	if galaxyBgResolve then galaxyBgResolve(function(url) pendingUrl = url end) end
	local p0 = #fxObjs + 1
	local back = fxNew("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = rgb(10, 6, 30), BackgroundTransparency = .3 })
	fxGrad(back, rgb(24, 11, 60), rgb(2, 3, 12), 90)
	for _, spec in ipairs({ { 370, .968, T.b }, { 280, .95, T.a }, { 195, .93, cold }, { 120, .9, warm } }) do
		local o = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(spec[1], spec[1] * INC * 1.05), Rotation = math.deg(TILT), BackgroundColor3 = spec[3], BackgroundTransparency = spec[2] })
		mkRound(o)
	end
	local B = .26
	local function armPoint(arm, u)
		local r = 16 + u * 150
		return r + rnd(-5, 5), arm * math.pi + math.log(r / 12) / B + rnd(-1, 1) * (.12 + u * .16)
	end
	local arms = {}
	for arm = 0, 1 do
		for _ = 1, 105 do
			local u = math.random() ^ 1.25
			local r, th = armPoint(arm, u)
			local knot = math.random() < .14 and u > .25
			local col = (u < .3) and warm:Lerp(mid, u / .3) or mid:Lerp(cold, (u - .3) / .7)
			col = col:Lerp(T.a, .12)
			if knot then col = rose:Lerp(T.b, .25) end
			local size = knot and rnd(3, 4.6) or rnd(1.1, 2.6) * (1.25 - u * .4)
			arms[#arms + 1] = { o = dot(size, col, .4), r = r, th = th, p = rnd(0, 6.28), base = knot and .55 or (.25 + u * .35 + rnd(0, .25)), px = cx, py = cy }
		end
	end
	local field = {}
	for i = 1, 60 do
		local r = math.min(170, 10 + (-math.log(1 - math.random() * .97)) * 45)
		field[i] = { o = dot(rnd(1, 2), warm:Lerp(mid, math.random() * .6), .5), r = r, th = rnd(0, 6.28), p = rnd(0, 6.28) }
	end
	local bulge = {}
	for i = 1, 44 do
		bulge[i] = { o = dot(rnd(1.6, 3), warm:Lerp(rgb(255, 190, 120), math.random() * .5), .35), r = math.random() ^ 1.8 * 30, th = rnd(0, 6.28), p = rnd(0, 6.28) }
	end
	for arm = 0, 1 do
		for _ = 1, 26 do
			local r, th = armPoint(arm, rnd(.12, .85))
			local d = dot(rnd(5, 10), rgb(4, 3, 14), rnd(.74, .86))
			at(d, project(r, th - .2))
		end
	end
	local core, coreL = orb(34, warm, .2, { 6.8, 3.7, 1 })
	at(core, cx, cy)
	local nucleus = dot(5, rgb(255, 250, 240), .05)
	at(nucleus, cx, cy)
	local p1 = #fxObjs
	local DIM_TOP, DIM_BOTTOM = .6, .4
	local tint = fxNew("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = rgb(3, 2, 12), Visible = false })
	fxGrad(tint, rgb(5, 3, 18), rgb(2, 2, 10), 90, NS({ NK(0, DIM_TOP), NK(1, DIM_BOTTOM) }))
	local nebula = {}
	for i = 1, 8 do
		local o, layers = orb(rnd(30, 60), palette[(i % #palette) + 1], .97, { 4.5, 2.6, 1 })
		nebula[i] = { o = o, layers = layers, x = rnd(0, FXW), y = rnd(0, FXH), p = rnd(0, 6.28), size = rnd(30, 60) }
	end
	local far = {}
	for i = 1, 70 do
		local z = rnd(.3, 1)
		far[i] = { o = dot(rnd(.9, 2.2) * (.6 + z * .5), tints[math.random(1, #tints)], .4), x = rnd(0, FXW), y = rnd(0, FXH), p = rnd(0, 6.28), z = z, tw = rnd(.6, 2.2) }
	end
	local motes = {}
	for i = 1, 26 do
		local z = rnd(.2, 1)
		motes[i] = { o = dot(1.2 + z * 3.2, (i % 3 == 0) and warm or ((i % 3 == 1) and cold or rose:Lerp(mid, .5)), .8), x = rnd(0, FXW), y = rnd(0, FXH), z = z, p = rnd(0, 6.28) }
	end
	for i = 1, 3 do
		local w = rnd(16, 28)
		local px, py = rnd(28, FXW - 28), (i % 2 == 0) and rnd(14, 60) or rnd(FXH - 70, FXH - 16)
		local o = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(px, py), Size = UDim2.fromOffset(w, w * rnd(.28, .5)), Rotation = rnd(-70, 70), BackgroundColor3 = tints[i], BackgroundTransparency = .88 })
		mkRound(o)
		at(dot(2, warm, .4), px, py)
	end
	local wash = fxNew("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = .9 })
	local washGrad = fxGrad(wash, T.a, T.b, 30)
	washGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, T.a), ColorSequenceKeypoint.new(.5, T.b), ColorSequenceKeypoint.new(1, T.a) })
	local function edge(pos, size, rot)
		local f = fxNew("Frame", { Position = pos, Size = size, BackgroundColor3 = rgb(1, 1, 8), Visible = false })
		fxGrad(f, rgb(1, 1, 8), rgb(1, 1, 8), rot, NS({ NK(0, .3), NK(1, 1) }))
		return f
	end
	local vig = {
		edge(UDim2.fromOffset(0, 0), UDim2.fromOffset(60, FXH), 0),
		edge(UDim2.fromOffset(FXW - 60, 0), UDim2.fromOffset(60, FXH), 180),
		edge(UDim2.fromOffset(0, 0), UDim2.fromOffset(FXW, 56), 90),
		edge(UDim2.fromOffset(0, FXH - 56), UDim2.fromOffset(FXW, 56), 270),
	}
	local sheen = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(-80, cy), Size = UDim2.fromOffset(46, FXH * 1.5), Rotation = 20, BackgroundColor3 = Color3.new(1, 1, 1) })
	fxGrad(sheen, Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0, NS({ NK(0, 1), NK(.5, .88), NK(1, 1) }))
	local glints = {}
	for i = 1, 2 do
		local o, layers = orb(rnd(10, 16), (i == 1) and T.a or T.b, .55, { 7, 3.4, 1 })
		glints[i] = { o = o, layers = layers, x = rnd(40, FXW - 40), y = rnd(30, FXH - 30), p = rnd(0, 6.28) }
	end
	local shooters = {}
	for i = 1, 3 do
		local o = fxNew("Frame", { AnchorPoint = Vector2.new(1, .5), Size = UDim2.fromOffset(rnd(75, 125), rnd(1.5, 3)), BackgroundColor3 = T.text, BackgroundTransparency = 1 })
		fxGrad(o, palette[(i % #palette) + 1], T.text, 0, NS({ NK(0, 1), NK(.55, .05), NK(1, 0) }))
		shooters[i] = { o = o, life = 0, wait = rnd(.5, 4), x = 0, y = 0, vx = 0, vy = 0 }
	end
	local flare, flareL = orb(8, rgb(255, 255, 255), .5, { 7, 3.4, 1 })
	for _, l in ipairs(flareL) do l.BackgroundTransparency = 1 end
	local sn = { life = 0, wait = rnd(4, 8), x = cx, y = cy }
	return function(dt, t)
		if pendingUrl then
			bgImg.Image = pendingUrl; bgImg.Visible = true; pendingUrl = nil; readyAt = t; imgMode = true
			tint.Visible = true
			for _, v in ipairs(vig) do v.Visible = true end
		end
		if imgMode then
			local k = cl((t - readyAt) / 1.4)
			bgImg.ImageTransparency = 1 - .88 * k
			local z = 1.18 + .04 * math.sin(t * .07)
			bgImg.Size = UDim2.fromOffset(FXW * z, FXH * z)
			bgImg.Position = UDim2.fromOffset(cx + math.sin(t * .05) * 16, cy + math.cos(t * .041) * 11)
			if k >= 1 and back.Visible then
				for i = p0, p1 do local o = fxObjs[i]; if o and o.Parent then o.Visible = false end end
			end
		end
		for _, s in ipairs(far) do
			at(s.o, (s.x - t * 3 * s.z) % FXW, s.y)
			s.o.BackgroundTransparency = cl(.2 + .6 * (.5 + .5 * math.sin(t * s.tw + s.p)))
		end
		for _, m in ipairs(motes) do
			local x = (m.x + math.sin(t * .2 * m.z + m.p) * 14 * m.z + t * 5 * m.z) % FXW
			local y = (m.y - t * 9 * m.z) % FXH
			at(m.o, x, y)
			m.o.BackgroundTransparency = cl(.62 + .22 * (1 - m.z) + .16 * math.sin(t * .9 + m.p))
		end
		for _, n in ipairs(nebula) do
			local pulse = .5 + .5 * math.sin(t * .38 + n.p)
			at(n.o, n.x + math.sin(t * .12 + n.p) * 12, n.y + math.cos(t * .16 + n.p) * 8)
			n.o.Size = UDim2.fromOffset(n.size * (1 + pulse * .16), n.size * (1 + pulse * .16))
			n.layers[1].BackgroundTransparency = cl(.965 - pulse * .012)
			n.layers[2].BackgroundTransparency = cl(.93 - pulse * .025)
		end
		for _, g in ipairs(glints) do
			local pulse = .5 + .5 * math.sin(t * .6 + g.p)
			at(g.o, g.x + math.sin(t * .07 + g.p) * 60, g.y + math.cos(t * .05 + g.p) * 40)
			g.layers[1].BackgroundTransparency = cl(.97 - pulse * .04)
			g.layers[2].BackgroundTransparency = cl(.93 - pulse * .07)
			g.layers[3].BackgroundTransparency = cl(.6 - pulse * .25)
		end
		washGrad.Rotation = (30 + t * 6) % 360
		wash.BackgroundTransparency = cl(.91 + .03 * math.sin(t * .3))
		local sk = (t % 12) / 3.2
		sheen.BackgroundTransparency = (sk <= 1) and 0 or 1
		if sk <= 1 then sheen.Position = UDim2.fromOffset(-80 + sk * (FXW + 160), cy) end
		if not imgMode or back.Visible then
			local spin = t * .05
			for _, s in ipairs(arms) do
				local x, y = project(s.r, s.th + spin + .05 * math.sin(t * .35 + s.p))
				at(s.o, x, y); s.px, s.py = x, y
				s.o.BackgroundTransparency = cl(s.base + .1 * math.sin(t * 1.3 + s.p))
			end
			for _, s in ipairs(field) do
				at(s.o, project(s.r, s.th + spin * .6))
				s.o.BackgroundTransparency = cl(.5 + .15 * math.sin(t * .9 + s.p))
			end
			for _, s in ipairs(bulge) do
				at(s.o, project(s.r, s.th + spin * 1.6, .78))
				s.o.BackgroundTransparency = cl(.3 + .18 * math.sin(t * 1.1 + s.p))
			end
			local pulse = .5 + .5 * math.sin(t * 1.4)
			coreL[1].BackgroundTransparency = cl(.95 - pulse * .04)
			coreL[2].BackgroundTransparency = cl(.82 - pulse * .08)
			coreL[3].BackgroundTransparency = cl(.2 + .12 * (1 - pulse))
		end
		for _, q in ipairs(shooters) do
			if q.life > 0 then
				q.life -= dt; q.x += q.vx * dt; q.y += q.vy * dt
				at(q.o, q.x, q.y); q.o.Rotation = math.deg(math.atan2(q.vy, q.vx))
				q.o.BackgroundTransparency = cl(1 - math.min(1, q.life * 1.8))
			else
				q.wait -= dt
				if q.wait <= 0 then q.life = .8; q.wait = rnd(2.2, 6.5); q.x = rnd(0, FXW * .65); q.y = rnd(0, FXH * .4); q.vx = rnd(240, 390); q.vy = rnd(65, 180) end
				q.o.BackgroundTransparency = 1
			end
		end
		if sn.life > 0 then
			sn.life -= dt
			local k = cl(sn.life / 1.6)
			at(flare, sn.x, sn.y)
			flare.Size = UDim2.fromOffset(8 + (1 - k) * 10, 8 + (1 - k) * 10)
			flareL[1].BackgroundTransparency = cl(1 - k * .16)
			flareL[2].BackgroundTransparency = cl(1 - k * .4)
			flareL[3].BackgroundTransparency = cl(1 - k * .95)
		else
			sn.wait -= dt
			if sn.wait <= 0 then
				if imgMode then
					sn.x, sn.y = rnd(30, FXW - 30), rnd(24, FXH - 24)
				else
					local s = arms[math.random(1, #arms)]
					sn.x, sn.y = s.px, s.py
				end
				sn.life, sn.wait = 1.6, rnd(7, 14)
			end
		end
	end
end
FXMAP.gargantua = function()
	local cx, cy, Rs = FXW * .5, FXH * .46, 34
	local TILT = -.05
	local deep = rgb(200, 62, 22)
	local stars, disk, top, bot = {}, {}, {}, {}
	for i = 1, 42 do stars[i] = { o = dot(rnd(1, 2.4), (i % 6 == 0) and T.b or T.text, .5), x = rnd(0, FXW), y = rnd(0, FXH), p = rnd(0, 6.28) } end
	local glow = orb(Rs * 2.6, T.a, .9, { 2.8, 1.8, 1 }); at(glow, cx, cy)
	local halo = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(Rs * 3.2, Rs * 3.2), BackgroundTransparency = 1 })
	mkRound(halo); fxStroke(halo, T.a, 8, .9)
	for i = 1, 84 do disk[i] = { o = dot(rnd(1.3, 3.2), T.text, .3), r = 46 + rnd(0, 1) ^ 1.6 * 128, a = rnd(0, 6.2832), s = rnd(.9, 1.1), z = rnd(1.3, 3.2) } end
	for i = 1, 46 do top[i] = { o = dot(rnd(1.4, 3), T.text, .3), a = rnd(3.1416, 6.2832), k = rnd(0, 1) } end
	for i = 1, 24 do bot[i] = { o = dot(rnd(1.2, 2.4), T.text, .4), a = rnd(0, 3.1416), k = rnd(0, 1) } end
	local band = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(cx, cy + Rs * .1), Size = UDim2.fromOffset(352, 9), BackgroundColor3 = T.a, ZIndex = 4 })
	mkRound(band); fxGrad(band, deep, T.text, 0, NS({ NK(0, 1), NK(.16, .88), NK(.5, .6), NK(.84, .22), NK(1, .78) }))
	local core = dot(Rs * 2, rgb(0, 0, 0), 0); at(core, cx, cy); core.ZIndex = 3
	local ph = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(Rs * 2.14, Rs * 2.14), BackgroundTransparency = 1, ZIndex = 4 })
	mkRound(ph); fxStroke(ph, T.text, 2.2, .2)
	return function(dt, t)
		local sp = effectSpeed / 16
		for _, s in ipairs(stars) do
			local dx, dy = s.x - cx, s.y - cy
			local k = 1 + (Rs * Rs * 2.4) / (dx * dx + dy * dy + 500)
			at(s.o, cx + dx * k, cy + dy * k)
			s.o.BackgroundTransparency = cl(.25 + .6 * (.5 + .5 * math.sin(t * 1.5 + s.p)))
		end
		for _, p in ipairs(disk) do
			local omega = 1.6 * (70 / p.r) ^ 1.5 * p.s
			p.a = (p.a + dt * omega * sp) % 6.2832
			local x, y = rot2(math.cos(p.a) * p.r, math.sin(p.a) * p.r * .075, TILT)
			local heat = cl(1 - (p.r - 46) / 128)
			local beam = .5 + .5 * math.cos(p.a)
			local front = math.sin(p.a) >= 0
			local hidden = (not front) and math.abs(math.cos(p.a) * p.r) < Rs * 1.02
			at(p.o, cx + x, cy + y)
			p.o.BackgroundColor3 = deep:Lerp(T.a, cl(heat * 1.4)):Lerp(T.text, cl((heat - .55) * 2.2))
			p.o.BackgroundTransparency = hidden and 1 or cl(.78 - .68 * (.25 + .75 * beam) * (.35 + .65 * heat))
			p.o.ZIndex = front and 5 or 1
			local sz = p.z * (.8 + .5 * heat) * (1 + .25 * beam)
			p.o.Size = UDim2.fromOffset(sz, sz)
		end
		for _, p in ipairs(top) do
			local rl = Rs * 1.1 + p.k * 30
			p.a += dt * 1.6 * (70 / (rl * 1.9)) ^ 1.5 * sp
			if p.a > 6.2832 then p.a = 3.1416 end
			local x, y = rot2(math.cos(p.a) * rl, math.sin(p.a) * rl, TILT)
			local beam = .5 + .5 * math.cos(p.a)
			at(p.o, cx + x, cy + y)
			p.o.BackgroundColor3 = T.a:Lerp(T.text, cl(1 - p.k) * .85)
			p.o.BackgroundTransparency = cl(.68 - .58 * (.3 + .7 * beam) * (1 - p.k * .5))
			p.o.ZIndex = 4
		end
		for _, p in ipairs(bot) do
			local rb = Rs * 1.06 + p.k * 9
			p.a += dt * 1.6 * (70 / (rb * 1.9)) ^ 1.5 * sp
			if p.a > 3.1416 then p.a = 0 end
			local x, y = rot2(math.cos(p.a) * rb, math.sin(p.a) * rb, TILT)
			local beam = .5 + .5 * math.cos(p.a)
			at(p.o, cx + x, cy + y)
			p.o.BackgroundColor3 = deep:Lerp(T.a, 1 - p.k)
			p.o.BackgroundTransparency = cl(.8 - .6 * (.3 + .7 * beam))
			p.o.ZIndex = 4
		end
		local ps = Rs * 2.14 * (1 + .012 * math.sin(t * 1.3))
		ph.Size = UDim2.fromOffset(ps, ps)
		band.BackgroundTransparency = cl(.08 + .05 * math.sin(t * .9))
	end
end
FXMAP.halloween = function()
	local moon, moonL = orb(48, rgb(255, 175, 90), .08, { 3.8, 2.1, 1 })
	at(moon, FXW * .78, FXH * .22)
	local bats, fog, embers = {}, {}, {}
	for i = 1, 7 do
		local root = fxNew("Frame", { AnchorPoint = Vector2.new(.5,.5), Size = UDim2.fromOffset(26,12), BackgroundTransparency = 1 })
		local body = new("Frame", { Parent = root, AnchorPoint = Vector2.new(.5,.5), Position = UDim2.fromScale(.5,.5), Size = UDim2.fromOffset(5,5), BackgroundColor3 = rgb(18,8,24), BorderSizePixel = 0 })
		mkRound(body)
		for side = -1, 1, 2 do
			local wing = new("Frame", { Parent = root, AnchorPoint = Vector2.new(.5,.5), Position = UDim2.new(.5 + side*.28,0,.5,0), Size = UDim2.fromOffset(11,8), Rotation = side*18, BackgroundColor3 = rgb(24,9,30), BorderSizePixel = 0 })
			mkCorner(wing, 3)
		end
		bats[i] = { o=root, x=rnd(-20,FXW), y=rnd(30,FXH*.7), p=rnd(0,6.28), v=rnd(12,27), z=rnd(.65,1.35) }
	end
	for i=1,5 do
		local f=fxNew("Frame",{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(FXW+60,18+i*4),BackgroundColor3=rgb(115,75,135),BackgroundTransparency=.94})
		mkRound(f,20); fog[i]={o=f,y=FXH*(.48+i*.09),p=rnd(0,6.28)}
	end
	for i=1,24 do embers[i]={o=dot(rnd(2,4),rgb(255,120,35),.18),x=rnd(0,FXW),y=rnd(0,FXH),v=rnd(10,36),p=rnd(0,6.28)} end
	return function(dt,t)
		moonL[1].BackgroundTransparency=.93+.025*math.sin(t*1.2)
		for _,b in ipairs(bats) do b.x+=b.v*dt; if b.x>FXW+25 then b.x=-25 end; at(b.o,b.x,b.y+math.sin(t*2+b.p)*9); b.o.Size=UDim2.fromOffset(26*b.z,12*b.z); for _,w in ipairs(b.o:GetChildren()) do if w:IsA("Frame") then w.Rotation=math.sin(t*8+b.p)*22 end end end
		for _,f in ipairs(fog) do at(f.o,FXW*.5+math.sin(t*.16+f.p)*70,f.y); f.o.BackgroundTransparency=.94+.025*math.sin(t*.5+f.p) end
		for _,e in ipairs(embers) do e.y-=e.v*dt; e.x+=math.sin(t+e.p)*8*dt; if e.y< -5 then e.y=FXH+5;e.x=rnd(0,FXW) end; at(e.o,e.x,e.y); e.o.BackgroundTransparency=.15+.65*(.5+.5*math.sin(t*3+e.p)) end
	end
end
FXMAP.christmas = function()
	local snow, lights, garland = {}, {}, {}
	for i=1,34 do
		local size=rnd(2,6); snow[i]={o=dot(size,rgb(245,255,255),rnd(.12,.48)),x=rnd(0,FXW),y=rnd(0,FXH),v=rnd(18,58),p=rnd(0,6.28),z=size/4}
	end
	for i=1,18 do
		local x=(i-1)*FXW/17
		local y=24+math.sin((i-1)/17*math.pi*2)*13
		local o,l=orb(rnd(5,8),(i%3==0) and rgb(255,70,80) or ((i%3==1) and rgb(255,220,90) or rgb(70,230,145)),.05,{3.4,2,1})
		at(o,x,y); lights[i]={o=o,l=l,p=rnd(0,6.28)}
		garland[i]=fxLine(x,y-4,x+FXW/17,y+math.sin(i/17*6.28)*13,rgb(40,125,80),2,.15)
	end
	local star, starL=orb(17,rgb(255,225,125),.02,{4,2.2,1}); at(star,FXW*.5,FXH*.16)
	return function(dt,t)
		for _,s in ipairs(snow) do s.y+=s.v*dt; s.x+=math.sin(t*.7+s.p)*9*dt; if s.y>FXH+6 then s.y=-6;s.x=rnd(0,FXW) end; at(s.o,s.x,s.y); s.o.Size=UDim2.fromOffset(2+s.z*2,2+s.z*2) end
		for _,l in ipairs(lights) do local pulse=.5+.5*math.sin(t*2.4+l.p); l.l[1].BackgroundTransparency=.96-pulse*.08; l.l[2].BackgroundTransparency=.88-pulse*.12 end
		starL[1].BackgroundTransparency=.94+.025*math.sin(t*2)
	end
end
FXMAP.brazil = function()
	local flag, fparts = mkBrazilFlag(FX, 250, 175, 46, 1)
	fxObjs[#fxObjs + 1] = flag
	flag.AnchorPoint = Vector2.new(.5, .5)
	flag.Position = UDim2.fromOffset(FXW * .5, FXH * .52)
	flag.GroupTransparency = .86
	flag.Rotation = -6
	mkCorner(flag, 10)
	local streaks = {}
	local cols = { rgb(255, 223, 0), rgb(0, 190, 85), rgb(50, 120, 255) }
	for i = 1, 3 do
		local y = FXH * (.18 + i * .24)
		local o = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(FXW * .5, y), Size = UDim2.fromOffset(FXW * 1.8, 14 + i * 6), Rotation = -24, BackgroundColor3 = cols[i], BackgroundTransparency = .92 })
		fxGrad(o, cols[i], cols[i], 0, NS({ NK(0, 1), NK(.5, .3), NK(1, 1) }))
		streaks[i] = { o = o, p = i * 2.1, y = y }
	end
	local confetti = {}
	for i = 1, 30 do
		local c = ({ rgb(0, 220, 100), rgb(255, 220, 35), rgb(50, 130, 255) })[(i % 3) + 1]
		confetti[i] = { o = dot(rnd(3, 6), c, .12), x = rnd(0, FXW), y = rnd(0, FXH), p = rnd(0, 6.28), v = rnd(12, 34), r = rnd(0, 360) }
	end
	return function(dt, t)
		flag.Rotation = -6 + math.sin(t * .5) * 2.2
		fparts.band.Rotation = -20 + math.sin(t * 1.2) * 5
		for _, s in ipairs(streaks) do
			s.o.Position = UDim2.fromOffset(FXW * .5 + math.sin(t * .25 + s.p) * 50, s.y + math.sin(t * .4 + s.p) * 14)
		end
		for _, c in ipairs(confetti) do
			c.y += c.v * dt; c.r += dt * 55
			if c.y > FXH + 8 then c.y = -8; c.x = rnd(0, FXW) end
			at(c.o, c.x + math.sin(t + c.p) * 6, c.y)
			c.o.Rotation = c.r
		end
	end
end
FXMAP.usa = function()
	local flag, fp = mkUSFlag(FX, 272, 143, 1)
	fxObjs[#fxObjs + 1] = flag
	flag.AnchorPoint = Vector2.new(.5, .5)
	flag.Position = UDim2.fromOffset(FXW * .5, FXH * .52)
	flag.GroupTransparency = .87
	flag.Rotation = 5
	mkCorner(flag, 8)
	local streaks = {}
	local cols = { rgb(235, 55, 85), rgb(245, 248, 255), rgb(70, 130, 255) }
	for k = 1, 3 do
		local y = FXH * (.18 + k * .24)
		local o = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(FXW * .5, y), Size = UDim2.fromOffset(FXW * 1.8, 14 + k * 6), Rotation = 22, BackgroundColor3 = cols[k], BackgroundTransparency = .93 })
		fxGrad(o, cols[k], cols[k], 0, NS({ NK(0, 1), NK(.5, .3), NK(1, 1) }))
		streaks[k] = { o = o, p = k * 2.3, y = y }
	end
	local twink = {}
	for k = 1, 22 do twink[k] = { o = dot(rnd(1.5, 3), rgb(245, 248, 255), .2), x = rnd(0, FXW), y = rnd(0, FXH), ph = rnd(0, 6.28), sp = rnd(1, 3) } end
	local bursts = {}
	local bcols = { rgb(235, 55, 85), rgb(245, 248, 255), rgb(70, 130, 255) }
	for k = 1, 3 do
		local b = { cx = 0, cy = 0, t0 = -k * 1.1, life = 1.9, p = {} }
		for j = 1, 14 do b.p[j] = { o = dot(rnd(2.5, 4), bcols[k], 1), a = j / 14 * 6.2832 + rnd(-.15, .15), R = rnd(34, 62) } end
		bursts[k] = b
	end
	return function(dt, t)
		flag.Rotation = 5 + math.sin(t * .5) * 2
		fp.fold.Position = UDim2.fromScale(math.sin(t * .9) * .1, 0)
		for _, s in ipairs(streaks) do
			s.o.Position = UDim2.fromOffset(FXW * .5 + math.sin(t * .25 + s.p) * 50, s.y + math.sin(t * .4 + s.p) * 14)
		end
		for _, s in ipairs(twink) do
			at(s.o, s.x, s.y)
			s.o.BackgroundTransparency = .1 + .85 * (.5 + .5 * math.sin(t * s.sp + s.ph))
		end
		for _, b in ipairs(bursts) do
			local age = t - b.t0
			if age > b.life then
				b.t0 = t + rnd(.2, 1.4)
				b.cx, b.cy = rnd(60, FXW - 60), rnd(50, FXH * .6)
				age = -1
			end
			if age < 0 then
				for _, p in ipairs(b.p) do p.o.BackgroundTransparency = 1 end
			else
				local k = age / b.life
				local e = 1 - (1 - k) ^ 2
				for _, p in ipairs(b.p) do
					at(p.o, b.cx + math.cos(p.a) * p.R * e, b.cy + math.sin(p.a) * p.R * e + 26 * k * k)
					p.o.BackgroundTransparency = math.clamp(k ^ 1.5, 0, 1)
				end
			end
		end
	end
end
FXMAP.admin = function()
	local BLOOD, DEEP, BRIGHT = rgb(150, 0, 10), rgb(80, 0, 6), rgb(235, 24, 36)
	local edges = {}
	local function edge(pos, size, rot)
		local o = fxNew("Frame", { Position = pos, Size = size, BackgroundColor3 = rgb(200, 0, 15), BackgroundTransparency = .8, BorderSizePixel = 0 })
		fxGrad(o, rgb(200, 0, 15), rgb(200, 0, 15), rot, NS({ NK(0, 0), NK(1, 1) }))
		edges[#edges + 1] = o
	end
	edge(UDim2.fromOffset(0, 0), UDim2.fromOffset(FXW, 60), 90)
	edge(UDim2.fromOffset(0, FXH - 60), UDim2.fromOffset(FXW, 60), 270)
	edge(UDim2.fromOffset(0, 0), UDim2.fromOffset(50, FXH), 0)
	edge(UDim2.fromOffset(FXW - 50, 0), UDim2.fromOffset(50, FXH), 180)
	local pool = fxNew("Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromOffset(0, FXH), Size = UDim2.fromOffset(FXW, 40), BackgroundColor3 = BLOOD, BackgroundTransparency = .1, BorderSizePixel = 0 })
	fxGrad(pool, BRIGHT, DEEP, 90, NS({ NK(0, .25), NK(1, 0) }))
	local ripples = {}
	for k = 1, 3 do
		local r = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(10, 4), BackgroundTransparency = 1 })
		mkRound(r)
		ripples[k] = { o = r, s = fxStroke(r, BRIGHT, 1.5, 1), x = rnd(60, FXW - 60), ph = k / 3 }
	end
	local drips = {}
	for k = 1, 9 do
		local w = rnd(4, 8)
		local streak = fxNew("Frame", { AnchorPoint = Vector2.new(.5, 0), Size = UDim2.fromOffset(w, 0), BackgroundColor3 = BLOOD, BorderSizePixel = 0 })
		fxGrad(streak, DEEP, BRIGHT, 90)
		mkRound(streak)
		local head = dot(w * 1.9, BRIGHT, 0)
		local gloss = dot(w * .55, rgb(255, 190, 190), .25)
		drips[k] = { streak = streak, head = head, gloss = gloss, w = w, x = FXW * (k - .5) / 9 + rnd(-10, 10), ph = rnd(0, 7), maxLen = rnd(70, 190), cyc = -1 }
	end
	local rain = {}
	for k = 1, 16 do rain[k] = { o = dot(rnd(2, 4), k % 3 == 0 and BRIGHT or BLOOD, .1), x = rnd(0, FXW), ph = rnd(0, 1), sp = rnd(.35, .8) } end
	local splats = {}
	for k = 1, 5 do
		local sp = { life = rnd(5, 8), ph = rnd(0, 8), cyc = -1, x = 0, y = 0, S = rnd(22, 40), core = dot(10, BLOOD, .1), sat = {} }
		for j = 1, 7 do sp.sat[j] = { o = dot(4, BLOOD, .1), a = j / 7 * 6.2832 + rnd(-.3, .3), d = rnd(.9, 2.1), s = rnd(.12, .32) } end
		splats[k] = sp
	end
	return function(dt, t)
		local p = (t * 1.05) % 1
		local beat = math.exp(-((p - .12) ^ 2) * 160) + .6 * math.exp(-((p - .3) ^ 2) * 160)
		for _, o in ipairs(edges) do o.BackgroundTransparency = .86 - .3 * beat end
		pool.Size = UDim2.fromOffset(FXW, 40 + math.sin(t * 1.3) * 5 + beat * 4)
		for _, r in ipairs(ripples) do
			local q = (t * .4 + r.ph) % 1
			r.o.Position = UDim2.fromOffset(r.x, FXH - 40 - math.sin(t * 1.3) * 5)
			r.o.Size = UDim2.fromOffset(10 + q * 70, 4 + q * 12)
			r.s.Transparency = .1 + .9 * q
		end
		for _, d in ipairs(drips) do
			local life = 7
			local u = ((t + d.ph) % life) / life
			local cyc = math.floor((t + d.ph) / life)
			if cyc ~= d.cyc then
				d.cyc = cyc
				d.x = d.x + rnd(-14, 14)
				d.x = math.clamp(d.x, 16, FXW - 16)
				d.maxLen = rnd(70, 190)
			end
			local len, hy, fade = 0, 0, 0
			if u < .55 then
				len = d.maxLen * (u / .55) ^ .8
				hy = len
			elseif u < .8 then
				len = d.maxLen
				local k = (u - .55) / .25
				hy = d.maxLen + k * k * (FXH - d.maxLen)
			else
				len = d.maxLen
				hy = FXH + 40
				fade = (u - .8) / .2
			end
			d.streak.Position = UDim2.fromOffset(d.x, 0)
			d.streak.Size = UDim2.fromOffset(d.w, len)
			d.streak.BackgroundTransparency = fade
			at(d.head, d.x, hy)
			at(d.gloss, d.x - d.w * .25, hy - d.w * .3)
			d.head.BackgroundTransparency = fade
			d.gloss.BackgroundTransparency = .25 + .75 * fade
		end
		for _, r in ipairs(rain) do
			local q = (t * r.sp + r.ph) % 1
			at(r.o, r.x + math.sin(t + r.ph * 9) * 4, -10 + q * (FXH + 20))
			r.o.BackgroundTransparency = .1 + .8 * (1 - math.sin(q * 3.1416))
		end
		for _, sp in ipairs(splats) do
			local age = (t + sp.ph) % sp.life
			local cyc = math.floor((t + sp.ph) / sp.life)
			if cyc ~= sp.cyc then
				sp.cyc = cyc
				sp.x, sp.y = rnd(40, FXW - 40), rnd(50, FXH - 70)
				sp.S = rnd(22, 40)
			end
			local g = math.min(1, age / .3)
			g = 1 - (1 - g) ^ 3
			local k = age / sp.life
			local tr = k < .7 and .12 or .12 + (k - .7) / .3 * .88
			sp.core.Size = UDim2.fromOffset(sp.S * g, sp.S * g * .85)
			at(sp.core, sp.x, sp.y)
			sp.core.BackgroundTransparency = tr
			for _, c in ipairs(sp.sat) do
				local R = sp.S * c.d * g
				c.o.Size = UDim2.fromOffset(sp.S * c.s * g + 1, sp.S * c.s * g + 1)
				at(c.o, sp.x + math.cos(c.a) * R, sp.y + math.sin(c.a) * R)
				c.o.BackgroundTransparency = tr
			end
		end
	end
end
ambientFx = function()
	local function edge(pos, size, rot)
		local o = fxNew("Frame", { Position = pos, Size = size, BackgroundColor3 = T.bg })
		fxGrad(o, T.bg, T.bg, rot, NS({ NK(0, .55), NK(1, 1) }))
	end
	edge(UDim2.fromOffset(0, 0), UDim2.fromOffset(FXW, 46), 90)
	edge(UDim2.fromOffset(0, FXH - 46), UDim2.fromOffset(FXW, 46), 270)
	edge(UDim2.fromOffset(0, 0), UDim2.fromOffset(40, FXH), 0)
	edge(UDim2.fromOffset(FXW - 40, 0), UDim2.fromOffset(40, FXH), 180)
	local g1 = orb(20, T.a, .92, { 9, 5, 1 }); at(g1, FXW * .92, 10)
	local g2 = orb(20, T.b, .92, { 9, 5, 1 }); at(g2, FXW * .05, FXH * .95)
	local sheen = fxNew("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(FXW * .3, FXH * .2), Size = UDim2.fromOffset(60, FXH * 1.4), Rotation = 28, BackgroundColor3 = T.text, BackgroundTransparency = .97 })
	fxGrad(sheen, T.text, T.text, 0, NS({ NK(0, 1), NK(.5, .6), NK(1, 1) }))
end
end
buildFx = function(th)
	fxClear()
	local maker = FXMAP[th.fx]
	if maker then
		local ok, step = pcall(maker)
		if ok and type(step) == "function" then
			fxStep = step
			if ambientFx then pcall(ambientFx) end
		else
			warn("DarknessHub: falha ao montar efeito do tema " .. tostring(th.n))
			fxStep = function() end
		end
	else
		fxStep = function() end
	end
end
local selectTab, createTab, rowFrame, rowLabel, addSection, addNote, addToggle, addSlider, hrp, hum, waitPath, robotOn, returnCF, setRobot, cellOn, cellCache, cellStamp, cellToggle, setCell
do
local Tabs, curTab = {}, nil
function selectTab(name)
	curTab = name
	for n, t in pairs(Tabs) do
		local on = n == name
		t.page.Visible = on
		tween(t.btn, 0.2, { BackgroundTransparency = on and 0.84 or 1 })
		tween(t.bar, 0.2, { BackgroundTransparency = on and 0 or 1 })
	end
	HeaderTitle.Text = string.upper(name)
	refreshAll()
end
function createTab(name, icon)
	local btn = new("TextButton", {
		Parent = TabList, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0,
	})
	mkCorner(btn, 8)
	paint(btn, { BackgroundColor3 = "a" })
	local bar = new("Frame", {
		Parent = btn, Size = UDim2.fromOffset(3, 16), Position = UDim2.new(0, 4, 0.5, -8),
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
	})
	mkCorner(bar, 2)
	mkGrad(bar, "a", "b", 90)
	local lbl = new("TextLabel", {
		Parent = btn, Size = UDim2.new(1, -14, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1,
		Text = icon .. " " .. name, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	reg(function() lbl.TextColor3 = (curTab == name) and T.text or T.dim end)
	local page = new("ScrollingFrame", {
		Parent = PageHolder, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
	})
	paint(page, { ScrollBarImageColor3 = "a" })
	new("UIListLayout", { Parent = page, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder })
	new("UIPadding", { Parent = page, PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) })
	Tabs[name] = { btn = btn, bar = bar, lbl = lbl, page = page }
	local tabScale = new("UIScale", { Parent = btn })
	btn.MouseEnter:Connect(function() tween(lbl, 0.15, { Position = UDim2.fromOffset(18, 0) }) end)
	btn.MouseLeave:Connect(function() tween(lbl, 0.15, { Position = UDim2.fromOffset(12, 0) }) end)
	btn.MouseButton1Down:Connect(function() tween(tabScale, 0.08, { Scale = 0.95 }) end)
	btn.MouseButton1Up:Connect(function() tween(tabScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end)
	track(btn.MouseButton1Click:Connect(function() selectTab(name) end))
	return page
end
function rowFrame(page, height, interactive)
	local r = new(interactive and "TextButton" or "Frame", { Parent = page, Size = UDim2.new(1, 0, 0, height or 38), BorderSizePixel = 0 })
	mkCorner(r, 10)
	new("UIGradient", { Parent = r, Rotation = 0, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, .35) }) })
	paint(r, { BackgroundColor3 = "item" })
	if interactive then
		r.Text = ""
		r.AutoButtonColor = false
		r.MouseEnter:Connect(function() tween(r, 0.12, { BackgroundColor3 = T.hov }) end)
		r.MouseLeave:Connect(function() tween(r, 0.12, { BackgroundColor3 = T.item }) end)
	end
	return r
end
function rowLabel(parent, text, size, role)
	local l = new("TextLabel", {
		Parent = parent, Size = size or UDim2.new(1, -70, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1,
		Text = text, Font = Enum.Font.GothamMedium, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
	})
	paint(l, { TextColor3 = role or "text" })
	return l
end
function addSection(page, text)
	local l = new("TextLabel", {
		Parent = page, Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1,
		Text = string.upper(text), Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
	})
	paint(l, { TextColor3 = "a" })
end
function addNote(page, text, height, role)
	local row = rowFrame(page, height or 40)
	mkStroke(row, "line", 1)
	local l = new("TextLabel", {
		Parent = row, Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1,
		Text = text, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
	})
	paint(l, { TextColor3 = role or "text" })
	return l
end
local TOGGLE_DESC = {
	["Auto Dig"]             = "Escava a cada 0.5s; viaja ao ponto final uma unica vez",
	["Auto Farm Speed"]      = "Farma speed usando as TreadmillSpawn do mapa",
	["Auto Pack"]            = "Coleta pacotes das areas selecionadas, em ciclo",
	["Auto Farm Priority"]   = "Vai somente nos packs com destaque de raridade",
	["Dible Fly"]            = "Flutua 10 studs acima do chao e desce no pack",
	["Farm Robot"]           = "Automatiza o World Event; ao desligar, volta ao ponto de origem",
	["Coletar Celulas"]      = "Coleta as celulas encontradas no mapa",
	["Rotating Notices (1 min)"] = "Mostra um aviso de servidor a cada minuto",
	["Hide Effect"]          = "Desliga os efeitos animados do tema",
	["ZigZag"]               = "Auto Win anda em zigzag (8 studs por lado)",
	["Auto Win"]             = "Pega o pack do PvP e entrega no destino, em ciclo",
	["Dible Safe"]           = "Voa acima do caminho e so desce perto do destino",
	["DropBack"]             = "Larga o pack no meio da viagem e repega",
}
function addToggle(page, text, cb, desc)
	desc = desc or TOGGLE_DESC[text]
	local H = desc and 54 or 42
	local row = rowFrame(page, H, true)
	local rowStroke = mkStroke(row, "line", 1)
	rowStroke.Transparency = 0.75
	local bar = new("Frame", {
		Parent = row, Size = UDim2.new(0, 3, 1, -18), Position = UDim2.fromOffset(6, 9),
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
	})
	mkRound(bar)
	mkGrad(bar, "a", "b", 90)
	local lbl = rowLabel(row, text, UDim2.new(1, -134, 0, desc and 22 or H))
	lbl.Position = UDim2.fromOffset(18, desc and 8 or 0)
	lbl.TextSize = 14
	if desc then
		local sub = new("TextLabel", {
			Parent = row, Size = UDim2.new(1, -134, 0, 16), Position = UDim2.fromOffset(18, 29), BackgroundTransparency = 1,
			Text = desc, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
		paint(sub, { TextColor3 = "dim" })
	end
	local chip = new("TextLabel", {
		Parent = row, Size = UDim2.fromOffset(34, 16), Position = UDim2.new(1, -122, 0.5, -8), BackgroundTransparency = 0.85,
		Text = "OFF", Font = Enum.Font.GothamBlack, TextSize = 9, BorderSizePixel = 0,
	})
	mkRound(chip)
	local sw = new("Frame", { Parent = row, Size = UDim2.fromOffset(52, 28), Position = UDim2.new(1, -66, 0.5, -14), BorderSizePixel = 0, ClipsDescendants = true })
	mkRound(sw)
	local glow = new("UIStroke", { Parent = sw, Thickness = 2, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	local fillL = new("Frame", { Parent = sw, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0 })
	mkRound(fillL)
	mkGrad(fillL, "a", "b", 0)
	local knob = new("Frame", {
		Parent = sw, Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(4, 4), BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0, ZIndex = 2,
	})
	mkRound(knob)
	local knobDot = new("Frame", { Parent = knob, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(8, 8), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3 })
	mkRound(knobDot)
	local on, pressed = false, false
	local function colors()
		sw.BackgroundColor3 = T.off
		glow.Color = T.a
		chip.BackgroundColor3 = on and T.a or T.off
		knobDot.BackgroundColor3 = T.a
		chip.TextColor3 = on and T.a or T.dim
		rowStroke.Color = on and T.a or T.line
	end
	reg(colors)
	local function place(animate)
		local w = pressed and 28 or 20
		local x = on and (52 - 4 - w) or 4
		local props = { Size = UDim2.fromOffset(w, 20), Position = UDim2.fromOffset(x, 4) }
		if animate then tween(knob, 0.18, props, Enum.EasingStyle.Back) else knob.Size, knob.Position = props.Size, props.Position end
	end
	local function render()
		chip.Text = on and "ON" or "OFF"
		colors()
		tween(fillL, 0.18, { BackgroundTransparency = on and 0 or 1 })
		tween(glow, 0.18, { Transparency = on and 0.55 or 1 })
		tween(bar, 0.18, { BackgroundTransparency = on and 0 or 1 })
		tween(rowStroke, 0.18, { Transparency = on and 0.35 or 0.75 })
		tween(knobDot, 0.2, { BackgroundTransparency = on and 0 or 1 })
		local ripple = new("Frame", { Parent = sw, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(on and 38 or 14, 14), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = T.a, BackgroundTransparency = .3, BorderSizePixel = 0, ZIndex = 3 })
		mkRound(ripple)
		tween(ripple, 0.5, { Size = UDim2.fromOffset(72, 72), BackgroundTransparency = 1 })
		task.delay(0.55, function() ripple:Destroy() end)
		place(true)
	end
	local function set(v)
		v = v and true or false
		local changed = v ~= on
		on, pressed = v, false
		if changed then
			render()
			notify(text, on and "Ativado" or "Desativado", on and "on" or "off")
		end
		task.spawn(cb, on)
	end
	track(row.MouseButton1Down:Connect(function() pressed = true place(true) end))
	track(row.MouseLeave:Connect(function() if pressed then pressed = false place(true) end end))
	track(row.MouseButton1Click:Connect(function() set(not on) end))
	return set
end
function addSlider(page, text, min, max, default, cb)
	local row = rowFrame(page, 52)
	rowLabel(row, text, UDim2.new(1, -90, 0, 28))
	local valL = new("TextLabel", {
		Parent = row, Size = UDim2.new(0, 70, 0, 28), Position = UDim2.new(1, -82, 0, 0), BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right,
	})
	paint(valL, { TextColor3 = "a" })
	local bar = new("Frame", { Parent = row, Size = UDim2.new(1, -24, 0, 6), Position = UDim2.new(0, 12, 0, 36), BorderSizePixel = 0 })
	mkRound(bar)
	paint(bar, { BackgroundColor3 = "off" })
	local fill = new("Frame", { Parent = bar, Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
	mkRound(fill)
	mkGrad(fill, "a", "b", 0)
	local knob = new("Frame", {
		Parent = fill, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(12, 12), BorderSizePixel = 0,
	})
	mkRound(knob)
	paint(knob, { BackgroundColor3 = "text" })
	local hit = new("TextButton", { Parent = row, Size = UDim2.new(1, -24, 0, 26), Position = UDim2.new(0, 12, 0, 26), BackgroundTransparency = 1, Text = "", AutoButtonColor = false })
	local function show(v)
		valL.Text = tostring(math.floor(v + 0.5))
		fill.Size = UDim2.fromScale(math.clamp((v - min) / (max - min), 0, 1), 1)
	end
	show(default)
	local dragging = false
	local function setFromX(x)
		local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		local v = math.floor(min + (max - min) * a + 0.5)
		show(v)
		cb(v)
	end
	track(hit.InputBegan:Connect(function(i)
		if isPointer(i) then
			dragging = true
			page.ScrollingEnabled = false
			setFromX(i.Position.X)
		end
	end))
	track(UIS.InputChanged:Connect(function(i)
		if dragging and isMove(i) then setFromX(i.Position.X) end
	end))
	track(UIS.InputEnded:Connect(function(i)
		if dragging and isPointer(i) then
			dragging = false
			page.ScrollingEnabled = true
		end
	end))
	return { set = show }
end
local function char() return lp.Character end
function hrp() local c = char() return c and c:FindFirstChild("HumanoidRootPart") end
function hum() local c = char() return c and c:FindFirstChildOfClass("Humanoid") end
local function pivotOf(o)
	if o:IsA("Model") then return o:GetPivot() end
	if o:IsA("BasePart") then return o.CFrame end
end
function waitPath(root, names, timeout)
	local o = root
	for _, n in ipairs(names) do
		if not o then return nil end
		o = o:FindFirstChild(n) or o:WaitForChild(n, timeout or 5)
	end
	return o
end
local function tapPoint()
	local v = cam().ViewportSize
	local blockers = { Watermark }
	if Window.Visible then blockers[#blockers + 1] = Window end
	for _, c in ipairs({ { 0.72, 0.45 }, { 0.93, 0.5 }, { 0.28, 0.45 }, { 0.5, 0.3 }, { 0.82, 0.7 } }) do
		local x, y = v.X * c[1], v.Y * c[2]
		local clear = true
		for _, r in ipairs(blockers) do
			local p, s = r.AbsolutePosition, r.AbsoluteSize
			if x >= p.X - 8 and x <= p.X + s.X + 8 and y >= p.Y - 8 and y <= p.Y + s.Y + 8 then clear = false break end
		end
		if clear then return x, y end
	end
	return v.X * 0.5, v.Y * 0.985
end
local function simulateTap()
	local x, y = tapPoint()
	y += GuiService:GetGuiInset().Y
	local ok = pcall(function() VIM:SendMouseButtonEvent(x, y, 0, true, game, 0) end)
	if not ok then return false end
	task.wait(0.06)
	local released = pcall(function() VIM:SendMouseButtonEvent(x, y, 0, false, game, 0) end)
	if not released then pcall(function() VIM:SendMouseButtonEvent(x, y, 0, false, game, 0) end) end
	return released
end
CFG.SimulateTap = simulateTap
CFG.TapPoint = tapPoint
-- fire na ferramenta e no ClickDetector + clique simulado (mouse no PC, toque no mobile)
CFG.Click = function(tool, target)
	pcall(function() tool:Activate() end)
	if fireclickdetector and target then
		local list = target:GetDescendants()
		list[#list + 1] = target
		for _, d in ipairs(list) do
			if d:IsA("ClickDetector") then pcall(fireclickdetector, d) end
		end
	end
	local x, y = tapPoint()
	y += GuiService:GetGuiInset().Y
	local touch = UIS.TouchEnabled and not UIS.MouseEnabled
	local function send(down)
		pcall(function()
			if touch then
				VIM:SendTouchEvent(7, down and 0 or 2, x, y)
			else
				VIM:SendMouseButtonEvent(x, y, 0, down, game, 0)
			end
		end)
	end
	send(true)
	task.wait(0.06)
	send(false)
end
robotOn, returnCF = false, nil
local function getBat()
	local c = char()
	return (c and c:FindFirstChild(CFG.BatName)) or lp.Backpack:FindFirstChild(CFG.BatName)
end
local function robotLoop()
	local target
	while robotOn and alive do
		local root, h = hrp(), hum()
		if root and h and h.Health > 0 then
			local bat = getBat()
			if bat and bat.Parent ~= char() then h:EquipTool(bat) end
			if not (target and target.Parent) then
				local folder = Workspace:FindFirstChild(CFG.RobotFolder)
				target = folder and folder:GetChildren()[1] or nil
			end
			if target then
				local pv = pivotOf(target)
				if pv then
					local pos = (pv * CFG.RobotOffset).Position
					root.CFrame = CFrame.lookAt(pos, pv.Position)
					root.AssemblyLinearVelocity = Vector3.zero
				end
				local equipped = char() and char():FindFirstChild(CFG.BatName)
				if equipped then
					CFG.Click(equipped, target)
				end
			end
		end
		task.wait(CFG.TapInterval)
	end
end
function setRobot(on)
	robotOn = on
	if on then
		local r = hrp()
		returnCF = r and r.CFrame
		task.spawn(robotLoop)
	else
		local h, r = hum(), hrp()
		if h then h:UnequipTools() end
		if r and returnCF then r.CFrame = returnCF end
		returnCF = nil
	end
end
cellOn, cellCache, cellStamp = false, {}, 0
local function matchesCell(n)
	n = n:lower()
	for _, p in ipairs(CFG.CellPatterns) do if n:find(p, 1, true) then return true end end
end
local function refreshCells()
	if os.clock() - cellStamp < 3 then return end
	cellStamp, cellCache = os.clock(), {}
	for _, d in ipairs(Workspace:GetDescendants()) do
		if (d:IsA("BasePart") or d:IsA("Model")) and matchesCell(d.Name) then
			cellCache[#cellCache + 1] = d
		end
	end
end
local function cellLoop()
	local remote = waitPath(ReplicatedStorage, { "Remotes", "Game", "ColetarCelula" }, 5)
	if not remote then
		notify("Coletar Celulas", "Remote ColetarCelula nao encontrado", "error", 4)
		if cellOn and cellToggle then cellToggle(false) end
		return
	end
	while cellOn and alive do
		refreshCells()
		local root = hrp()
		local fired = false
		for _, cell in ipairs(cellCache) do
			if not cellOn then break end
			if cell.Parent and root then
				local pv = pivotOf(cell)
				if pv then root.CFrame = pv end
				pcall(function()
					if remote:IsA("RemoteFunction") then remote:InvokeServer(cell) else remote:FireServer(cell) end
				end)
				fired = true
				break
			end
		end
		if not fired then
			pcall(function()
				if remote:IsA("RemoteFunction") then remote:InvokeServer() else remote:FireServer() end
			end)
		end
		task.wait(CFG.CellInterval)
	end
end
function setCell(on)
	cellOn = on
	if on then task.spawn(cellLoop) end
end
end
local digOn, digConn, desertBusy = false, nil, false
local digToggle
local function stopDigLoop()
	if digConn then digConn:Disconnect() digConn = nil end
end
local function startDigLoop(remote)
	stopDigLoop()
	local acc = 0
	digConn = RunService.Heartbeat:Connect(function(dt)
		if not digOn or not alive then return end
		acc += dt
		if acc < CFG.DigInterval then return end
		acc -= CFG.DigInterval
		pcall(function()
			if remote and remote.Parent then
				if remote:IsA("RemoteEvent") then
					remote:FireServer("Iniciar")
				elseif remote:IsA("RemoteFunction") then
					remote:InvokeServer("Iniciar")
				end
			end
		end)
	end)
end
local function nearestPrompt(maxDistance)
	local root = hrp()
	if not root then return nil end
	local best, bestDistance = nil, maxDistance or 18
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") and obj.Enabled then
			local part = obj.Parent and (obj.Parent:IsA("Attachment") and obj.Parent.Parent or obj.Parent)
			if part and part:IsA("BasePart") then
				local d = (part.Position - root.Position).Magnitude
				local allowed = math.min(bestDistance, obj.MaxActivationDistance)
				if d <= allowed then best, bestDistance = obj, d end
			end
		end
	end
	return best
end
local function runDesertSequence()
	if desertBusy then return end
	desertBusy = true
	local function stillOn() return digOn and alive end
	if not CFG.DigDesertTrip then
		local r = hrp()
		if r and stillOn() then r.CFrame = CFG.DigFinalSpot end
		desertBusy = false
		return
	end
	local root = hrp()
	if root then root.CFrame = CFG.DesertSpot end
	task.wait(0.35)
	if not stillOn() then desertBusy = false return end
	local prompt = nearestPrompt(30)
	if prompt then
		local hold = math.max(0, prompt.HoldDuration)
		pcall(function() prompt:InputHoldBegin() end)
		task.wait(math.max(hold, 0.05))
		pcall(function() prompt:InputHoldEnd() end)
	end
	task.wait(3)
	if not stillOn() then desertBusy = false return end
	local travel = waitPath(ReplicatedStorage, { "Remotes", "Game", "MapaDeserto" }, 5)
	if not travel then
		notify("Auto Dig", "Remote MapaDeserto nao encontrado", "error", 4)
		desertBusy = false
		return
	end
	pcall(function() travel:FireServer({ Acao = "Viajar" }) end)
	task.wait(3)
	if not stillOn() then desertBusy = false return end
	root = hrp()
	if root then root.CFrame = CFG.DigFinalSpot end
	desertBusy = false
end
local farm = createTab("Farm", "⛏")
addSection(farm, "Auto Pack")
local winStopHooks = {}
local robotToggle
digToggle = addToggle(farm, "Auto Dig", function(on)
	digOn = on
	if not on then stopDigLoop() return end
	task.spawn(function()
		local remote = waitPath(ReplicatedStorage, { "Remotes", "Game", "Escavacao" }, 5)
		if not digOn then return end
		if not remote then
			notify("Auto Dig", "Remote Escavacao nao encontrado", "error", 4)
			digToggle(false)
			return
		end
		startDigLoop(remote)
	end)
	task.spawn(runDesertSequence)
end)
local autoFarmSpeedToggle
do
local autoFarmSpeedOn = false
local autoFarmSpeedGeneration = 0
local autoFarmSpeedReturnCFrame
local autoFarmSpeedSpawnPosition = (lp.RespawnLocation and lp.RespawnLocation:IsA("BasePart")) and lp.RespawnLocation.Position or (hrp() and hrp().Position)
local function getPlayerSpawnPosition()
	if lp.RespawnLocation and lp.RespawnLocation:IsA("BasePart") then
		return lp.RespawnLocation.Position
	end
	if autoFarmSpeedSpawnPosition then return autoFarmSpeedSpawnPosition end
	local root = hrp()
	if root then return root.Position end
	return nil
end
local function findNearestTreadmillToSpawn()
	local spawnPosition = getPlayerSpawnPosition()
	if not spawnPosition then return nil end
	local minX, maxX = -198, 213
	local minZ, maxZ = 348, 363
	local bestPart, bestDistance = nil, math.huge
	for _, obj in ipairs(Workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj.Name == "TreadmillSpawn" then
			local pos = obj.Position
			if pos.X >= minX and pos.X <= maxX and pos.Z >= minZ and pos.Z <= maxZ then
				local dx = pos.X - spawnPosition.X
				local dz = pos.Z - spawnPosition.Z
				local distance = dx * dx + dz * dz
				if distance < bestDistance then
					bestPart, bestDistance = obj, distance
				end
			end
		end
	end
	return bestPart
end
local function setAutoFarmSpeed(on)
	autoFarmSpeedOn = on
	autoFarmSpeedGeneration += 1
	local token = autoFarmSpeedGeneration
	if not on then
		local h, root = hum(), hrp()
		if h then
			h.Jump = true
			h:ChangeState(Enum.HumanoidStateType.Jumping)
		end
		if root and autoFarmSpeedReturnCFrame then
			root.CFrame = autoFarmSpeedReturnCFrame
		end
		autoFarmSpeedReturnCFrame = nil
		return
	end
	task.spawn(function()
		local root = hrp()
		if not root then
			notify("Auto Farm Speed", "Personagem ainda nao carregou", "error", 4)
			if autoFarmSpeedToggle then autoFarmSpeedToggle(false) end
			return
		end
		if not autoFarmSpeedSpawnPosition then
			autoFarmSpeedSpawnPosition = root.Position
		end
		local spawn = findNearestTreadmillToSpawn()
		if not spawn then
			notify("Auto Farm Speed", "Nenhuma TreadmillSpawn encontrada entre X=-198..213 e Z=348..363", "error", 5)
			if autoFarmSpeedToggle then autoFarmSpeedToggle(false) end
			return
		end
		autoFarmSpeedReturnCFrame = root.CFrame
		root.CFrame = spawn.CFrame + Vector3.new(0, 3, 0)
		while autoFarmSpeedOn and token == autoFarmSpeedGeneration do
			task.wait(0.25)
			if not hrp() or not spawn.Parent then break end
		end
	end)
end
autoFarmSpeedToggle = addToggle(farm, "Auto Farm Speed", setAutoFarmSpeed)
winStopHooks[#winStopHooks + 1] = function() if autoFarmSpeedOn and autoFarmSpeedToggle then autoFarmSpeedToggle(false) end end
end
local autoPackStop, winLink
do
local autoPackOn = false
local autoWinOn, winAbort = false, false
local PACKCTX = {
	normal = { name = "normal", prio = false, mode = "tween", allAreas = true, areas = {}, cursor = 1 },
	prio = { name = "prio", prio = true, mode = "tween", allAreas = true, areas = {}, cursor = 1 },
}
local packKind = nil
local FARM = {
	TweenSpeed = nil,
	SpeedMax = 120,
	SnapDistance = 200,
	Hover = 20,
	DropDelay = 3,
	DropHold = 0,
	DropRemote = { "Remotes", "Game", "ManualDrop" },
	PackGone = 4,
	RepickWait = 6,
	LockTimeout = 25,
}
local PRIO = { Name = "DestaqueRaridade", Min = 1, Max = 100 }
local fpFlyOn, fpDropOn, fpAbort = false, false, false
local fpHover, fpHoverSet, fpSpeedBox
local autoPackGeneration = 0
autoPackStop = function()
	autoPackOn = false
	autoPackGeneration += 1
	fpAbort = false
	if fpHoverSet then pcall(fpHoverSet, false) end
	pcall(function() RunService:UnbindFromRenderStep("DarknessPackAim") end)
end
local autoPackToggle, prioToggle
local AUTO_PACK_SPAWN = Vector3.new(4, 3, 407)
local AUTO_PACK_RETURN = Vector3.new(78, 3, 413)
local AUTO_PACK_WALK_MODE = "keys"
local AUTO_PACK_PACK_MOVE = "tp"
local AUTO_PACK_ARRIVE = 4
local AUTO_PACK_COOLDOWN = 5
local AUTO_PACK_AREAS = {
	[1] = { min = Vector3.new(-28, 3, 469), max = Vector3.new(-17, 3, 505) },
	[2] = { min = Vector3.new(-25, 3, 603), max = Vector3.new(-19, 3, 635) },
	[3] = { min = Vector3.new(-34, 3, 801), max = Vector3.new(-24, 3, 839) },
	[4] = { min = Vector3.new(44, 3, 1041), max = Vector3.new(51, 3, 1083) },
	[5] = { min = Vector3.new(-31, 3, 1330), max = Vector3.new(-27, 3, 1379) },
	[6] = { min = Vector3.new(37, 3, 1717), max = Vector3.new(45, 3, 1767) },
	[7] = { min = Vector3.new(-24, 3, 2209), max = Vector3.new(-15, 3, 2261) },
	[8] = { min = Vector3.new(-28, 3, 2911), max = Vector3.new(-11, 3, 2953) },
}
local function areaCenter(id)
	local a = AUTO_PACK_AREAS[id]
	return Vector3.new((a.min.X + a.max.X) / 2, math.max(a.min.Y, a.max.Y), (a.min.Z + a.max.Z) / 2)
end
local function getOrderedAreaIds()
	local ids = { 1, 2, 3, 4, 5, 6, 7, 8 }
	table.sort(ids, function(a, b)
		local da = (areaCenter(a) - AUTO_PACK_SPAWN).Magnitude
		local db = (areaCenter(b) - AUTO_PACK_SPAWN).Magnitude
		if da == db then return a < b end
		return da < db
	end)
	return ids
end
local areaOrder = getOrderedAreaIds()
local packCooldown = setmetatable({}, { __mode = "k" })
local function autoPackActive(token)
	return alive and (autoPackOn or autoWinOn) and token == autoPackGeneration
end
local function autoPackAlive(token)
	return alive and (autoPackOn or autoWinOn) and token == autoPackGeneration and not winAbort and hrp() ~= nil and hum() ~= nil
end
local AUTO_PACK_AREA_MARGIN = 22
local function inPhysicalArea(physicalId, position, margin)
	local a = AUTO_PACK_AREAS[physicalId]
	if not a then return false end
	margin = margin or AUTO_PACK_AREA_MARGIN
	return position.X >= math.min(a.min.X, a.max.X) - margin and position.X <= math.max(a.min.X, a.max.X) + margin
		and position.Z >= math.min(a.min.Z, a.max.Z) - margin and position.Z <= math.max(a.min.Z, a.max.Z) + margin
end
local function pickPackInArea(list, physicalId, origin)
	local best, bestDistance
	for _, c in ipairs(list) do
		if inPhysicalArea(physicalId, c.part.Position) then
			local d = (c.part.Position - origin).Magnitude
			if not bestDistance or d < bestDistance then best, bestDistance = c, d end
		end
	end
	return best
end
local function areaSpot(n)
	local physicalId = areaOrder[tonumber(n)] or tonumber(n)
	local area = AUTO_PACK_AREAS[physicalId]
	if not area then return nil end
	return Vector3.new(
		rnd(math.min(area.min.X, area.max.X), math.max(area.min.X, area.max.X)),
		math.max(area.min.Y, area.max.Y),
		rnd(math.min(area.min.Z, area.max.Z), math.max(area.min.Z, area.max.Z))
	)
end
local function tpTo(position)
	local root = hrp()
	if not root then return false end
	root.CFrame = CFrame.new(position + Vector3.new(0, 3, 0))
	pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
	return true
end
local function walkAutoPackTo(destination, token)
	local root, humanoid = hrp(), hum()
	if not root or not humanoid or not autoPackAlive(token) then return false end
	local path = PathfindingService:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 5 })
	local ok = pcall(function() path:ComputeAsync(root.Position, destination) end)
	if not ok or path.Status ~= Enum.PathStatus.Success then
		humanoid:MoveTo(destination)
		local reached = humanoid.MoveToFinished:Wait()
		return reached and autoPackAlive(token)
	end
	for _, waypoint in ipairs(path:GetWaypoints()) do
		if not autoPackAlive(token) then return false end
		if waypoint.Action == Enum.PathWaypointAction.Jump then humanoid.Jump = true end
		humanoid:MoveTo(waypoint.Position)
		if not humanoid.MoveToFinished:Wait() then return false end
	end
	return autoPackAlive(token)
end
local function keyWalkTo(destination, token, maxTime)
	if not autoPackAlive(token) then return false end
	local BIND = "DarknessPackAim"
	local function press(key, down) pcall(function() VIM:SendKeyEvent(down, key, false, game) end) end
	pcall(function() RunService:UnbindFromRenderStep(BIND) end)
	RunService:BindToRenderStep(BIND, Enum.RenderPriority.Camera.Value + 1, function()
		local r, c = hrp(), cam()
		if not r or not c then return end
		local flat = Vector3.new(destination.X - r.Position.X, 0, destination.Z - r.Position.Z)
		if flat.Magnitude > .5 then
			local dir = flat.Unit
			c.CFrame = CFrame.lookAt(r.Position - dir * 12 + Vector3.new(0, 7, 0), r.Position + dir * 20)
		end
	end)
	press(Enum.KeyCode.W, true)
	local result = nil
	local startT, lastT, stuckFor = os.clock(), os.clock(), 0
	local startRoot = hrp()
	local lastPos = startRoot and startRoot.Position or Vector3.zero
	while result == nil do
		task.wait(.1)
		local r = hrp()
		if not r or not autoPackAlive(token) then
			result = false
		else
			local flat = Vector3.new(destination.X - r.Position.X, 0, destination.Z - r.Position.Z)
			if flat.Magnitude <= AUTO_PACK_ARRIVE then
				result = true
			elseif os.clock() - startT > (maxTime or 120) then
				result = "stuck"
			elseif os.clock() - lastT >= .6 then
				if (r.Position - lastPos).Magnitude < 1.2 then
					stuckFor += os.clock() - lastT
					press(Enum.KeyCode.Space, true); task.wait(.08); press(Enum.KeyCode.Space, false)
					if stuckFor > 3.5 then result = "stuck" end
				else
					stuckFor = 0
				end
				lastPos, lastT = r.Position, os.clock()
			end
		end
	end
	press(Enum.KeyCode.W, false)
	pcall(function() RunService:UnbindFromRenderStep(BIND) end)
	return result
end
local function walkTo(destination, token, maxTime)
	if not autoPackAlive(token) then return false end
	if AUTO_PACK_WALK_MODE == "keys" then
		local r = keyWalkTo(destination, token, maxTime)
		if r ~= "stuck" then return r == true end
	end
	return walkAutoPackTo(destination, token)
end
local function packPart(prompt)
	local p = prompt.Parent
	if p and p:IsA("Attachment") then p = p.Parent end
	if p and p:IsA("BasePart") then return p end
	if p and p:IsA("Model") then return p.PrimaryPart or p:FindFirstChildWhichIsA("BasePart", true) end
	return nil
end
local function prioValue(d)
	if d:IsA("IntValue") or d:IsA("NumberValue") then return d.Value end
	for _, n in ipairs({ "Value", "Rank", "Rarity", "Numero", "Number" }) do
		local at = d:GetAttribute(n)
		if type(at) == "number" then return at end
	end
	if d:IsA("TextLabel") or d:IsA("TextButton") then return tonumber(d.Text:match("%d+")) end
	for _, c in ipairs(d:GetDescendants()) do
		if c:IsA("TextLabel") or c:IsA("TextButton") then
			local v = tonumber(c.Text:match("%d+"))
			if v then return v end
		elseif c:IsA("IntValue") or c:IsA("NumberValue") then
			return c.Value
		end
	end
	return nil
end
local function prioActive(d)
	if d:IsA("GuiObject") then
		if not d.Visible then return false end
	elseif d:IsA("LayerCollector") or d:IsA("BillboardGui") or d:IsA("Highlight") or d:IsA("ParticleEmitter") or d:IsA("Light") then
		if not d.Enabled then return false end
	elseif d:IsA("BasePart") and d.Transparency >= 1 then
		return false
	end
	local v = prioValue(d)
	if v ~= nil and (v < PRIO.Min or v > PRIO.Max) then return false end
	return true
end
local function packIsPriority(folder, prompt, cache)
	local unit = prompt
	while unit and unit.Parent ~= folder do unit = unit.Parent end
	if not unit then return false end
	local v = cache[unit]
	if v == nil then
		v = false
		for _, d in ipairs(unit:GetDescendants()) do
			if d.Name == PRIO.Name and prioActive(d) then v = true break end
		end
		cache[unit] = v
	end
	return v
end
local function collectPacks(ctx)
	local map = Workspace:FindFirstChild("Map")
	local folder = map and map:FindFirstChild("Pacotes")
	local list = {}
	if not folder then return list, false end
	local cache = {}
	for _, obj in ipairs(folder:GetDescendants()) do
		if obj:IsA("ProximityPrompt") and obj.Enabled and (packCooldown[obj] or 0) <= os.clock() then
			local part = packPart(obj)
			if part and (not (ctx and ctx.prio) or packIsPriority(folder, obj, cache)) then list[#list + 1] = { prompt = obj, part = part } end
		end
	end
	return list, true
end
local function pickPack(list, origin, maxDistance)
	local best, bestDistance = nil, maxDistance or math.huge
	for _, c in ipairs(list) do
		local d = (c.part.Position - origin).Magnitude
		if d < bestDistance then best, bestDistance = c, d end
	end
	return best
end
local function selectedAreaRanks(ctx)
	local out = {}
	for rank = 1, 8 do if ctx.areas[rank] then out[#out + 1] = rank end end
	return out
end
local function standPoint(part)
	local flat = Vector3.new(AUTO_PACK_RETURN.X - part.Position.X, 0, AUTO_PACK_RETURN.Z - part.Position.Z)
	local dir = flat.Magnitude > .1 and flat.Unit or Vector3.new(0, 0, 1)
	return part.Position + dir * 3
end
local function promptWorldPosition(prompt, part)
	local p = prompt.Parent
	if p and p:IsA("Attachment") then return p.WorldPosition end
	return part.Position
end
local function pcClick(prompt, part, token)
	if not prompt.Parent or not prompt.Enabled or not autoPackAlive(token) then return false end
	pcall(function() prompt.RequiresLineOfSight = false end)
	local AIM = "DarknessPackLook"
	local function unbind() pcall(function() RunService:UnbindFromRenderStep(AIM) end) end
	local function aimAt()
		local r, c = hrp(), cam()
		if not r or not c or not prompt.Parent then return end
		local target = promptWorldPosition(prompt, part)
		local flat = Vector3.new(target.X - r.Position.X, 0, target.Z - r.Position.Z)
		local back = flat.Magnitude > .1 and flat.Unit or r.CFrame.LookVector
		c.CFrame = CFrame.lookAt(r.Position - back * 7 + Vector3.new(0, 4, 0), target)
	end
	local r0 = hrp()
	if not r0 then return false end
	local reach = math.max(4, (prompt.MaxActivationDistance or 10) * .8)
	if (promptWorldPosition(prompt, part) - r0.Position).Magnitude > reach then
		tpTo(standPoint(part)); task.wait(.033)
	end
	local r1 = hrp()
	if not r1 then return false end
	local target = promptWorldPosition(prompt, part)
	pcall(function()
		r1.CFrame = CFrame.lookAt(r1.Position, Vector3.new(target.X, r1.Position.Y, target.Z))
	end)
	unbind()
	RunService:BindToRenderStep(AIM, Enum.RenderPriority.Camera.Value + 1, aimAt)
	task.wait(.04)
	if not prompt.Parent or not prompt.Enabled or not autoPackAlive(token) then unbind() return false end
	local key = prompt.KeyboardKeyCode
	if key == Enum.KeyCode.Unknown then key = Enum.KeyCode.E end
	pcall(function() prompt.HoldDuration = 0 end)
	local hold = math.max(.02, prompt.HoldDuration + .017)
	local clicked = false
	local ok = pcall(function() VIM:SendKeyEvent(true, key, false, game) end)
	if ok then
		task.wait(hold)
		pcall(function() VIM:SendKeyEvent(false, key, false, game) end)
		clicked = true
	end
	if not clicked and typeof(fireproximityprompt) == "function" and pcall(fireproximityprompt, prompt) then clicked = true end
	if not clicked and pcall(function() prompt:InputHoldBegin() end) then
		task.wait(hold)
		pcall(function() prompt:InputHoldEnd() end)
		clicked = true
	end
	task.wait(.017)
	unbind()
	return clicked
end
local fpTweenSvc = game:GetService("TweenService")
local function fpSpeed()
	local v = tonumber(FARM.TweenSpeed)
	if not v then
		local h = hum()
		v = h and h.WalkSpeed or 16
	end
	return math.clamp(v, 1, FARM.SpeedMax)
end
local function fpSyncSpeedBox()
	if fpSpeedBox and FARM.TweenSpeed == nil and not fpSpeedBox:IsFocused() then
		fpSpeedBox.Text = tostring(math.floor(fpSpeed() + .5))
	end
end
local function fpTweenTo(position, token)
	local root = hrp()
	if not root then return false end
	local dist = (position - root.Position).Magnitude
	if dist < 1 then return true end
	local parts = {}
	for _, d in ipairs((lp.Character or root):GetDescendants()) do
		if d:IsA("BasePart") and d.CanCollide then parts[#parts + 1] = d; d.CanCollide = false end
	end
	local flat = Vector3.new(position.X - root.Position.X, 0, position.Z - root.Position.Z)
	if flat.Magnitude > 1 then root.CFrame = CFrame.lookAt(root.Position, root.Position + flat) end
	local tw = fpTweenSvc:Create(root, TweenInfo.new(math.max(dist / fpSpeed(), .01), Enum.EasingStyle.Linear), { CFrame = root.CFrame.Rotation + position })
	local hb = RunService.Heartbeat:Connect(function() pcall(function() root.AssemblyLinearVelocity = Vector3.zero end) end)
	tw:Play()
	while tw.PlaybackState == Enum.PlaybackState.Begin or tw.PlaybackState == Enum.PlaybackState.Playing do
		if fpAbort or not autoPackAlive(token) then tw:Cancel() break end
		local goal = FARM.snapGoal
		if goal and Vector3.new(goal.X - root.Position.X, 0, goal.Z - root.Position.Z).Magnitude <= FARM.SnapDistance then
			tw:Cancel()
			root.CFrame = root.CFrame.Rotation + goal
			break
		end
		task.wait()
	end
	hb:Disconnect()
	for _, d in ipairs(parts) do pcall(function() d.CanCollide = true end) end
	return not fpAbort and autoPackAlive(token)
end
fpHoverSet = function(on)
	if on and fpHover and fpHover.Parent then return end
	if fpHover then
		local att = fpHover.Attachment0
		pcall(function() fpHover:Destroy() end)
		if att then pcall(function() att:Destroy() end) end
		fpHover = nil
	end
	if not on then return end
	local root = hrp()
	if not root then return end
	local att = Instance.new("Attachment")
	att.Name = "DarknessHoverFarmAtt"
	att.Parent = root
	local vf = Instance.new("VectorForce")
	vf.Name, vf.Attachment0, vf.RelativeTo, vf.ApplyAtCenterOfMass = "DarknessHoverFarm", att, Enum.ActuatorRelativeTo.World, true
	vf.Force = Vector3.new(0, root.AssemblyMass * Workspace.Gravity, 0)
	vf.Parent = root
	fpHover = vf
end
local function fpRise(token)
	local root = hrp()
	if not root then return false end
	fpHoverSet(true)
	return fpTweenTo(root.Position + Vector3.new(0, FARM.Hover, 0), token)
end
local function fpPackFolder()
	local map = Workspace:FindFirstChild("Map")
	return map and map:FindFirstChild("Pacotes")
end
local function fpGoToPack(target, token, fast)
	local stand = standPoint(target.part)
	if fpFlyOn and not FARM.walk then
		local root = hrp()
		if not root then return false end
		fpHoverSet(true)
		root.CFrame = CFrame.new(stand + Vector3.new(0, FARM.Hover, 0))
		pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
		task.wait(.017)
		return fpTweenTo(stand + Vector3.new(0, 3, 0), token)
	end
	fpHoverSet(false)
	if AUTO_PACK_PACK_MOVE == "walk" then walkTo(stand, token) else tpTo(stand); if not fast then task.wait(.04) end end
	return autoPackAlive(token)
end
-- volta andando; com Dible Fly anda 20 studs no ar, em cima de um piso invisivel
FARM.walkBack = function(goal, token)
	local root, h = hrp(), hum()
	if not root or not h then return false end
	local floor, hb
	if fpFlyOn then
		local alto = root.Position + Vector3.new(0, FARM.Hover, 0)
		local pe = h.HipHeight + root.Size.Y / 2
		floor = Instance.new("Part")
		floor.Name, floor.Anchored, floor.Transparency, floor.Size = "DarknessAirFloor", true, 1, Vector3.new(12, 1, 12)
		local y = alto.Y - pe - 0.5
		floor.CFrame = CFrame.new(alto.X, y, alto.Z)
		floor.Parent = Workspace
		root.CFrame = root.CFrame.Rotation + (alto + Vector3.new(0, 0.2, 0))
		root.AssemblyLinearVelocity = Vector3.zero
		hb = RunService.Heartbeat:Connect(function()
			if root.Parent then floor.CFrame = CFrame.new(root.Position.X, y, root.Position.Z) end
		end)
	end
	local arrived = false
	local lastPos, lastT = root.Position, os.clock()
	while not fpAbort and autoPackAlive(token) and root.Parent and h.Health > 0 do
		local flat = Vector3.new(goal.X - root.Position.X, 0, goal.Z - root.Position.Z)
		if flat.Magnitude <= FARM.SnapDistance then arrived = true break end
		h:MoveTo(Vector3.new(goal.X, root.Position.Y, goal.Z))
		if os.clock() - lastT >= .6 then
			if (root.Position - lastPos).Magnitude < 1.2 then h.Jump = true end
			lastPos, lastT = root.Position, os.clock()
		end
		task.wait(.1)
	end
	if root.Parent then h:MoveTo(root.Position) end
	if hb then hb:Disconnect() end
	if floor then floor:Destroy() end
	if arrived and root.Parent then root.CFrame = root.CFrame.Rotation + goal end
	return arrived
end
local function fpTrip(token, allowDrop)
	fpAbort = false
	fpSyncSpeedBox()
	local goal = AUTO_PACK_RETURN + Vector3.new(0, 3, 0)
	local tripOn = true
	if allowDrop and fpDropOn then
		task.spawn(function()
			local t0 = os.clock()
			while tripOn and fpDropOn and autoPackActive(token) and os.clock() - t0 < FARM.DropDelay do task.wait(.05) end
			if tripOn and fpDropOn and autoPackActive(token) then fpAbort = true end
		end)
	end
	local ok
	FARM.snapGoal = goal
	if FARM.walk then
		ok = FARM.walkBack(goal, token)
	elseif fpFlyOn then
		ok = fpRise(token) and fpTweenTo(goal + Vector3.new(0, FARM.Hover, 0), token) and fpTweenTo(goal, token)
	else
		ok = fpTweenTo(goal, token)
	end
	FARM.snapGoal = nil
	tripOn = false
	if ok then
		fpAbort = false
		fpHoverSet(false)
		return "arrived"
	end
	if fpAbort then fpAbort = false; return "dropped" end
	return "stopped"
end
local fpDropRemote, fpWarnedDrop, fpDropSeen = nil, false, false
local function fpFindDrop()
	for _, path in ipairs({ FARM.DropRemote, { "Remotes", "Torneio", "LargarPack" } }) do
		local node = ReplicatedStorage
		for _, name in ipairs(path) do node = node and node:FindFirstChild(name) end
		if node then return node end
	end
	for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
		if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and (d.Name == "ManualDrop" or d.Name == "LargarPack") then return d end
	end
end
local function fpDrop()
	if not (fpDropRemote and fpDropRemote.Parent) then
		for _ = 1, 8 do
			fpDropRemote = fpFindDrop()
			if fpDropRemote then break end
			task.wait(.25)
		end
	end
	local r = fpDropRemote
	if not r then
		if not fpWarnedDrop then
			fpWarnedDrop = true
			notify("DropBack", "Remote de drop nao encontrado em ReplicatedStorage", "error", 4)
		end
		return false
	end
	if not fpDropSeen then
		fpDropSeen = true
		notify("DropBack", "Usando " .. r.Name, "info", 3)
	end
	if r:IsA("RemoteEvent") then return (pcall(function() r:FireServer() end)) end
	if r:IsA("RemoteFunction") then task.spawn(pcall, function() r:InvokeServer() end) return true end
	return false
end
local autoPackLoop
do
-- =================== AUTO PACK: reconhecer a carta ===================
local function fpPackUnit(prompt)
	local folder = fpPackFolder()
	if not folder or not prompt:IsDescendantOf(folder) then return nil end
	local unit, node = prompt.Parent, prompt.Parent
	while node and node ~= folder do
		local count = 0
		for _, d in ipairs(node:GetDescendants()) do
			if d:IsA("ProximityPrompt") then count += 1 end
		end
		if count > 1 then break end
		if node:IsA("Model") then unit = node end
		node = node.Parent
	end
	return unit
end
-- "digital" da carta: malhas e textos sem numero
local function fpSignature(unit)
	local list = {}
	for _, d in ipairs(unit:GetDescendants()) do
		if d:IsA("MeshPart") then
			list[#list + 1] = d.Name .. d.MeshId
		elseif d:IsA("SpecialMesh") then
			list[#list + 1] = d.MeshId
		elseif d:IsA("TextLabel") and not (d.Text:find("%d:%d%d") or d.Text:find("^%s*%d+%.?%d*%s*[smh]%s*$")) then
			list[#list + 1] = d.Text
		end
		for name, value in pairs(d:GetAttributes()) do
			if type(value) == "string" then list[#list + 1] = name .. "=" .. value end
		end
	end
	if #list == 0 then list[1] = unit.Name end
	table.sort(list)
	return table.concat(list, "|")
end
-- borda azul na carta salva (nil remove)
FARM.mark = function(unit)
	if unit and FARM.markObj and FARM.markObj.Parent == unit then return end
	if FARM.markConn then FARM.markConn:Disconnect() FARM.markConn = nil end
	if FARM.markObj then pcall(function() FARM.markObj:Destroy() end) FARM.markObj = nil end
	if not unit then return end
	pcall(function()
		local hl = Instance.new("Highlight")
		hl.Name = "DarknessSavedPack"
		hl.FillColor, hl.OutlineColor = Color3.fromRGB(240, 255, 0), Color3.fromRGB(240, 255, 0)
		hl.FillTransparency, hl.OutlineTransparency = 0.55, 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Adornee, hl.Parent = unit, unit
		FARM.markObj = hl
		local t0 = os.clock()
		FARM.markConn = RunService.Heartbeat:Connect(function()
			if not hl.Parent then
				if FARM.markConn then FARM.markConn:Disconnect() FARM.markConn = nil end
				return
			end
			local p = (math.sin((os.clock() - t0) * 4) + 1) / 2
			hl.OutlineTransparency = 0.35 * p
			hl.FillTransparency = 0.35 + 0.35 * p
		end)
	end)
end
-- o prompt sumiu / desligou?
local function fpPromptGone(prompt)
	local folder = fpPackFolder()
	return not (folder and prompt:IsDescendantOf(folder) and prompt.Enabled)
end
local function fpEnabledPrompts()
	local list, folder = {}, fpPackFolder()
	if folder then
		for _, d in ipairs(folder:GetDescendants()) do
			if d:IsA("ProximityPrompt") and d.Enabled then list[#list + 1] = d end
		end
	end
	return list
end
-- marca TUDO da carta escolhida
local function fpRemember(target)
	local unit = fpPackUnit(target.prompt)
	if not unit then return nil end
	local card = {
		prompt = target.prompt, part = target.part, unit = unit, sig = fpSignature(unit),
		home = target.part.Position, start = target.part.Position,
		marks = {}, others = {}, mine = {}, trail = {}, carried = false, delivered = false,
	}
	for _, d in ipairs(unit:GetDescendants()) do
		if d:IsA("TouchTransmitter") or d:IsA("ProximityPrompt") or d.Name == "PontoPegar" then card.marks[#card.marks + 1] = d end
	end
	for _, p in ipairs(fpEnabledPrompts()) do
		if p ~= target.prompt then card.others[p] = true end
	end
	return card
end
-- pegou? (prompt/touch sumiu, ou a carta passou a andar junto com voce)
local function fpTaken(card)
	if fpPromptGone(card.prompt) then return true end
	local folder = fpPackFolder()
	if not folder or not card.unit:IsDescendantOf(folder) then return true end
	for _, m in ipairs(card.marks) do
		if not m:IsDescendantOf(card.unit) then return true end
	end
	local root = hrp()
	return root ~= nil and card.part.Parent ~= nil
		and (card.part.Position - card.start).Magnitude > 6
		and (card.part.Position - root.Position).Magnitude <= 10
end
-- mesma carta mesmo que mude algum detalhe (75% igual)
local function fpSimilar(a, b)
	if a == b then return true end
	local count, na, nb, same = {}, 0, 0, 0
	for piece in a:gmatch("[^|]+") do count[piece] = (count[piece] or 0) + 1; na += 1 end
	for piece in b:gmatch("[^|]+") do
		nb += 1
		if (count[piece] or 0) > 0 then count[piece] -= 1; same += 1 end
	end
	return same / math.max(na, nb, 1) >= 0.75
end
-- procura SOMENTE a carta escolhida
-- dropPos: logo depois que o DropBack largou; duringTrip: enquanto volta pra coordenada
local function fpFind(card, dropPos, duringTrip)
	local root, now = hrp(), os.clock()
	-- por onde voce passou nos ultimos 8s (onde a carta pode ter caido)
	if root and card.carried then card.trail[#card.trail + 1] = { pos = root.Position, t = now } end
	while card.trail[1] and now - card.trail[1].t > 8 do table.remove(card.trail, 1) end
	local function nearTrail(pos)
		if dropPos and (pos - dropPos).Magnitude <= 25 then return true end
		for _, step in ipairs(card.trail) do
			if (pos - step.pos).Magnitude <= 25 then return true end
		end
		return false
	end
	-- a carta marcada, enquanto o prompt/unit dela existir e estiver habilitado, e a UNICA opcao:
	-- nunca cede lugar pra uma carta so "parecida" so porque apareceu perto.
	if card.prompt.Parent and card.prompt.Enabled and card.unit.Parent then
		local part = packPart(card.prompt)
		if part then
			local nearHome = (part.Position - card.home).Magnitude <= 12
			local skip = duringTrip and (nearHome or (root and (part.Position - root.Position).Magnitude <= 8))
			if not skip then return { prompt = card.prompt, part = part, unit = card.unit } end
			return nil
		end
	end
	-- trava: depois de pegar a carta escolhida, so ela serve ate ser entregue (dropou, levou hit, caiu).
	-- Se o jogo trocou a instancia, aceita so a parecida que reapareceu no seu rastro, onde caiu ou em casa.
	if not card.locked or card.delivered or card.unit.Parent then return nil end
	local other
	for _, d in ipairs(fpEnabledPrompts()) do
		local part = packPart(d)
		local unit = part and fpPackUnit(d)
		if unit and unit ~= card.unit and not card.others[d] and (part.Position - AUTO_PACK_RETURN).Magnitude > 25 and fpSimilar(fpSignature(unit), card.sig) then
			local nearHome = (part.Position - card.home).Magnitude <= 12
			local skip = duringTrip and (nearHome or (root and (part.Position - root.Position).Magnitude <= 8))
			if card.mine[d] or nearTrail(part.Position) or nearHome then
				card.mine[d] = true
				if not skip then other = { prompt = d, part = part, unit = unit } end
			else
				card.others[d] = true -- outra carta igual em outro lugar: ignora
			end
		end
	end
	return other
end
-- =================== AUTO PACK: camera ===================
local function fpFirstPerson(prompt, part) -- visao de cima, parada, enquanto pega
	local BIND = "DarknessPackEye"
	local camera = cam()
	local kind = camera and camera.CameraType
	local focus = promptWorldPosition(prompt, part) -- ponto fixo: a camera nao treme
	local view = CFrame.lookAt(focus + Vector3.new(0, 16, 3), focus)
	pcall(function() camera.CameraType = Enum.CameraType.Scriptable end)
	RunService:BindToRenderStep(BIND, Enum.RenderPriority.Camera.Value + 2, function()
		local c = cam()
		if c then c.CFrame = view end
	end)
	return function()
		pcall(function() RunService:UnbindFromRenderStep(BIND) end)
		pcall(function() cam().CameraType = kind == Enum.CameraType.Scriptable and Enum.CameraType.Custom or kind end)
		local root, c = hrp(), cam()
		if root and c then
			local flat = Vector3.new(AUTO_PACK_RETURN.X - root.Position.X, 0, AUTO_PACK_RETURN.Z - root.Position.Z)
			local dir = flat.Magnitude > .1 and flat.Unit or root.CFrame.LookVector
			root.CFrame = CFrame.lookAt(root.Position, root.Position + dir)
			c.CFrame = CFrame.lookAt(root.Position - dir * 12 + Vector3.new(0, 6, 0), root.Position + dir * 10)
		end
	end
end
-- =================== AUTO PACK: passos ===================
-- 1) da UM tp, fica parado e clica ate pegar
local function fpGrab(card, target, token)
	card.prompt, card.part, card.unit = target.prompt, target.part, target.unit or card.unit
	card.start = target.part.Position
	card.marks = {}
	for _, d in ipairs(card.unit:GetDescendants()) do
		if d:IsA("TouchTransmitter") or d:IsA("ProximityPrompt") or d.Name == "PontoPegar" then card.marks[#card.marks + 1] = d end
	end
	FARM.mark(card.unit)
	local prompt, part = card.prompt, card.part
	fpGoToPack(target, token, false)
	do -- para do lado do pack (nao dentro dele, o que arremessa e reseta)
		local r = hrp()
		if r then r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero end
	end
	local restoreCam = fpFirstPerson(prompt, part)
	task.wait(.15)
	local began, got = os.clock(), false
	while autoPackAlive(token) and os.clock() - began < 6 do
		local root = hrp()
		if not root then break end
		if fpTaken(card) then
			got = (card.start - root.Position).Magnitude <= 20
			break
		end
		pcClick(prompt, part, token)
		local t = os.clock()
		while os.clock() - t < .35 and not fpTaken(card) do task.wait() end
	end
	restoreCam()
	return got
end
-- 2) volta pra coordenada; so para se ESSA carta aparecer
local function fpReturn(card, token)
	local watching, seen = true, false
	task.spawn(function()
		task.wait(.3)
		while watching and autoPackActive(token) do
			if fpFind(card, nil, true) then seen, fpAbort = true, true end
			task.wait(.05)
		end
	end)
	local result = fpTrip(token, true)
	watching = false
	if result == "dropped" and not seen then
		local root = hrp()
		local dropPos = root and root.Position or card.home
		fpDrop()
		task.wait(FARM.DropHold)
		local t = os.clock()
		while autoPackAlive(token) and os.clock() - t < 6 do
			local found = fpFind(card, dropPos)
			if found then
				card.prompt, card.unit = found.prompt, found.unit
				return result, found
			end
			task.wait(.05)
		end
	end
	return result, nil
end
local function fpWaitLegitPick(token, ctx)
	local folder = fpPackFolder()
	if not folder then return false end
	local picked = false
	local conn = ProximityPromptService.PromptTriggered:Connect(function(prompt, who)
		if who == lp and prompt:IsDescendantOf(folder) then picked = true end
	end)
	while not picked and autoPackActive(token) and ctx.mode == "legit" and fpPackFolder() == folder do task.wait(.1) end
	conn:Disconnect()
	return picked and autoPackAlive(token)
end
-- escolhe a PRIMEIRA carta (mais perto ou pelas areas)
local function fpSearch(token, ctx)
	local root = hrp()
	local list = collectPacks(ctx)
	if ctx.allAreas then return pickPack(list, root.Position) end
	local ranks = selectedAreaRanks(ctx)
	if #ranks == 0 then return nil end
	if ctx.cursor > #ranks then ctx.cursor = 1 end
	local rank = ranks[ctx.cursor]
	local origin, target = areaSpot(rank), nil
	if origin then
		tpTo(origin)
		for _ = 1, 36 do
			task.wait(.067)
			if not autoPackActive(token) then break end
			target = pickPackInArea(collectPacks(ctx), areaOrder[rank] or rank, origin)
			if target then break end
		end
	end
	ctx.cursor = ctx.cursor + 1
	return target
end
-- =================== AUTO PACK: ciclo ===================
function autoPackLoop(token, ctx)
	local warnedFolder, lastPrioWarn = false, 0
	local card, lastSeen, lastHome = nil, 0, nil
	local function release() -- a carta sumiu: libera pra buscar outra
		lastHome, card = card.home, nil
		FARM.mark(nil)
	end
	fpAbort = false
	FARM.mark(nil)
	FARM.walk = ctx.mode == "walk"
	if fpFlyOn and ctx.mode ~= "legit" and not FARM.walk then fpRise(token) end
	while autoPackActive(token) do
		FARM.walk = ctx.mode == "walk"
		if FARM.walk then fpHoverSet(false) end
		local root = hrp()
		if not root or not hum() then fpHoverSet(false); task.wait(.5) continue end
		if not fpPackFolder() then
			if not warnedFolder then
				warnedFolder = true
				notify("Auto Pack", "workspace.Map.Pacotes nao encontrado", "error", 4)
			end
			task.wait(2)
		elseif ctx.mode == "legit" then
			if fpWaitLegitPick(token, ctx) then
				task.wait(.033)
				fpTrip(token, false)
			end
		else
			local target
			if card then
				target = fpFind(card)
				if target then
					lastSeen = os.clock()
				else
					-- fica travada na escolhida; so solta quando ela sumiu de verdade
					local folder = fpPackFolder()
					local gone = not (folder and card.unit:IsDescendantOf(folder))
					local limit = card.locked and FARM.LockTimeout or (gone and 1.5 or FARM.RepickWait)
					if os.clock() - lastSeen > limit then release() end
				end
			else
				local first = fpSearch(token, ctx)
				if not first and lastHome and ctx.allAreas then
					-- nada carregado perto: volta na area do ultimo pack
					tpTo(lastHome)
					lastHome = nil
					task.wait(1)
					first = fpSearch(token, ctx)
				end
				if first then
					card = fpRemember(first)
					if card then
						target, lastSeen = first, os.clock()
					end
				elseif ctx.prio and ctx.allAreas and os.clock() - lastPrioWarn > 15 then
					lastPrioWarn = os.clock()
					notify("Auto Farm Priority", "Nenhum pack com " .. PRIO.Name .. " ativo (" .. PRIO.Min .. "-" .. PRIO.Max .. ")", "info", 3)
				end
			end
			if not target then
				task.wait(.15)
			elseif fpGrab(card, target, token) then
				card.carried, card.delivered, card.locked = true, false, true
				local result, again = fpReturn(card, token)
				while again and autoPackAlive(token) and fpGrab(card, again, token) do
					result, again = fpReturn(card, token)
				end
				lastSeen = os.clock()
				if result == "arrived" then
					card.delivered, card.locked = true, false
					task.wait(1.5) -- entregou: se ela nao voltar, vai buscar outra
					if not fpFind(card) then release() end
				else
					card.carried = false
				end
				if autoPackAlive(token) then task.wait(.2) end
			else
				task.wait(.2)
			end
		end
	end
	if token == autoPackGeneration or not autoPackOn then FARM.mark(nil) end
	fpHoverSet(false)
end
end
local function startPack(ctx, on)
	if on and winLink and winLink.isOn() then
		notify("Auto Pack", "Desligue o Auto Win antes de usar o Auto Pack", "error", 3)
		local t = ctx.prio and prioToggle or autoPackToggle
		if t then task.defer(t, false) end
		return
	end
	if not on then
		if packKind ~= ctx.name then return end
		packKind = nil
		autoPackOn = false
		autoPackGeneration += 1
		fpAbort = false
		fpHoverSet(false)
		pcall(function() RunService:UnbindFromRenderStep("DarknessPackAim") end)
		pcall(function() RunService:UnbindFromRenderStep("DarknessPackLook") end)
		return
	end
	local other = ctx.prio and autoPackToggle or prioToggle
	if packKind and packKind ~= ctx.name and other then task.defer(other, false) end
	packKind = ctx.name
	autoPackOn = true
	autoPackGeneration += 1
	local token = autoPackGeneration
	fpAbort = false
	areaOrder = getOrderedAreaIds()
	ctx.cursor = 1
	fpSyncSpeedBox()
	task.spawn(function()
		task.wait(.1)
		if token == autoPackGeneration then autoPackLoop(token, ctx) end
	end)
end
local function setAutoPack(on) startPack(PACKCTX.normal, on) end
autoPackToggle = addToggle(farm, "Auto Pack", setAutoPack)
addToggle(farm, "Tp Safe", function(on)
	FARM.SnapDistance = on and 120 or 200
end, "Auto Pack: tp na coordenada a 120 studs em vez de 200")
local FP_MODES = {
	{ key = "legit", name = "Legit", desc = "Voce pega o pack e ele volta sozinho" },
	{ key = "walk", name = "Walk", desc = "Teleporta ate o pack e volta andando" },
}
local function selInk()
	return (T.a.R * .299 + T.a.G * .587 + T.a.B * .114) > .55 and Color3.new(0, 0, 0) or Color3.new(1, 1, 1)
end
local function selCard(height)
	local card = rowFrame(farm, height, false)
	card.ClipsDescendants = true
	local stroke = mkStroke(card, "line", 1)
	stroke.Transparency = .6
	return card
end
local function selText(parent, props, role)
	props.Parent, props.BackgroundTransparency = parent, 1
	props.Font = props.Font or Enum.Font.GothamBold
	local l = new("TextLabel", props)
	if role then paint(l, { TextColor3 = role }) end
	return l
end
local function buildModeSelect(ctx)
	local card = selCard(84)
	selText(card, { Position = UDim2.fromOffset(12, 7), Size = UDim2.fromOffset(60, 16), Text = "MODO", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left }, "a")
	local desc = selText(card, { Position = UDim2.fromOffset(72, 7), Size = UDim2.new(1, -84, 0, 16), Text = "", Font = Enum.Font.Gotham, TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd }, "dim")
	local rail = new("Frame", { Parent = card, Position = UDim2.fromOffset(8, 30), Size = UDim2.new(1, -16, 0, 44), BorderSizePixel = 0 })
	mkCorner(rail, 10)
	paint(rail, { BackgroundColor3 = "bg" })
	local pill = new("Frame", { Parent = rail, Position = UDim2.new(0, 4, 0, 4), Size = UDim2.new(1 / #FP_MODES, -8, 1, -8), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
	mkCorner(pill, 8)
	mkGrad(pill, "a", "b", 20)
	local labels = {}
	local function refresh(animate)
		pill.Visible = false
		desc.Text = ""
		for i, m in ipairs(FP_MODES) do
			local sel = ctx.mode == m.key
			labels[i].TextColor3 = sel and selInk() or T.dim
			if sel then
				pill.Visible = true
				local goal = UDim2.new((i - 1) / #FP_MODES, 4, 0, 4)
				if animate == true then tween(pill, .22, { Position = goal }) else pill.Position = goal end
				desc.Text = tr(m.desc)
			end
		end
	end
	for i, m in ipairs(FP_MODES) do
		local b = new("TextButton", { Parent = rail, Position = UDim2.fromScale((i - 1) / #FP_MODES, 0), Size = UDim2.fromScale(1 / #FP_MODES, 1), BackgroundTransparency = 1,
			Text = "", AutoButtonColor = false, ZIndex = 2 })
		labels[i] = selText(b, { Size = UDim2.fromScale(1, 1), Text = m.name, TextSize = 13 })
		track(b.Activated:Connect(function()
			ctx.mode = ctx.mode == m.key and "tween" or m.key
			refresh(true)
		end))
	end
	reg(refresh)
end
local function buildAreaSelect(ctx, title)
	local CLOSED, OPEN = 48, 180
	local card = selCard(CLOSED)
	local head = new("TextButton", { Parent = card, Size = UDim2.new(1, 0, 0, CLOSED), BackgroundTransparency = 1, Text = "", AutoButtonColor = false })
	selText(head, { Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -100, 0, 14), Text = title, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left }, "a")
	local value = selText(head, { Position = UDim2.fromOffset(12, 24), Size = UDim2.new(1, -100, 0, 16), Text = "", TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, "text")
	local badge = selText(head, { AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -40, .5, 0), Size = UDim2.fromOffset(38, 20), Text = "", TextSize = 11 }, "text")
	badge.BackgroundTransparency = 0
	paint(badge, { BackgroundColor3 = "bg" })
	mkRound(badge)
	local arrow = selText(head, { AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -10, .5, 0), Size = UDim2.fromOffset(22, 22), Text = "▼", TextSize = 11 }, "a")
	local chips = {}
	local function chip(parent, key, text)
		local b = new("TextButton", { Parent = parent, Text = "", AutoButtonColor = false, BorderSizePixel = 0 })
		mkCorner(b, 8)
		local fill = new("Frame", { Parent = b, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0 })
		mkCorner(fill, 8)
		mkGrad(fill, "a", "b", 20)
		local stroke = new("UIStroke", { Parent = b, Thickness = 1, Transparency = .55, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
		local label = selText(b, { Size = UDim2.fromScale(1, 1), Text = text, TextSize = 12, ZIndex = 2 })
		chips[key] = { b = b, fill = fill, stroke = stroke, label = label }
		return b
	end
	local allBtn = chip(card, "All", "TODAS AS AREAS")
	allBtn.Position, allBtn.Size = UDim2.fromOffset(8, CLOSED + 4), UDim2.new(1, -16, 0, 34)
	local grid = new("Frame", { Parent = card, Position = UDim2.fromOffset(8, CLOSED + 46), Size = UDim2.new(1, -16, 0, 76), BackgroundTransparency = 1 })
	new("UIGridLayout", { Parent = grid, CellSize = UDim2.new(.25, -5, 0, 35), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder })
	for i = 1, 8 do chip(grid, i, "Area " .. i).LayoutOrder = i end
	local function refresh()
		local chosen = selectedAreaRanks(ctx)
		for key, c in pairs(chips) do
			local sel
			if key == "All" then sel = ctx.allAreas else sel = not ctx.allAreas and ctx.areas[key] == true end
			c.b.BackgroundColor3 = T.bg
			c.fill.BackgroundTransparency = sel and 0 or 1
			c.stroke.Color = sel and T.a or T.line
			c.label.TextColor3 = sel and selInk() or T.text
		end
		value.Text = tr(ctx.allAreas and "Todas as areas" or ("Area " .. table.concat(chosen, ", ")))
		badge.Text = (ctx.allAreas and 8 or #chosen) .. "/8"
	end
	for key, c in pairs(chips) do
		track(c.b.Activated:Connect(function()
			areaOrder = getOrderedAreaIds()
			if key == "All" then
				ctx.allAreas = true
				table.clear(ctx.areas)
			else
				if ctx.areas[key] and not ctx.allAreas then
					table.clear(ctx.areas)
					ctx.allAreas = true
				else
					table.clear(ctx.areas)
					ctx.areas[key] = true
					ctx.allAreas = false
				end
			end
			ctx.cursor = 1
			refresh()
			if packKind == ctx.name then startPack(ctx, true) end
		end))
	end
	reg(refresh)
	local open = false
	track(head.Activated:Connect(function()
		open = not open
		tween(card, .22, { Size = UDim2.new(1, 0, 0, open and OPEN or CLOSED) })
		tween(arrow, .22, { Rotation = open and 180 or 0 })
	end))
	return refresh
end
buildModeSelect(PACKCTX.normal)
local fpSpeedFrame = new("Frame", { Parent = farm, Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1 })
fpSpeedBox = new("TextBox", { Parent = fpSpeedFrame, Size = UDim2.new(1, -78, 1, 0), ClearTextOnFocus = false, Font = Enum.Font.GothamBold, PlaceholderText = "Tween Speed (studs/s)", Text = "", TextSize = 14 })
mkCorner(fpSpeedBox, 10)
paint(fpSpeedBox, { BackgroundColor3 = "item", TextColor3 = "text", PlaceholderColor3 = "dim" })
mkStroke(fpSpeedBox, "line", 1.5)
local fpAutoBtn = new("TextButton", { Parent = fpSpeedFrame, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(70, 40), BackgroundColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBlack, Text = "AUTO", TextSize = 14, AutoButtonColor = true, BorderSizePixel = 0 })
mkCorner(fpAutoBtn, 10)
mkGrad(fpAutoBtn, "a", "b", 45)
paint(fpAutoBtn, { TextColor3 = "bg" })
track(fpSpeedBox.FocusLost:Connect(function()
	local n = tonumber(fpSpeedBox.Text)
	if n and n > 0 then
		FARM.TweenSpeed = math.clamp(n, 1, FARM.SpeedMax)
		fpSpeedBox.Text = tostring(FARM.TweenSpeed)
	else
		FARM.TweenSpeed = nil
		fpSyncSpeedBox()
	end
end))
track(fpAutoBtn.Activated:Connect(function()
	FARM.TweenSpeed = nil
	fpSyncSpeedBox()
	notify("Tween Speed", "Seguindo o WalkSpeed atual", "info", 2)
end))
track(lp.CharacterAdded:Connect(function() task.delay(1, fpSyncSpeedBox) end))
fpSyncSpeedBox()
buildAreaSelect(PACKCTX.normal, "AREAS DO AUTO PACK")
addToggle(farm, "DropBack", function(on)
	fpDropOn = on
end)
addSlider(farm, "Drop apos (segundos)", 1, 10, FARM.DropDelay, function(v) FARM.DropDelay = math.clamp(tonumber(v) or 3, 1, 10) end)
addSlider(farm, "Altura do Dible Fly", 5, 100, 20, function(v) FARM.Hover = math.floor(v) end)
addToggle(farm, "Dible Fly", function(on)
	fpFlyOn = on
	if not on then fpHoverSet(false) end
end)
addSection(farm, "Priorities")
prioToggle = addToggle(farm, "Auto Farm Priority", function(on) startPack(PACKCTX.prio, on) end)
buildModeSelect(PACKCTX.prio)
buildAreaSelect(PACKCTX.prio, "AREAS DA PRIORIDADE")
winStopHooks[#winStopHooks + 1] = function()
	if packKind == "normal" and autoPackToggle then autoPackToggle(false) end
	if packKind == "prio" and prioToggle then prioToggle(false) end
end
end
local eventsTab = createTab("Events", "✦")
addSection(eventsTab, "World Event")
addNote(eventsTab, "World Event automation", 34, T.dim)
robotToggle = addToggle(eventsTab, "Farm Robot", setRobot)
cellToggle = addToggle(eventsTab, "Coletar Celulas", setCell)
;do local __ok, __err = pcall(function()
	addSection(eventsTab, "Presentes")
	local MARTELO = "MarteloNatalino"
	local DISTANCIA = 1
	local INTERVALO_BUSCA = 5
	local INTERVALO_CLICK = 0.15
	local PONTO_INICIAL = Vector3.new(-3600, -1798, -3566)
	local on, gen, prioRainbow = false, 0, false
	-- ordem de caca quando esta em "Todos"
	local TIPOS = {
		{ key = "Dourada", prefix = "Dourado_" },
		{ key = "Roxa", prefix = "Roxo_" },
		{ key = "Vermelha", prefix = "Vermelho_" },
		{ key = "Verde", prefix = "Verde_" },
	}
	local selecionados = { Dourada = true, Roxa = true, Vermelha = true, Verde = true }
	local autoColossal = false
	local presentToggle
	local function getFolder()
		local polo = Workspace:FindFirstChild("PoloSul")
		return polo and polo:FindFirstChild("Presentes")
	end
	-- retorna centro, tamanho e CFrame do presente (nil se sumiu ou ficou invisivel)
	local function getBox(obj)
		local visible, first = false, nil
		local list = obj:GetDescendants()
		list[#list + 1] = obj
		for _, d in ipairs(list) do
			if d:IsA("BasePart") then
				first = first or d
				if d.Transparency < 1 then visible = true break end
			end
		end
		if not visible then return nil end
		if obj:IsA("Model") then
			local cf, size = obj:GetBoundingBox()
			return cf.Position, size, cf
		end
		local part = obj:IsA("BasePart") and obj or first
		return part.Position, part.Size, part.CFrame
	end
	local function valid(obj)
		local folder = getFolder()
		return obj ~= nil and folder ~= nil and obj:IsDescendantOf(folder) and getBox(obj) ~= nil
	end
	-- o presente tem alguma peca com esse comeco de nome? (ex: Visual.Roxo_Fita_Y)
	local function temPeca(obj, prefix)
		for _, d in ipairs(obj:GetDescendants()) do
			if d.Name:sub(1, #prefix) == prefix then return true end
		end
		return false
	end
	-- presente mais perto do primeiro tipo que existir
	local function pick()
		local folder, root = getFolder(), hrp()
		if not (folder and root) then return nil end
		local list = folder:GetChildren()
		for _, tipo in ipairs(TIPOS) do
			if selecionados[tipo.key] then
				local best, bestDist = nil, math.huge
				for _, obj in ipairs(list) do
					if temPeca(obj, tipo.prefix) then
						local pos = getBox(obj)
						if pos then
							local d = (pos - root.Position).Magnitude
							if d < bestDist then best, bestDist = obj, d end
						end
					end
				end
				if best then return best, tipo.key end
			end
		end
		return nil
	end
	local function equip()
		local char, h = lp.Character, hum()
		if not (char and h) then return nil end
		local tool = char:FindFirstChild(MARTELO)
		if tool then return tool end
		local backpack = lp:FindFirstChildOfClass("Backpack")
		tool = backpack and backpack:FindFirstChild(MARTELO)
		if tool then h:EquipTool(tool) end
		return char:FindFirstChild(MARTELO)
	end
	local function goTo(obj)
		local root = hrp()
		local center, size, cf = getBox(obj)
		if not (root and center) then return end
		local side = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z)
		side = side.Magnitude > .1 and side.Unit or Vector3.new(1, 0, 0)
		local pos = center + side * (size.X / 2 + DISTANCIA)
		pos = Vector3.new(pos.X, center.Y - size.Y / 2 + 3, pos.Z)
		root.CFrame = CFrame.lookAt(pos, Vector3.new(center.X, pos.Y, center.Z))
		root.AssemblyLinearVelocity = Vector3.zero
	end
	-- presente Rainbow: o que tiver dentro uma peca "Rainbow_Fita..." (igual ao modelo Presente_Rainbow)
	local function findRainbow()
		local folder = getFolder()
		if not folder then return nil end
		for _, obj in ipairs(folder:GetChildren()) do
			local found = obj.Name:sub(1, 12) == "Rainbow_Fita"
			if not found then
				for _, d in ipairs(obj:GetDescendants()) do
					if d.Name:sub(1, 12) == "Rainbow_Fita" then found = true break end
				end
			end
			if found and getBox(obj) then return obj end
		end
		return nil
	end
	local function loop(token)
		local target, targetKind, rainbow, colossal = nil, nil, nil, nil
		local warned, warnedEmpty = false, false
		local lastSearch, lastRainbow, lastClick = -INTERVALO_BUSCA, 0, 0
		-- ao ativar: vai pro local dos presentes e espera carregar
		local start = hrp()
		if start then
			start.CFrame = CFrame.new(PONTO_INICIAL)
			start.AssemblyLinearVelocity = Vector3.zero
			task.wait(1)
		end
		while on and alive and token == gen do
			-- outra funcao que teleporta foi ligada: desliga para nao brigar
			if robotOn or cellOn or digOn then presentToggle(false) break end
			local h = hum()
			if h and hrp() and h.Health > 0 then
				local now = os.clock()
				-- Colossal passa na frente de tudo ate sumir
				colossal = nil
				if autoColossal then
					local folder = getFolder()
					local obj = folder and folder:FindFirstChild("PresenteColossal")
					if obj and getBox(obj) then colossal = obj end
				end
				if prioRainbow then
					if rainbow and not valid(rainbow) then rainbow, lastRainbow = nil, 0 end
					if not rainbow and now - lastRainbow >= 0.3 then
						lastRainbow = now
						rainbow = findRainbow()
						if rainbow then notify("Auto Presentes", "Rainbow encontrado!", "info", 3) end
					end
				else
					rainbow = nil
				end
				-- sumiu ou mudou o Select: procura o proximo na hora
				if target and (not valid(target) or not selecionados[targetKind]) then
					target = nil
					lastSearch = -INTERVALO_BUSCA
				end
				if not colossal and not rainbow and not target and now - lastSearch >= INTERVALO_BUSCA then
					lastSearch = now
					target, targetKind = pick()
					if not target and not warnedEmpty then
						warnedEmpty = true
						local folder = getFolder()
						notify("Auto Presentes", folder and ("Nenhum presente do tipo escolhido (" .. #folder:GetChildren() .. " itens na pasta)") or "Pasta PoloSul.Presentes nao encontrada", "error", 6)
					elseif target then
						warnedEmpty = false
					end
				end
				local current = colossal or rainbow or target
				if current and on and token == gen and valid(current) then
					local tool = equip()
					if not tool and not warned then
						warned = true
						notify("Auto Presentes", MARTELO .. " nao encontrado na mochila", "error", 4)
					end
					goTo(current)
					if tool and os.clock() - lastClick >= INTERVALO_CLICK then
						lastClick = os.clock()
						CFG.Click(tool, current)
					end
				end
			else
				target, rainbow, colossal = nil, nil, nil
			end
			task.wait(0.05)
		end
	end
	local function setPresentes(v)
		if v == on then return end
		on = v
		CFG.PresentesOn = v
		gen += 1
		if not v then return end
		if winLink and winLink.isOn() then winLink.ui(false) end
		if robotOn and robotToggle then robotToggle(false) end
		if cellOn and cellToggle then cellToggle(false) end
		if digOn and digToggle then digToggle(false) end
		for _, f in ipairs(winStopHooks) do pcall(f, "presentes") end
		local token = gen
		task.spawn(loop, token)
	end
	presentToggle = addToggle(eventsTab, "Auto Presentes", setPresentes, "Quebra os presentes do Polo Sul com o martelo")
	do
		local row = rowFrame(eventsTab, 68, false)
		new("TextLabel", { Parent = row, Position = UDim2.fromOffset(12, 7), Size = UDim2.new(1, -24, 0, 16), BackgroundTransparency = 1, Text = "Select Farm (pode marcar varios)", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left })
		local nomes = { "Todos", "Dourada", "Vermelha", "Roxa", "Verde" }
		local botoes = {}
		local function pintar()
			for nome, b in pairs(botoes) do
				local sel = selecionados[nome]
				if nome == "Todos" then
					sel = selecionados.Dourada and selecionados.Vermelha and selecionados.Roxa and selecionados.Verde
				end
				b.BackgroundColor3 = sel and T.a or T.bg
				b.TextColor3 = sel and Color3.fromRGB(10, 10, 14) or Color3.new(1, 1, 1)
			end
		end
		for i, nome in ipairs(nomes) do
			local b = new("TextButton", { Parent = row, Position = UDim2.new((i - 1) / 5, i == 1 and 6 or 3, 0, 30), Size = UDim2.new(1 / 5, -6, 0, 30), BorderSizePixel = 0, AutoButtonColor = false, Text = nome, Font = Enum.Font.GothamBold, TextSize = 11 })
			mkCorner(b, 8)
			botoes[nome] = b
			track(b.Activated:Connect(function()
				if nome == "Todos" then
					for key in pairs(selecionados) do selecionados[key] = true end
				else
					selecionados[nome] = not selecionados[nome]
				end
				pintar()
			end))
		end
		reg(pintar)
		pintar()
	end
	addToggle(eventsTab, "Priorize Rainbow Presents", function(v) prioRainbow = v end, "Vai no Rainbow e volta quando ele sumir")
	addToggle(eventsTab, "Auto Destroy Colossal Present", function(v) autoColossal = v end, "Ignora o resto ate o Colossal sumir")
	winStopHooks[#winStopHooks + 1] = function(from)
		if from ~= "presentes" and on and presentToggle then presentToggle(false) end
	end
end) if not __ok then warn("[DarknessHub] bloco 1 (linha 3330): " .. tostring(__err)) end end
;do local __ok, __err = pcall(function()
local TweenService = game:GetService("TweenService")
local WIN = {
	Dest = Vector3.new(-3023, -1498, 295),
	TweenSpeed = 80,
	PvpMap = "MapaPvP",
	PvpPack = "PackPvP",
	PvpBody = "Corpo",
	PvpPoint = "PontoPegar",
	StandToward = Vector3.new(4, 3, 407),
	Retry = 0.5 / 3,
	Reach = 28,
	ClickWait = 0.05,
	Refire = 0.02,
	Hover = 20,
	Descend = 15,
	DropDelay = 4,
	SnapWait = 1.5,
	SnapGap = 0.05,
	SpeedMult = 1,
	ZigZag = false,
	ZigWidth = 8,
	ZigStop = 3,
	SnapSide = 200,
	SnapUp = 200,
	SnapDown = 200,
	PackSide = 230,
	PackUp = 230,
	PackDown = 10,
	DropRemote = { "Remotes", "Torneio", "LargarPack" },
}
local AIM = "DarknessPackLook"
local autoWinOn, winAbort, gen = false, false, 0
local Stats = game:GetService("Stats")
local function clickWait()
	local ok, ping = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
	if ok and type(ping) == "number" and ping > 0 then
		return math.clamp(ping / 1000 * 1.2 + 0.04, WIN.ClickWait, 0.35)
	end
	return WIN.ClickWait
end
local dodgeOn, dropBackOn = false, false
local winMode = "Normal"
local heldRoot
local warned = {}
local function warnOnce(key, title, msg)
	if warned[key] then return end
	warned[key] = true
	notify(title, msg, "error", 4)
end
local function charAlive()
	local r, h = hrp(), hum()
	return r ~= nil and h ~= nil and h.Health > 0
end
local function active(token) return alive and autoWinOn and token == gen end
local function running(token) return active(token) and not winAbort and charAlive() end
local hoverForce, hoverAtt
local function hoverOff()
	if hoverForce then pcall(function() hoverForce:Destroy() end) end
	if hoverAtt then pcall(function() hoverAtt:Destroy() end) end
	hoverForce, hoverAtt = nil, nil
end
local function hoverOn()
	local root = hrp()
	if not root then return end
	if hoverForce and hoverForce.Parent == root then return end
	hoverOff()
	local att = Instance.new("Attachment")
	att.Name = "DarknessHoverAtt"
	att.Parent = root
	local vf = Instance.new("VectorForce")
	vf.Name = "DarknessHover"
	vf.Attachment0 = att
	vf.RelativeTo = Enum.ActuatorRelativeTo.World
	vf.ApplyAtCenterOfMass = true
	vf.Force = Vector3.new(0, root.AssemblyMass * Workspace.Gravity, 0)
	vf.Parent = root
	hoverForce, hoverAtt = vf, att
end
local function speedNow() return math.clamp((tonumber(WIN.TweenSpeed) or 80) * WIN.SpeedMult, 1, 200) end
local zigPack
local packTaken
local function inZone(pos, center, side, up, down)
	local d = pos - center
	return Vector3.new(d.X, 0, d.Z).Magnitude <= side and d.Y >= -down and d.Y <= up
end
local function snapTo(root, position)
	pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
	root.CFrame = CFrame.new(position) * root.CFrame.Rotation
end
local function destSnap(pos)
	if inZone(pos, WIN.Dest, WIN.SnapSide, WIN.SnapUp, WIN.SnapDown) and packTaken() then return WIN.Dest end
end
local function zigMove(root, goal, speed, token, snap)
	local from, rot = root.Position, root.CFrame.Rotation
	local delta = goal - from
	local dist = delta.Magnitude
	local side = Vector3.new(-delta.Z, 0, delta.X).Unit
	local wave = math.max(WIN.ZigWidth * 4, speed * .35)
	local gone = 0
	while running(token) and hrp() == root do
		gone = math.min(gone + speed * RunService.Heartbeat:Wait(), dist)
		if not running(token) or hrp() ~= root then break end
		local base = from + delta * (gone / dist)
		local u = (gone / wave) % 1
		local tri = u < .25 and 4 * u or (u < .75 and 2 - 4 * u or 4 * u - 4)
		local amp = WIN.ZigZag and math.min(WIN.ZigWidth, dist - gone) or 0
		if zigPack then
			amp = math.min(amp, math.max(0, Vector3.new(base.X - zigPack.X, 0, base.Z - zigPack.Z).Magnitude - WIN.ZigStop))
		end
		root.CFrame = CFrame.new(base + side * (tri * amp)) * rot
		local hit = snap and snap(root.Position)
		if hit then snapTo(root, hit) return true end
		if gone >= dist then return true end
	end
	return false
end
local function tweenTo(position, token, zig, snap)
	local speed = speedNow()
	while speed <= 0 do
		if not running(token) then return false end
		task.wait(.2)
		speed = speedNow()
	end
	local root = hrp()
	if not root then return false end
	local hit0 = snap and snap(root.Position)
	if hit0 then snapTo(root, hit0) return running(token) end
	local dist = (position - root.Position).Magnitude
	if dist < 1 then return running(token) end
	local char = root.Parent
	local collided = {}
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") and d.CanCollide then collided[d] = true end
	end
	local stepped = RunService.Stepped:Connect(function()
		for p in pairs(collided) do if p.Parent then p.CanCollide = false end end
	end)
	local hb = RunService.Heartbeat:Connect(function()
		if root.Parent then root.AssemblyLinearVelocity = Vector3.zero end
	end)
	local completed = false
	local flat = Vector3.new(position.X - root.Position.X, 0, position.Z - root.Position.Z)
	if zig and WIN.ZigZag and flat.Magnitude > 1 then
		completed = zigMove(root, position, speed, token, snap)
	else
	local goal = CFrame.new(position) * root.CFrame.Rotation
	local tw = TweenService:Create(root, TweenInfo.new(math.max(dist / speed, .03), Enum.EasingStyle.Linear), { CFrame = goal })
	tw:Play()
	while true do
		local st = tw.PlaybackState
		if st == Enum.PlaybackState.Completed then completed = true break end
		if st == Enum.PlaybackState.Cancelled then break end
		if not running(token) or hrp() ~= root then tw:Cancel() break end
		local hit = snap and snap(root.Position)
		if hit then tw:Cancel() snapTo(root, hit) completed = true break end
		task.wait()
	end
	end
	stepped:Disconnect()
	hb:Disconnect()
	for p in pairs(collided) do if p.Parent then pcall(function() p.CanCollide = true end) end end
	return completed and running(token)
end
local function travel(ground, token, snapArg)
	local pk = Workspace:FindFirstChild(WIN.PvpMap)
	pk = pk and pk:FindFirstChild(WIN.PvpPack)
	local body = pk and (pk:FindFirstChild(WIN.PvpBody, true) or pk)
	zigPack = nil
	local snap = snapArg or ((ground - WIN.Dest).Magnitude < 1 and destSnap or nil)
	if body then
		local p = body:IsA("BasePart") and body or body:FindFirstChildWhichIsA("BasePart", true)
		zigPack = p and p.Position
	end
	if not dodgeOn then
		hoverOff()
		return tweenTo(ground, token, true, snap)
	end
	local root = hrp()
	if not root then return false end
	hoverOn()
	local cruiseY = math.max(root.Position.Y, ground.Y) + WIN.Hover
	if not tweenTo(Vector3.new(root.Position.X, cruiseY, root.Position.Z), token, nil, snap) then return false end
	root = hrp()
	if not root then return false end
	if not tweenTo(Vector3.new(ground.X, cruiseY, ground.Z), token, true, snap) then return false end
	local ok = tweenTo(ground, token, nil, snap)
	if ok then hoverOff() end
	return ok
end
local function getPack()
	local map = Workspace:FindFirstChild(WIN.PvpMap)
	return map and map:FindFirstChild(WIN.PvpPack) or nil
end
local cachedPoint, cachedPack
local function getPoint(pack)
	pack = pack or getPack()
	if not pack then cachedPoint, cachedPack = nil, nil return nil end
	if cachedPoint and cachedPack == pack and cachedPoint.Parent and cachedPoint:IsDescendantOf(pack) then
		return cachedPoint
	end
	cachedPoint, cachedPack = pack:FindFirstChild(WIN.PvpPoint, true), pack
	return cachedPoint
end
packTaken = function()
	local pack = getPack()
	return pack ~= nil and #pack:GetChildren() == 0
end
local function packPart(pack)
	local body = pack:FindFirstChild(WIN.PvpBody, true)
	if body then
		if body:IsA("BasePart") then return body end
		local p = body:FindFirstChildWhichIsA("BasePart", true)
		if p then return p end
	end
	if pack:IsA("BasePart") then return pack end
	if pack:IsA("Model") and pack.PrimaryPart then return pack.PrimaryPart end
	return pack:FindFirstChildWhichIsA("BasePart", true)
end
local function packPrompt(pack)
	local first
	for _, d in ipairs(pack:GetDescendants()) do
		if d:IsA("ProximityPrompt") then
			if d.Enabled then return d end
			first = first or d
		end
	end
	return first
end
local function standPoint(part)
	local flat = Vector3.new(WIN.StandToward.X - part.Position.X, 0, WIN.StandToward.Z - part.Position.Z)
	local dir = flat.Magnitude > .1 and flat.Unit or Vector3.new(0, 0, 1)
	return part.Position + dir * 3
end
local function promptWorldPosition(prompt, part)
	local p = prompt.Parent
	if p and p:IsA("Attachment") then return p.WorldPosition end
	return part.Position
end
local function unbindAim() pcall(function() RunService:UnbindFromRenderStep(AIM) end) end
local function clickPrompt(prompt)
	pcall(function()
		prompt.RequiresLineOfSight = false
		prompt.HoldDuration = 0
		prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance, WIN.Reach)
	end)
	if typeof(fireproximityprompt) == "function" then
		pcall(fireproximityprompt, prompt)
	else
		pcall(function() prompt:InputHoldBegin() prompt:InputHoldEnd() end)
	end
end
local function sideSpot(part)
	local flat = Vector3.new(WIN.StandToward.X - part.Position.X, 0, WIN.StandToward.Z - part.Position.Z)
	local dir = flat.Magnitude > .1 and flat.Unit or Vector3.new(0, 0, 1)
	local side = Vector3.new(-dir.Z, 0, dir.X)
	return part.Position + side * 2 + Vector3.new(0, 2, 0)
end
local function fastGrab(token)
	local began, moved = os.clock(), false
	while active(token) and charAlive() and os.clock() - began < WIN.SnapWait do
		local pack, root = getPack(), hrp()
		local part = pack and packPart(pack)
		local point = pack and getPoint(pack)
		local prompt = point and packPrompt(pack)
		if part and root and prompt and prompt.Enabled then
			if not moved then
				if not inZone(root.Position, part.Position, WIN.PackSide, WIN.PackUp, WIN.PackDown) then return false end
				moved = true
				root.AssemblyLinearVelocity = Vector3.zero
				root.CFrame = CFrame.new(sideSpot(part)) * root.CFrame.Rotation
			end
			clickPrompt(prompt)
			RunService.Heartbeat:Wait()
			if not (prompt.Parent and prompt.Enabled and getPoint()) then return true end
		else
			RunService.Heartbeat:Wait()
		end
	end
	return false
end
local function regrab(token, seed)
	local clicked, goneAt, held = seed, nil, false
	local quiet = seed and os.clock() + math.max(WIN.Retry, clickWait()) or 0
	local function strike()
		if not (active(token) and charAlive()) or os.clock() < quiet then return end
		local pack, root = getPack(), hrp()
		local part = pack and packPart(pack)
		if not (part and root) then return end
		local point = getPoint(pack)
		local prompt = point and packPrompt(pack)
		local spot = (prompt and promptWorldPosition(prompt, part) or part.Position) + Vector3.new(0, 3, 0)
		if not (prompt and prompt.Enabled) or (spot - root.Position).Magnitude > 10 then return end
		pcall(function()
			prompt.RequiresLineOfSight = false
			prompt.HoldDuration = 0
			prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance, WIN.Reach)
		end)
		if typeof(fireproximityprompt) == "function" then
			pcall(fireproximityprompt, prompt)
		else
			held = not held
			pcall(function()
				if held then prompt:InputHoldBegin() else prompt:InputHoldEnd() end
			end)
		end
		clicked = point
	end
	local pack = getPack()
	local added = pack and pack.DescendantAdded:Connect(function() task.defer(strike) end)
	local early = RunService.PreSimulation:Connect(function()
		strike()
		if clicked and not getPoint() then
			goneAt = goneAt or os.clock()
			if os.clock() - goneAt >= .1 then winAbort = true end
		end
	end)
	local result
	while active(token) and charAlive() do
		strike()
		if clicked and not getPoint() then
			goneAt = goneAt or os.clock()
			if os.clock() - goneAt >= .1 then result = clicked break end
		else
			goneAt = nil
			local pack, root = getPack(), hrp()
			local part = pack and packPart(pack)
			if part and root then
				local spot = part.Position + Vector3.new(0, 3, 0)
				if (spot - root.Position).Magnitude > 6 and winMode == "Tp" then
					hoverOff()
					snapTo(root, spot)
					strike()
				elseif (spot - root.Position).Magnitude > 6 then
					-- Regrab uses the highest supported tween speed, then clicks immediately.
					travel(spot, token, function(pos)
						if part.Parent and inZone(pos, part.Position, WIN.PackSide, WIN.PackUp, WIN.PackDown) then return part.Position + Vector3.new(0, 3, 0) end
					end)
					strike()
				end
			end
		end
		winAbort = false
		RunService.Heartbeat:Wait()
	end
	early:Disconnect()
	winAbort = false
	if added then added:Disconnect() end
	return result
end
local function stolen(from)
	local pack = getPack()
	local part, root = pack and packPart(pack), hrp()
	if not (part and root and from) then return false end
	if (part.Position - from).Magnitude < 12 or (part.Position - root.Position).Magnitude < 14 then return false end
	for _, p in ipairs(Players:GetPlayers()) do
		local other = p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
		if other and (other.Position - part.Position).Magnitude < 7 then return true end
	end
	return false
end
local function pickup(token)
	if not getPack() then
		warnOnce("pack", "Auto Win", "workspace." .. WIN.PvpMap .. "." .. WIN.PvpPack .. " nao encontrado")
	end
	return regrab(token)
end
local function waitTaken(point, token)
	local since = os.clock()
	while running(token) do
		if getPoint() ~= point then return true end
		if os.clock() - since > math.max(WIN.Retry, clickWait()) then
			local again = pickup(token)
			if again then point = again end
			since = os.clock()
		else
			task.wait()
		end
	end
	return false
end
local dropRemote
local function resolveDrop()
	if dropRemote and dropRemote.Parent then return dropRemote end
	local node = ReplicatedStorage
	for _, name in ipairs(WIN.DropRemote) do node = node and node:FindFirstChild(name) end
	if not node then
		for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
			if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and (d.Name == "LargarPack" or d.Name == "ManualDrop") then node = d break end
		end
	end
	dropRemote = node
	return node
end
local function fireDrop()
	local r = resolveDrop()
	if not r then
		warnOnce("drop", "DropBack", "ReplicatedStorage." .. table.concat(WIN.DropRemote, ".") .. " nao encontrado")
		return false
	end
	if r:IsA("RemoteEvent") then
		return (pcall(function() r:FireServer() end))
	elseif r:IsA("RemoteFunction") then
		task.spawn(pcall, function() r:InvokeServer() end)
		return true
	end
	return false
end
local function releaseHold()
	if heldRoot then pcall(function() heldRoot.Anchored = false end) end
	heldRoot = nil
end
local function deliver(token)
	while active(token) do
		local done, dropDue, lost = false, false, false
		local seed, grabbed
		local pack = getPack()
		local part = pack and packPart(pack)
		local from = part and part.Position
		local guard = RunService.Heartbeat:Connect(function()
			if not done and not lost and active(token) and (getPoint() or stolen(from)) then
				lost = true
				winAbort = true
			end
		end)
		local timer
		if dropBackOn then
			timer = task.delay(WIN.DropDelay, function()
				if not done and not lost and dropBackOn and active(token) then
					dropDue = true
					winAbort = true
				end
			end)
		end
		local ok = travel(WIN.Dest, token)
		done = true
		guard:Disconnect()
		if timer then pcall(task.cancel, timer) end
		if lost then
			winAbort = false
		elseif ok then
			return "arrived"
		elseif dropDue then
			winAbort = false
			fireDrop()
			do
				local pk = getPack()
				local pt, r = pk and packPart(pk), hrp()
				if pt and r then
					hoverOff()
					snapTo(r, sideSpot(pt))
				end
			end
			grabbed = fastGrab(token)
		else
			return nil
		end
		if not grabbed and not regrab(token, seed) then return nil end
	end
	return nil
end
local function cleanup()
	winAbort = false
	hoverOff()
	unbindAim()
	releaseHold()
	pcall(function() VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game) end)
end
local function huntWait(token, secs)
	local gui = new("ScreenGui", { Name = "DarknessTpWait", ResetOnSpawn = false, DisplayOrder = 2147483000, IgnoreGuiInset = true })
	gui.Parent = guiParent()
	local W = math.min(360, Workspace.CurrentCamera.ViewportSize.X - 16)
	local card = new("Frame", { Parent = gui, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 0, -80), Size = UDim2.fromOffset(W, 64), BackgroundColor3 = Color3.fromRGB(190, 14, 30), BorderSizePixel = 0 })
	mkCorner(card, 16)
	new("UIGradient", { Parent = card, Color = ColorSequence.new(Color3.fromRGB(255, 52, 68), Color3.fromRGB(150, 6, 20)), Rotation = 90 })
	new("UIStroke", { Parent = card, Color = Color3.fromRGB(255, 190, 196), Thickness = 2.5 })
	local label = new("TextLabel", { Parent = card, Position = UDim2.fromOffset(16, 8), Size = UDim2.new(1, -112, 0, 30), BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 22, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left, Text = "" })
	local barBg = new("Frame", { Parent = card, Position = UDim2.new(0, 16, 1, -18), Size = UDim2.new(1, -112, 0, 6), BackgroundColor3 = Color3.fromRGB(90, 0, 10), BorderSizePixel = 0 })
	mkCorner(barBg, 3)
	local fill = new("Frame", { Parent = barBg, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
	mkCorner(fill, 3)
	local skip = new("TextButton", { Parent = card, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -12, .5, 0), Size = UDim2.fromOffset(78, 38), BackgroundColor3 = Color3.new(1, 1, 1), Text = "Skip", Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = Color3.fromRGB(170, 8, 24), AutoButtonColor = true, BorderSizePixel = 0 })
	mkCorner(skip, 10)
	local skipped = false
	skip.Activated:Connect(function() skipped = true end)
	pcall(function()
		TweenService:Create(card, TweenInfo.new(.35, Enum.EasingStyle.Back), { Position = UDim2.new(.5, 0, 0, 20) }):Play()
	end)
	local endAt = os.clock() + secs
	while active(token) and not skipped do
		local left = endAt - os.clock()
		if left <= 0 then break end
		label.Text = string.format("Buscando em %.1fs", left)
		fill.Size = UDim2.fromScale(left / secs, 1)
		RunService.Heartbeat:Wait()
	end
	gui:Destroy()
end
local function winTripleClick(token)
	while active(token) do
		local pack, root = getPack(), hrp()
		local part = pack and packPart(pack)
		local prompt = pack and packPrompt(pack)
		if part and root and prompt and prompt.Enabled and (promptWorldPosition(prompt, part) - root.Position).Magnitude <= 12 then
			for _ = 1, 10 do
				if not (active(token) and prompt.Parent and prompt.Enabled) then break end
				clickPrompt(prompt)
				task.wait(0.05)
			end
		end
		task.wait(1)
	end
end
local function winLoop(token)
	task.spawn(winTripleClick, token)
	while active(token) do
		winAbort = false
		if not charAlive() then
			hoverOff()
			task.wait(.1)
			continue
		end
		local point = pickup(token)
		if not active(token) then break end
		if not point then
			task.wait()
			continue
		end
		if waitTaken(point, token) and deliver(token) == "arrived" then
			notify("Auto Win", "Destino alcancado", "info", 3)
			if winMode == "Tp" then huntWait(token, 8) end
		end
	end
	if token == gen or not autoWinOn then cleanup() end
end
local function setAutoWin(on)
	on = on and true or false
	if on == autoWinOn then return end
	if on then
		if robotOn and robotToggle then robotToggle(false) end
		if cellOn and cellToggle then cellToggle(false) end
		if digOn and digToggle then digToggle(false) end
		for _, f in ipairs(winStopHooks) do pcall(f) end
		table.clear(warned)
		autoWinOn = true
		gen += 1
		local token = gen
		winAbort = false
		task.spawn(function()
			task.wait()
			if autoWinOn and token == gen then winLoop(token) end
		end)
	else
		autoWinOn = false
		gen += 1
		cleanup()
	end
end
local function setDodge(on)
	on = on and true or false
	if on == dodgeOn then return end
	dodgeOn = on
	if not on then hoverOff() end
end
winLink = {
	set = setAutoWin,
	dropDelay = function(v) WIN.DropDelay = math.clamp(tonumber(v) or 4, 1, 10) end,
	dodge = setDodge,
	drop = function(on) dropBackOn = on and true or false end,
	mode = function(m) winMode = (m == "Tp") and "Tp" or "Normal" end,
	speed = function(v) WIN.TweenSpeed = v end,
	height = function(v) WIN.Hover = v end,
	zig = function(on) WIN.ZigZag = on and true or false end,
	isOn = function() return autoWinOn end,
}
end) if not __ok then warn("[DarknessHub] bloco 2 (linha 3561): " .. tostring(__err)) end end
local acceptedNow = {}
local function acceptedKey(key) return acceptedNow[key] == true end
local function saveAccept(key) acceptedNow[key] = true end
local function showTpConfirm(onResult, titleText, warnText)
	local gui = new("ScreenGui", { Name = "DarknessTpConfirm", ResetOnSpawn = false, DisplayOrder = 2147483000, IgnoreGuiInset = true })
	gui.Parent = guiParent()
	local scrim = new("TextButton", { Parent = gui, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = .4, BorderSizePixel = 0, Text = "", AutoButtonColor = false, Active = true })
	local card = new("Frame", { Parent = scrim, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .45), Size = UDim2.fromOffset(310, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
	mkCorner(card, 14)
	mkGrad(card, "panel", "bg", 90)
	mkStroke(card, "line", 1.5)
	new("UIPadding", { Parent = card, PaddingTop = UDim.new(0, 18), PaddingBottom = UDim.new(0, 16), PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18) })
	new("UIListLayout", { Parent = card, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder })
	local title = new("TextLabel", { Parent = card, Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 17, Text = titleText or "Modo Tp", TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1 })
	paint(title, { TextColor3 = "text" })
	local warnLbl = new("TextLabel", { Parent = card, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2,
		Text = warnText or "Aviso: o modo Tp teleporta direto ate o pack e pode causar desqualificacao ou ban. Todo o risco e seu." })
	paint(warnLbl, { TextColor3 = "a" })
	local checks, boxes, bothAt = { false, false }, {}, nil
	local function mkCheck(i, text)
		local row = new("TextButton", { Parent = card, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 2 + i })
		local box = new("Frame", { Parent = row, Position = UDim2.fromOffset(0, 4), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, BorderSizePixel = 0 })
		mkCorner(box, 6)
		mkStroke(box, "line", 1.5)
		local tick = new("TextLabel", { Parent = box, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "✓", Font = Enum.Font.GothamBlack, TextSize = 16, Visible = false })
		paint(tick, { TextColor3 = "a" })
		local lbl = new("TextLabel", { Parent = row, Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -32, 1, 0), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
		paint(lbl, { TextColor3 = "text" })
		boxes[i] = tick
		row.Activated:Connect(function()
			checks[i] = not checks[i]
			tick.Visible = checks[i]
			if checks[1] and checks[2] then bothAt = bothAt or os.clock() else bothAt = nil end
		end)
	end
	mkCheck(1, "Li e concordo")
	mkCheck(2, "Assumo minha responsabilidade")
	local row = new("Frame", { Parent = card, Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = 5 })
	new("UIListLayout", { Parent = row, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), HorizontalAlignment = Enum.HorizontalAlignment.Right, VerticalAlignment = Enum.VerticalAlignment.Center })
	local cancelBtn = new("TextButton", { Parent = row, Size = UDim2.fromOffset(110, 34), Text = "Cancelar", Font = Enum.Font.GothamBlack, TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0 })
	mkCorner(cancelBtn, 9)
	paint(cancelBtn, { BackgroundColor3 = "item", TextColor3 = "text" })
	mkStroke(cancelBtn, "line", 1)
	local sendBtn = new("TextButton", { Parent = row, Size = UDim2.fromOffset(130, 34), Text = "Enviar", Font = Enum.Font.GothamBlack, TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) })
	mkCorner(sendBtn, 9)
	mkGrad(sendBtn, "a", "b", 45)
	paint(sendBtn, { TextColor3 = "bg" })
	local t0, done, hb = os.clock(), false, nil
	local function state()
		local now = os.clock()
		if now - t0 < 5 then return false, "Aguarde " .. math.ceil(5 - (now - t0)) .. "s" end
		if not bothAt then return false, "Marque as duas" end
		if now - bothAt < 3 then return false, "Aguarde " .. math.ceil(3 - (now - bothAt)) .. "s" end
		return true, "Enviar"
	end
	local function finish(result)
		if done then return end
		done = true
		if hb then hb:Disconnect() end
		gui:Destroy()
		onResult(result)
	end
	hb = game:GetService("RunService").Heartbeat:Connect(function()
		local ok, txt = state()
		sendBtn.Text = txt
		sendBtn.BackgroundTransparency = ok and 0 or .55
	end)
	cancelBtn.Activated:Connect(function() finish(false) end)
	sendBtn.Activated:Connect(function()
		if (state()) then finish(true) end
	end)
end
local function showSpeedConfirm(onResult)
	showTpConfirm(onResult, "Tween Speed", "Aviso: acima de 120 o tween fica rapido demais e pode causar desqualificacao. Todo o risco e seu.")
end
local pvpTab = createTab("PvP", "⚔")
addSection(pvpTab, "Auto Win")
winLink.ui = addToggle(pvpTab, "Auto Win", function(on) winLink.set(on) end)
do
	local mode, asking = "Normal", false
	local row = rowFrame(pvpTab, 46)
	local lbl = new("TextLabel", { Parent = row, Position = UDim2.fromOffset(14, 0), Size = UDim2.new(0, 70, 1, 0), BackgroundTransparency = 1, Text = "Modo", Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left })
	paint(lbl, { TextColor3 = "text" })
	local btns = {}
	local function sync()
		for name, b in pairs(btns) do
			local sel = name == mode
			b.BackgroundColor3 = sel and T.a or T.item
			b.TextColor3 = sel and T.bg or T.text
		end
	end
	local function mk(name, x)
		local b = new("TextButton", { Parent = row, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, x, .5, 0), Size = UDim2.fromOffset(76, 30), Text = name, Font = Enum.Font.GothamBlack, TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0 })
		mkCorner(b, 8)
		btns[name] = b
		return b
	end
	mk("Normal", -92).Activated:Connect(function()
		mode = "Normal"
		winLink.mode("Normal")
		sync()
	end)
	mk("Tp", -10).Activated:Connect(function()
		if mode == "Tp" or asking then return end
		if acceptedKey("tp") then
			mode = "Tp"
			winLink.mode("Tp")
			sync()
			return
		end
		asking = true
		showTpConfirm(function(ok)
			asking = false
			if ok then
				saveAccept("tp")
				mode = "Tp"
				winLink.mode("Tp")
			end
			sync()
		end)
	end)
	sync()
end
do
	local SPEED_CAP = 120
	local speedUnlocked, showingSpeedConfirm, speedHandle = acceptedKey("speed"), false, nil
	local function applySpeed(v) winLink.speed(math.floor(v)) end
	local function onSpeedSlide(v)
		if v > SPEED_CAP and not speedUnlocked then
			applySpeed(SPEED_CAP)
			if speedHandle then speedHandle.set(SPEED_CAP) end
			if not showingSpeedConfirm then
				showingSpeedConfirm = true
				showSpeedConfirm(function(ok)
					showingSpeedConfirm = false
					if ok then
						speedUnlocked = true
						saveAccept("speed")
					elseif speedHandle then
						speedHandle.set(SPEED_CAP)
					end
				end)
			end
			return
		end
		applySpeed(v)
	end
	speedHandle = addSlider(pvpTab, "Tween Speed", 1, 200, 80, onSpeedSlide)
end
addToggle(pvpTab, "ZigZag", function(on) winLink.zig(on) end)
addSection(pvpTab, "Dible Fly")
winLink.dodgeUI = addToggle(pvpTab, "Dible Fly", function(on) winLink.dodge(on) end, "Sobe na altura escolhida, cruza voando e desce no destino")
addSlider(pvpTab, "Altura do Dible Fly", 5, 100, 20, function(v) winLink.height(math.floor(v)) end)
addSection(pvpTab, "DropBack")
winLink.dropUI = addToggle(pvpTab, "DropBack", function(on) winLink.drop(on) end, "Larga o pack no meio da viagem e repega na hora")
addSlider(pvpTab, "Drop apos (segundos)", 1, 10, 4, function(v) winLink.dropDelay(v) end)
;do local __ok, __err = pcall(function()
	local TAMANHO = 17
	local on, gen = false, 0
	local originais = {}
	local function restaurar()
		for part, o in pairs(originais) do
			pcall(function()
				part.Size, part.Transparency, part.CanCollide, part.Massless = o.size, o.transparency, o.collide, o.massless
			end)
		end
		table.clear(originais)
	end
	local function aumentarHitbox()
		for _, p in ipairs(Players:GetPlayers()) do
			local root = p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			if root then
				if not originais[root] then
					originais[root] = { size = root.Size, transparency = root.Transparency, collide = root.CanCollide, massless = root.Massless }
				end
				root.Size = Vector3.new(TAMANHO, TAMANHO, TAMANHO)
				root.Transparency, root.CanCollide, root.Massless = 0.8, false, true
			end
		end
	end
	local function loop(token)
		local lastWarn = -5
		while on and alive and token == gen do
			aumentarHitbox()
			local h, char = hum(), lp.Character
			-- pausa o bat enquanto o Auto Presentes usa o martelo
			if h and char and h.Health > 0 and not CFG.PresentesOn then
				local bat = char:FindFirstChild(CFG.BatName)
				if not bat then
					local backpack = lp:FindFirstChildOfClass("Backpack")
					local guardado = backpack and backpack:FindFirstChild(CFG.BatName)
					if guardado then
						h:EquipTool(guardado)
						bat = char:FindFirstChild(CFG.BatName)
					elseif os.clock() - lastWarn >= 5 then
						lastWarn = os.clock()
						notify("Protect Pack", "Por favor equipe o bat", "error", 4)
					end
				end
				if bat then CFG.Click(bat) end
			end
			task.wait(0.1)
		end
		if token == gen or not on then restaurar() end
	end
	addSection(pvpTab, "Protect Pack")
	addToggle(pvpTab, "Protect Pack", function(v)
		if v == on then return end
		on = v
		gen += 1
		if v then task.spawn(loop, gen) else restaurar() end
	end, "Equipa o bat, ataca sozinho e hitbox 17 nos players")
end) if not __ok then warn("[DarknessHub] bloco 3 (linha 4293): " .. tostring(__err)) end end
track(lp.CharacterAdded:Connect(function()
	if robotOn then returnCF = nil end
end))
local weak = { __mode = "k" }
local noCd = {
	on = false, orig = setmetatable({}, weak), lastTrig = setmetatable({}, weak), pending = setmetatable({}, weak),
	conns = {}, attrs = {},
}
local function ncTrack(c) noCd.conns[#noCd.conns + 1] = c end
local function fireFallback(p)
	if not (p and p.Parent) then return false end
	if typeof(fireproximityprompt) == "function" and pcall(fireproximityprompt, p) then return true end
	return pcall(function()
		p:InputHoldBegin()
		task.wait(math.max(p.HoldDuration, 0.05))
		p:InputHoldEnd()
	end)
end
local function ncPatch(p)
	if not p:IsA("ProximityPrompt") then return end
	if noCd.orig[p] == nil then noCd.orig[p] = p.HoldDuration end
	p.HoldDuration = 0
	ncTrack(p:GetPropertyChangedSignal("HoldDuration"):Connect(function()
		if noCd.on and p.HoldDuration ~= 0 then p.HoldDuration = 0 end
	end))
	ncTrack(p:GetPropertyChangedSignal("Enabled"):Connect(function()
		local t = noCd.lastTrig[p]
		if noCd.on and not p.Enabled and t and os.clock() - t < 10 then p.Enabled = true end
	end))
	local holders = { p }
	if p.Parent then holders[2] = p.Parent end
	for _, holder in ipairs(holders) do
		for name, v in pairs(holder:GetAttributes()) do
			if type(v) == "number" and v ~= 0 and string.find(string.lower(name), "cooldown", 1, true) then
				noCd.attrs[#noCd.attrs + 1] = { holder, name, v }
				pcall(function() holder:SetAttribute(name, 0) end)
			end
		end
	end
end
local function setNoCd(on)
	if noCd.on == on then return end
	noCd.on = on
	if on then
		for _, o in ipairs(Workspace:GetDescendants()) do
			if o:IsA("ProximityPrompt") then pcall(ncPatch, o) end
		end
		ncTrack(Workspace.DescendantAdded:Connect(function(o)
			if o:IsA("ProximityPrompt") then pcall(ncPatch, o) end
		end))
		ncTrack(ProximityPromptService.PromptTriggered:Connect(function(p)
			noCd.lastTrig[p] = os.clock()
			noCd.pending[p] = nil
		end))
		ncTrack(ProximityPromptService.PromptButtonHoldBegan:Connect(function(p)
			local stamp = os.clock()
			noCd.pending[p] = stamp
			task.delay(0.3, function()
				if noCd.on and noCd.pending[p] == stamp and (noCd.lastTrig[p] or 0) < stamp then
					noCd.pending[p] = nil
					fireFallback(p)
				end
			end)
		end))
		ncTrack(ProximityPromptService.PromptButtonHoldEnded:Connect(function(p) noCd.pending[p] = nil end))
		task.spawn(function()
			while noCd.on and alive do
				local now = os.clock()
				for p, t in pairs(noCd.lastTrig) do
					if now - t > 10 then noCd.lastTrig[p] = nil
					elseif p.Parent and not p.Enabled then p.Enabled = true end
				end
				task.wait(0.25)
			end
		end)
	else
		for _, c in ipairs(noCd.conns) do pcall(function() c:Disconnect() end) end
		noCd.conns = {}
		for p, h in pairs(noCd.orig) do
			if p.Parent then pcall(function() p.HoldDuration = h end) end
		end
		noCd.orig = setmetatable({}, weak)
		for _, a in ipairs(noCd.attrs) do pcall(function() a[1]:SetAttribute(a[2], a[3]) end) end
		noCd.attrs = {}
	end
end
setNoCd(true)
;(function(page)
	addSection(page, "Admin Abuse")
	addNote(page, "In Progress...", 40, "dim")
end)(createTab("Admin Abuse", "♛"))
local visual = createTab("Visual", "◈")
addSection(visual, "Server-style notices")
addNote(visual, "Rotating notices are shown locally on your screen. They do not send messages to other players.", 48, "dim")
local noticeMessages = {
	"More updates tomorrow!",
	"We will not be held responsible if you get banned!",
	"If you have any questions, join our Discord server!",
	"Thanks for using DarknessHub!",
	"Stay tuned for the next update!",
}
local noticesEnabled = false
local noticeIndex = 0
addToggle(visual, "Rotating Notices (1 min)", function(on)
	noticesEnabled = on
	if on then
		task.spawn(function()
			while noticesEnabled and alive do
				task.wait(60)
				if not noticesEnabled or not alive then break end
				noticeIndex = noticeIndex % #noticeMessages + 1
				notify("SERVER", noticeMessages[noticeIndex], "info", 5)
			end
		end)
	end
end)
do
	local prefs = env.__DarknessPrefs or { ann = true, msg = true }
	env.__DarknessPrefs = prefs
	local msgTab = createTab("Msg", "✉")
	local H = 380
	local BOTTOM = 80
	local blocked = env.__DarknessChatBlocked or {}
	env.__DarknessChatBlocked = blocked -- [userId] = nome
	local root = new("Frame", { Parent = msgTab, Size = UDim2.new(1, 0, 0, H), BackgroundTransparency = 1, ClipsDescendants = true })
	local head = new("Frame", { Parent = root, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 })
	local title = new("TextLabel", { Parent = head, Size = UDim2.new(1, -130, 1, 0), BackgroundTransparency = 1, Text = "Chat do Hub", Font = Enum.Font.GothamBlack, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left })
	paint(title, { TextColor3 = "a" })
	local blockedBtn = new("TextButton", { Parent = head, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, 0, .5, 0), Size = UDim2.fromOffset(122, 26), Text = "Bloqueados (0)", Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false, BorderSizePixel = 0 })
	mkCorner(blockedBtn, 8)
	paint(blockedBtn, { BackgroundColor3 = "item", TextColor3 = "text" })
	local feed = new("ScrollingFrame", { Parent = root, Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 1, -(34 + BOTTOM)), BackgroundColor3 = T.item, BackgroundTransparency = .35, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y })
	mkCorner(feed, 12)
	mkStroke(feed, "line", 1)
	paint(feed, { ScrollBarImageColor3 = "a" })
	new("UIListLayout", { Parent = feed, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder })
	new("UIPadding", { Parent = feed, PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 10) })
	local hint = new("TextLabel", { Parent = feed, LayoutOrder = 0, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = "Ninguém falou ainda.\nToque 2 vezes numa mensagem para responder ou bloquear.\nSó aparece pra quem está com o hub.", Font = Enum.Font.Gotham, TextSize = 12, TextWrapped = true, TextColor3 = T.dim })

	-- parte de baixo: resposta + campo
	local bottom = new("Frame", { Parent = root, Position = UDim2.new(0, 0, 1, -BOTTOM), Size = UDim2.new(1, 0, 0, BOTTOM), BackgroundTransparency = 1 })
	local chip = new("Frame", { Parent = bottom, Position = UDim2.fromOffset(0, 4), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = T.item, BorderSizePixel = 0, Visible = false })
	mkCorner(chip, 8)
	mkStroke(chip, "a", 1)
	local chipLbl = new("TextLabel", { Parent = chip, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -44, 1, 0), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd })
	paint(chipLbl, { TextColor3 = "text" })
	local chipX = new("TextButton", { Parent = chip, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -6, .5, 0), Size = UDim2.fromOffset(24, 22), Text = "X", Font = Enum.Font.GothamBlack, TextSize = 11, AutoButtonColor = false, BorderSizePixel = 0 })
	mkCorner(chipX, 6)
	paint(chipX, { BackgroundColor3 = "item", TextColor3 = "a" })
	local inputRow = new("Frame", { Parent = bottom, Position = UDim2.fromOffset(0, 36), Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1 })
	local input = new("TextBox", { Parent = inputRow, Size = UDim2.new(1, -78, 1, 0), BackgroundColor3 = T.item, BorderSizePixel = 0, Text = "", PlaceholderText = "Escreva uma mensagem...", ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, MultiLine = false })
	mkCorner(input, 10)
	mkStroke(input, "line", 1.5)
	new("UIPadding", { Parent = input, PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) })
	paint(input, { BackgroundColor3 = "item", TextColor3 = "text", PlaceholderColor3 = "dim" })
	local sendBtn = new("TextButton", { Parent = inputRow, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(70, 40), Text = "Enviar", Font = Enum.Font.GothamBlack, TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) })
	mkCorner(sendBtn, 10)
	mkGrad(sendBtn, "a", "b", 45)
	paint(sendBtn, { TextColor3 = "bg" })

	local entries, order, replyTo, overlay = {}, 0, nil, nil
	local thumbs = {}
	local function avatarInto(img, userId)
		if thumbs[userId] then img.Image = thumbs[userId] return end
		task.spawn(function()
			local ok, url = pcall(function()
				return Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
			end)
			if ok and url then
				thumbs[userId] = url
				if img.Parent then img.Image = url end
			end
		end)
	end
	local function blockedCount()
		local n = 0
		for _ in pairs(blocked) do n += 1 end
		return n
	end
	local function refreshCount() blockedBtn.Text = "Bloqueados (" .. blockedCount() .. ")" end
	refreshCount()
	local function closeOverlay()
		if overlay then overlay:Destroy() overlay = nil end
	end
	local function openCard(w, h)
		closeOverlay()
		overlay = new("TextButton", { Parent = root, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = .5, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 20, Active = true })
		overlay.Activated:Connect(closeOverlay)
		local card = new("Frame", { Parent = overlay, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(w, h), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = true })
		mkCorner(card, 12)
		mkGrad(card, "panel", "bg", 90)
		mkStroke(card, "line", 1.5)
		return card
	end
	local function cardTitle(card, text)
		local l = new("TextLabel", { Parent = card, Position = UDim2.fromOffset(12, 6), Size = UDim2.new(1, -24, 0, 26), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamBlack, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd })
		paint(l, { TextColor3 = "text" })
	end
	local function cardBtn(card, text, y, cb, danger)
		local b = new("TextButton", { Parent = card, Position = UDim2.fromOffset(12, y), Size = UDim2.new(1, -24, 0, 32), Text = text, Font = Enum.Font.GothamBlack, TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0 })
		mkCorner(b, 9)
		if danger then
			b.BackgroundColor3 = Color3.fromRGB(190, 20, 36)
			b.TextColor3 = Color3.new(1, 1, 1)
		else
			paint(b, { BackgroundColor3 = "item", TextColor3 = "text" })
		end
		b.Activated:Connect(cb)
		return b
	end
	local function clean(s) return (tostring(s):gsub("[%[%]|\r\n]", " ")) end
	local function clearReply()
		replyTo = nil
		chip.Visible = false
	end
	local function setReply(e)
		replyTo = { name = e.name, snip = clean(e.body):sub(1, 20) }
		chipLbl.Text = "Respondendo a " .. e.display .. ": " .. replyTo.snip
		chip.Visible = true
		pcall(function() input:CaptureFocus() end)
	end
	local function setBlocked(userId, name, on)
		blocked[userId] = on and name or nil
		for _, e in ipairs(entries) do
			if e.userId == userId then e.row.Visible = not on end
		end
		refreshCount()
	end
	local function openMenu(e)
		local card = openCard(232, e.mine and 124 or 162)
		cardTitle(card, e.display)
		cardBtn(card, "Responder", 38, function()
			closeOverlay()
			setReply(e)
		end)
		local y = 76
		if not e.mine then
			cardBtn(card, "Bloquear", y, function()
				closeOverlay()
				setBlocked(e.userId, e.display, true)
				notify("Chat", e.display .. " bloqueado", "info", 3)
			end, true)
			y += 38
		end
		cardBtn(card, "Cancelar", y, closeOverlay)
	end
	local function openBlocked()
		local card = openCard(270, 230)
		cardTitle(card, "Bloqueados")
		local list = new("ScrollingFrame", { Parent = card, Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 1, -86), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y })
		new("UIListLayout", { Parent = list, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.Name })
		local any = false
		for userId, name in pairs(blocked) do
			any = true
			local r = new("Frame", { Parent = list, Name = tostring(name):lower() .. userId, Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = T.item, BorderSizePixel = 0 })
			mkCorner(r, 8)
			new("TextLabel", { Parent = r, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -110, 1, 0), BackgroundTransparency = 1, Text = tostring(name), Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd })
			local ub = new("TextButton", { Parent = r, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -6, .5, 0), Size = UDim2.fromOffset(94, 24), Text = "Desbloquear", Font = Enum.Font.GothamBlack, TextSize = 11, AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = T.a, TextColor3 = T.bg })
			mkCorner(ub, 7)
			ub.Activated:Connect(function()
				setBlocked(userId, nil, false)
				openBlocked()
			end)
		end
		if not any then
			new("TextLabel", { Parent = list, Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Text = "Ninguém bloqueado.", Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = T.dim })
		end
		cardBtn(card, "Fechar", 230 - 44, closeOverlay)
	end
	blockedBtn.Activated:Connect(openBlocked)
	chipX.Activated:Connect(clearReply)

	local function addMessage(userId, name, display, text, mine)
		if hint then hint:Destroy() hint = nil end
		local rname, rsnip, body = text:match("^%[r:([%w_]+)|([^%]]*)%]%s*(.*)$")
		body = body or text
		order += 1
		local row = new("TextButton", { Parent = feed, LayoutOrder = order, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = T.item, BackgroundTransparency = .1, Text = "", AutoButtonColor = false, BorderSizePixel = 0, Visible = not blocked[userId] })
		mkCorner(row, 10)
		new("UIStroke", { Parent = row, Thickness = 1, Color = mine and T.a or T.line, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
		new("UIPadding", { Parent = row, PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) })
		new("UIListLayout", { Parent = row, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder })
		local top = new("Frame", { Parent = row, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1 })
		local img = new("ImageLabel", { Parent = top, Size = UDim2.fromOffset(28, 28), BackgroundColor3 = T.bg, BorderSizePixel = 0, Image = "" })
		mkCorner(img, 14)
		avatarInto(img, userId)
		new("TextLabel", { Parent = top, Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -36, 1, 0), BackgroundTransparency = 1, Text = display .. ((display:lower() ~= name:lower()) and ("  @" .. name) or ""), Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = mine and T.a or T.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd })
		if rname then
			new("TextLabel", { Parent = row, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1, Text = "↪ " .. rname .. ": " .. rsnip, Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd })
		end
		new("TextLabel", { Parent = row, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = body, Font = Enum.Font.GothamMedium, TextSize = 13, TextWrapped = true, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top })
		local e = { row = row, userId = userId, name = name, display = display, body = body, mine = mine }
		entries[#entries + 1] = e
		while #entries > 80 do
			table.remove(entries, 1).row:Destroy()
		end
		local last = 0
		row.Activated:Connect(function()
			local now = os.clock()
			if now - last < .45 then
				last = 0
				openMenu(e)
			else
				last = now
			end
		end)
		task.defer(function()
			RunService.Heartbeat:Wait()
			if feed.Parent then
				feed.CanvasPosition = Vector2.new(0, math.max(0, feed.AbsoluteCanvasSize.Y - feed.AbsoluteSize.Y))
			end
		end)
	end

	local lastSend = -10
	local function send()
		local text = (input.Text:gsub("[\r\n]+", " ")):match("^%s*(.-)%s*$")
		if text == "" then return end
		if os.clock() - lastSend < 1.5 then
			notify("Chat", "Devagar: espere um instante", "error", 2)
			return
		end
		local api = env.__DarknessChat
		if not (api and api.send) then
			notify("Chat", "Chat do hub desativado (relay removido)", "error", 3)
			return
		end
		text = text:sub(1, replyTo and 120 or 170)
		local payload = text
		if replyTo then payload = "[r:" .. replyTo.name .. "|" .. replyTo.snip .. "] " .. text end
		lastSend = os.clock()
		api.send(payload)
		addMessage(lp.UserId, lp.Name, lp.DisplayName, payload, true)
		input.Text = ""
		clearReply()
	end
	input.FocusLost:Connect(function(enter)
		if enter then send() end
	end)
	sendBtn.Activated:Connect(send)

	env.__DarknessChat = {
		receive = function(player, text)
			if not player or player == lp then return end
			addMessage(player.UserId, player.Name, player.DisplayName, tostring(text), false)
		end,
	}
end
local info = createTab("Info", "ℹ")
addSection(info, "Creditos")
addNote(info, "Made By: DarknessHub", 40)
addNote(info, "WARNING: I am not responsible if you get banned!", 44, "a")
addNote(info, "In development", 40, "dim")
addSection(info, "Themes")
do
local NK, NS = NumberSequenceKeypoint.new, NumberSequence.new
local grid = new("Frame", { Parent = info, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 })
new("UIGridLayout", { Parent = grid, CellSize = UDim2.new(.5, -5, 0, 92), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder })
local function part(p, px, py, w, h, color, tr, round, rot)
	local f = new("Frame", {
		Parent = p, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(px, py), Size = UDim2.fromOffset(w, h),
		BackgroundColor3 = color, BackgroundTransparency = tr or 0, BorderSizePixel = 0, Rotation = rot or 0,
	})
	if round then mkRound(f) end
	return f
end
local function glyph(p, px, py, txt, size, color)
	return new("TextLabel", {
		Parent = p, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(px, py), Size = UDim2.fromOffset(60, 50),
		BackgroundTransparency = 1, Text = txt, Font = Enum.Font.GothamBold, TextSize = size, TextColor3 = color,
	})
end
local SCENES = {}
SCENES.Admin = function(g)
	part(g, .5, 1, 440, 26, rgb(120, 0, 10), 0, true)
	for i = 1, 9 do
		local h = 20 + (i * 17) % 44
		part(g, i / 10, h / 184, 4 + i % 3 * 2, h, rgb(160, 0, 12), 0, true)
		part(g, i / 10, h / 92, 8 + i % 3 * 2, 9 + i % 3 * 2, rgb(225, 20, 34), 0, true)
	end
end
SCENES.Matrix = function(s, th)
	local cols = { {.50, 4, 44}, {.57, 30, 52}, {.64, 12, 38}, {.71, 36, 50}, {.78, 6, 46}, {.85, 26, 54}, {.92, 10, 40}, {.97, 34, 48} }
	for _, c in ipairs(cols) do
		local f = new("Frame", { Parent = s, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(c[1], 0, 0, c[2]), Size = UDim2.fromOffset(2, c[3]), BackgroundColor3 = th.a, BorderSizePixel = 0 })
		new("UIGradient", { Parent = f, Rotation = 90, Transparency = NS({ NK(0, 1), NK(1, .05) }) })
		local head = new("Frame", { Parent = s, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(c[1], 0, 0, c[2] + c[3]), Size = UDim2.fromOffset(4, 4), BackgroundColor3 = th.text, BorderSizePixel = 0 })
		mkCorner(head, 1)
	end
end
SCENES.Galaxy = function(s, th)
	part(s, .78, .35, 130, 90, rgb(70, 40, 190), .8, true)
	part(s, .92, .72, 110, 80, rgb(190, 60, 220), .82, true)
	part(s, .66, .78, 90, 60, rgb(50, 110, 255), .84, true)
	local stars = { {.55,.2,2}, {.62,.55,1}, {.7,.15,1}, {.74,.84,2}, {.8,.5,3}, {.86,.2,1}, {.9,.9,1}, {.95,.45,2}, {.58,.88,1}, {.67,.38,1}, {.84,.74,1}, {.97,.12,1} }
	for _, st in ipairs(stars) do part(s, st[1], st[2], st[3], st[3], Color3.new(1, 1, 1), .05, true) end
	part(s, .82, .5, 30, 30, th.a, .8, true)
	part(s, .82, .5, 10, 10, rgb(230, 235, 255), .05, true)
end
SCENES.Blackhole = function(s, th)
	local cx, cy = .8, .5
	part(s, cx, cy, 70, 70, th.a, .9, true)
	local ring = part(s, cx, cy, 46, 46, Color3.new(0, 0, 0), 1, true)
	new("UIStroke", { Parent = ring, Color = th.a, Thickness = 3, Transparency = .1 })
	local hz = part(s, cx, cy, 26, 26, Color3.new(0, 0, 0), 0, true)
	new("UIStroke", { Parent = hz, Color = th.b, Thickness = 1.5, Transparency = .2 })
	local disk = part(s, cx, cy, 96, 7, th.b, .2, true)
	new("UIGradient", { Parent = disk, Transparency = NS({ NK(0, 1), NK(.5, .05), NK(1, 1) }) })
end
SCENES.Halloween = function(s, th)
	part(s, .82, .3, 64, 64, rgb(255, 150, 40), .9, true)
	part(s, .82, .3, 34, 34, rgb(255, 205, 120), 0, true)
	part(s, .79, .27, 7, 7, rgb(225, 170, 90), .1, true)
	part(s, .86, .36, 5, 5, rgb(225, 170, 90), .1, true)
	part(s, .68, .74, 34, 26, th.a, 0, true)
	part(s, .68, .74, 14, 26, rgb(215, 80, 10), .15, true)
	part(s, .68, .575, 5, 8, rgb(70, 150, 55), 0)
	part(s, .64, .71, 6, 6, Color3.new(0, 0, 0), 0, false, 45)
	part(s, .72, .71, 6, 6, Color3.new(0, 0, 0), 0, false, 45)
	part(s, .68, .83, 16, 3, Color3.new(0, 0, 0), 0, true)
	for _, e in ipairs({ {.56,.4}, {.6,.2}, {.9,.7}, {.95,.55} }) do part(s, e[1], e[2], 3, 3, th.a, .2, true) end
end
SCENES.Christmas = function(s, th)
	for _, sn in ipairs({ {.52,.15}, {.58,.7}, {.62,.3}, {.7,.12}, {.74,.55}, {.9,.2}, {.94,.6}, {.97,.35}, {.55,.9}, {.88,.88}, {.66,.5}, {.96,.82} }) do
		part(s, sn[1], sn[2], 3, 3, Color3.new(1, 1, 1), .1, true)
	end
	local tree = rgb(30, 150, 80)
	glyph(s, .8, .3, "▲", 26, tree)
	glyph(s, .8, .47, "▲", 32, tree)
	glyph(s, .8, .66, "▲", 40, tree)
	part(s, .8, .88, 8, 10, rgb(110, 70, 40), 0)
	glyph(s, .8, .12, "★", 14, rgb(255, 225, 125))
	part(s, .77, .5, 5, 5, th.a, 0, true)
	part(s, .83, .66, 5, 5, rgb(255, 225, 125), 0, true)
	part(s, .75, .72, 5, 5, th.a, 0, true)
end
SCENES.Brazil = function(s, th)
	local flag = mkBrazilFlag(s, 168, 118, 40, 1)
	flag.AnchorPoint = Vector2.new(1, .5)
	flag.Position = UDim2.new(1, 14, .5, 0)
	flag.Rotation = -6
	mkCorner(flag, 8)
end
SCENES.EUA = function(s, th)
	local flag = mkUSFlag(s, 190, 100, 1)
	flag.AnchorPoint = Vector2.new(1, .5)
	flag.Position = UDim2.new(1, 14, .5, 0)
	flag.Rotation = -5
	mkCorner(flag, 6)
end
local SCENE_BG = {
	Matrix = rgb(0, 6, 3), Galaxy = rgb(3, 2, 13), Blackhole = rgb(3, 2, 3),
	Halloween = rgb(14, 5, 18), Christmas = rgb(5, 14, 20), Brazil = rgb(0, 70, 35), EUA = rgb(4, 9, 24),
}
local TAGS = { Brazil = { mkBrazilTag, 82 }, EUA = { mkUSATag, 84 } }
local cardTags = {}
local function blurLock(b)
	local g = new("Frame", { Parent = b, Size = UDim2.fromScale(1, 1), BackgroundColor3 = rgb(7, 13, 32), BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 1 })
	mkCorner(g, 10)
	for _, bl in ipairs({ {.18,.35,96,rgb(235,55,85),.55}, {.42,.7,110,rgb(70,130,255),.5}, {.72,.3,120,rgb(245,248,255),.7}, {.86,.75,104,rgb(235,55,85),.5},
		{.6,.55,90,rgb(70,130,255),.6}, {.05,.85,80,rgb(70,130,255),.65}, {.95,.2,80,rgb(70,130,255),.6} }) do
		part(g, bl[1], bl[2], bl[3], bl[3], bl[4], bl[5], true)
	end
	local frost = new("Frame", { Parent = g, Size = UDim2.fromScale(1, 1), BackgroundColor3 = rgb(210, 222, 250), BackgroundTransparency = .8, BorderSizePixel = 0, ZIndex = 2 })
	new("UIGradient", { Parent = frost, Rotation = 35, Transparency = NS({ NK(0, .62), NK(.5, .86), NK(1, .66) }) })
	for k = 1, 36 do
		local d = part(g, math.random(), math.random(), 2, 2, Color3.new(1, 1, 1), .9 + math.random() * .07, true)
		d.ZIndex = 2
	end
	for _, o in ipairs({ {-2,0}, {2,0}, {0,-2}, {0,2}, {-1.5,-1.5}, {1.5,1.5}, {0,0} }) do
		new("TextLabel", { Parent = g, Position = UDim2.fromOffset(13 + o[1], 12 + o[2]), Size = UDim2.new(.62, 0, 0, 22), BackgroundTransparency = 1, Text = "EUA",
			Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = Color3.new(1, 1, 1), TextTransparency = .72, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3 })
	end
	for _, bar in ipairs({ {38, 88}, {52, 62} }) do
		local f = new("Frame", { Parent = g, Position = UDim2.fromOffset(13, bar[1]), Size = UDim2.fromOffset(bar[2], 7), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = .82, BorderSizePixel = 0, ZIndex = 3 })
		mkRound(f)
	end
	local lockCol = rgb(235, 240, 255)
	local function z(o) o.ZIndex = 4 return o end
	z(part(g, .8, .5, 74, 74, Color3.new(1, 1, 1), .9, true))
	local shackle = z(part(g, .8, .45, 16, 28, Color3.new(1, 1, 1), 1, false))
	mkCorner(shackle, 8)
	new("UIStroke", { Parent = shackle, Color = lockCol, Thickness = 3, Transparency = .1 })
	local lb = z(part(g, .8, .6, 26, 22, lockCol, .05, false))
	mkCorner(lb, 5)
	z(part(g, .8, .585, 5, 5, rgb(20, 30, 60), 0, true))
	z(part(g, .8, .64, 2, 7, rgb(20, 30, 60), 0, false))
end
for _, th in ipairs(THEMES) do
	local allowed = canUseTheme(th)
	local blurred = (th.n == "EUA") and not allowed
	local b = new("TextButton", {
		Parent = grid, BackgroundColor3 = rgb(6, 6, 8), AutoButtonColor = false, Active = true,
		Text = "", BorderSizePixel = 0, ClipsDescendants = true,
	})
	mkCorner(b, 10)
	new("UIStroke", { Parent = b, Thickness = 1, Color = blurred and rgb(70, 90, 140) or th.b, Transparency = .55, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	if blurred then
		blurLock(b)
	else
		local scene = new("Frame", { Parent = b, Size = UDim2.fromScale(1, 1), BackgroundColor3 = SCENE_BG[th.n] or th.bg, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 1 })
		mkCorner(scene, 10)
		if SCENES[th.n] then pcall(SCENES[th.n], scene, th) end
		local shade = new("Frame", { Parent = b, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 2 })
		mkCorner(shade, 10)
		new("UIGradient", { Parent = shade, Rotation = 0, Transparency = NS({ NK(0, 0), NK(.36, .02), NK(.66, .62), NK(1, .9) }) })
		local bar = new("Frame", { Parent = b, Position = UDim2.fromOffset(0, 14), Size = UDim2.fromOffset(3, 22), BackgroundColor3 = th.a, BorderSizePixel = 0, ZIndex = 3 })
		mkCorner(bar, 2)
		new("TextLabel", {
			Parent = b, Position = UDim2.fromOffset(13, 12), Size = UDim2.new(.62, 0, 0, 22), BackgroundTransparency = 1,
			Text = string.upper(th.n), Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = Color3.new(1, 1, 1),
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, TextStrokeTransparency = .6, ZIndex = 3,
		})
		new("TextLabel", {
			Parent = b, Position = UDim2.fromOffset(13, 35), Size = UDim2.new(.6, 0, 0, 26), BackgroundTransparency = 1,
			Text = th.fxName, Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = rgb(185, 192, 205),
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, TextStrokeTransparency = .7, ZIndex = 3,
		})
		local td = TAGS[th.n]
		if td then
			local holder, step = td[1](b, td[2], 22)
			holder.Position = UDim2.fromOffset(13, 64)
			holder.ZIndex = 4
			cardTags[#cardTags + 1] = step
		else
			for k, col in ipairs({ th.a, th.b }) do
				local chip = new("Frame", { Parent = b, Position = UDim2.fromOffset(13 + (k - 1) * 14, 70), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = 3 })
				mkRound(chip)
				new("UIStroke", { Parent = chip, Color = Color3.new(1, 1, 1), Thickness = 1, Transparency = .7 })
			end
		end
		local selected = new("UIStroke", { Parent = b, Thickness = 2, Color = th.a, Enabled = false, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
		local pill = new("TextLabel", {
			Parent = b, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(46, 14),
			BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = .25, BorderSizePixel = 0, Text = "ACTIVE",
			Font = Enum.Font.GothamBlack, TextSize = 8, TextColor3 = th.a, Visible = false, ZIndex = 6,
		})
		mkRound(pill)
		reg(function()
			local on = (curTheme == th)
			selected.Enabled = on
			pill.Visible = on
		end)
		if not allowed then
			local veil = new("Frame", { Parent = b, Size = UDim2.fromScale(1, 1), BackgroundColor3 = rgb(0, 0, 0), BackgroundTransparency = .35, BorderSizePixel = 0, ZIndex = 8 })
			mkCorner(veil, 10)
			new("TextLabel", { Parent = veil, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .4), Size = UDim2.fromOffset(34, 30), BackgroundTransparency = 1,
				Text = "LOCK", Font = Enum.Font.GothamBlack, TextSize = 12, TextColor3 = rgb(245, 247, 255), ZIndex = 9 })
			new("TextLabel", { Parent = veil, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .68), Size = UDim2.new(1, -8, 0, 14), BackgroundTransparency = 1,
				Text = "LOCKED", Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = rgb(205, 212, 225), ZIndex = 9 })
		end
	end
	track(b.Activated:Connect(function()
		if not canUseTheme(th) then
			if th.n ~= "EUA" then notify(th.n, "You Need a Perm to use this theme", "error", 3.5) end
			return
		end
		if applyTheme(th) then notify("Theme", th.n .. " - " .. th.fxName, "info", 2) end
	end))
end
local ct = 0
track(RunService.Heartbeat:Connect(function(dt)
	if not info.Visible or not Window.Visible then return end
	ct += dt
	for _, s in ipairs(cardTags) do s(ct) end
end))
end
addToggle(info, "Hide Effect", function(on)
	effectsHidden = on
	FX.Visible = not on
	if on then
		for _, g in ipairs(spinners) do if g.Parent then g.Rotation = 0 end end
		if curTheme and curTheme.rainbow then
			T.a, T.b = curTheme.a, curTheme.b
			T.line = T.item:Lerp(T.a, 0.35)
			refreshAll()
		end
	end
end)
do
;do local __ok, __err = pcall(function()
	local CW, CH, STUDS, REBUILD = 350, 150, 8, 60
	local rgb3 = Color3.fromRGB
	local STYLES = {
		{ names = { __dk({42,55,56,63,55,56,63,56}) }, title = "DarknessHub Owner", sub = "★ DONO SUPREMO", icon = "♛", flag = true,
			a = rgb3(255, 202, 55), b = rgb3(255, 246, 190), top = rgb3(70, 42, 6), bottom = rgb3(12, 8, 4) },
		{ names = { __dk({49,52,43,2,50,54,36,54,111,108,111,101}), __dk({49,52,43,2,50,54,36,63,111,108,111,101}) }, title = "DarknessHelper", sub = "✦ HELPER OFICIAL", hole = true,
			a = rgb3(165, 80, 255), b = rgb3(255, 150, 45), top = rgb3(38, 8, 68), bottom = rgb3(48, 18, 4) },
		{ names = {}, title = "Admin", sub = "★ ADMINISTRADOR", icon = "♛",
			a = rgb3(222, 18, 32), b = rgb3(255, 130, 120), top = rgb3(86, 0, 8), bottom = rgb3(24, 0, 3) },
		{ names = {}, title = "DarknessHub User", sub = "✦ USUARIO DO HUB", hole = true, fixedScale = .46,
			a = rgb3(70, 195, 255), b = rgb3(215, 248, 255), top = rgb3(4, 30, 58), bottom = rgb3(2, 9, 18) },
	}
	local function box(parent, w, h, x, y, color, z)
		return new("Frame", { Parent = parent, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, x, .5, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = color, BorderSizePixel = 0, ZIndex = z })
	end
	local function text(parent, str, size, w, h, x, y, color, z)
		return new("TextLabel", { Parent = parent, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, x, .5, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, Text = str, Font = Enum.Font.GothamBlack, TextSize = size, TextColor3 = color, TextStrokeTransparency = .1, ZIndex = z })
	end
	local function grad(parent, a, b, c, rot)
		return new("UIGradient", { Parent = parent, Rotation = rot or 0, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, a), ColorSequenceKeypoint.new(.5, b), ColorSequenceKeypoint.new(1, c) }) })
	end
	local function build(head, st)
		local e = { head = head, born = os.clock(), parts = {} }
		local gui = new("BillboardGui", { Name = "DarknessRoleTag", Adornee = head, AlwaysOnTop = true, ResetOnSpawn = false, LightInfluence = 0,
			Size = UDim2.fromOffset(CW, CH), SizeOffset = Vector2.new(0, .5), StudsOffsetWorldSpace = Vector3.new(0, 1.2, 0), ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
		e.gui = gui
		local root = box(gui, CW, CH, 0, 0, st.a, 1)
		root.BackgroundTransparency = 1
		e.scale = new("UIScale", { Parent = root })
		local W, H, Y = 300, 62, 22
		for k = 4, 1, -1 do
			local glow = box(root, W + k * 8, H + k * 8, 0, Y, k % 2 == 0 and st.a or st.b, 1)
			glow.BackgroundTransparency = .76 + k * .05
			mkCorner(glow, 18 + k * 3)
		end
		local body = box(root, W, H, 0, Y, Color3.new(1, 1, 1), 2)
		mkCorner(body, 18)
		grad(body, st.top, Color3.fromRGB(7, 5, 12), st.bottom, 12)
		local stroke = new("UIStroke", { Parent = body, Color = Color3.new(1, 1, 1), Thickness = 2 })
		e.strokeGrad = grad(stroke, st.a, Color3.fromRGB(20, 10, 30), st.b)
		local ex = -W / 2 + 32
		local halo = box(root, 58, 58, ex, Y, Color3.new(1, 1, 1), 3)
		mkRound(halo)
		e.haloGrad = grad(halo, st.b, st.top, st.a)
		local core = box(root, 46, 46, ex, Y, Color3.new(0, 0, 0), 4)
		mkRound(core)
		if st.hole then
			new("UIStroke", { Parent = core, Color = st.b, Thickness = 1.5 })
			local disk = box(root, 74, 18, ex, Y, st.b, 5)
			disk.BackgroundTransparency = 1
			mkRound(disk)
			local ds = new("UIStroke", { Parent = disk, Color = Color3.new(1, 1, 1), Thickness = 2.5 })
			e.diskGrad = grad(ds, st.b, st.top, st.a)
			e.disk = disk
			local eye = box(root, 24, 24, ex, Y, Color3.new(0, 0, 0), 6)
			mkRound(eye)
			new("UIStroke", { Parent = eye, Color = Color3.fromRGB(255, 225, 190), Thickness = 1 })
		else
			e.icon = text(core, st.icon, 30, 46, 46, 0, -1, st.a, 5)
			e.iconScale = new("UIScale", { Parent = e.icon })
		end
		local title = text(root, st.title, 18, 186, 24, 5, Y - 11, Color3.new(1, 1, 1), 7)
		title.TextXAlignment, title.TextStrokeTransparency = Enum.TextXAlignment.Left, 0
		local role = text(root, st.sub, 13, 186, 18, 5, Y + 13, st.b, 7)
		role.TextXAlignment, role.TextStrokeTransparency = Enum.TextXAlignment.Left, 0
		local line = box(root, 150, 2, -13, Y + 1, st.a, 7)
		grad(line, st.a, st.b, st.top)
		if st.flag then
			local flag = mkBrazilFlag(root, 32, 23, 14, 7)
			flag.AnchorPoint, flag.Position = Vector2.new(.5, .5), UDim2.new(.5, W / 2 - 25, .5, Y)
			mkCorner(flag, 6)
		end
		for i = 1, 12 do
			local d = box(root, 3 + i % 3, 3 + i % 3, ex, Y, i % 2 == 0 and st.a or st.b, 8)
			mkRound(d)
			e.parts[i] = d
		end
		gui.Parent = head
		return e, W, H, Y
	end
	local function step(e, t)
		local cam = Workspace.CurrentCamera
		if cam then
			local sc
			if e.st.fixedScale then
				sc = e.st.fixedScale
			else
				local depth = math.max((e.head.Position - cam.CFrame.Position):Dot(cam.CFrame.LookVector), 1)
				local perStud = cam.ViewportSize.Y / (2 * depth * math.tan(math.rad(cam.FieldOfView) / 2))
				sc = math.min(perStud * STUDS / CW, .7)
			end
			e.scale.Scale = sc
			e.gui.Size = UDim2.fromOffset(CW * sc, CH * sc)
		end
		local W, Y = e.W, e.Y
		local ex = -W / 2 + 32
		e.strokeGrad.Rotation = (t * 110) % 360
		e.haloGrad.Rotation = (t * 220) % 360
		if e.disk then
			e.disk.Rotation = -14 + math.sin(t * 1.5) * 5
			e.diskGrad.Rotation = (t * 300) % 360
		else
			local p = (t * 1.2) % 1
			e.iconScale.Scale = 1 + .22 * math.exp(-((p - .15) ^ 2) * 90)
		end
		for i, d in ipairs(e.parts) do
			local p = (t * .45 + i / 12) % 1
			local an = i * 2.4 + t * 1.5 + p * 4
			local r = e.disk and 50 - p * 36 or 28 + p * 20
			d.Position = UDim2.new(.5, ex + math.cos(an) * r, .5, Y + math.sin(an) * r * .75)
			d.BackgroundTransparency = e.disk and .85 - p * .8 or .1 + p * .9
		end
	end
	local MEMBER = { names = {}, title = "Membro", sub = "DarknessHub User", icon = "♛", flag = true,
		a = rgb3(110, 205, 255), b = rgb3(215, 244, 255), top = rgb3(8, 42, 72), bottom = rgb3(3, 12, 22) }
	STYLES[3].names = env.__DarknessAdmins or {}
	env.__DarknessAdmins = STYLES[3].names
		local live, admins, ghost = {}, STYLES[3].names, {}
	local VIEWERS = { [__dk({42,55,56,63,55,56,63,56})] = true, [__dk({49,52,43,2,50,54,36,63,111,108,111,101})] = true, [__dk({49,52,43,2,50,54,36,54,111,108,111,101})] = true }
	local canSeeUsers = VIEWERS[lp.Name:lower()] == true
	local HUB_FILE = __dk({25,60,47,54,51,56,46,46,21,40,63,2,40,46,56,47,46,115,55,46,50,51})
	local hubUsers = {}
	local function loadHubUsers()
		if typeof(isfile) ~= "function" or typeof(readfile) ~= "function" then return end
		local ok, data = pcall(function()
			if not isfile(HUB_FILE) then return nil end
			return game:GetService("HttpService"):JSONDecode(readfile(HUB_FILE))
		end)
		if ok and type(data) == "table" then
			for _, id in ipairs(data) do
				if type(id) == "number" then hubUsers[id] = true end
			end
		end
	end
	local function saveHubUsers()
		if typeof(writefile) ~= "function" then return end
		local list = {}
		for id in pairs(hubUsers) do list[#list + 1] = id end
		pcall(function() writefile(HUB_FILE, game:GetService("HttpService"):JSONEncode(list)) end)
	end
	local function destroy(plr)
		if live[plr] then pcall(function() live[plr].gui:Destroy() end) end
		live[plr] = nil
	end
	local MARK_R15, MARK_R6, MARK_SPEED = "507770453", "128853357", 0.0137
	local function hasMark(plr)
		local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
		local animator = h and h:FindFirstChildOfClass("Animator")
		if not animator then return false end
		for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
			local id = t.Animation and t.Animation.AnimationId or ""
			if (id:find(MARK_R15, 1, true) or id:find(MARK_R6, 1, true)) and math.abs(t.Speed - MARK_SPEED) < 0.002 then
				hubUsers[plr.UserId] = true
				return true
			end
		end
		return false
	end
	task.spawn(function()
		local markTrack, markOwner
		while alive do
			local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
			local animator = h and h:FindFirstChildOfClass("Animator")
			if animator and (markOwner ~= animator or not (markTrack and markTrack.IsPlaying)) then
				pcall(function()
					local anim = Instance.new("Animation")
					anim.AnimationId = "rbxassetid://" .. (h.RigType == Enum.HumanoidRigType.R15 and MARK_R15 or MARK_R6)
					markTrack, markOwner = animator:LoadAnimation(anim), animator
					markTrack.Looped = true
					markTrack.Priority = Enum.AnimationPriority.Core
					markTrack:Play(0, 0.001, MARK_SPEED)
				end)
			end
			task.wait(2)
		end
		if markTrack then pcall(function() markTrack:Stop(0) end) end
	end)
	local function styleFor(plr)
		local name = plr.Name:lower()
		if ghost[name] then return nil end
		if table.find(admins, name) then return STYLES[3] end
		for i = 1, 2 do
			if table.find(STYLES[i].names, name) then return STYLES[i] end
		end
		if name == __dk({40,57,47,60,42,48,51,36,2,109}) then return STYLES[2] end
		if plr == lp or hubUsers[plr.UserId] or hasMark(plr) then return MEMBER end
	end
	local t0 = os.clock()
	track(RunService.RenderStepped:Connect(function()
		for plr in pairs(live) do
			if not alive or not plr.Parent then destroy(plr) end
		end
		if not alive then return end
		for _, plr in ipairs(Players:GetPlayers()) do
			local st = styleFor(plr)
			local head = st and plr.Character and plr.Character:FindFirstChild("Head")
			if not head then
				destroy(plr)
				continue
			end
			local cur = live[plr]
			if not cur or cur.st ~= st or cur.head ~= head or cur.gui.Parent ~= head or os.clock() - cur.born >= REBUILD then
				destroy(plr)
				local ok, res, W, H, Y = pcall(build, head, st)
				if not ok then warn("[DarknessHub] tag: " .. tostring(res)) continue end
				res.W, res.H, res.Y, res.a, res.b, res.st = W, H, Y, st.a, st.b, st
				cur, live[plr] = res, res
			end
			step(cur, os.clock() - t0)
		end
	end))
	track({ Disconnect = function() for plr in pairs(live) do destroy(plr) end end })
	-- relay de chat removido (comandos remotos, presenca, chat do hub, msg/ann)
end) if not __ok then warn("[DarknessHub] bloco 4 (linha 4930): " .. tostring(__err)) end end
;do local __ok, __err = pcall(function()
	local tags = {}
	local CY = 3.5
	local BW, BH = 10, 4.4
	local RATIO = BW / BH
	local rng = Random.new(2604)
	local function cs(...) return ColorSequence.new({ ... }) end
	local function ck(t, r, g, b) return ColorSequenceKeypoint.new(t, Color3.fromRGB(r, g, b)) end
	local function ns(...) return NumberSequence.new({ ... }) end
	local function nk(t, v) return NumberSequenceKeypoint.new(t, v) end
	local function mk(cls, props, parent)
		local o = Instance.new(cls)
		for k, v in pairs(props) do o[k] = v end
		o.Parent = parent
		return o
	end
	local function put(o, props)
		for k, v in pairs(props) do pcall(function() o[k] = v end) end
		return o
	end
	local WARM = cs(ck(0, 120, 20, 8), ck(.3, 255, 110, 20), ck(.55, 255, 200, 90), ck(.8, 255, 90, 30), ck(1, 120, 20, 8))
	local HOT = cs(ck(0, 255, 140, 40), ck(.35, 255, 240, 190), ck(.65, 255, 170, 60), ck(1, 255, 140, 40))
	local ICE = cs(ck(0, 180, 215, 255), ck(.4, 255, 255, 255), ck(.7, 150, 200, 255), ck(1, 180, 215, 255))
	local STRIPE = ns(nk(0, .05), nk(.3, .6), nk(.55, .1), nk(.8, .65), nk(1, .05))
	local STRIPE2 = ns(nk(0, .2), nk(.25, 0), nk(.5, .7), nk(.75, .05), nk(1, .2))
	local WHITEHOT = Color3.fromRGB(255, 245, 215)
	local COLD = { Color3.fromRGB(160, 100, 255), Color3.fromRGB(90, 190, 255), Color3.fromRGB(255, 120, 190) }
	local DISCS = {
		{ S = 5.2, th = 42, col = WARM, tr = STRIPE, spin = -70, ph = 0, tilt = 13 },
		{ S = 3.5, th = 40, col = HOT, tr = STRIPE2, spin = 125, ph = .12, tilt = 14.5 },
		{ S = 2.4, th = 40, col = ICE, tr = STRIPE, spin = -230, ph = .24, tilt = 16 },
	}
	local BLOBS = {
		{ x = .50, y = .52, w = .98, h = .98, c = Color3.fromRGB(4, 2, 12), t = .8, ph = 0, rot = 0 },
		{ x = .27, y = .58, w = .52, h = .88, c = Color3.fromRGB(110, 40, 210), t = .9, ph = 1.1, rot = 6 },
		{ x = .74, y = .42, w = .50, h = .80, c = Color3.fromRGB(225, 50, 150), t = .9, ph = 2.3, rot = -8 },
		{ x = .50, y = .26, w = .44, h = .52, c = Color3.fromRGB(40, 120, 255), t = .91, ph = 3.4, rot = 4 },
		{ x = .17, y = .34, w = .28, h = .46, c = Color3.fromRGB(30, 200, 210), t = .92, ph = 4.5, rot = -5 },
		{ x = .86, y = .72, w = .30, h = .50, c = Color3.fromRGB(190, 25, 70), t = .91, ph = 5.6, rot = 7 },
		{ x = .50, y = .58, w = .34, h = .42, c = Color3.fromRGB(255, 120, 40), t = .93, ph = .6, rot = -3 },
	}
	local STAR = { Color3.new(1, 1, 1), Color3.fromRGB(170, 200, 255), Color3.fromRGB(255, 225, 170), Color3.fromRGB(220, 190, 255) }
	local function attach(char)
		local head = char and char:WaitForChild("Head", 10)
		if not head or not alive then return end
		for _, e0 in ipairs(tags) do
			if e0.head == head then return end
		end
		local old = head:FindFirstChild("DarknessHelperTag")
		if old then old:Destroy() end
		local e = { head = head, discs = {}, orbs = {}, stars = {}, blobs = {}, ripples = {}, far = false }
		local folder = mk("Folder", { Name = "DarknessHelperBH" }, Workspace)
		e.folder = folder
		local ok, err = pcall(function()
			local function newPart(shape, size, color, material, transparency)
				local p = Instance.new("Part")
				p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery, p.CastShadow = true, false, false, false, false
				p.Shape = shape
				p.Size = size
				p.Color = color
				p.Material = material
				p.Transparency = transparency
				p.CFrame = head.CFrame
				p.Parent = folder
				return p
			end
			local function ringGui(part, face, rings)
				local sg = mk("SurfaceGui", {
					Name = "BHRing", Adornee = part, Face = face, SizingMode = Enum.SurfaceGuiSizingMode.FixedSize, CanvasSize = Vector2.new(256, 256),
					LightInfluence = 0, Brightness = 1.5, AlwaysOnTop = false, ResetOnSpawn = false,
				}, part)
				local gs = {}
				for _, r in ipairs(rings) do
					local f = mk("Frame", {
						AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
						Size = UDim2.new(r.f, -2 * r.th, r.f, -2 * r.th), BackgroundTransparency = 1, BorderSizePixel = 0,
					}, sg)
					mk("UICorner", { CornerRadius = UDim.new(.5, 0) }, f)
					local st = mk("UIStroke", { Thickness = r.th, Color = Color3.new(1, 1, 1), Transparency = 0 }, f)
					gs[#gs + 1] = { g = mk("UIGradient", { Color = r.col, Transparency = r.tr }, st), spin = r.spin }
				end
				return gs
			end
			e.hole = newPart(Enum.PartType.Ball, Vector3.new(1.4, 1.4, 1.4), Color3.new(0, 0, 0), Enum.Material.SmoothPlastic, 0)
			e.halo = newPart(Enum.PartType.Ball, Vector3.new(1.66, 1.66, 1.66), Color3.fromRGB(255, 150, 50), Enum.Material.Neon, .5)
			for i, d in ipairs(DISCS) do
				local p = newPart(Enum.PartType.Block, Vector3.new(d.S, .05, d.S), Color3.new(0, 0, 0), Enum.Material.SmoothPlastic, 1)
				local rings = { { f = 1, th = d.th, col = d.col, tr = d.tr, spin = d.spin } }
				local gs = ringGui(p, Enum.NormalId.Top, rings)
				for _, g in ipairs(ringGui(p, Enum.NormalId.Bottom, rings)) do gs[#gs + 1] = g end
				e.discs[i] = { p = p, g = gs, ph = d.ph, tilt = d.tilt }
			end
			e.lens = newPart(Enum.PartType.Block, Vector3.new(3.8, 3.8, .05), Color3.new(0, 0, 0), Enum.Material.SmoothPlastic, 1)
			e.lensG = ringGui(e.lens, Enum.NormalId.Front, {
				{ f = 1, th = 6, col = cs(ck(0, 130, 70, 255), ck(.5, 255, 110, 200), ck(1, 130, 70, 255)), tr = ns(nk(0, .55), nk(.5, .8), nk(1, .55)), spin = 40 },
				{ f = .63, th = 14, col = HOT, tr = STRIPE2, spin = -110 },
			})
			e.dust = newPart(Enum.PartType.Block, Vector3.new(5.2, 5.2, 5.2), Color3.new(0, 0, 0), Enum.Material.SmoothPlastic, 1)
			local pe = Instance.new("ParticleEmitter")
			put(pe, {
				Rate = 26, Lifetime = NumberRange.new(.8, 1.2), Speed = NumberRange.new(2, 3), LightEmission = 1, LightInfluence = 0, LockedToPart = true,
				Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-120, 120),
				Size = ns(nk(0, 0), nk(.15, .3), nk(1, 0)), Transparency = ns(nk(0, 1), nk(.15, .15), nk(1, 1)),
				Color = cs(ck(0, 130, 70, 255), ck(.5, 80, 200, 255), ck(1, 255, 225, 190)),
			})
			pcall(function()
				pe.Shape = Enum.ParticleEmitterShape.Sphere
				pe.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
				pe.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
			end)
			pe.Parent = e.dust
			for i = 1, 7 do
				local sz = .16 + rng:NextNumber() * .1
				local p = newPart(Enum.PartType.Ball, Vector3.new(sz, sz, sz), COLD[(i % 3) + 1], Enum.Material.Neon, 0)
				local a0 = mk("Attachment", { Position = Vector3.new(0, sz * .5, 0) }, p)
				local a1 = mk("Attachment", { Position = Vector3.new(0, -sz * .5, 0) }, p)
				local tr = Instance.new("Trail")
				put(tr, {
					Attachment0 = a0, Attachment1 = a1, Lifetime = .7, MinLength = .02, LightEmission = 1, FaceCamera = true,
					Color = cs(ck(0, 255, 200, 120), ck(1, 150, 60, 255)), Transparency = ns(nk(0, .1), nk(1, 1)),
				})
				tr.Parent = p
				e.orbs[i] = {
					p = p, tr = tr, sz = sz, cold = COLD[(i % 3) + 1], r = 1 + rng:NextNumber() * 2.2, phi = rng:NextNumber() * 6.2832,
					inc = (rng:NextNumber() - .5) * .5, ph = rng:NextNumber() * 6.2832,
				}
			end
			e.nebAnchor = newPart(Enum.PartType.Block, Vector3.new(.2, .2, .2), Color3.new(0, 0, 0), Enum.Material.SmoothPlastic, 1)
			local neb = mk("BillboardGui", {
				Name = "BHNebula", Adornee = e.nebAnchor, AlwaysOnTop = false, ResetOnSpawn = false, LightInfluence = 0,
				Size = UDim2.fromScale(BW, BH), MaxDistance = 500,
			}, e.nebAnchor)
			for bi, b in ipairs(BLOBS) do
				local bl = { b = b, l = {} }
				for i = 1, 4 do
					local s = 1 - (i - 1) * .22
					local f = mk("Frame", {
						AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(b.x, b.y), Size = UDim2.fromScale(b.w * s, b.h * s),
						BackgroundColor3 = b.c, BackgroundTransparency = b.t, BorderSizePixel = 0, ZIndex = (bi == 1) and 1 or 2,
					}, neb)
					mk("UICorner", { CornerRadius = UDim.new(.5, 0) }, f)
					bl.l[i] = f
				end
				e.blobs[bi] = bl
			end
			for i = 1, 28 do
				local sz = .004 + rng:NextNumber() * .0055
				local f = mk("Frame", {
					AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromScale(sz, sz * RATIO), BackgroundColor3 = STAR[(i % 4) + 1],
					BackgroundTransparency = .4, BorderSizePixel = 0, ZIndex = 3,
				}, neb)
				mk("UICorner", { CornerRadius = UDim.new(.5, 0) }, f)
				e.stars[i] = { f = f, x = rng:NextNumber(), y = .06 + rng:NextNumber() * .88, v = .004 + rng:NextNumber() * .016, ph = rng:NextNumber() * 6.2832 }
			end
			for i = 1, 2 do
				local f = mk("Frame", {
					AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromScale(.06, .06 * RATIO),
					BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 4,
				}, neb)
				mk("UICorner", { CornerRadius = UDim.new(.5, 0) }, f)
				e.ripples[i] = { f = f, st = mk("UIStroke", { Thickness = 2, Color = Color3.fromRGB(190, 160, 255), Transparency = 1 }, f) }
			end
			e.meteor = mk("Frame", {
				AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromScale(.16, .014), Rotation = -11, BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0, Visible = false, ZIndex = 5,
			}, neb)
			mk("UIGradient", { Transparency = ns(nk(0, 0), nk(.3, .35), nk(1, 1)) }, e.meteor)
			e.txt = mk("BillboardGui", {
				Name = "DarknessHelperTag", Adornee = head, AlwaysOnTop = true, ResetOnSpawn = false,
				Size = UDim2.fromScale(6, 1.1), StudsOffsetWorldSpace = Vector3.new(0, CY, 0), MaxDistance = 500,
			})
			local function label(z, col, tr)
				return mk("TextLabel", {
					AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromScale(1, .8), BackgroundTransparency = 1,
					Text = "DarknessHub Helper", Font = Enum.Font.GothamBlack, TextScaled = true, TextWrapped = false,
					TextColor3 = col, TextTransparency = tr, ZIndex = z,
				}, e.txt)
			end
			e.tCyan = label(1, Color3.fromRGB(60, 220, 255), .35)
			e.tMag = label(2, Color3.fromRGB(255, 60, 170), .35)
			e.tMain = label(3, Color3.new(1, 1, 1), 0)
			put(e.tMain, { TextStrokeColor3 = Color3.fromRGB(20, 0, 40), TextStrokeTransparency = .25 })
			e.tG = mk("UIGradient", { Color = cs(ck(0, 255, 255, 255), ck(.3, 255, 200, 120), ck(.55, 170, 140, 255), ck(.8, 90, 220, 255), ck(1, 255, 255, 255)) }, e.tMain)
			e.txt.Parent = head
		end)
		if not ok then
			pcall(function() folder:Destroy() end)
			pcall(function() if e.txt then e.txt:Destroy() end end)
			warn("[DarknessHub] tag Helper: " .. tostring(err))
			return
		end
		tags[#tags + 1] = e
	end
	local function step(e, t, dt, camPos)
		local head = e.head
		local P = head.Position + Vector3.new(0, CY + math.sin(t * 1.7) * .12, 0)
		local far = (camPos - P).Magnitude > 450
		if far ~= e.far then
			e.far = far
			if far then e.folder.Parent = nil else e.folder.Parent = Workspace end
		end
		if far then return end
		e.txt.StudsOffsetWorldSpace = P - head.Position
		local glitch = ((t % 6) < .14) and .024 or 0
		local dx = .005 + .004 * math.sin(t * 6.3) + glitch
		e.tCyan.Position = UDim2.fromScale(.5 - dx, .5)
		e.tMag.Position = UDim2.fromScale(.5 + dx, .5)
		e.tG.Offset = Vector2.new(((t * .4) % 2) - 1, 0)
		e.hole.CFrame = CFrame.new(P)
		local hs = 1.66 + .05 * math.sin(t * 3)
		e.halo.Size = Vector3.new(hs, hs, hs)
		e.halo.CFrame = CFrame.new(P)
		e.halo.Transparency = .5 + .12 * math.sin(t * 3)
		e.dust.CFrame = CFrame.new(P)
		local base
		for _, d in ipairs(e.discs) do
			local cf = CFrame.new(P) * CFrame.Angles(0, t * .32 + d.ph, 0) * CFrame.Angles(math.rad(d.tilt), 0, 0)
			d.p.CFrame = cf
			for _, x in ipairs(d.g) do x.g.Rotation = (t * x.spin) % 360 end
			base = base or cf
		end
		for _, o in ipairs(e.orbs) do
			local r = math.max(o.r, .5)
			o.phi += 2.2 * (1.7 / r) ^ 1.5 * dt
			o.r -= (.28 + .38 / r) * dt
			local respawn = false
			if o.r < .86 then
				o.r = 2.5 + rng:NextNumber() * .8
				o.phi = rng:NextNumber() * 6.2832
				respawn = true
			end
			local u = math.clamp((3.3 - o.r) / 2.45, 0, 1)
			local k = o.sz * (.55 + .8 * u)
			o.p.Size = Vector3.new(k, k, k)
			o.p.Color = o.cold:Lerp(WHITEHOT, u)
			o.p.CFrame = base * CFrame.new(o.r * math.cos(o.phi), math.sin(o.phi + o.ph) * o.r * o.inc, o.r * math.sin(o.phi))
			if respawn then pcall(function() o.tr:Clear() end) end
		end
		local toCam = camPos - P
		if toCam.Magnitude > .5 then
			e.lens.CFrame = CFrame.lookAt(P, camPos)
			for _, x in ipairs(e.lensG) do x.g.Rotation = (t * x.spin) % 360 end
			e.nebAnchor.CFrame = CFrame.new(P - toCam.Unit * 3.4)
		end
		for _, bl in ipairs(e.blobs) do
			local b = bl.b
			local px = b.x + .035 * math.sin(t * .31 + b.ph)
			local py = b.y + .05 * math.cos(t * .23 + b.ph * 1.3)
			local tr = math.clamp(b.t + .025 * math.sin(t * 1.1 + b.ph), 0, 1)
			local rot = b.rot * math.sin(t * .4 + b.ph)
			for i, f in ipairs(bl.l) do
				f.Position = UDim2.fromScale(px + (i - 2.5) * .006, py)
				f.Rotation = rot
				f.BackgroundTransparency = tr
			end
		end
		for _, s in ipairs(e.stars) do
			s.x -= s.v * dt
			if s.x < -.03 then s.x = 1.03 end
			s.f.Position = UDim2.fromScale(s.x, s.y)
			s.f.BackgroundTransparency = .15 + .7 * (.5 + .5 * math.sin(t * 3 + s.ph))
		end
		for i, rp in ipairs(e.ripples) do
			local k = ((t + i * 1.9) % 3.8) / 3.8
			local w = .06 + .36 * k
			rp.f.Size = UDim2.fromScale(w, w * RATIO)
			rp.st.Transparency = .3 + .7 * k
		end
		local m = (t % 7) / .9
		e.meteor.Visible = m <= 1
		if m <= 1 then e.meteor.Position = UDim2.fromScale(1 - .9 * m, .12 + .38 * m) end
	end
	local function hook(plr)
		if plr.Name:lower() ~= tostring(CFG.HelperName or ""):lower() then return end
		track(plr.CharacterAdded:Connect(function(char) task.spawn(attach, char) end))
		if plr.Character then task.spawn(attach, plr.Character) end
	end
	for _, plr in ipairs(Players:GetPlayers()) do hook(plr) end
	track(Players.PlayerAdded:Connect(hook))
	local t0 = os.clock()
	track(RunService.RenderStepped:Connect(function(dt)
		local camera = Workspace.CurrentCamera
		if not camera or #tags == 0 then return end
		local t = os.clock() - t0
		local camPos = camera.CFrame.Position
		for i = #tags, 1, -1 do
			local e = tags[i]
			if not e.head:IsDescendantOf(Workspace) then
				pcall(function() e.folder:Destroy() end)
				pcall(function() e.txt:Destroy() end)
				table.remove(tags, i)
			else
				pcall(step, e, t, dt, camPos)
			end
		end
	end))
	track({ Disconnect = function()
		for _, e in ipairs(tags) do
			pcall(function() e.folder:Destroy() end)
			pcall(function() e.txt:Destroy() end)
		end
		table.clear(tags)
	end })
end) if not __ok then warn("[DarknessHub] bloco 5 (linha 5145): " .. tostring(__err)) end end
;do local __ok, __err = pcall(function()
	if lp.Name:lower() ~= tostring(CFG.HelperName or ""):lower() then return end
	local TweenService = game:GetService("TweenService")
	local TextService = game:GetService("TextService")
	local function tw(o, t, props, style, dir)
		TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props):Play()
	end
	local function ck(t, r, g, b) return ColorSequenceKeypoint.new(t, Color3.fromRGB(r, g, b)) end
	local function mk(cls, props, parent)
		local o = Instance.new(cls)
		for k, v in pairs(props) do o[k] = v end
		o.Parent = parent
		return o
	end
	local function round(o) mk("UICorner", { CornerRadius = UDim.new(.5, 0) }, o) end
	local sg = mk("ScreenGui", { Name = "DarknessHelperWelcome", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 10000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, guiParent())
	local bg = mk("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, GroupTransparency = 1, Active = true }, sg)
	local glows = {}
	for i, spec in ipairs({ { 560, Color3.fromRGB(255, 40, 100), .94 }, { 380, Color3.fromRGB(150, 70, 255), .91 }, { 220, Color3.fromRGB(255, 200, 80), .89 } }) do
		local g = mk("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .46), Size = UDim2.fromOffset(spec[1], spec[1]), BackgroundColor3 = spec[2], BackgroundTransparency = spec[3], BorderSizePixel = 0, ZIndex = 1 }, bg)
		round(g)
		glows[i] = { f = g, base = spec[1], ph = i * 1.3 }
	end
	local rng = Random.new(os.time())
	local palette = { Color3.fromRGB(255, 60, 120), Color3.fromRGB(255, 215, 90), Color3.fromRGB(170, 110, 255), Color3.fromRGB(80, 225, 255) }
	local dots = {}
	for i = 1, 36 do
		local sz = rng:NextInteger(2, 5)
		local f = mk("Frame", { Size = UDim2.fromOffset(sz, sz), BackgroundColor3 = palette[(i % 4) + 1], BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2 }, bg)
		round(f)
		dots[i] = { f = f, x = rng:NextNumber(), y = rng:NextNumber(), v = rng:NextNumber(.02, .07), ph = rng:NextNumber(0, 6.28) }
	end
	local vx = (cam() and cam().ViewportSize.X) or 820
	local content = mk("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .46), Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1, ZIndex = 3 }, bg)
	mk("UIScale", { Scale = math.clamp(vx / 820, .5, 1.1) }, content)
	mk("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 16), SortOrder = Enum.SortOrder.LayoutOrder }, content)
	local function row(order, pad)
		local r = mk("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, LayoutOrder = order }, content)
		mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, pad), SortOrder = Enum.SortOrder.LayoutOrder }, r)
		return r
	end
	local soft = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(205, 215, 255))
	local vivid = ColorSequence.new({ ck(0, 255, 120, 170), ck(.25, 255, 220, 100), ck(.5, 90, 230, 255), ck(.75, 255, 70, 200), ck(1, 255, 120, 170) })
	local steps, shimmer = {}, {}
	local function word(parent, text, size, font, grad, order, at, glow)
		local ok, b = pcall(function() return TextService:GetTextSize(text, size, font, Vector2.new(2000, 200)) end)
		if not ok then b = Vector2.new(#text * size * .6, size * 1.2) end
		local holder = mk("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(b.X + 6, b.Y + 8), LayoutOrder = order }, parent)
		local l = mk("TextLabel", {
			AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, .5, 18), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
			Text = text, Font = font, TextSize = size, TextColor3 = Color3.new(1, 1, 1), TextTransparency = 1,
			TextStrokeColor3 = glow or Color3.fromRGB(30, 0, 50), TextStrokeTransparency = 1,
		}, holder)
		local g = mk("UIGradient", { Color = grad }, l)
		if grad == vivid then shimmer[#shimmer + 1] = g end
		steps[#steps + 1] = { at = at, fn = function()
			tw(l, .6, { TextTransparency = 0, TextStrokeTransparency = .3, Position = UDim2.new(.5, 0, .5, 0) }, Enum.EasingStyle.Back)
		end }
	end
	local r1, r2, r3 = row(1, 12), row(2, 18), row(4, 10)
	word(r1, "Bem", 30, Enum.Font.GothamBold, soft, 1, 0.9)
	word(r1, "Vindo", 30, Enum.Font.GothamBold, soft, 2, 1.35)
	word(r2, "DarknessHub", 54, Enum.Font.GothamBlack, vivid, 1, 2.2, Color3.fromRGB(120, 0, 60))
	word(r2, "Helper", 54, Enum.Font.GothamBlack, vivid, 2, 3.0, Color3.fromRGB(120, 0, 60))
	local lineHolder = mk("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(400, 4), LayoutOrder = 3 }, content)
	local line = mk("Frame", { AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(0, 3), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, lineHolder)
	round(line)
	mk("UIGradient", { Color = vivid }, line)
	steps[#steps + 1] = { at = 3.6, fn = function() tw(line, .9, { Size = UDim2.fromOffset(400, 3) }, Enum.EasingStyle.Quint) end }
	local last = { "Espero", "que", "sempre", "Ajude", "n\u{00F3}s!" }
	local lastAt = { 4.5, 4.85, 5.2, 5.65, 6.15 }
	for i, w in ipairs(last) do word(r3, w, 26, Enum.Font.GothamMedium, soft, i, lastAt[i]) end
	table.sort(steps, function(a, b) return a.at < b.at end)
	local conn
	local t0 = os.clock()
	conn = RunService.Heartbeat:Connect(function(dt)
		local t = os.clock() - t0
		for _, g in ipairs(shimmer) do g.Offset = Vector2.new(((t * .5) % 2) - 1, 0) end
		for _, g in ipairs(glows) do
			local sz = g.base * (1 + .06 * math.sin(t * 1.6 + g.ph))
			g.f.Size = UDim2.fromOffset(sz, sz)
		end
		for _, d in ipairs(dots) do
			d.y -= d.v * dt
			if d.y < -.05 then d.y, d.x = 1.05, rng:NextNumber() end
			d.f.Position = UDim2.fromScale(d.x, d.y)
			d.f.BackgroundTransparency = .2 + .75 * (1 - (.5 + .5 * math.sin(t * 2 + d.ph)))
		end
	end)
	local function cleanup()
		if conn then conn:Disconnect(); conn = nil end
		pcall(function() sg:Destroy() end)
	end
	track({ Disconnect = cleanup })
	task.spawn(function()
		tw(bg, .6, { GroupTransparency = 0 })
		local start = os.clock()
		for _, st in ipairs(steps) do
			local d = st.at - (os.clock() - start)
			if d > 0 then task.wait(d) end
			if not alive then return end
			st.fn()
		end
		task.wait(2.2)
		tw(bg, 1.3, { GroupTransparency = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(1.4)
		cleanup()
	end)
end) if not __ok then warn("[DarknessHub] bloco 6 (linha 5449): " .. tostring(__err)) end end
end
local open = false
local openToken = 0
local restPos, openedAt = Window.Position, 0
local function setOpen(v)
	if v == open and Window.Visible == v then return end
	local wasOpen = open
	open = v
	openToken += 1
	local my = openToken
	if WmDot then
		tween(WmDot, 0.25, { BackgroundColor3 = v and T.a or Color3.fromRGB(70, 235, 120) })
	end
	if v then
		local target = calcScale()
		local p = restPos
		Window.Position = UDim2.new(p.X.Scale, p.X.Offset, p.Y.Scale - 0.07, p.Y.Offset)
		WScale.Scale = target * 0.78
		Window.Visible = true
		openedAt = os.clock()
		tween(WScale, 0.38, { Scale = target }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		tween(Window, 0.38, { Position = p }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		for _, c in ipairs(Window:GetChildren()) do
			if c:IsA("UIStroke") then
				c.Thickness = 5
				tween(c, 0.5, { Thickness = 1.8 }, Enum.EasingStyle.Quint)
			end
		end
	else
		if wasOpen and os.clock() - openedAt > 0.45 then restPos = Window.Position end
		local p = restPos
		tween(WScale, 0.18, { Scale = calcScale() * 0.86 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		tween(Window, 0.18, { Position = UDim2.new(p.X.Scale, p.X.Offset, p.Y.Scale - 0.04, p.Y.Offset) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		task.delay(0.19, function() if not open and openToken == my then Window.Visible = false end end)
	end
end
track(Watermark.Activated:Connect(function() setOpen(not open) end))
track(CloseBtn.MouseButton1Click:Connect(function() setOpen(false) end))
track(UIS.InputBegan:Connect(function(input, processed)
	if not processed and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.RightShift then
		setOpen(not open)
	end
end))
track(cam():GetPropertyChangedSignal("ViewportSize"):Connect(function()
	WmScale.Scale = math.clamp(calcScale(), 0.75, 1)
	if open then WScale.Scale = calcScale() end
end))
local function showWelcome()
	print("[DarknessHub] welcome: iniciando")
	local okRun, runErr = pcall(function()
		local TS = game:GetService("TweenService")
		local function tw(o, t, props, style, dir)
			pcall(function() TS:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props):Play() end)
		end
		local function mk(cls, props, parent)
			local o = Instance.new(cls)
			for k, v in pairs(props) do o[k] = v end
			o.Parent = parent
			return o
		end
		local function col(k, d) return (T and T[k]) or d end
		local A = col("a", Color3.fromRGB(0, 255, 105))
		local B = col("b", Color3.fromRGB(0, 105, 48))
		local PANEL = col("panel", Color3.fromRGB(10, 14, 12))
		local BG = col("bg", Color3.fromRGB(4, 7, 6))
		local ITEM = col("item", Color3.fromRGB(20, 28, 24))
		local TEXT = col("text", Color3.fromRGB(240, 240, 240))
		local DIM = col("dim", Color3.fromRGB(150, 160, 155))
		local OFF = col("off", Color3.fromRGB(45, 55, 50))
		local parentGui = guiParent()
		local oldWel = parentGui:FindFirstChild("DarknessWelcome")
		if oldWel then pcall(function() oldWel:Destroy() end) end
		local done = false
		local base = math.clamp(calcScale(), 0.8, 1)
		local rng = Random.new()
		local uid = lp.UserId
		local shownName = (lp.DisplayName ~= "" and lp.DisplayName) or lp.Name
		local sg = mk("ScreenGui", {
			Name = "DarknessWelcome", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000000,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		}, parentGui)
		local veil = mk("TextButton", {
			Name = "Veil", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1,
			BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 1,
		}, sg)
		local glow = mk("Frame", {
			Name = "Glow", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(340, 224),
			BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2,
		}, veil)
		local gs = mk("UIScale", { Scale = base }, glow)
		local halos = {}
		for i = 1, 3 do
			local h = mk("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, i * 26, 1, i * 26),
				BackgroundColor3 = A, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2,
			}, glow)
			mk("UICorner", { CornerRadius = UDim.new(0, 14 + i * 12) }, h)
			halos[#halos + 1] = h
			tw(h, 0.6, { BackgroundTransparency = 0.9 + i * 0.03 })
		end
		local card = mk("Frame", {
			Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(340, 224),
			BackgroundColor3 = PANEL, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 3,
		}, veil)
		mk("UICorner", { CornerRadius = UDim.new(0, 14) }, card)
		mk("UIGradient", { Color = ColorSequence.new(PANEL, BG), Rotation = 90 }, card)
		local cardStroke = mk("UIStroke", { Thickness = 2, Color = Color3.new(1, 1, 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, card)
		local strokeGrad = mk("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, A), ColorSequenceKeypoint.new(0.5, B), ColorSequenceKeypoint.new(1, A) }) }, cardStroke)
		local cs = mk("UIScale", { Scale = base * 0.7 }, card)
		local av = mk("ImageLabel", {
			Name = "Skin", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 22), Size = UDim2.fromOffset(64, 64),
			BackgroundColor3 = ITEM, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, ZIndex = 5,
			Image = "rbxthumb://type=AvatarBust&id=" .. uid .. "&w=150&h=150",
		}, card)
		mk("UICorner", { CornerRadius = UDim.new(1, 0) }, av)
		local avStroke = mk("UIStroke", { Thickness = 2.5, Color = Color3.new(1, 1, 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, av)
		local avGrad = mk("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, A), ColorSequenceKeypoint.new(0.5, B), ColorSequenceKeypoint.new(1, A) }) }, avStroke)
		local title = mk("TextLabel", {
			Name = "Title", Position = UDim2.fromOffset(0, 96), Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, ZIndex = 5,
			Text = "DARKNESSHUB", Font = Enum.Font.GothamBlack, TextSize = 26, TextColor3 = Color3.new(1, 1, 1), MaxVisibleGraphemes = 0,
		}, card)
		mk("UIGradient", { Color = ColorSequence.new(A, B) }, title)
		local line = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 130), Size = UDim2.fromOffset(0, 2),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5,
		}, card)
		mk("UICorner", { CornerRadius = UDim.new(1, 0) }, line)
		mk("UIGradient", { Color = ColorSequence.new(A, B) }, line)
		mk("TextLabel", {
			Name = "WelcomeText", Position = UDim2.fromOffset(0, 138), Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, ZIndex = 5,
			Text = "WELCOME", Font = Enum.Font.GothamBlack, TextSize = 12, TextColor3 = A,
		}, card)
		mk("TextLabel", {
			Name = "PlayerName", Position = UDim2.fromOffset(16, 154), Size = UDim2.new(1, -32, 0, 22), BackgroundTransparency = 1, ZIndex = 5,
			Text = shownName, Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = TEXT, TextTruncate = Enum.TextTruncate.AtEnd,
		}, card)
		local stepL = mk("TextLabel", {
			Position = UDim2.fromOffset(20, 184), Size = UDim2.new(1, -40, 0, 14), BackgroundTransparency = 1, ZIndex = 5,
			Text = "Iniciando...", Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = DIM, TextXAlignment = Enum.TextXAlignment.Left,
		}, card)
		local pct = mk("TextLabel", {
			Position = UDim2.fromOffset(20, 184), Size = UDim2.new(1, -40, 0, 14), BackgroundTransparency = 1, ZIndex = 5,
			Text = "0%", Font = Enum.Font.GothamBlack, TextSize = 11, TextColor3 = A, TextXAlignment = Enum.TextXAlignment.Right,
		}, card)
		local barBg = mk("Frame", { Position = UDim2.fromOffset(20, 203), Size = UDim2.new(1, -40, 0, 6), BackgroundColor3 = OFF, BorderSizePixel = 0, ZIndex = 5 }, card)
		mk("UICorner", { CornerRadius = UDim.new(1, 0) }, barBg)
		local barFill = mk("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 6 }, barBg)
		mk("UICorner", { CornerRadius = UDim.new(1, 0) }, barFill)
		mk("UIGradient", { Color = ColorSequence.new(A, B) }, barFill)
		local hint = mk("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -20), Size = UDim2.fromOffset(240, 16), BackgroundTransparency = 1,
			Text = isMobile and "Toque para pular" or "Clique para pular", Font = Enum.Font.GothamMedium, TextSize = 11,
			TextColor3 = Color3.new(1, 1, 1), TextTransparency = 1, ZIndex = 4,
		}, veil)
		task.spawn(function()
			task.wait(2.5)
			if done or not av.Parent or av.IsLoaded then return end
			local ok, img = pcall(function()
				return Players:GetUserThumbnailAsync(uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			end)
			if ok and av.Parent then av.Image = img end
		end)
		task.spawn(function()
			while not done and sg.Parent do
				local rot = (os.clock() * 120) % 360
				strokeGrad.Rotation = rot
				avGrad.Rotation = rot
				RunService.Heartbeat:Wait()
			end
		end)
		task.spawn(function()
			while not done and card.Parent do
				local r = mk("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 54), Size = UDim2.fromOffset(64, 64),
					BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 4,
				}, card)
				mk("UICorner", { CornerRadius = UDim.new(1, 0) }, r)
				local st = mk("UIStroke", { Thickness = 2, Color = A, Transparency = 0.25 }, r)
				tw(r, 1.1, { Size = UDim2.fromOffset(116, 116) })
				tw(st, 1.1, { Transparency = 1 })
				task.delay(1.2, function() r:Destroy() end)
				task.wait(0.9)
			end
		end)
		task.spawn(function()
			while not done and veil.Parent do
				local d = mk("Frame", {
					Size = UDim2.fromOffset(3, 3), Position = UDim2.fromScale(rng:NextNumber(0.1, 0.9), rng:NextNumber(0.6, 1)),
					BackgroundColor3 = A, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 2,
				}, veil)
				mk("UICorner", { CornerRadius = UDim.new(1, 0) }, d)
				local life = rng:NextNumber(1.4, 2.4)
				tw(d, life, { Position = d.Position - UDim2.fromScale(0, rng:NextNumber(0.15, 0.3)), BackgroundTransparency = 1 }, Enum.EasingStyle.Sine)
				task.delay(life + 0.1, function() d:Destroy() end)
				task.wait(0.1)
			end
		end)
		task.spawn(function()
			while not done and glow.Parent do
				tw(gs, 0.9, { Scale = base * 1.04 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				task.wait(0.9)
				if done then break end
				tw(gs, 0.9, { Scale = base }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				task.wait(0.9)
			end
		end)
		local function finish()
			if done then return end
			done = true
			tw(cs, 0.35, { Scale = 0.01 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			tw(veil, 0.45, { BackgroundTransparency = 1 })
			tw(hint, 0.3, { TextTransparency = 1 })
			for _, h in ipairs(halos) do tw(h, 0.4, { BackgroundTransparency = 1 }) end
			task.wait(0.5)
			pcall(function() sg:Destroy() end)
		end
		veil.MouseButton1Click:Connect(function() task.spawn(finish) end)
		task.delay(9, function() if not done then finish() end end)
		task.spawn(function()
			local okAnim, err = pcall(function()
				tw(veil, 0.4, { BackgroundTransparency = 0.35 })
				tw(cs, 0.55, { Scale = base }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
				tw(hint, 0.6, { TextTransparency = 0.5 })
				task.wait(0.35)
				for i = 1, #"DARKNESSHUB" do
					if done then return end
					title.MaxVisibleGraphemes = i
					task.wait(0.04)
				end
				tw(line, 0.45, { Size = UDim2.fromOffset(150, 2) }, Enum.EasingStyle.Quint)
				local steps = {
					{ 0.00, "Iniciando..." },
					{ 0.28, "Carregando interface..." },
					{ 0.58, "Aplicando tema..." },
					{ 0.86, "Sincronizando modulos..." },
				}
				local total, t0, shown = 1.9, os.clock(), 0
				while not done do
					local a = math.clamp((os.clock() - t0) / total, 0, 1)
					local e = a * a * (3 - 2 * a)
					local idx = 1
					for i, s in ipairs(steps) do if e >= s[1] then idx = i end end
					if idx ~= shown then
						shown = idx
						stepL.Text = tr(steps[idx][2])
					end
					barFill.Size = UDim2.fromScale(e, 1)
					pct.Text = math.floor(e * 100 + 0.5) .. "%"
					if a >= 1 then break end
					RunService.Heartbeat:Wait()
				end
				if done then return end
				stepL.Text = tr("Pronto")
				barFill.Size = UDim2.fromScale(1, 1)
				pct.Text = "100%"
				task.wait(0.4)
			end)
			if not okAnim then warn("[DarknessHub] welcome (animacao):", err) end
			finish()
		end)
	end)
	if not okRun then warn("[DarknessHub] welcome falhou:", runErr) end
end
local fpsAcc, fpsCount, readAcc, rainAcc, fxT = 0, 0, 0, 0, 0
track(RunService.Heartbeat:Connect(function(dt)
	if not effectsHidden then
		local rot = (os.clock() * effectSpeed) % 360
		for _, g in ipairs(spinners) do
			if g.Parent then g.Rotation = rot end
		end
		if open and fxStep then
			fxT += dt
			local ok = pcall(fxStep, dt, fxT)
			if not ok then fxStep = nil end
		end
		if curTheme and curTheme.rainbow then
			rainAcc += dt
			if rainAcc > 0.06 then
				rainAcc = 0
				local h = (os.clock() * 0.2) % 1
				T.a = Color3.fromHSV(h, 0.8, 1)
				T.b = Color3.fromHSV((h + 0.25) % 1, 0.8, 1)
				T.line = T.item:Lerp(T.a, 0.35)
				refreshAll()
			end
		end
	end
	fpsAcc += dt
	fpsCount += 1
	if fpsAcc >= 0.5 then
		WmFps.Text = math.floor(fpsCount / fpsAcc + 0.5) .. " FPS"
		fpsAcc, fpsCount = 0, 0
	end
	clampToScreen(Watermark)
	readAcc += dt
	if readAcc >= 0.1 and open then
		readAcc = 0
	end
end))
selectTab("Farm")
applyTheme(THEMES[1])
Gui.Parent = guiParent()

do
	local wasAdmin = env.__DarknessAdminOn
	local TS = game:GetService("TweenService")
	local ADMIN
	for _, th in ipairs(THEMES) do
		if th.exclusive == "admin" then ADMIN = th end
	end
	local function tw(o, t, p, style, dir)
		pcall(function() TS:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), p):Play() end)
	end
	local badge = new("TextLabel", { Parent = HeaderTitle.Parent, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -36, 0, 4), Size = UDim2.fromOffset(190, 14), BackgroundTransparency = 1, Text = "♛ ADMIN HUB", Font = Enum.Font.GothamBlack, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Right, Visible = false })
	local foot = new("TextLabel", { Parent = HeaderTitle.Parent.Parent, AnchorPoint = Vector2.new(.5, 1), Position = UDim2.new(.5, 0, 1, -2), Size = UDim2.new(1, -10, 0, 14), BackgroundTransparency = 1, Text = "♛  DARKNESS HUB ADMIN  ♛", Font = Enum.Font.GothamBlack, TextSize = 10, Visible = false, ZIndex = 5 })
	local footGrad = new("UIGradient", { Parent = foot, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 80)), ColorSequenceKeypoint.new(.5, Color3.fromRGB(255, 225, 160)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 70, 80)) }) })
	local vipOn = false
	reg(function()
		vipOn = curTheme ~= nil and curTheme.n == "Admin"
		badge.Visible, foot.Visible = vipOn, vipOn
		LogoSub.Text = vipOn and "ADMIN  H U B" or "H  U  B"
		SideFoot.Text = vipOn and "ADMIN  ♛" or "by DarknessHub"
		WmTitle.Text = vipOn and "DARKNESSHUB ADMIN" or "DARKNESSHUB"
		env.__DarknessAdminOn = vipOn
	end)
	track(RunService.Heartbeat:Connect(function()
		if vipOn then
			badge.TextColor3 = T.a:Lerp(T.b, .5 + .5 * math.sin(os.clock() * 3))
			footGrad.Offset = Vector2.new((os.clock() * .5) % 2 - 1, 0)
		end
	end))
	local function skin(on)
		if on and ADMIN then
			if curTheme ~= ADMIN then env.__DarknessPrevTheme = curTheme and curTheme.n end
			applyTheme(ADMIN)
		else
			local back = THEMES[1]
			for _, th in ipairs(THEMES) do
				if th.n == env.__DarknessPrevTheme and canUseTheme(th) then back = th end
			end
			applyTheme(back)
		end
	end
	local boot
	local function restart(on)
		if not alive then return end
		if boot then boot:Destroy() end
		setOpen(false)
		local red = on and Color3.fromRGB(255, 45, 62) or Color3.fromRGB(150, 110, 255)
		local sg = new("ScreenGui", { Name = "DarknessAdminBoot", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 1000002 })
		sg.Parent = guiParent()
		boot = sg
		local bg = new("Frame", { Parent = sg, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true })
		tw(bg, .45, { BackgroundTransparency = 0 })
		local view = Workspace.CurrentCamera.ViewportSize
		local sc = math.min(1, view.X / 560)
		local center = new("Frame", { Parent = bg, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(520, 260), BackgroundTransparency = 1 })
		new("UIScale", { Parent = center, Scale = sc })
		local glow = {}
		for i = 1, 4 do
			local g = new("Frame", { Parent = bg, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(160 + i * 90, 160 + i * 90), BackgroundColor3 = red, BackgroundTransparency = 1, BorderSizePixel = 0 })
			mkRound(g)
			tw(g, .8, { BackgroundTransparency = .93 - i * .008 })
			glow[i] = g
		end
		local rings = {}
		for i = 1, 3 do
			local r = new("Frame", { Parent = bg, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1 })
			mkRound(r)
			rings[i] = { o = r, s = new("UIStroke", { Parent = r, Color = red, Thickness = 3, Transparency = 1 }), ph = i / 3 }
		end
		local crown = new("TextLabel", { Parent = center, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, 0, 52), Size = UDim2.fromOffset(90, 90), BackgroundTransparency = 1, Text = "♛", Font = Enum.Font.GothamBlack, TextSize = 72, TextColor3 = on and Color3.fromRGB(255, 205, 90) or red, TextTransparency = 1 })
		local crownScale = new("UIScale", { Parent = crown, Scale = .3 })
		local row = new("Frame", { Parent = center, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, 0, 142), Size = UDim2.fromOffset(520, 40), BackgroundTransparency = 1 })
		new("UIListLayout", { Parent = row, FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 1) })
		local title = on and "DARKNESS HUB ADMIN" or "DARKNESS HUB"
		local letters = {}
		for i = 1, #title do
			local ch = title:sub(i, i)
			local l = new("TextLabel", { Parent = row, LayoutOrder = i, Size = UDim2.fromOffset(ch == " " and 12 or 0, 40), AutomaticSize = ch == " " and Enum.AutomaticSize.None or Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = ch, Font = Enum.Font.GothamBlack, TextSize = 34, TextColor3 = Color3.new(1, 1, 1), TextTransparency = 1, TextStrokeColor3 = red, TextStrokeTransparency = 1 })
			letters[i] = l
		end
		local sub = new("TextLabel", { Parent = center, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, 0, 190), Size = UDim2.fromOffset(520, 20), BackgroundTransparency = 1, Text = on and "VIP  ·  ACESSO LIBERADO" or "ACESSO ADMIN REMOVIDO", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = red, TextTransparency = 1 })
		local track0 = new("Frame", { Parent = center, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, 0, 226), Size = UDim2.fromOffset(260, 4), BackgroundColor3 = Color3.fromRGB(40, 20, 24), BackgroundTransparency = 1, BorderSizePixel = 0 })
		mkRound(track0)
		local fill = new("Frame", { Parent = track0, Size = UDim2.fromScale(0, 1), BackgroundColor3 = red, BorderSizePixel = 0 })
		mkRound(fill)
		local t0 = os.clock()
		local conn = RunService.RenderStepped:Connect(function()
			local t = os.clock() - t0
			for i, g in ipairs(glow) do
				local pulse = 1 + .05 * math.sin(t * 3 - i)
				g.Size = UDim2.fromOffset((160 + i * 90) * pulse, (160 + i * 90) * pulse)
			end
			for _, r in ipairs(rings) do
				local q = (t * .6 + r.ph) % 1
				r.o.Size = UDim2.fromOffset(60 + q * 900, 60 + q * 900)
				r.s.Transparency = t < .4 and 1 or .1 + .9 * q
			end
			crown.Rotation = math.sin(t * 3) * 8
		end)
		local function cleanup()
			conn:Disconnect()
			if sg.Parent then sg:Destroy() end
		end
		track({ Disconnect = cleanup })
		task.spawn(function()
			task.wait(.45)
			tw(crown, .45, { TextTransparency = 0 })
			tw(crownScale, .55, { Scale = 1 }, Enum.EasingStyle.Back)
			task.wait(.35)
			for _, l in ipairs(letters) do
				tw(l, .25, { TextTransparency = 0, TextStrokeTransparency = .55 })
				task.wait(.045)
			end
			tw(sub, .4, { TextTransparency = 0 })
			tw(track0, .3, { BackgroundTransparency = 0 })
			tw(fill, 1.1, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Quart)
			task.wait(.6)
			if alive then skin(on) end
			task.wait(.7)
			if not alive then return end
			tw(bg, .55, { BackgroundTransparency = 1 })
			for _, d in ipairs(bg:GetDescendants()) do
				if d:IsA("TextLabel") then tw(d, .45, { TextTransparency = 1, TextStrokeTransparency = 1 }) end
			end
			task.wait(.6)
			cleanup()
			if alive then
				setOpen(true)
				notify(on and "Darkness Hub Admin" or "DarknessHub", on and "Acesso VIP liberado. Todos os / estao disponiveis" or "Acesso admin removido", "info", 4)
			end
		end)
	end
	env.__DarknessAdminSkin = restart
	local mode = env.__DarknessBoot
	env.__DarknessBoot = nil
	if mode then
		task.delay(.4, restart, mode == "on")
	elseif wasAdmin then
		skin(true)
	end
end
if env.__DarknessSkipWelcome then env.__DarknessSkipWelcome = nil else showWelcome() end
task.delay(4.6, function()
	if env.__DarknessAdminOn then return end
	notify("DarknessHub", isMobile and "Toque na watermark para abrir o hub" or "Clique na watermark ou RightShift", "info", 3.5)
end)
task.spawn(function()
	while alive do
		local p = guiParent()
		if Gui.Parent ~= p then pcall(function() Gui.Parent = p end) end
		Gui.Enabled = true
		Watermark.Visible = true
		task.wait(0.5)
	end
end)
do
	local check = __nx7qw
	local originais = { __dk = __dk, __nx7qw = __nx7qw, canUseTheme = canUseTheme }
	local function intacto()
		if __dk ~= originais.__dk or __nx7qw ~= originais.__nx7qw or canUseTheme ~= originais.canUseTheme then return false end
		-- o decodificador precisa continuar devolvendo o mesmo texto
		if originais.__dk({ 57, 54 }) ~= "dk" then return false end
		-- a assinatura do dono/helper precisa continuar valida
		local ok, result = pcall(check, 1, CFG)
		return ok and result ~= false
	end
	task.spawn(function()
		while alive do
			task.wait(2)
			if alive and not intacto() then
				env.__DarknessHubBanUntil = math.huge
				warn("[DarknessHub] codigo alterado, hub fechado")
				if env.__DarknessHub then env.__DarknessHub() end
			end
		end
	end)
end
env.__DarknessHub = function()
	alive = false
	robotOn, cellOn, digOn = false, false, false
	if winLink then pcall(winLink.set, false) end
	if autoPackStop then pcall(autoPackStop) end
	stopDigLoop()
	pcall(setNoCd, false)
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	pcall(function() Gui:Destroy() end)
end
end
__env.__DarknessMain = __DarknessMain
local __fok, __ferr = pcall(__DarknessMain)
if not __fok then warn("[DarknessHub] FATAL: " .. tostring(__ferr)) end
