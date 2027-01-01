--[[
Copyright (C) 2026 Chris12089
SPDX-License-Identifier: AGPL-3.0-only
Licensed strictly under GNU AGPL version 3 (no later version).
Provided without warranty; see LICENSE.
]]
local a={cache={}}do do local function b()

const function c(d)
	const e = game:GetService(d)
	return if cloneref then cloneref(e) else e
end

const d = (c"Players")
const e = (c"RunService")

const function f(g, h)
const i = h or 2
	const j = os.clock() + i

while g() do

if os.clock() >= j then return false end
		e.Heartbeat:Wait()
	end

return true
end

return {
	WaitWhile = f,
	Players = d,
	RunService = e,

LocalPlayer = (d.LocalPlayer ) ,
	ReplicatedStorage = (c"ReplicatedStorage"),
	ReplicatedFirst = (c"ReplicatedFirst"),

CoreGui = (c"CoreGui"),
	TweenService = (c"TweenService"),
	TextService = (c"TextService"),

StarterGui = (c"StarterGui"),
	GuiService = (c"GuiService"),

VirtualUser = (c"VirtualUser"),
	UserInputService = (c"UserInputService"),
	HttpService = (c"HttpService"),
	Lighting = (c"Lighting"),

TeleportService = (c"TeleportService"),
	ExperienceService = (c"ExperienceService"),
}
end a.a=function()local c=a.cache.a if not c then c={c=b()}a.cache.a=c end return c.c end end do local function b()

return true end a.b=function()local c=a.cache.b if not c then c={c=b()}a.cache.b=c end return c.c end end do local function b()

const c = 2
const d= {
	"return function(__renv, __func, ...)",
	"\tsetfenv(0, __renv)",
	`\tlocal function l{c}(...) return __func(...) end`,
}
for e = c - 1, 1, -1 do
	d[#d + 1] = `\tlocal function l{e}(...) return l{e + 1}(...) end`
end
d[#d + 1] = "\treturn l1(...)"
d[#d + 1] = "end"

const e = table.concat(d, "\n")
local f = setmetatable({}, { __mode = "k" })

local function g(h, i)
	local j = h:GetFullName()
	local k, l= pcall(getsenv, h)

if not k or type(l) ~= "table" then
		l = setmetatable({ script = h }, { __index = i, __newindex = i })
	end

local m, n = loadstring(e, `={j}`)
	if not m then
		error(`synthetic sentinel build failed: {n}`, 2)
	end

setfenv(m, l)
	return (m )()
end

return function(h, i, ...)local _=
type(h) == "function", `invalid argument #1 to 'secure_call' (function expected, got {typeof(h)})`local _=

debug.info(h, "s") ~= "[C]"local _=

typeof(i) == "Instance" and i:IsA"LuaSourceContainer",
`invalid argument #2 to 'secure_call' (LuaSourceContainer expected, got {typeof(i)})`

local j= getthreadidentity()
	local k= getrenv()
	local l = f[i]

if not l then
		l = g(i, k)
		f[i] = l
	end

local m = l
	local n= debug.getupvalues(h)

for o = 1, #n do
		local p = n[o]
		if typeof(p) == "Instance" and p:IsA"LuaSourceContainer"then
			debug.setupvalue(h, o, i)
		end
	end

local o, p = pcall(getfenv, 0)
	setthreadidentity(2)

local q = table.pack(...)
	local r = table.pack(pcall(m, k, h, table.unpack(q, 1, q.n)))
	setthreadidentity(j)

if o then
		pcall(setfenv, 0, p)
	end

for s = 1, #n do
		debug.setupvalue(h, s, n[s])
	end

if not r[1] then
		error(r[2], 2)
	end
	return table.unpack(r, 2, r.n)
end
end a.c=function()local c=a.cache.c if not c then c={c=b()}a.cache.c=c end return c.c end end do local function b()a.b()

const d = a.a()
const e = a.c()

const f = game:GetService"ReplicatedStorage"
const g = d.ReplicatedFirst.IsBeesmas.Value
const h = f.Activatables

const i = f.Events
const j = require(i).ClientCall

const k = require(f.ClientStatCache)
const l = require(f.StatTools)

const m = require(f.Gui.TileDisplay.BuffTile)
const n = require(f.ClientMonsterTools)
const o = require(f.LocalPlanters).CheckForNearbyHarvestablePlanters
const p = require(f.Stickers.StickerTypes)

const q = require(f.CameraTools)
const r = require(f.LocalFlyingEntity).new

const s = f.LocalAnimation
const t = (require(s.LocalBees) )

const u = require(f.Quests)
const v = require(f.NPCs)
const w = {}

const x = {
	Hives = require(h.Hives),
	NPCs = require(h.NPCs),
	Shops = require(h.Shops),
	Toys = require(h.Toys),
}

const y= function(y, z, ...)
const A = if z then "ButtonText" else "ButtonEffect"
	return e(x[y][A], h, ...)
end

const function z()
return debug.getupvalue(k.Get, 1)
end

const A= (setmetatable({}, {
	__index = function(A, B)
		return function(C, ...)
const D = (l )[B]
			return e(D, f.ClientStatCache, C or z(), ...)
		end
	end,
}) )

const B= (setmetatable({}, {
	__index = function(B, C)
		return function(...)
return e(j, f.ClientStatTools, C, ...)
		end
	end,
}) )

const C = debug.getupvalue(m.GetBuffTile, 1).TilesByTag
const D = debug.getupvalue(m.GetBuffTile, 2).TilesByTag

const function E(F, G)
if G then
		const H = D[F]
		if H then
			return H.TimerStart, H.Combo
		end
	else
		const H = C[F]
		if H then
			return H.TimerStart, H.Combo
		end
	end
	return nil, nil
end

const function F(G)
return C[G]
end

const function G()
return q.PlayerFrozen
end

const function H(I, J)
local K = w[I]
	if not K then
		const L = workspace.Toys:FindFirstChild(I)
		const M = if L then L:FindFirstChild"HideRequirements"else nil

if M then
			const N = (require(M) )

K = N
			w[I] = N
		end
	end

if K then
		return A.CheckReqs(J, K)
	end
	return false
end

const function I(J)
const K = e(
		n.GetSpawnerCooldown,
		f.ClientScripts.Listeners.MonsterListener,
		J
	)

if not K then
		return nil
	end

const L = z().MonsterTimes[J]
	if type(L) ~= "number" then
		return 0
	end

const M = workspace:GetServerTimeNow()
	return math.max(0, K - (M - L))
end

const function J(K)
const L = I(K)
	return L ~= nil and L <= 0
end

const function K(
	L,
	M,
	N,
	O
)
return e(
		u.GetProgression,
		f.Quests,
		u.GetProgression,
		L,
		M,
		N,
		O
	)
end

const function L(M, N)
return e(v.GetNextEventPhase, f.NPCs, M, N)
end

const function M(N)
return e(v.ResolveOverrideEvent, f.NPCs, N)
end

const function N()
return debug.getupvalue(o, 1)
end

const function O(
	P,
	Q,
	R,
	S
)
return e(r, f.LocalFlyingEntity, P, Q, R, S)
end

return {
	SecureCall = e,
	IsBeesmas = g,
	Events = i,

Button = y,
	Cache = z,
	StatTools = A,
	Event = B,

GetBuffInfo = E,
	GetBuffTile = F,

IsPlayerFrozen = G,
	IsGateOpen = H,

GetMobCooldown = I,
	IsMobReady = J,

LocalAnimation = s,
	CreateLocalFlyingEntity = O,
	FlyingEntitiesByID = debug.getupvalue(require(f.LocalFlyingEntity).new, 1),

GetPlanters = N,
	PlanterTypes = (debug.getupvalue(require(f.PlanterTypes).GetTypes, 1) ),

LocalCollect = require(f.Collectors.LocalCollect),

CameraTools = require(f.CameraTools),

CameraCutScenes = require(f.CameraTools.CameraCutScenes).ZoomDisplay,

MemoryMatchManager = require(f.MemoryMatchManager).SetActiveGame,
	MemoryMatchGameTypes = require(f.MemoryMatchGameTypes),

StickerModule = p,
	StickerTypes = (debug.getupvalue(p.GetTypes, 1) ),

StickerPrinterAnimator = require(f.Stickers.StickerPrinters.StickerPrinterAnimator),

EggTypes = (debug.getupvalue(require(f.EggTypes).Get, 1) ),

BeequipTypes = (debug.getupvalue(require(f.Beequips.BeequipTypes).GetTypes, 1) ),
	CyclingShop = (debug.getupvalue(require(f.ShopTools.CyclingShopTools).GetCache, 1) ),

Collectors = (debug.getupvalue(require(f.Collectors).Get, 1) ),
	NPCData = (debug.getupvalue(v.Get, 1) ),
	QuestData = (debug.getupvalue(u.Get, 1) ),

StickersTaken = require(f.Gui.StickerGiveWarning).StickersTaken,

GetNextEventPhase = L,
	ResolveOverrideEvent = M,
	QuestProgress = K,

LocalBees = t,
	UpdateFieldBoostParticles = require(f.LocalFlowerTools).UpdateFieldBoostParticles,
}
end a.d=function()local c=a.cache.d if not c then c={c=b()}a.cache.d=c end return c.c end end do local function b()
const c= {}

const function d(e, f)
	const g = c[e]
	c[e] = f

if g then
		pcall(g.Disconnect, g)
	end
end

const function e(f)
return c[f]
end

const function f(g)
	const h = c[g]
	if h then
		pcall(h.Disconnect, h)
		c[g] = nil
	end
end

const function g()
	for h in c do
		f(h)
	end
end

return {
	Add = d,
	Get = e,
	Disconnect = f,
	DisconnectAll = g,
}
end a.e=function()local c=a.cache.e if not c then c={c=b()}a.cache.e=c end return c.c end end do local function b()a.b()

const d = a.a()
.LocalPlayer
const e = a.e()

const f = d.Character or (d.CharacterAdded:Wait() )
const g = (f:WaitForChild"Humanoid")
const h = (f:WaitForChild"HumanoidRootPart")

const i= {
	Context = {},
	Active = true,
	Bees = 0,

Character = f,
	Humanoid = g,
	Root = h,

ActiveConfig = "default",
	SelectedConfig = "default",
	SelectedProfile = {
		UserId = tostring(d.UserId),
		Username = d.Name,
		Autoload = "default",
	},
}

const function j()
	i.SprinklersField = nil
	i.SprinklersSpot = nil
	i.Context.Cancelled = true
end

const function k(l)
	const m = (l:WaitForChild"Humanoid")
const n = (l:WaitForChild"HumanoidRootPart")
e.Add("died", m.Died:Connect(j))

i.Character = l
	i.Humanoid = m
	i.Root = n
end

e.Add("died", g.Died:Connect(j))
e.Add("character", d.CharacterAdded:Connect(k))
return i
end a.f=function()local c=a.cache.f if not c then c={c=b()}a.cache.f=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.a()
const f = e.RunService
const g = e.LocalPlayer

const h = g.PlayerGui.ScreenGui.NPC
const i = h.OptionFrame

const j = a.c()
const k = g.PlayerGui.Camera.Controllers.NPC

const l = 10

const function m()
const n = false
	local o = not n
	local p = n

local q = h.TextBox.Text
	local r = i.Visible
	local s = os.clock()

while h.Visible and f.Heartbeat:Wait() do
		if d.Cancelled then
			return false
		end

const t = h.TextBox.Text
		const u = i.Visible

if t ~= q or u ~= r then
			q = t
			r = u
			s = os.clock()
		elseif os.clock() - s >= l then
			const v = c.Console
v.Warn"NPC 对话卡住"
return false
		end

if i.Visible then
			local v = i.Option1
			local w = false

if o then
				for x, y in i:GetChildren() do
					if y:IsA"TextButton"and y.Visible and string.find(y.Text, "Cancel", 1, true) then
						w = true
						v = y
						break
					end
				end
			elseif p and string.find(v.Text, "Present", 1, true) and i.Option2.Visible then
				v = i.Option2
			end

if not p and not w then
				const x = if i.Option3.Visible
					then i.Option3
					elseif i.Option2.Visible then i.Option2
					else nil

if x then
					v = x
				end
			end

const x = getconnections(v.MouseButton1Click)
			for y, z in x do
				const A = z.Function
				if A then
					j(A, k)
				end
			end
		else
			const v = getconnections(h.ButtonOverlay.MouseButton1Click)
			for w, x in v do
				const y = x.Function
				if y then
					j(y, k)
				end
			end
		end
	end

return true
end

return {
	Gui = h,
	Run = m,
}
end a.g=function()local c=a.cache.g if not c then c={c=b()}a.cache.g=c end return c.c end end do local function b()
const c = a.d()
const d = a.a()
.StarterGui
const e = a.g().Gui

return function()	if
		not c.Cache()
		or type(c.GetPlanters()) ~= "table"
		or not getconnections(e.ButtonOverlay.MouseButton1Click)[1].Function
	then
		d:SetCore("SendNotification", {
			Title = "警告",
			Text = "当前执行器不受支持。",
			Duration = 10,
		})
		return false
	end

return true
end
end a.h=function()local c=a.cache.h if not c then c={c=b()}a.cache.h=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.a()
.HttpService

const f= {}
const g= {}
const h= {}
const i= {}
const j= {}

const k= {
	private_server_link = true,
	webhook_url = true,
	webhook_graph_url = true,
	webhook_disconnect_id = true,
	dashboard_key = true,
	stacker_discard = true,
	discard_stickers = true,
}

const function l(m)
return k[m] == true
end

const function m(n, o)
if n == o then
		return true
	end

if type(n) ~= "table" or type(o) ~= "table" then
		return false
	end

for p, q in n do
		if o[p] ~= q then
			return false
		end
	end

for p in o do
		if n[p] == nil then
			return false
		end
	end
	return true
end

const function n(o, p, q, r)
const s = math.clamp(o, p, q)
	const t = if r then math.floor(s / r + 0.5) * r else math.floor(s)
	return math.clamp(t, p, q)
end

const function o(p)
	for q, r in p do
		const s= {}

for t, u in r.Children do
			if u.Kind == "navbar" then
				for v, w in u.Children do
					table.insert(s, w)
				end
			else
				table.insert(s, u)
			end
		end

for t, u in s do
			if not u.Children then
				continue
			end

for v, w in u.Children do
				local x
local y

if w.Kind == "slider" then
					x = w.ID
					h[x] = w

const z = w.Default or w.Min
					const A = if w.Options then w.Options.Step else nil
					y = n(z, w.Min, w.Max, A)
				elseif w.Kind == "dropdown" then
					x = w.ID
					y = w.Default

if y == nil and w.Options and (w.Options.Multiple or w.Options.Blacklist) then
						y = {}
					end
				elseif w.Kind == "switch" or w.Kind == "textbox" or w.Kind == "colorpicker" then
					x = w.ID
					y = w.Default
				else
					continue
				end

if y ~= nil then
local _=g[x] == nil
f[x] = y
					g[x] = y
				end
			end
		end
	end
end

const function p(q)
const r = {}

for s, t in g do
		const u = f[s]

if (q or not l(s)) and not m(u, t) then
			r[s] = u
		end
	end

return e:JSONEncode(r)
end

const function q(r, s)
const t, u = pcall(function()

if not isfolder"atlas"then makefolder"atlas"end
		writefile(`atlas/{r}.json`, s or p(true))
	end)

return t, if t then nil else tostring(u)
end

local r
local s = false

const function t(u, v)
if r then
		task.cancel(r)
		r = nil
	end

if u then

s = s or v == true
		if not s then return true, nil end

const w, x = q(d.ActiveConfig)
		if not w then return false, x end
		s = false
	else
		s = true
		r = task.delay(1, function()
			r = nil
			const w, x = t(true)

if not w and x then
				const y = d.Notify
				if y then
					y("保存配置失败", x, { Type = "error" })
				else
					warn(`保存配置失败: {x}`)
				end
			end
		end)
	end

return true, nil
end

const function u(v, w, x, y)

const z = i[v]
	if not z then return end

const A, B = pcall(z, w, x, y)

if not A then
		const C = d.Notify
		if C then
			C(`操作失败：{v}`, tostring(B), { Type = "error" })
		else
			warn(`配置操作失败（{v}）：{B}`)
		end
	end
end

const function v(w, x, y)
	u(w, x, y)
end

const function w(x, y, z)
	u(x, y, z, true)
end

const function x(y, z, A)
const B = f[y]
	if m(B, z) then
		return false
	end

f[y] = z
	const C = j[y]

if C then

const D = C.Update
		if D then D(z) end

for E, F in C.Listeners do
			F(z)
		end
	end

if not A then
		v(y, z, B)

if g[y] ~= nil then
			t()
		end
	end
	return true
end

const function y(z)
const A = j[z]
	return A and A.Update
end

const function z(A)
local B = j[A]
	if B then
		return B
	else
		const C= { Listeners = {} }
		j[A] = C
		return C
	end
end

const function A(B, C, D)
	const E = z(C)
	E.Update = D

B.Destroying:Once(function()
		E.Update = nil
	end)
end

const function B(C, D)
	i[C] = D
end

const function C(D, E)
	const F = z(D).Listeners
	table.insert(F, E)

return function()
		const G = table.find(F, E)
		if G then
			table.remove(F, G)
		end
	end
end

return {
	State = f ,
	Values = f,
	Defaults = g,
	Sliders = h,
	Events = j,

IsPrivate = l,
	GenerateDefaults = o,
	GetSliderValue = n,
	SaveConfig = t,
	WriteConfig = q,
	Export = p,

RunAction = v,
	RunLoadedAction = w,
	Set = x,

GetUpdateEvent = y,
	GetEvents = z,
	BindUpdate = A,
	OnChange = B,
	Subscribe = C,
}
end a.i=function()local c=a.cache.i if not c then c={c=b()}a.cache.i=c end return c.c end end do local function b()
const c = a.i().OnChange
const d = a.f()

c("discord_copy", function()
	const e = d.Notify
e("Discord", "已复制邀请链接！(discord.gg/KevBAZ3SE9)")
	setclipboard"discord.gg/KevBAZ3SE9"
end)

return nil
end a.j=function()local c=a.cache.j if not c then c={c=b()}a.cache.j=c end return c.c end end do local function b()
return {
	main = {
		"graph_status",
		"menus",
		"rbc",
		"hive",
		"amulet",
		"crab",
		"tunnel_bear",
		"king_beetle",
		"rare",
		"boosters",
		"mondo",
		"vicious",
		"sprouts",
		"puffshrooms",
		"interrupt",
		"mobs",
		"planters",
		"claim_quests",
		"progression",
		"hidden_stickers",
		"quests_priority",
		"ant_challenge",
		"toys",
		"dapper_shop",
		"nectar_condenser",
		"stacker",
		"rbc_start",
		"combo_field",
		"follow",
		"field_boost",
		"field_winds",
		"guiding",
		"gummy_beacon",
		"stump_snail",
		"planter_field",
		"quests",
		"badges",
		"set_field",
	},

farm = {
		"convert",
		"mask",
		"move_to_field",
		"avoid_mondo",
		"avoid_snail",
		"avoid_vicious",
		"avoid_aphid",
		"farm_graph_status",
		"combo",
		"avoid_mobs",
		"sprinklers",
		"materials",
		"xflame",
		"xflame_lineup",
		"precise_avoid",
		"precise_maintain",
		"showers",
		"precise",
		"duped_smiley",
		"duped_bear",
		"petals",
		"duped_tokens",
		"coconuts",
		"lobs",
		"token_link",
		"prio_token",
		"clouds",
		"blooms",
		"fuzz_bombs",
		"bubbles",
		"flames",
		"overlap",
		"token",
		"leaves",
		"flower",
	},
}
end a.k=function()local c=a.cache.k if not c then c={c=b()}a.cache.k=c end return c.c end end do local function b()a.b()

const d = a.k()

const e = a.f()
const f = e.Context

const g= {}
const h= {}
const i= {}
const j= {}

const function k(l)
const m= {}
	for n, o in l do
		m[o] = m[o] or n
	end
	return m
end

const l = k(d.farm)
const m = k(d.main)

const function n(o, p, q, r)
local s = 1

while s <= q do
		const t = bit32.rshift(s + q, 1)
		const u = o[t].Priority

if u < p or (r and u == p) then
			s = t + 1
		else
			q = t - 1
		end
	end

return s
end

const function o(
	p,
	q,
	r
)
	const s = l[p]
	const t = s or m[p]
const u = if s then h else g

j[p] = t

const v = {
		Name = p,
		SkipConditions = r,
		Priority = t,
		FN = q,
	}

const w = #u
	if w == 0 or u[w].Priority <= t then
		u[w + 1] = v
		return
	end

const x = n(u, t, w - 1, true)
	table.insert(u, x, v)
end

const function p(q)

const r = j[q]
	if not r then return end

j[q] = nil
	const s = if l[q] then h else g
	const t = n(s, r, #s, false)

for u = t, #s do
		const v = s[u]
		if v.Priority ~= r then
			break
		end

if v.Name == q then
			table.remove(s, u)
			break
		end
	end
end

const function q(r)
	const s = k(r)
	const t= {}
	const u= {}
	const v= {}

for w, x in h do
		if s[x.Name] then
			table.insert(t, w)
			table.insert(u, x.Priority)
			v[x.Name] = x
		end
	end

local w = 0
	for x, y in r do
		const z = v[y]
		if not z then
			continue
		end

w += 1
		z.Priority = u[w]
		j[z.Name] = u[w]
		h[t[w] ] = z
	end
end

const function r(
	s,
	t,
	u,
	v,
	w
)
	if w then
		i[s] = t or nil
	end

if not u or f[v] then
		return
	end

local x
if t then
		const y = j[s]
		x = if y then y <= u.Priority else nil
	else
		x = u.Name == s and j[s] == u.Priority
	end

if x then
		f[v] = true
	end
end

const function s(t)
	const u = e.Task1
	const v = j[t]

if u and v and v < u.Priority then
		f.Cancelled = true
	end
end

const function t(u)
	const v = e.Task2
	const w = j[u]

if v and w and not f.Avoid and w < (f.Priority or v.Priority) then
		f.Cancelled2 = true
	end
end

return {
	Queue = g,
	Fallback = h,
	EnabledTasks = i,
	Priorities = j,

Add = o,
	Remove = p,
	SetOrder = q,

Cancel = r,
	CancelTask1 = s,
	CancelTask2 = t,
}
end a.l=function()local c=a.cache.l if not c then c={c=b()}a.cache.l=c end return c.c end end do local function b()
const c = a.f()
const d= {}

const function e(f)
	const g = d[f]
	if g then
		pcall(task.cancel, g)
		d[f] = nil
	end
end

const function f(g, h)
	e(g)

const i = coroutine.create(function()
		const i = getthreadidentity()

const j, k = xpcall(function()
			h()
			return nil
		end, function(j)
			return debug.traceback(tostring(j), 2)
		end)

setthreadidentity(i)

if d[g] == coroutine.running() then
			d[g] = nil
		end

if not j then
			const l = c.Notify
l(`任务失败`, `{g}: {k}`, { Type = "error", Persistent = true })
		end
	end)

d[g] = i
	task.spawn(i)
end

const function g(h)
return d[h]
end

const function h()
	for i in d do
		e(i)
	end
end

return {
	Add = f,
	Get = g,
	Cancel = e,
	CancelAll = h,
}
end a.m=function()local c=a.cache.m if not c then c={c=b()}a.cache.m=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.a()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const h = e.RunService.PreRender

const function i(j, k)
if k.Jump then
		return true
	end

const l = k:GetState()
	return l == Enum.HumanoidStateType.Freefall
		or l == Enum.HumanoidStateType.Landed
		or j:FindFirstChild"Glider"~= nil
end

const function j(k, l)
const m, n = l.X - k.X, l.Z - k.Z
	return m * m + n * n
end

const function k(l)
return l.Health == 0 or d.Cancelled == true
end

const function l()
	const m= {}
	for n, o in getconnections(f.JumpRequest) do
		table.insert(m, o)
		o:Disable()
	end

c.Humanoid.Jump = true
	for n, o in m do o:Enable() end
end

const function m(n, o)
const p = os.clock() + 4

while not k(o) and os.clock() < p do
		if not i(n, o) then
			return true
		end

g:Wait()
	end

return false
end

const function n(o, p, q, r)
const s, t = q.X, q.Z

while not k(o) do
		const u = p.Position
		const v, w = s - u.X, t - u.Z

if v * v + w * w < 16 or r <= 0 then
			return true
		end

o:Move(Vector3.new(v, 0, w).Unit, false)
		r -= h:Wait()
	end

return false
end

const o = 6

const function p(
	q,
	r,
	s,
	t,
	u,
	v,
	w,
	x
)
const y = t * t
	const z = not w and not x
	const A, B, C = s.X, s.Y, s.Z
	local D, E, F = 0, 0, 0
	local G = r.Position
	local H = G

while not k(q) and not (x and d.Cancelled2) do
		const I, J = A - H.X, C - H.Z
		const K = if u then B - H.Y else 0
		const L = I * I + J * J

if L + K * K < y then
			return true
		end

if v and w and w > H.Y + 2 then
			if L > j(H, v) then
				return true
			end
		end

if (z and D >= 6) or (E > 0.1 and F >= o) or L == 0 then
			break
		end

q:Move(Vector3.new(I, 0, J).Unit, false)
		const M = h:Wait()
		D += M

H = r.Position
		if D > 0.2 and (H - G).Magnitude < 0.1 then
			E += M
			F += 1

if not z and E > 0.1 and F >= o then
				break
			end
		else
			G = H
			E, F = 0, 0
		end
	end

return false
end

const function q(
	r,
	s,
	t,
	u,
	v,
	w
)
w = w or 4
	local x = p(r, s, t, w, false, u, v)
	local y = 0

for z = 1, 12 do
		const A = s.Position.Y
		if x or y >= 3 or k(r) or t.Y < A + 3 then
			break
		end

l()
		x = p(r, s, t, w, false, u, v)
		y = if s.Position.Y > A + 1 then 0 else y + 1
	end

return x
end

return {
	InAir = i,
	HorizontalDistanceSquared = j,
	Stopped = k,
	Jump = l,
	WaitUntilLanded = m,

MoveTowardFor = n,
	WalkTo = p,
	WalkRoute = q,
}
end a.n=function()local c=a.cache.n if not c then c={c=b()}a.cache.n=c end return c.c end end do local function b()
const c = a.f()
const d = a.n().Stopped

const e = a.a()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const h = e.LocalPlayer

const function i()
return f.MouseBehavior == Enum.MouseBehavior.LockCenter
end

const function j()
const k = h.PlayerGui.ShiftLockButton.MouseLockLabel

if k.Visible then
		return k
	else
		const l = h.PlayerGui:FindFirstChild"ControlGui"
const m = l and l:FindFirstChild"BottomLeftControl"
const n = m and m:FindFirstChild"MouseLockLabel"

if n and n:IsA"ImageButton"then
			return n
		end
	end

return nil
end

const function k(l)
if l == i() then
		return true
	end

const m = c.Humanoid
	local n = j()

if not n then
		UserSettings().GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
		const o = os.clock() + 1

while not n and os.clock() < o and g:Wait() do
			if d(m) then
				return false
			end

n = j()
		end
	end

if n then
		firesignal(n.MouseButton1Click)
		return true
	end

return false
end

return {
	ShiftLock = k,
}
end a.o=function()local c=a.cache.o if not c then c={c=b()}a.cache.o=c end return c.c end end do local function b()
const c

= {}

return c
end a.p=function()local c=a.cache.p if not c then c={c=b()}a.cache.p=c end return c.c end end do local function b()
const c = a.f()
const d = a.d()

const e = workspace.FlowerZones
const f= {}
const g= {}

const h = a.p()
local i

const j

= {}

const k= {}
const l= {}
const m= {}
const n= {}

const o = Vector3.new(-4, 0, -4)
const p= {
	["Ant Field"] = Vector3.new(1, 0, 9),
	["Bamboo Field"] = Vector3.new(-11, 0, -4),
	["Blue Flower Field"] = Vector3.new(-4, 0, -5),
	["Coconut Field"] = Vector3.new(-10, 0, -6),
	["Rose Field"] = Vector3.new(-10, 0, -6),
	["Spider Field"] = Vector3.new(-4, 0, -10),
	["Strawberry Field"] = Vector3.new(-10, 0, -4),
	["Stump Field"] = Vector3.new(-25, 0, -25),
}

const q = 10
const r = Vector3.new(5, 100, 5)

const s= {
	["Clover Field"] = Vector3.new(2, 100, 5),
	["Blue Flower Field"] = Vector3.new(5, 100, 2),
	["Stump Field"] = Vector3.new(2, 100, 2),
	["Pepper Patch"] = Vector3.new(5, 100, 15),
}

const t= {
	["Clover Field"] = true,
	["Cactus Field"] = true,
	["Mountain Top Field"] = true,
}

const u = {
	{ req = 0, fields = { "Blue Flower Field", "Clover Field", "Dandelion Field", "Sunflower Field", "Mushroom Field" } },
	{ req = 5, fields = { "Bamboo Field", "Spider Field", "Strawberry Field" } },
	{ req = 10, fields = { "Pineapple Patch", "Stump Field" } },
	{ req = 15, fields = { "Pine Tree Forest", "Rose Field", "Cactus Field", "Pumpkin Patch" } },
	{ req = 25, fields = { "Mountain Top Field" } },
	{ req = 35, fields = { "Coconut Field", "Pepper Patch" } },
}

const function v(w, x, y)
	const z = p[w] or o
	const A = e[w]
	const B = A.Size

c.Field = A
	c.FieldPosition = A.Position
	c.FieldName = w
	c.FieldSize = Vector3.new(B.X + z.X, 0, B.Z + z.Z)

if x then
		c.FarmingField = A
		c.FarmingFieldName = w
	end

if y and i and h.Followed then
		i(w)
	end
end

const function w(x)
const y, z, A = x.X, x.Y, x.Z
	local B
local C = math.huge

for D, E in j do
		const F, G = E.min, E.max
		if y >= F.X and y <= G.X and z >= F.Y and z <= G.Y and A >= F.Z and A <= G.Z then
			const H = math.abs(z - E.height)
			if H < C then
				B, C = E.name, H
			end
		end
	end

return B
end

const function x()
	table.clear(j)
	table.clear(k)

table.clear(l)
	table.clear(m)
	table.clear(n)

const y = d.StatTools.CountBees() or 0
	c.Bees = y

for z, A in u do
		table.move(A.fields, 1, #A.fields, #k + 1, k)
		const B = A.req

if y < B then
			break
		end

for C, D in A.fields do
			f[D] = true

if not t[D] then
				const E= e[D]:FindFirstChild"ColorGroup"
const F = if E then E.Value else "White"
				g[D] = F

if F == "Blue" then
					table.insert(l, D)
				elseif F == "Red" then
					table.insert(m, D)
				else
					table.insert(n, D)
				end
			end
		end
	end

for z in f do
		const A = e[z]
		const B = A.Size * 0.5 + (s[z] or r)
		const C = A.Position

table.insert(j, {
			name = z,
			height = C.Y,
			min = Vector3.new(C.X - B.X, C.Y - q, C.Z - B.Z),
			max = C + B,
		})
	end
end

return {
	FieldSearch = j,
	FieldNames = f,
	FieldColors = g,
	AllFields = k,

Set = v,
	Find = w,
	Load = x,

List = function() return f end,
	ListBlue = function() return l end,
	ListRed = function() return m end,
	ListWhite = function() return n end,
	OnFollow = function(y) i = y end,
}
end a.q=function()local c=a.cache.q if not c then c={c=b()}a.cache.q=c end return c.c end end do local function b()
const c = a.q().Find

return function(d, e, f, g)
if e.Field then
		return e.Field
	end

const h = c(d)
	if not h then
		f[g] = nil
	end

e.Field = h
	return h
end
end a.r=function()local c=a.cache.r if not c then c={c=b()}a.cache.r=c end return c.c end end do local function b()

return nil
end a.s=function()local c=a.cache.s if not c then c={c=b()}a.cache.s=c end return c.c end end do local function b()a.b()

return function(d)
	d.Balloon = {}
end
end a.t=function()local c=a.cache.t if not c then c={c=b()}a.cache.t=c end return c.c end end do local function b()a.b()

return function(d)
	d.Bloom = {}
end
end a.u=function()local c=a.cache.u if not c then c={c=b()}a.cache.u=c end return c.c end end do local function b()a.b()

return function(d)
	d.Cloud = {}
end
end a.v=function()local c=a.cache.v if not c then c={c=b()}a.cache.v=c end return c.c end end do local function b()a.b()

return function(d)
	d.DupedIdMap = {}
	d.DupedTokens = {}
	d.DupedBear = {}
	d.DupedSmiley = {}
end
end a.w=function()local c=a.cache.w if not c then c={c=b()}a.cache.w=c end return c.c end end do local function b()a.b()

return function(d)
	d.Leaves = {}
	d.Sparkles = {}
	d.AntFire = {}
end
end a.x=function()local c=a.cache.x if not c then c={c=b()}a.cache.x=c end return c.c end end do local function b()a.b()

return function(d)
	d.Mark = {}
	d.PreciseMark = {}
end
end a.y=function()local c=a.cache.y if not c then c={c=b()}a.cache.y=c end return c.c end end do local function b()a.b()

return function(d)
	d.KillTime = {}
	d.Mob = {}

d.Aphid = {}
	d.StickBug = {}
	d.Snowbear = {}
	d.WindyMob = {}
	d.Commando = {}
end
end a.z=function()local c=a.cache.z if not c then c={c=b()}a.cache.z=c end return c.c end end do local function b()a.b()

return function(d)
	d.Avoid = {}

d.Shower = {}
	d.Lob = {}
	d.Bubble = {}
	d.CogSaw = {}
	d.Flame = {}

d.CrabCoconut = {}
	d.ComboCoconut = {}
	d.Coconut = {}

d.Precise = {}
	d.PreciseGroup = {}
	d.PreciseCollected = {}

d.Guiding = {}
	d.Fuzzbomb = {}
end
end a.A=function()local c=a.cache.A if not c then c={c=b()}a.cache.A=c end return c.c end end do local function b()a.b()

return function(d)
	d.Puffshroom = {}
	d.PuffshroomSpore = {}
end
end a.B=function()local c=a.cache.B if not c then c={c=b()}a.cache.B=c end return c.c end end do local function b()a.b()

const function d()
return (setmetatable({}, { __mode = "v" }) )
end

return function(e)
	e.RbcMobsIdToBucket = d()
	e.GoldCog = d()

e.Cog = d()
	e.CogTurret = d()
	e.Mech = d()
	e.MegaMech = d()

e.PartyCog = d()
	e.PartyCogTurret = d()
	e.PartyMech = d()
	e.PartyMegaMech = d()
end
end a.C=function()local c=a.cache.C if not c then c={c=b()}a.cache.C=c end return c.c end end do local function b()a.b()

return function(d)
	d.Sprout = {}
end
end a.D=function()local c=a.cache.D if not c then c={c=b()}a.cache.D=c end return c.c end end do local function b()a.b()

const function d()
return {
		Token = {},
		TokenLink = {},
		PriorityToken = {},
		BuffToken = {},

Sticker = {},
		TreatToken = {},
		ItemToken = {},

Petal = {},
	}
end

return function(e)
	const f = { None = d() }
	for g, h in workspace.FlowerZones:GetChildren() do
		f[h.Name] = d()
	end

e.Field = f
	e.TokensIdMap = {}
	e.Rare = {}
	e.TaskPrioTokens = {}
end
end a.E=function()local c=a.cache.E if not c then c={c=b()}a.cache.E=c end return c.c end end do local function b()a.b()

const d= (setmetatable({}, { __mode = "k" }) )

const e= {}

const f = {
a.s(),
a.t(),
a.u(),
a.v(),
a.w(),
a.x(),
a.y(),
a.z(),
a.A(),
a.B(),
a.C(),
a.D(),
a.E(),
}

for g, h in f do
	h(e)
end

return {
	Items = e,
	List = d,
}
end a.F=function()local c=a.cache.F if not c then c={c=b()}a.cache.F=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.i().State
const f = a.m()

const g = a.a()
const h = g.RunService
const i = g.UserInputService

const j = a.o().ShiftLock
const k = a.d()
.GetBuffInfo
const l = a.r()

const m = a.F().Items
const n = m.Bubble
const o = m.Balloon
const p = m.Bloom
const q = m.Flame

const r= {
	North = Vector3.new(0, 0, -1),
	West = Vector3.new(-1, 0, 0),
	South = Vector3.new(0, 0, 1),
	East = Vector3.new(1, 0, 0),
}

const function s()
	const t = d.Gyro
	if t then
		d.Humanoid.AutoRotate = true
		t:Destroy()
		d.Gyro = nil
	end
end

const function t()
	local u = false
	local v = 0

while h.Heartbeat:Wait() do
		if d.Status == "farm" then
			d.StopDig = nil

const w = i.MouseBehavior == Enum.MouseBehavior.LockCenter
			if u and not w then
				v = os.clock() + 2
			end
			u = w

const x = d.FieldName
			const y = d.FieldPosition

if not x or not y then
				continue
			end

const z = d.Root
			const A = z.Position
			local B, C

const D = e.face_bubbles
			const E = e.face_gbubbles

if D or E then
				for F, G in n do
					if not D and not G.Gold then
						continue
					end

const H = G.Position

if l(H, G, n, F) ~= x then
						continue
					end

const I = H.X - A.X
					const J = H.Z - A.Z
					const K = I * I + J * J

if K > 36 and (not C or K > C) then
						B = H
						C = K
					end
				end
			end

const F = e.face_balloons
			const G = e.face_gballoons

if (F or G) and k"Tidal Surge"then
				for H, I in o do
					if not F and I.Body.BrickColor.Name ~= "Gold" then
						continue
					end

const J = I.Body.Position

if l(J, I, o, H) ~= x then
						continue
					end

const K = J.X - A.X
					const L = J.Z - A.Z
					const M = K * K + L * L

if M > 25 and (not C or M > C) then
						B = J
						C = M
					end
				end
			end

if e.face_blooms then
				for H, I in p do
					const J = I.Position

if l(J, I, p, H) ~= x then
						continue
					end

const K = J.X - A.X
					const L = J.Z - A.Z
					const M = K * K + L * L

if M > 36 and (not C or M > C) then
						B = J
						C = M
					end
				end
			end

if e.face_fires then
				if e.face_refresh then
					local H = false
					local I

for J, K in q do
						if not K.Active or K.Dark or l(J, K, q, J) ~= x then
							continue
						end

const L = K.End - os.clock()
						const M = J.X - A.X
						const N = J.Z - A.Z
						const O = M * M + N * N

if L > 3 and O < 900 then
							H = true
						end

if O > 25 then
							if
								L < 3
								and O < 900								and (not C or not I or O < C)
							then
								I = true
								B = J
								C = O
							elseif not C or not I and O < C then
								I = nil
								B = J
								C = O
							end
						end
					end

if B and I then
						d.StopDig = nil
					else
						d.StopDig = H
					end
				else
					for H, I in q do
						if not I.Active or I.Dark or l(H, I, q, H) ~= x then
							continue
						end

const J = H.X - A.X
						const K = H.Z - A.Z
						const L = J * J + K * K

if L > 25 and (not C or L > C) then
							B = H
							C = L
						end
					end
				end
			end

if not B and e.face_center then
				const H = y.X - A.X
				const I = y.Z - A.Z
				const J = H * H + I * I

if J > 36 then
					B = y
				end
			end

if e.face_method ~= "BodyGyro" then
				s()
			end

if e.face_method == "BodyGyro" then
				local H = d.Gyro
				if not H or not H.Parent then
					j(false)
					H = Instance.new"BodyGyro"
d.Gyro = H

H.D = 0
					H.P = 5000
					H.Parent = z
				end

if B or e.face_direction then
					const I = if B
						then B
						else A + (r[e.face_direction_dir] or r.North)

d.Humanoid.AutoRotate = false
					H.MaxTorque = Vector3.new(0, math.huge, 0)
					H.CFrame = CFrame.new(A, I)
				else
					d.Humanoid.AutoRotate = true
					H.MaxTorque = Vector3.new(0, 0, 0)
				end
			elseif (B or e.face_direction) and os.clock() >= v then
				const H = if B
					then Vector3.new(B.X - A.X, 0, B.Z - A.Z).Unit
					else r[e.face_direction_dir] or r.North

const I = z.Position
				const J = I - H * 12 + Vector3.new(0, 8, 0)

j(true)
				const K = workspace.CurrentCamera
				K.CFrame = CFrame.lookAt(J, I)
			end
		else
			u = false
			d.StopDig = nil
			s()
			j(false)
		end
	end
end

return function(u)
	if u and not f.Get"face"then
		f.Add("face", t)
	elseif
		not u
		and not e.face_balloons
		and not e.face_gballoons
		and not e.face_bubbles
		and not e.face_gbubbles
		and not e.face_blooms
		and not e.face_center
		and not e.face_direction
		and not e.face_fires
	then
		f.Cancel"face"
d.StopDig = false
		s()
		j(false)
	end
end
end a.G=function()local c=a.cache.G if not c then c={c=b()}a.cache.G=c end return c.c end end do local function b()
const c = a.F().Items
const d = a.e()

const e = a.a()
.LocalPlayer.PlayerGui.ScreenGui.Alerts
const f = a.q().FieldNames

local g = 0

const function h(i)	if not string.find(i, "Science Bear", 1, true) then
		return false
	end

return string.find(i, "I've managed to corrupt", 1, true) ~= nil
		or string.find(i, "It seems I was able to corrupt", 1, true) ~= nil
		or string.find(i, "Ah ha! My device is glitching out", 1, true) ~= nil
end

const function i(j)
	if not j:IsA"TextLabel"then
		return
	end

task.defer(function()
		if not j.Parent or not d.Get"alerts"then
			return
		end

const k = j.Text
		if not h(k) then return end

local l
for m in f do
			if string.find(k, m, 1, true) then
				l = m
				break
			end
		end

if l then
			c.CorruptedField = l
			const m = os.clock() + 240
			g = m

task.delay(240, function()
				if g == m and c.CorruptedField == l then
					c.CorruptedField = nil
				end
			end)
		end
	end)
end

return function(j)
	if j and not d.Get"alerts"then
		d.Add("alerts", e.ChildAdded:Connect(i))
	elseif not j then
		d.Disconnect"alerts"
g = 0
		c.CorruptedField = nil
	end
end
end a.H=function()local c=a.cache.H if not c then c={c=b()}a.cache.H=c end return c.c end end do local function b()
const c = a.e()
const d = a.i().State
const e = a.a()
.LocalPlayer.Name

const f = a.F().Items
const g = f.Balloon

const function h(i)

const j = i:WaitForChild("PlayerName", 2)
	if not j or not j:IsA"StringValue"or j.Value ~= e or not i.Parent or not c.Get"balloons1"then return end

const k = i:WaitForChild("BalloonBody", 2)
	if not k or not k:IsA"Part"or not i.Parent or not c.Get"balloons1"then return end

g[i] = {
		Body = k,
	}
end

const function i(j)
	g[j] = nil
end

return function()
	const j = d.balloons
		or d.face_balloons
		or d.face_gballoons
		or d.hide_balloons

if j and not c.Get"balloons1"then
		const k = workspace.Balloons:FindFirstChild"FieldBalloons"
		if k then
			c.Add("balloons1", k.ChildAdded:Connect(h))
			c.Add("balloons2", k.ChildRemoved:Connect(i))

for l, m in k:GetChildren() do
				task.spawn(h, m)
			end
		end
	elseif not j then
		c.Disconnect"balloons1"
c.Disconnect"balloons2"
table.clear(g)
	end
end
end a.I=function()local c=a.cache.I if not c then c={c=b()}a.cache.I=c end return c.c end end do local function b()
const c = a.l()
const d = a.e()
const e = a.i().State

const f = a.F().Items
const g = f.Cloud

const function h(i)

local j = i:WaitForChild("Plane", 2)
	if not j or not j:IsA"Part"or not i.Parent or not d.Get"clouds1"then return end

g[i] = {
		Plane = j,
	}

c.EnabledTasks.clouds = true
	c.CancelTask2"clouds"
end

const function i(j)
	g[j] = nil
end

return function()
	const j = e.clouds

if j and not d.Get"clouds1"then
		const k = workspace:FindFirstChild"Clouds"

if k then
			d.Add("clouds1", k.ChildAdded:Connect(h))
			d.Add("clouds2", k.ChildRemoved:Connect(i))

for l, m in k:GetChildren() do
				task.spawn(h, m)
			end
		end
	elseif not j then
		d.Disconnect"clouds1"
d.Disconnect"clouds2"

table.clear(g)
		c.EnabledTasks.clouds = nil
	end
end
end a.J=function()local c=a.cache.J if not c then c={c=b()}a.cache.J=c end return c.c end end do local function b()
const c = a.i().State
const d = a.F().Items
const e = a.e()
const f = a.l()

const g = d.Leaves
const h = d.Sparkles
const i = d.AntFire

const function j(k)
	const l = k.Name
	const m = k.Parent

if not m then
		return
	end

if l == "FireParticles" then
		i[m] = true
	elseif m:IsA"BasePart"then
		if l == "LeafBurst" then
			g[m] = {}

if c.leaves then
				f.EnabledTasks.leaves = true
				f.CancelTask2"leaves"
end
		elseif l == "Sparkles" then
			h[m] = {}
		end
	end
end

const function k(l)
	const m = l.Name
	const n = l.Parent

if not n then
		return
	end

if m == "FireParticles" then
		i[n] = nil
	elseif n:IsA"BasePart"then
		if m == "LeafBurst" then
			g[n] = nil
		elseif m == "Sparkles" then
			h[n] = nil
		end
	end
end

return function()
	if not c.leaves then
		table.clear(g)
		table.clear(h)
		f.EnabledTasks.leaves = nil
	end

if not c.ant and not c.quest_ants then
		table.clear(i)
	end

const l = c.leaves or c.ant or c.quest_ants

if l and not e.Get"flowers1"then
		const m = workspace:FindFirstChild"Flowers"

if m then
			e.Add("flowers1", m.DescendantAdded:Connect(j))
			e.Add("flowers2", m.DescendantRemoving:Connect(k))

for n, o in m:QueryDescendants"#FireParticles,#LeafBurst,#Sparkles"do
				j(o)
			end
		end
	elseif not l then
		e.Disconnect"flowers1"
e.Disconnect"flowers2"
end
end
end a.K=function()local c=a.cache.K if not c then c={c=b()}a.cache.K=c end return c.c end end do local function b()a.b()

const d = a.d()
.Events
const e = a.e()

const f = a.i().State
const g = a.F().Items

const h = a.l()
const i = h.CancelTask2

const function j()
	if f.xflame then
		i"xflame_lineup"	end
end

const function k(l)
	for m, n in l do
		if m == "X-Flame" then
			const o = n.Action

if o == "Use" then
				g.XFlame = nil
				g.XFlameActive = os.clock() + 12
				i"xflame"
elseif o == "Update" then
				g.XFlame = n.Values[1]
				j()
			elseif o == "Remove" then
				g.XFlame = nil
			end
		elseif m == "Scorching Star" then
			const o = n.Action

if o == "Update" then
				g.Scorching = n.Values[1]
				j()
			elseif o == "Remove" or o == "Use" then
				g.Scorching = nil
			end
		end
	end
end

return function()
	const l = f.scorching or f.xflame

h.EnabledTasks.xflame = f.scorching or nil
	h.EnabledTasks.xflame_lineup = f.xflame or nil

if l and not e.Get"passives"then
		const m = d.PlayerAbilityEvent.OnClientEvent
		e.Add("passives", m:Connect(k))
	elseif not l then
		g.XFlame = nil
		g.XFlameActive = nil

g.Scorching = nil
		e.Disconnect"passives"
end
end
end a.L=function()local c=a.cache.L if not c then c={c=b()}a.cache.L=c end return c.c end end do local function b()a.b()

const d = a.i().State
const e = a.q().FieldNames
const f = a.F().Items

const g = a.c()
const h = a.a()
.ReplicatedStorage

const i = a.d()
const j = i.Cache

const k = 0.25
local l = 0

const m= {
	List = {},
	Priority = {},
	Planters = {},
	Puffshrooms = {},
	Tasks = {},
}

const function n(o, p)
	return o == "Black Bear" and not p and d.quest_blackbear
		or o == "Mother Bear" and d.quest_motherbear
		or o == "Panda Bear" and d.quest_pandabear
		or o == "Science Bear" and d.quest_sciencebear
		or o == "Dapper Bear" and d.quest_dapperbear
		or o == "Onett" and d.quest_onett
		or o == "Spirit Bear" and d.quest_spiritbear
		or o == "Black Bear" and p and d.quest_blackbear2
		or o == "Brown Bear" and d.quest_brownbear
		or o == "Bucko Bee" and d.quest_buckobee
		or o == "Riley Bee" and d.quest_rileybee
		or o == "Honey Bee" and d.quest_honeybee
		or o == "Polar Bear" and d.quest_polarbear

or string.find(o, "Gummy Bear", 1, true) and d.quest_gummybear
		or string.find(o, "Bee Bear", 1, true) and d.quest_beebear
end

const function o(p)
if p.Type == "Collect Pollen" then
		if p.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_pollen then "Farm" else nil
		end
	elseif p.Type == "Collect Goo" then
		if p.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_goo then "Goo" else nil
		end
	elseif p.Type == "Defeat Monsters" then
		if string.find(p.MonsterType, "Ant", 1, true) then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_mobs then "Mob" else nil
		end
	elseif p.Type == "Collect Tokens" then
		if d.quest_duped_tokens and p.Tag == "Duped Ability" then
			return "Duped"
		elseif d.quest_rage_tokens and p.Tag == "Rage" then
			return "Rage"
		elseif d.quest_planters and p.Tag and string.find(p.Tag, "Planter", 1, true) then
			return "Planter Tokens"
		end
	elseif p.Type == "Use Toy" then
		return if d.quest_toys then "Toy" else nil
	elseif p.Type == "Match Pairs" then
		return if d.quest_memory_match then "Match" else nil
	elseif p.Type == "Donate To Wind Shrine" then
		return if d.quest_windshrine then "Donate" else nil
	elseif p.Type == "Craft Ingredients" then
		return if d.quest_craft then "Craft" else nil
	elseif p.Type == "Share Jelly Beans" then
		return if d.quest_share_beans then "Share" else nil
	elseif p.Type == "Defeat Puffshrooms" then
		return if d.quest_puffs then "Puffshrooms" else nil
	elseif p.Type == "Have Total" then
		const q = p.Tag
		if d.quest_petals and type(q) == "table" and q[1] == "Petals" then
			return "Petals"
		end
	elseif p.Type == "Use Items" then
		if p.Item == "RoyalJelly" then
			return if d.quest_rj then "RJ" else nil
		else
			return if d.quest_items then "Items" else nil
		end
	elseif p.Type == "Have Bees" then
		return if d.quest_level_bees and p.Level then "Level" else nil
	elseif p.Type == "Collect Items" then
		return if d.quest_planters and p.Source == "Planter" then "Planter Items" else nil
	elseif p.Type == "Collect Nectar" then
		return if d.quest_planters and p.NectarType then "Planter Nectar" else nil
	end

return nil
end

const function p(q)
const r = m.Current
	return r ~= nil and q.Title == r.Title and q.Description == r.Description
end

const function q(r)
local s = 0

if r.Type == "Duped" then
		s += 20
	elseif r.Type2 == "Field" then
		s += 2
	elseif r.Type2 == "Color" then
		s += 1
	end

if r.Type == "Goo" then
		s += 5
	end

if d.quest_xmas_prio and r.Theme == "Xmas" then
		s += 10
	end

return s
end

const function r(s, t)

const u, v = p(s), p(t)
	if u ~= v then
		return u
	end

const w, x = q(s), q(t)
	if w ~= x then
		return w > x
	end

return (s.Amount or math.huge) < (t.Amount or math.huge)
end

const function s()
	if os.clock() - l < k then
		return
	end

const t = j()
	const u, v = m.List, m.Priority
	const w, x = m.Planters, m.Puffshrooms

table.clear(u)
	table.clear(v)
	table.clear(w)
	table.clear(x)

for y, z in t.Quests.Active do
		const A = i.QuestData[z.Name]

if
			A
			and A.NPC
			and not A.Hidden
			and (d.quest_xmas and A.Theme == "Xmas" or A.Theme ~= "Xmas")
			and n(A.NPC, A.Repeatable)
		then
			local B = A.Tasks
			const C = i.QuestProgress(B, t, z.StartValues, A.Name)

if type(B) == "function" then
				B = g(B, h.Quests, t)
			end

if type(B) == "table" then
				for D, E in C do
					if E[1] >= 1 then
						continue
					end

const F = B[D]
					const G = o(F)

if not G then
						continue
					end

local H = F.Description
					if type(H) == "function" then
						H = g(H, h.Gui.QuestMenu.QuestMenuData, t)
					end
					if type(H) ~= "string" then
						continue
					end

local I = A.DisplayName
					if I then
						if type(I) == "function" then
							I = g(I, h.Gui.QuestMenu.QuestMenuData, t)
						end
						if type(I) ~= "string" then
							continue
						end
					end

const J= {
						Type = G,
						Title = I or A.Name,
						Description = H,
						Theme = A.Theme,
					}

if G == "Farm" or G == "Goo" then
						if d.quest_tools and F.Tag then
							const K = i.Collectors[F.Tag]
							if not K or K.Restricted then
								continue
							end

J.Type = "Tool"
							J.Tool = F.Tag
							table.insert(v, J)
							continue
						end

const K = F.Zone and e[F.Zone] ~= nil
						const L = F.Color

if not K and not L then
							continue
						end

local M = F.Amount
						if type(M) == "function" then
							M = g(M, h.Quests, t)
						end
						if type(M) ~= "number" then
							continue
						end

J.Amount = M
						J.NPC = A.NPC

if K then
							J.Type2 = "Field"
							J.Field = F.Zone
						elseif L then
							J.Type2 = "Color"
							J.Color = L
						end

table.insert(u, J)
					elseif G == "Duped" then
						const K = f.CorruptedField
						if not K then
							continue
						end

J.NPC = A.NPC
						J.Field = K
						table.insert(u, J)
					elseif G == "Petals" then
						const K = if (F.Tag[3] == "InByColor" or F.Tag[3] == "In")
							then F.Tag[4]
							else nil

const L = if K then F.Tag[5] else F.Tag[3]

if K and e[K] then
							J.Field = K
							J.NPC = A.NPC
							table.insert(u, J)
						elseif not K and L then
							J.Color = L
							J.NPC = A.NPC
							table.insert(u, J)
						end
					elseif G == "Items" and string.find(J.Description, "Feed", 1, true) then
						J.Type = "Feed"
						J.Progress = E
						table.insert(v, J)
					elseif
						G == "Craft"
						or G == "Share"
						or G == "RJ"
						or G == "Donate"
					then
						J.Progress = E
						table.insert(v, J)
					elseif G == "Puffshrooms" then
						J.Field = F.Zone
						table.insert(x, J)
					elseif G == "Ant" or G == "Rage" or G == "Match" then
						table.insert(v, J)
					elseif G == "Mob" then
						J.MonsterType = F.MonsterType
						table.insert(v, J)
					elseif G == "Toy" then
						J.Toy = F.Toy
						table.insert(v, J)
					elseif G == "Planter Tokens" then
						const K, L = string.gsub(F.Tag, "Planter In ", "")
						if e[K] then
							J.Field = K
						elseif L == 0 then
							J.Planter = F.Tag
						end

if J.Field or J.Planter then
							table.insert(w, J)
						end
					elseif G == "Planter Items" then
						J.Item = F.Item
						table.insert(w, J)
					elseif G == "Planter Nectar" then
						J.NectarType = F.NectarType
						J.Progress = E
						table.insert(w, J)
					end
				end
			end
		end
	end

l = os.clock()
	table.sort(u, r)

table.sort(w, function(y, z)
		return y.Type ~= "Planter Nectar" and z.Type == "Planter Nectar"
	end)
end

const function t()
	l = 0
	m.Current = nil
	table.clear(m.Tasks)
end

return {
	State = m,
	Refresh = s,
	Reset = t,
}
end a.M=function()local c=a.cache.M if not c then c={c=b()}a.cache.M=c end return c.c end end do local function b()
const c = a.q().FieldNames
const d = a.F().Items
const e = a.d()
.IsMobReady

return function(f)	return c[f] == true
		and (f ~= "Stump Field" or not e"StumpSnail")
		and (f ~= "Coconut Field" or not e"CoconutCrab")
		and (f ~= "Mountain Top Field" or not d.Mondo)
end
end a.N=function()local c=a.cache.N if not c then c={c=b()}a.cache.N=c end return c.c end end do local function b()a.b()

const d = a.i().State
const e = a.M().State

const f = a.N()
const g = a.d()
.GetBuffInfo

const h= {
	Common = 1,
	Rare = 2,
	Epic = 3,
	Legendary = 4,
	Mythic = 5,
}

const i = 75E2
const function j(k)
if not (d.quest_enabled and d.quest_puffs) then
		return false
	end

for l, m in e.Puffshrooms do
		if not m.Field or m.Field == k then
			return true
		end
	end

return false
end

const function k()
if not d.puffs_maintain then
		return false
	end

const l, m = g"Puffshroom Blessing"
return l ~= nil and m == 100 and workspace:GetServerTimeNow() - l < i
end

const function l(m)
const n, o = string.match(m, "(%d+):(%d+)")
	if n and o then
		return (tonumber(n) or 0) * 60 + (tonumber(o) or 0)
	end

return tonumber(string.match(m, "(%d+)s")) or 0
end

const function m(n)
if d.puffs_priority_fields[n] then
		return true
	end

if d.quest_enabled and d.quest_puffs then
		for o, p in e.Puffshrooms do
			if p.Field == n then
				return true
			end
		end
	end

return false
end

const function n(o)
if d.puffs_fields_bl[o] or not f(o) then
		return false
	end

return d.puffs_enabled and not k() or j(o)
end

const function o(p)
return p.Level >= d.puffs_min_lvl
		and p.Level <= d.puffs_max_lvl
		and p.Rarity >= (h[d.puffs_min_rarity] or 1)
		and l(p.TimeLabel.Text) >= d.puffs_min_time
		and n(p.Field)
end

return {
	Rarities = h,
	IsPriorityField = m,
	IsFieldAllowed = n,
	IsAllowed = o,
}
end a.O=function()local c=a.cache.O if not c then c={c=b()}a.cache.O=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.i().State
const f = a.e()
const g = a.q().Find

const h = a.l()
const i = h.EnabledTasks

const j = a.O()
const k = j.Rarities

const l = a.F().Items
const m = l.Puffshroom

const function n(o)
for p, q in o:GetChildren() do
		if q.Name ~= "BarRow" then
			continue
		end

const r = q:WaitForChild("Bar", 2)
		const s = if r then r:WaitForChild("FillBar", 2) else nil
		const t = if r then r:WaitForChild("NumberLabel", 2) else nil

if
			s
			and t
			and s:IsA"Frame"
and t:IsA"TextLabel"
and s.BackgroundColor3 == Color3.fromRGB(157, 114, 73)
		then
			return t
		end
	end

return nil
end

const function o(p)
	const q = p:WaitForChild("Puffball Stem", 2)
	if not q or not q:IsA"BasePart"then
		return
	end

const r = p:WaitForChild("Puffball Top", 2)
	const s = if r then r:WaitForChild("Attachment", 2) else nil
	const t = if s then s:WaitForChild("Gui", 2) else nil
	const u = if t then t:WaitForChild("NameRow", 2) else nil
	const v = if u then u:WaitForChild("TextLabel", 2) else nil

if not t or not v or not v:IsA"TextLabel"then
		return
	end

const w = n(t)
	if not w then
		return
	end

const x = q.Position
	const y = g(x)

if not y or not p.Parent or not f.Get"puffshrooms1"then
		return
	end

const z = string.match(p.Name, "Model(%a+)") or "Common"
	const A = k[z] or 1

const B = {
		Rarity = A,
		RarityName = z,
		Level = tonumber(string.match(v.Text, "Lvl (%d+)")) or 1,
		TimeLabel = w,

Pos = x,
		Field = y,
	}

m[p] = B
	i.puffshrooms = true

const C = c.Task1
	if l.PuffshroomLooting or not C then
		return
	end

const D = l.PuffshroomCurrent
	const E = if D then m[D] else nil
	const F = h.Priorities.puffshrooms

if
		(
			C.Name ~= "puffshrooms" and F and F < C.Priority
			or C.Name == "puffshrooms" and E and A > E.Rarity
		) and j.IsAllowed(B)
	then
		l.PuffshroomCurrent = nil
		d.Cancelled = true
	end
end

const function p(q)
	m[q] = nil
end

return function()
	const q = e.puffs_enabled or e.quest_enabled and e.quest_puffs

if q and not f.Get"puffshrooms1"then
		const r = workspace:FindFirstChild"Happenings"
const s = if r then r:FindFirstChild"Puffshrooms"else nil

if s then
			f.Add("puffshrooms1", s.ChildAdded:Connect(o))
			f.Add("puffshrooms2", s.ChildRemoved:Connect(p))

for t, u in s:GetChildren() do
				task.spawn(o, u)
			end
		end
	elseif not q then
		f.Disconnect"puffshrooms1"
f.Disconnect"puffshrooms2"

table.clear(m)
		table.clear(l.PuffshroomSpore)
	end

l.PuffshroomCurrent = nil
	l.PuffshroomLooting = nil
	h.Cancel("puffshrooms", q, c.Task1, "Cancelled", true)
end
end a.P=function()local c=a.cache.P if not c then c={c=b()}a.cache.P=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.i().State
const f = a.e()
const g = a.q().Find

const h = a.l()
const i = h.EnabledTasks

const j = a.F().Items
const k = j.Sprout

const l = {
	["Sage green"] = 1,
	["Light grey metallic"] = 2,
	["Medium blue"] = 3,
	Alder = 4,

}

const m= {
	"Basic",
	"Rare",
	"Moon",
	"Gummy",
	"Epic+",
}

const function n(o)
	if o.Name ~= "Sprout" or not o:IsA"MeshPart"then
		return
	end

const p = o.Position
	const q = g(p)

if not q then
		return
	end

i.sprouts = true
	const r = l[o.BrickColor.Name] or 5

k[o] = {
		Rarity = r,
		RarityName = m[r],

Pos = p,
		Field = q,
	}

const s = c.Task1
	if j.SproutLooting or not s then
		return
	end

const t = j.SproutCurrent
	const u = if t then k[t] else nil
	const v = h.Priorities.sprouts

if
		s.Name ~= "sprouts" and v and v < s.Priority
		or s.Name == "sprouts" and u and r > u.Rarity
	then
		j.SproutCurrent = nil
		d.Cancelled = true
	end
end

const function o(p)
	if p.Name == "Sprout" then
		k[p] = nil
	end
end

return function()
	const p = e.sprouts_enabled or e.sprouts_plant

if p and not f.Get"sprouts1"then
		const q = workspace:FindFirstChild"Sprouts"

if q then
			f.Add("sprouts1", q.ChildAdded:Connect(n))
			f.Add("sprouts2", q.ChildRemoved:Connect(o))

for r, s in q:GetChildren() do
				n(s)
			end
		end
	elseif not p then
		table.clear(k)
		i.sprouts = nil

f.Disconnect"sprouts1"
f.Disconnect"sprouts2"
end

j.SproutCurrent = nil
	j.SproutLooting = nil

if e.sprouts_plant then
		i.sprouts = true
	end

const q = c.Task1
	h.Cancel("sprouts", i.sprouts, q, "Cancelled")

if not p and q and q.Name == "sprouts" then
		d.Cancelled = true
	end
end
end a.Q=function()local c=a.cache.Q if not c then c={c=b()}a.cache.Q=c end return c.c end end do local function b()a.b()

const d = a.l()
const e = a.i().State

const f = a.F()
const g = f.List
const h = f.Items.Bloom

const i = a.d()
.Events
const j = getconnections(i.PoppablePlant_Spawn.OnClientEvent)[1].Function
const k = getconnections(i.PoppablePlant_Update.OnClientEvent)[1].Function
const l = getconnections(i.PoppablePlant_Remove.OnClientEvent)[1].Function

local m local n
local o

const function p(q, ...)
const r = e.blooms or e.quest_near_blooms

if r or e.face_blooms then
		h[q.ID] = {
			Position = q.Pos,
			Petals = q.Petals,
		}

if r then
			d.EnabledTasks.blooms = true
			d.CancelTask2"blooms"
end
	end

if not e.hide_blooms then
		return m(q, ...)
	end
end

const function q(...)
if not e.hide_blooms then
		return n(...)
	end
end

const function r(s, ...)
h[s] = nil
	return o(s, ...)
end

return function()
	if j and k and l then
		const s = isfunctionhooked(j)

if
			not e.blooms
			and not e.quest_near_blooms
			and not e.face_blooms
			and not e.hide_blooms
		then
			if s then
				for t, u in { j, k, l } do
					restorefunction(u)
					g[u] = nil
				end
			end

table.clear(h)
		elseif not s then
			m = hookfunction(j, newcclosure(p))
			g[j] = true

n = hookfunction(k, newcclosure(q))
			g[k] = true

o = hookfunction(l, newcclosure(r))
			g[l] = true
		end
	end
end
end a.R=function()local c=a.cache.R if not c then c={c=b()}a.cache.R=c end return c.c end end do local function b()

const c= {
	{
		Name = "Inspire",
		Icon = "2000457501",
		Default = true,
		Color = Color3.fromRGB(95, 76, 98),
		IconColor = Color3.fromRGB(252, 253, 10),
	},
	{
		Name = "Scratch",
		Icon = "1104415222",
		Default = true,
		Color = Color3.fromRGB(0, 0, 0),
		IconColor = Color3.fromRGB(249, 157, 39),
	},
	{ Name = "Festive Mark", Icon = "6077288982", Default = true, Color = Color3.fromRGB(232, 68, 71) },

{ Name = "Blue Boost", Icon = "1442863423", Color = Color3.fromRGB(144, 255, 142) },
	{ Name = "Red Boost", Icon = "1442859163", Color = Color3.fromRGB(144, 255, 142) },
	{ Name = "Haste", Icon = "65867881", Color = Color3.fromRGB(240, 240, 240) },
	{ Name = "Focus", Icon = "1629649299", Color = Color3.fromRGB(34, 255, 6), IconColor = Color3.fromRGB(20, 20, 20) },
	{
		Name = "Melody",
		Icon = "253828517",
		Color = Color3.fromRGB(240, 240, 240),
		IconColor = Color3.fromRGB(20, 20, 20),
	},
	{ Name = "Baby Love", Icon = "1472256444", Color = Color3.fromRGB(141, 228, 243) },
	{
		Name = "Inflate Balloon",
		Icon = "8083436978",
		Color = Color3.fromRGB(250, 253, 56),
		IconColor = Color3.fromRGB(35, 75, 255),
	},
	{ Name = "Surprise Party", Icon = "8083943936", Color = Color3.fromRGB(250, 253, 56) },
	{ Name = "Fuzz Bombs", Icon = "4889322534", Color = Color3.fromRGB(171, 129, 99) },
	{ Name = "Pollen Haze", Icon = "4889470194", Color = Color3.fromRGB(139, 180, 120) },
	{ Name = "Target Practice", Icon = "8173559749", Color = Color3.fromRGB(123, 61, 159) },
	{
		Name = "Flame Fuel",
		Icon = "4528208186",
		Color = Color3.fromRGB(183, 42, 24),
		IconColor = Color3.fromRGB(20, 20, 20),
	},
	{
		Name = "Summon Frog",
		Icon = "4528414666",
		Color = Color3.fromRGB(79, 217, 168),
		IconColor = Color3.fromRGB(61, 110, 63),
	},
	{ Name = "Pollen Mark", Icon = "2499540966", Color = Color3.fromRGB(250, 250, 250) },
	{ Name = "Honey Mark", Icon = "2499514197", Color = Color3.fromRGB(250, 250, 250) },
	{ Name = "Mark Surge", Icon = "4528379338", Color = Color3.fromRGB(145, 149, 159) },
	{ Name = "Festive Gift", Icon = "1874564120", DisplayIcon = "2652424740", Color = Color3.fromRGB(100, 3, 1) },
	{
		Name = "Inferno",
		Icon = "4519549299",
		Color = Color3.fromRGB(183, 42, 24),
		IconColor = Color3.fromRGB(255, 219, 12),
	},
	{ Name = "Triangulate", Icon = "4519523935", Color = Color3.fromRGB(183, 188, 200) },
	{ Name = "Tornado", Icon = "3582519526", Color = Color3.fromRGB(159, 177, 197) },
}

return c
end a.S=function()local c=a.cache.S if not c then c={c=b()}a.cache.S=c end return c.c end end do local function b()
const c= {
	["Brown Bear Morph"] = "rbxassetid://1472425802",
	["Panda Bear Morph"] = "rbxassetid://1472580249",
	["Polar Bear Morph"] = "rbxassetid://1472532912",
	["Mother Bear Morph"] = "rbxassetid://2032949183",
	["Black Bear Morph"] = "rbxassetid://1472491940",
	["Science Bear Morph"] = "rbxassetid://1489734171",
	["Gummy Bear Morph"] = "rbxassetid://1837410537",
}

return c
end a.T=function()local c=a.cache.T if not c then c={c=b()}a.cache.T=c end return c.c end end do local function b()a.b()

const d = a.l()
const e = a.i().State

const f = a.S()
const g = a.T()

const h = a.F()
const i = h.List
const j = h.Items

const k = a.d()
.Events
const l = getconnections(k.DupedTokenCreate.OnClientEvent)[1].Function
const m = getconnections(k.DupedTokenDestroy.OnClientEvent)[1].Function
const n = getconnections(k.DupedTokenCharge.OnClientEvent)[1].Function
const o = getconnections(k.DupedTokenUncharge.OnClientEvent)[1].Function

local p local q
local r
local s

const t = j.DupedIdMap
const u = j.DupedTokens
const v = j.DupedBear
const w = j.DupedSmiley

const x= {
	Bucket = v,
	Task = "duped_bear",
}

const y= {
	Bucket = w,
	Task = "duped_smiley",
}

const z= {
	Bucket = u,
	Task = "duped_tokens",
}

const A= {
	["rbxassetid://5877939956"] = y,
}

for B, C in g do
	A[C] = x
end

const B= {}
for C, D in f do
	B[`rbxassetid://{D.Icon}`] = D.Name
	B[`http://www.roblox.com/asset/?id={D.Icon}`] = D.Name
end

const function C(D, ...)
if e.duped_tokens or e.quest_duped_tokens or e.smiley then
		const E = A[D.Icon] or z
		const F = E.Bucket

const G = E.Task
		const H = D.ID

const I = os.clock()
		const J = I + (D.EndTime - workspace.ServerTime.Value)

const K= {
			Position = D.Pos,
			Icon = D.Icon,
			Name = B[D.Icon],
			Start = I,
			End = J,
			Bucket = F,
		}

F[H] = K
		t[H] = K

const L = if E == y
			then e.smiley
			else e.duped_tokens or e.quest_duped_tokens

if L then
			d.EnabledTasks[G] = true

if E ~= z then
				task.delay(J - I - 4, function()
					d.CancelTask2(G)
				end)
			else
				d.CancelTask2(G)
			end
		end
	end

if not e.hide_duped_tokens then
		return p(D, ...)
	end
end

const function D(E, F, ...)
const G = t[E]

if G then
		t[E] = nil
		const H = G.Bucket
		H[E] = nil
	end

return q(E, F, ...)
end

const function E(F, ...)
const G = t[F]

if G and not G.ChargeStart then
		G.ChargeStart = os.clock()
	end

if not e.hide_duped_tokens then
		return r(F, ...)
	end
end

const function F(G, ...)
const H = t[G]

if H then
		H.ChargeStart = nil
	end

if not e.hide_duped_tokens then
		return s(G, ...)
	end
end

return function()
	if l and m and n and o then
		const G = isfunctionhooked(l)

const H = e.duped_tokens or e.quest_duped_tokens

if not H then
			d.EnabledTasks.duped_bear = nil
			d.EnabledTasks.duped_tokens = nil
		end

if not e.smiley then
			d.EnabledTasks.duped_smiley = nil
		end

if not H and not e.smiley and not e.hide_duped_tokens then
			if G then
				for I, J in { l, m, n, o } do
					restorefunction(J)
					i[J] = nil
				end
			end

table.clear(t)
			table.clear(u)
			table.clear(v)
			table.clear(w)
		elseif not G then
			p = hookfunction(l, newcclosure(C))
			i[l] = true

q = hookfunction(m, newcclosure(D))
			i[m] = true

r = hookfunction(n, newcclosure(E))
			i[n] = true

s = hookfunction(o, newcclosure(F))
			i[o] = true
		end
	end
end
end a.U=function()local c=a.cache.U if not c then c={c=b()}a.cache.U=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.i().State
const f = a.a()
.LocalPlayer

const g = a.F()const h = g.List

const i = g.Items.Mark
const j = g.Items.PreciseMark

const k = "http://www.roblox.com/asset/?id=8173559749"
const l = a.d()
.Events

const m = getconnections(l.StationEvent.OnClientEvent)[1].Function
local n
const function o(p, q, ...)
if q == "Spawn" then
		if not e.hide_marks then
			n(p, q, ...)
		end

const r = p
const s = r.Model
		const t = r.Id

if r.Targets then
			local u = false
			for v, w in r.Targets do
				if w == f then
					u = true
					break
				end
			end

if not u then
				if e.hide_marks then
					s:Destroy()
				end
				return
			end
		end

const u = s:WaitForChild("Base", 1)
		if not u or not u:IsA"Part"or not d.Active then
			if e.hide_marks then
				s:Destroy()
			end
			return
		end

i[t] = {
			Position = u.Position,
			Radius = r.Radius,
			Model = if e.hide_marks then nil else s,
		}

const v = s:WaitForChild("Sign", 1)
		const w = if v then v:WaitForChild("FrontDecal", 1) else nil

if w and w:IsA"Decal"and d.Active and w.Texture == k then
			j[t] = true
		end

if e.hide_marks then
			s:Destroy()
		end
	else
		if q == "AnimDestroy" then
			const r = p
const s = r.Id

i[s] = nil
			j[s] = nil
		end

if q == "AnimDestroy" or not e.hide_marks then
			return n(p, q, ...)
		end
	end
end

return function()
	if m then
		if e.hide_marks then
			for p, q in i do
				if q then
					const r = q.Model
					if r then
						r:Destroy()
						q.Model = nil
					end
				end
			end
		end

const p = isfunctionhooked(m)

if
			not e.marks
			and not e.hide_marks
			and not e.smiley_marks
			and not e.scorching
		then
			if p then
				restorefunction(m)
				h[m] = nil
			end

table.clear(i)
			table.clear(j)
		elseif not p then
			n = hookfunction(m, newcclosure(o))
			h[m] = true
		end
	end
end
end a.V=function()local c=a.cache.V if not c then c={c=b()}a.cache.V=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = d.OnChange
const f = d.State

const g = a.f()
const h = g.Context

const i = a.l()
const j = i.EnabledTasks

const k = a.G()
const l = a.H()
const m = a.I()
const n = a.J()
const o = a.K()
const p = a.L()
const q = a.P()
const r = a.Q()

const s = a.R()
const t = a.U()
const u = a.V()

do
	e("field", function(v)
		const w = g.Task1

if v and w and w.Name == "set_field" then
			h.Cancelled = true
		end
	end)

do
		const function v(w)
			m()
			k(w)
		end

for w, x in { "face_balloons", "face_gballoons" } do
			e(x, v)
		end

for w, x in { "face_bubbles", "face_gbubbles", "face_center", "face_direction", "face_fires" } do
			e(x, k)
		end

e("face_blooms", function(w)
			s()
			k(w)
		end)
	end
end

do
	const v = {
		"fuzz_bombs",
		"combo",
		"coconuts",
		"showers",
	}

for w, x in v do
		e(x, function(y)
			if not y then
				j[x] = nil
			end
		end)
	end

const function w()
		j.interrupt = f.scorching or f.pop_star or f.gummy_star or nil
	end

const function x()
		if not f.bubbles and not f.pop_star then
			j.bubbles = nil
		end
	end

e("gummy_star", w)
	e("bubbles", x)

e("pop_star", function()
		x()
		w()
	end)

e("clouds", n)
	e("leaves", o)

const function y()
		j.overlap = f.balloons or f.marks or nil
	end

e("balloons", function()
		m()
		y()
	end)

e("marks", function()
		u()
		y()
	end)

for z, A in { "hide_marks", "smiley_marks" } do
		e(A, u)
	end

e("scorching", function()
		p()
		u()
		w()
	end)

e("xflame", p)

for z, A in { "smiley", "duped_tokens", "hide_duped_tokens" } do
		e(A, t)
	end

e("quest_duped_tokens", function()
		t()
		l(f.quest_duped_tokens)
	end)

e("blooms", function(z)
		s()
		if not z and not f.quest_near_blooms then
			j.blooms = nil
		end
	end)

e("hide_blooms", s)
end

e("sprouts_enabled", r)
e("sprouts_plant", r)

for v, w in
	{
		"puffs_enabled",
		"puffs_high_lvl_priority",
		"puffs_maintain",
		"puffs_min_lvl",
		"puffs_max_lvl",
		"puffs_min_time",
		"puffs_min_rarity",
		"puffs_fields_bl",
		"puffs_priority_fields",
	}
do
	e(w, q)
end

return nil
end a.W=function()local c=a.cache.W if not c then c={c=b()}a.cache.W=c end return c.c end end do local function b()
return nil
end a.X=function()local c=a.cache.X if not c then c={c=b()}a.cache.X=c end return c.c end end do local function b()
return nil
end a.Y=function()local c=a.cache.Y if not c then c={c=b()}a.cache.Y=c end return c.c end end do local function b()
return nil
end a.Z=function()local c=a.cache.Z if not c then c={c=b()}a.cache.Z=c end return c.c end end do local function b()
return nil
end a._=function()local c=a.cache._ if not c then c={c=b()}a.cache._=c end return c.c end end do local function b()
const c = a.f()
const d = a.i()
const e = d.OnChange

for f, g in { "webhook_url", "webhook_graph_url" } do
	e(g, function(h)
		if
			type(h) == "string"
			and h ~= ""
			and not string.find(h, "discord.com/api/webhooks/", 1, true)
			and not string.find(h, "discordapp.com/api/webhooks/", 1, true)
		then
			d.Set(g, "")
			const i = c.Notify
i("Webhook", "无效的 Webhook 链接", { Type = "error" })
		end
	end)
end

e("webhook_disconnect_id", function(f)
	if type(f) == "string" and string.find(f, "%D") then
		d.Set("webhook_disconnect_id", "")
		const g = c.Notify
g("Webhook", "断线重连 ID 只能包含数字", { Type = "error" })
	end
end)

return nil
end a.aa=function()local c=a.cache.aa if not c then c={c=b()}a.cache.aa=c end return c.c end end do local function b()a.b()

const d = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
const e = "rbxassetid://10734950309"
const f = "rbxassetid://10709812485"

local g = Color3.fromRGB(41, 74, 122)
const h = g

local i = Color3.fromRGB(21, 22, 23)
const j = i
const k = Color3.fromRGB(27, 27, 29)
const l = Color3.fromRGB(30, 30, 30)
const m = Color3.fromRGB(33, 33, 33)
const n = Color3.fromRGB(42, 42, 42)
const o = Color3.fromRGB(52, 53, 56)
const p = Color3.fromRGB(65, 67, 71)

const function q(r, s)
	const t = Instance.new"UICorner"
t.CornerRadius = UDim.new(0, s)
	t.Parent = r
	return t
end

const function r(s, t)
	const u = Instance.new"UIListLayout"
u.SortOrder = Enum.SortOrder.LayoutOrder
	u.Padding = UDim.new(0, t)
	u.Parent = s
	return u
end

const function s(t, u)
	const v = Instance.new"UIPadding"
if u.Top then    v.PaddingTop = UDim.new(0, u.Top) end
	if u.Bottom then v.PaddingBottom = UDim.new(0, u.Bottom) end
	if u.Left then   v.PaddingLeft = UDim.new(0, u.Left) end
	if u.Right then  v.PaddingRight = UDim.new(0, u.Right) end
	v.Parent = t
	return v
end

const function t(u, v)
const w = Instance.new"ImageLabel"
w.BackgroundTransparency = 1
	w.Image = v
	w.Position = UDim2.fromOffset(25, 0)
	w.Size = UDim2.fromOffset(20, 20)
	w.Parent = u

const x = u.TextButton.TextLabel
	x.Position = UDim2.fromOffset(50, 0)
	return w
end

const function u(v, w)
return UDim2.fromOffset(
		math.max(8, (v.X - w.X) / 2),
		math.max(8, (v.Y - w.Y) / 2)
	)
end

const v

= setmetatable({}, { __mode = "k" })

const function w(x)
	x.BackgroundColor3 = g
	v[x] = true

x.Destroying:Once(function()
		v[x] = nil
	end)
end

const function x(y)
	if y ~= g then
		g = y

for z in v do
			z.BackgroundColor3 = y
		end
	end
end

const function y(z)
	z.BackgroundColor3 = i
end

const function z(A, B)
if type(A) == "string" then
		const C = string.match(A, "^%s*(.-)%s*$")
		if C and C ~= "" then
			const D, E = pcall(Color3.fromHex, C)
			if D and typeof(E) == "Color3" then
				return E
			end
		end
	end

return B
end

const A = 0.6
const B = 1.5

const function C(D)
if type(D) == "number" and D == D and D > 0 then
		return math.clamp(D, A, B)
	end

return 1
end

return {
	Indicator = d,
	SettingsIcon = e,
	IndentIcon = f,

OriginalColor = h,
	BackgroundColor = i,
	OriginalBackgroundColor = j,
	ModalBackgroundColor = k,
	TabsBackColor = l,
	ModalTabsBackColor = m,
	FolderColor = n,
	ObjectColor = o,
	ObjectLightColor = p,

MainColor = function()
		return g
	end,

SetMainColor = x,
	BindMainColor = w,
	BindBackgroundColor = y,
	ParseColor = z,

ScaleMin = A,
	ScaleMax = B,
	ParseWindowScale = C,

AddCorner = q,
	AddListLayout = r,
	AddPadding = s,
	AddSwitchIcon = t,
	CenteredPosition = u,

Tween08 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween10 = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween12 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween16 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	LayoutTween = TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
}
end a.ab=function()local c=a.cache.ab if not c then c={c=b()}a.cache.ab=c end return c.c end end do local function b()
const function c(d, e)
if d == "script.lua" then

return `loadstring(game:HttpGet("https://github.com/chris12089/atlasbss/releases/download/v1.3.0/script.luau"))()`
	elseif e == "dashboard" then
		return `https://gumtune.net/{d}`
	elseif e == "dashboard_api" then
		return `https://api.gumtune.net/{d}`
	elseif e == "dashboard_websocket" then
		return `wss://api.gumtune.net/websocket/{d}`
	elseif e == "websocket" then
		return `ws://88.99.190.15:8080/{d}`
	else
		return `https://chris12089.github.io/atlas/{d}`
	end
end

const d = request or http_request
const e = a.f()

const function f(g, h)
if not e.Active then
		return nil, nil
	end

const i, j = pcall(d, g)
	if not i or not j then
		const k = e.Console
k.Error(h, j)
		return nil, nil
	end

if not j.Success or (j.StatusCode ~= 200 and j.StatusCode ~= 204) then
		const k = e.Console
k.Error(h, j.StatusCode)

const l= if j.Headers then j.Headers["Content-Type"] else nil

if not l or not l:find("text/html", 1, true) then
			warn(j.Body or j.StatusMessage)
		end

return nil, nil
	end

return j.Body, j.StatusCode
end

return {
	GetUrl = c,
	Req = f,
}
end a.ac=function()local c=a.cache.ac if not c then c={c=b()}a.cache.ac=c end return c.c end end do local function b()
const c = a.i().State
const d = a.p()
const e = a.m()

const f = a.q()
const g = f.FieldNames

const h = a.ac()
const i = h.GetUrl

const j = a.f()
const k = j.Context

const l = a.a()
const m = l.Players
const n = l.LocalPlayer
const o = l.HttpService
const p = l.WaitWhile

local q
const r= {}

const function s(t)
	if not q then
		return
	end

task.spawn(function()
		const u = o:JSONEncode(t)

if q then
			q:Send(u)
		end
	end)
end

const function t(u)
if not q then
		return nil
	end

const v = math.random(1, 1000000)
	r[v] = false

s{
		type = "honey_image",
		data = u,
		id = v,
	}

p(function()
		return q ~= nil and r[v] == false
	end, 5)

const w = r[v]
	r[v] = nil

if not w then
		const x = j.Console
x.Error"获取蜂蜜图片失败"
return nil
	end

return w
end

f.OnFollow(function(u)
	s{ type = "farm_field", field = u }
end)

const function u()
	if not q then
		return
	end

const v = c.follow
	const w = if v ~= "None" then m:FindFirstChild(v) else nil

s{
		type = "follow",
		data = if v ~= "None" and w and w:IsA"Player"then w.UserId else nil,
	}
end

const function v()
	d.Field = nil
	d.Following = nil
	d.Followed = nil

const w = j.Task1
	if w and w.Name == "set_field" then
		k.Cancelled = true
	end
end

const function w()
	const x = os.clock()
	const y, z = pcall(WebSocket.connect, i(tostring(n.UserId), "websocket"))

if not j.Active then
		return false
	end

const A = j.Console
if y then
		A.Log("已连接 WebSocket，耗时", math.floor((os.clock() - x) * 100) / 100, "秒")
		q = z
	else
		A.Error("连接 WebSocket 失败：", z)
		task.wait(15)

w()
		return false
	end

q.OnMessage:Connect(function(B)

if not j.Active then return end
		const C = string.sub(B, 1, 1)

if C == "{" then

const D, E = pcall(o.JSONDecode, o, B)
			if not D or not E.type then
				return
			end

if E.type == "farm_field" then
				d.Following = true

const F = j.Task1
				if F and F.Name == "set_field" then
					k.Cancelled = true
				end

if g[E.field] and not c.follow_fields_bl[E.field] then
					d.Field = E.field
				end
			elseif E.type == "follow_stop" then
				d.Following = nil
			elseif E.type == "followed" then
				d.Followed = E.value
			elseif E.type == "planter_times" then

end

if q then
				q:Send(o:JSONEncode{
					_id = E._id,
					type = "ack",
				})
			end
		elseif C == "h" then
			const D, E, F = pcall(string.unpack, ">I8", B, 2)
			if D and type(E) == "number" and type(F) == "number" and r[E] == false then
				r[E] = string.sub(B, F)
			end
		end
	end)

q.OnClose:Connect(function()

if q ~= z then return end
		q = nil

if not j.Active then
			return
		end

A.Warn"WebSocket 连接已断开"
v()

e.Add("websocket", function()
			task.wait(15)
			w()
		end)
	end)

u()
	return true
end

const function x()
	const y = q
	if y then
		q = nil
		y:Close()
		v()
	end
end

const function y()
	e.Cancel"websocket"
x()

if c.enable_websocket then
		e.Add("websocket", w)
	end
end

return {
	Close = x,
	Connect = y,
	FollowPlayer = u,
	GetHoneyImage = t,
	Send = s,
}
end a.ad=function()local c=a.cache.ad if not c then c={c=b()}a.cache.ad=c end return c.c end end do local function b()a.b()

const d = a.i().State

const e = a.f()
const f = e.Context

const g = a.d()
const h = g.LocalAnimation
const i = g.Events

const j = a.F()
const k = j.List
const l = j.Items

const m = getconnections(i.FlyingEntityMove.OnClientEvent)[1].Function
const n = getconnections(i.FlyingEntityMoveToPart.OnClientEvent)[1].Function
const o = getconnections(i.FlyingEntityCreate.OnClientEvent)[1].Function
const p = getconnections(i.FlyingEntityDestroy.OnClientEvent)[1].Function

const q = l.RbcMobsIdToBucket
const r = l.GoldCog

const s = l.Cog
const t = l.CogTurret
const u = l.Mech
const v = l.MegaMech
const w = l.PartyCog
const x = l.PartyCogTurret
const y = l.PartyMech
const z = l.PartyMegaMech

const function A(B, ...)
	local C = g.FlyingEntitiesByID[B]
if C then
		const D = C.TypeName
		if D ~= "Bee" or not d.hide_bees then

(C ):MoveTo(...)
		end

if (D == "Cogmower" or D == "Cogturret") and e.Status == "farm" then
			const E = e.Task1
			if E and E.Name == "rbc" then
				f.Cancelled2 = true
			end
		end
	end
end

const function B(
	C,
	D,
	E,
	F,
	G,
	...
)
	local H = g.FlyingEntitiesByID[C]
if H then
		const I = H.TypeName
		if I ~= "Bee" or not d.hide_bees then

(H ):MoveToPart(D, E, G, F, ...)
		end

if (I == "Cogmower" or I == "Cogturret") and e.Status == "farm" then
			const J = e.Task1
			if J and J.Name == "rbc" then
				f.Cancelled2 = true
			end
		end
	end
end

const function C(D, E, F, G)

const H = g.CreateLocalFlyingEntity(D, E, F, G)
	local I = G.TypeName

if I ~= "Bee" then
		local J = G.ClientParams

local K = (
			I == "Cogmower" and (J and (J.Gold and r or (J.Party and w)) or s)
			or I == "Cogturret" and (J and (J.Party and x) or t)
			or I == "Mechsquito" and (J and (J.Party and y or u) or u)
			or I == "Mega Mechsquito" and (J and (J.Party and z or v) or v)
		)

if K then
			K[D] = H
			q[D] = K
		end
	end
end

const function D(E)
local F = g.FlyingEntitiesByID[E]
if F then
		if F.TypeName ~= "Bee" then
			local G = q[E]
			if G then
				G[E] = nil
				q[E] = nil
			end
		end

(F ):Destroy()
	end
end

const E, F = {}, {
	"LocalCogmowers",
	"LocalCogturrets",
	"LocalMechsquitos",
	"LocalMegaMechsquitos",
}

for G, H in F do
	const I = (require )((h )[H])
	E[H] = debug.getupvalue(I.Init, 1)
end

const function G()
	for H, I in E do
		for J, K in I do
			const L = K.Model.Name
			const M = string.find(L, "Party")
			const N = string.find(L, "Gold")

const O = (
				string.find(L, "Cogmower") and (N and r or (M and w) or s)
				or string.find(L, "Cogturret") and (M and x or t)
				or string.find(L, "Mechsquito") and (M and y or u)
				or string.find(L, "Mega Mechsquito") and (M and z or v)
			)

if O then
				const P = K.Entity.ID
				O[P] = K
				q[P] = O
			end
		end
	end
end

return function(H)
	if m and n and o and p then
		const I = isfunctionhooked(m)

if not H then
			if I then
				for J, K in { m, n, o, p } do
					restorefunction(K)
					k[K] = nil
				end
			end

table.clear(q)
			table.clear(r)

table.clear(s)
			table.clear(t)
			table.clear(u)
			table.clear(v)

table.clear(w)
			table.clear(x)
			table.clear(y)
			table.clear(z)
		elseif not I then
			G()

hookfunction(m, newcclosure(A))
			k[m] = true

hookfunction(n, newcclosure(B))
			k[n] = true

hookfunction(o, newcclosure(C))
			k[o] = true

hookfunction(p, newcclosure(D))
			k[p] = true
		end
	end
end
end a.ae=function()local c=a.cache.ae if not c then c={c=b()}a.cache.ae=c end return c.c end end do local function b()
const c = a.i().OnChange
const d = a.F().List
const e = a.e()
const f = a.ab()

const g = a.a()
const h = g.Players
const i = g.LocalPlayer
const j = g.RunService
const k = g.Lighting

const l = a.d()
const m = l.SecureCall
const n = a.a()
.ReplicatedStorage.LocalBees

const o = a.ad()
const p = a.ae()

c("enable_websocket", o.Connect)

c("color", function(q)
	if type(q) == "string" then
		f.SetMainColor(Color3.fromHex(q))
	end
end)

do
	c("hide_bees", function(q)
		p(q)
		const r = l.LocalBees
		const s = r.UpdateAppearance

if q and not e.Get"hide_bees"then
			const t = workspace.Bees.ChildAdded:Connect(function(t)
				j.Heartbeat:Wait()
				t:Destroy()
			end)

workspace.Bees:ClearAllChildren()
			e.Add("hide_bees", t)

if not isfunctionhooked(s) then
				hookfunction(s, function() end)
				d[s] = true
			end
		elseif not q then
			e.Disconnect"hide_bees"
			if isfunctionhooked(s) then
				restorefunction(s)
				d[s] = nil

for t, u in m(r.GetOwnerBeeArrays, n) do
					for v, w in u do
						if w.Body and not w.Body.Parent then
							m(r.CreateBody, n, w)
						end
					end
				end
			end
		end
	end)

c("hide_flowers", function(q)
		if q then
			local r = workspace:FindFirstChild"Flowers"
if r then
				r:Destroy()
			end

local s = l.UpdateFieldBoostParticles
			if not isfunctionhooked(s) then
				hookfunction(s, function() end)
			end
		end
	end)

c("hide_balloons", function(q)
		if q then
			local r = workspace.Balloons:FindFirstChild"FieldBalloons"
if r then
				r:Destroy()
			end
		end
	end)

c("hide_other_players", function(q)
		if q and not e.Get"hide_other_players"then
			const function r(s)
				if s ~= i then
					const t = s.Character
					if t then
						t:Destroy()
					end

e.Add(s.Name, s.CharacterAdded:Connect(function(u)
						u:Destroy()
					end))
				end
			end

for s, t in h:GetPlayers() do
				r(t)
			end

e.Add("hide_other_players", h.PlayerAdded:Connect(r))
		elseif not q then
			e.Disconnect"hide_other_players"

for r, s in h:GetPlayers() do
				e.Disconnect(s.Name)
			end
		end
	end)

c("hide_bss_ui", function(q)
		i.PlayerGui.ScreenGui.Enabled = not q
	end)

local q
local r
local s

c("hide_main", function(t)
		if t and not e.Get"hide_main"then
			const u = l.Cache()
			const v = workspace.Terrain

r = settings().Rendering.QualityLevel
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

s = u.Settings.PollenPopUps ~= false
			if s then
				u.Settings.PollenPopUps = false
				l.Event.PlayerSettingsEvent("PollenPopUps", false)
			end

q = {
				[v] = {
					WaterWaveSize = v.WaterWaveSize,
					WaterWaveSpeed = v.WaterWaveSpeed,
					WaterReflectance = v.WaterReflectance,
					WaterTransparency = v.WaterTransparency,
				},
				[k] = {
					GlobalShadows = k.GlobalShadows,
					FogEnd = k.FogEnd,
					FogStart = k.FogStart,
					Brightness = k.Brightness,
				},
			}

v.WaterWaveSize = 0
			v.WaterWaveSpeed = 0
			v.WaterReflectance = 0
			v.WaterTransparency = 0

k.GlobalShadows = false
			k.FogEnd = math.huge
			k.FogStart = math.huge
			k.Brightness = 0

e.Add("hide_main", k.Changed:Connect(function()
				k.GlobalShadows = false
				k.FogEnd = math.huge
				k.FogStart = math.huge
				k.Brightness = 0
			end))
		elseif not t and q and r and s ~= nil then
			e.Disconnect"hide_main"

for u, v in q do
				for w, x in v do
					(u )[w] = x
				end
			end

q = nil
			settings().Rendering.QualityLevel = r

const u = l.Cache()
			if u.Settings.PollenPopUps ~= s then
				u.Settings.PollenPopUps = s
				l.Event.PlayerSettingsEvent("PollenPopUps", s)
			end
		end
	end)
end
return nil
end a.af=function()local c=a.cache.af if not c then c={c=b()}a.cache.af=c end return c.c end end do local function b()
const c = a.f()
const d = a.i()

const e = a.a()
const f = e.LocalPlayer
const g = e.HttpService

const h = "default"
const i = "atlas/_autoload.json"
const j = "atlas/_autoload_backup.json"
const k = tostring(f.UserId)

if not isfile(`atlas/{h}.json`) then
	const l, m = d.WriteConfig(h, "{}")
	if not l then warn(`创建默认配置失败：{m}`) end
end

local l= {}
local m

if isfile(i) then
	const n, o = pcall(readfile, i)
	const p, q = pcall(g.JSONDecode, g, o)

if p and type(q) == "table" then
		for r, s in q do
			if type(r) == "string" and r ~= "" and type(s) == "table" then
				const t, u = s[1], s[2]
				if type(t) == "string" and t ~= "" and type(u) == "string" and u ~= "" then
					l[r] = { t, u }
				end
			end
		end
	else
		m = "无法读取自动加载档案数据"
		if n and pcall(writefile, j, o) then
			m = `自动加载档案数据损坏，已备份到 {j}`
		end
	end
end

const n = l[k]
const o = l[f.Name]

const function p(q)
const r, s = pcall(function()
		writefile(i, g:JSONEncode(q))
	end)

return r, if r then nil else tostring(s)
end

if not n or n[2] ~= f.Name or o then
	const q = n or o

l[k] = {
		if q then q[1] else h,
		f.Name,
	}

if o then
		l[f.Name] = nil
	end

if not m then

const r, s = p(l)
		if not r then warn(`保存自动加载映射失败：{s}`) end
	end
end

const function q()
const r = {}
	for s, t in l do
		table.insert(r, t[2])
	end
	return r
end

const function r(s)
const t, u = p(s)
	if t then
		l = s
	end
	return t, u
end

const function s(t, u)
const v = table.clone(l)
	v[t] = u
	return r(v)
end

const function t(u)
if u == "" then
		return false, "用户名不能为空"
	elseif u == f.Name then
		return false, "不能添加你自己的用户名"
	elseif l[u] then
		return false, "该用户名已添加"
	else
		for v, w in l do
			if w[2] == u then
				return false, "该用户名已添加"
			end
		end
	end

const v = c.SelectedConfig
	const w, x = s(u, { v, u })
	if not w then return false, x end

c.SelectedProfile = {
		UserId = nil,
		Username = u,
		Autoload = v,
	}

return true, nil
end

const function u()
const v = c.SelectedProfile
	const w = v.UserId or v.Username

if w == k then
		return false, "不能删除你自己的自动加载档案"
	end

const x, y = s(w, nil)
	if not x then return false, y end

const z = l[k]
	c.SelectedProfile = {
		UserId = k,
		Username = f.Name,
		Autoload = if z then z[1] else c.ActiveConfig,
	}

return true, nil
end

const function v(w)
for x, y in l do
		if y[2] == w then
			c.SelectedProfile = {
				UserId = x,
				Username = w,
				Autoload = y[1],
			}
			return true, nil
		end
	end

return false, `未找到该用户名的自动加载配置：{w}`
end

const function w()
const x = c.SelectedConfig
	const y = c.SelectedProfile
	const z = y.UserId or y.Username

const A, B = s(z, { x, y.Username })
	if not A then return false, B end

y.Autoload = x
	return true, nil
end

const function x(y)

const z = l[k]
	if not z then return nil end

const A = z[1]
	const B, C = y(A)
	if B then
		c.SelectedProfile.Autoload = A
		c.SelectedConfig = A
	else
		m = m or `加载自动加载配置 "{A}" 失败：{C}`
		const D, E = y(h)

if not D then
			warn(`加载默认配置失败：{E}`)
		end
	end

if m then
		d.Set("autofarm", false, true)
	end

return m
end

const function y(z, A)
const B = l
	local C

for D, E in B do
		if E and E[1] == z then
			const F = C or table.clone(B)
			F[D] = { A, E[2] }
			C = F
		end
	end

if C then
		if not isfile(`atlas/{A}.json`) then
			return false, "无法重定向到不存在的配置"
		end

const D, E = r(C)
		if not D then return false, E end
	end

const D = c.SelectedProfile
	const E, F = pcall(delfile, `atlas/{z}.json`)

if not E and C then
		const G, H = r(B)
		if not G then
			if D.Autoload == z then
				D.Autoload = A
			end

return false, `{F}\n{H}`
		end
	elseif E and C and D.Autoload == z then
		D.Autoload = A
	end

return E, if E then nil else `删除配置文件失败：{F}`
end

return {
	GetMap = q,
	Add = t,
	Delete = u,

Select = v,
	Set = w,

LoadPlayerConfig = x,
	Redirect = y,
}
end a.ag=function()local c=a.cache.ag if not c then c={c=b()}a.cache.ag=c end return c.c end end do local function b()
const c = a.f()
const d = a.i()

const e = a.ag()
const f = a.q().FieldNames
const g = a.a()
.HttpService

const h = d.Values
const i = d.Defaults
const j = d.Sliders

const k = d.WriteConfig
const l = "default"

const function m()	if not isfolder"atlas"then
		return { l }
	end

const n, o = pcall(listfiles, "atlas")
	if not n or type(o) ~= "table" then return { l } end

const p = {}
	for q, r in o do
		const s = r:match"([^/\\]+)%.json$"
if s and s:sub(1, 1) ~= "_" then
			table.insert(p, s)
		end
	end

if #p == 0 then
		table.insert(p, l)
	end

return p
end

const function n(o)
if o:sub(1, 1) == "_" then
		return false, "配置名称不能以下划线开头"
	elseif o:match"[/\\]"then
		return false, "配置名称不能包含斜杠"
	elseif o:match"%.json$"then
		return false, "配置名称不能以 .json 结尾"
	elseif o == "" then
		return false, "配置名称不能为空"
	end

return true, nil
end

const function o(p)
if isfile(`atlas/{p}.json`) then
		return false, "配置已存在"
	end

const q, r = n(p)
	if not q then return false, r end

const s, t = k(p, "{}")
	if not s then return false, t end

c.SelectedConfig = p
	return true, nil
end

const function p(q)
if q == c.ActiveConfig then
		return false, "无法删除当前启用的配置"
	end

const r = `atlas/{q}.json`
	if not isfile(r) then return false, "未找到配置文件" end

const s, t = e.Redirect(q, c.ActiveConfig)
	if not s then return false, t end

c.SelectedConfig = c.ActiveConfig
	return true, nil
end

const function q(r, s)

const t = `atlas/{r}.json`
	if not isfile(t) then return nil, "未找到配置文件" end

if s then

const u, v = d.SaveConfig(true)
		if not u then return nil, v end
	end

const u, v = pcall(readfile, t)
	if not u then return nil, `读取配置文件失败：{v}` end

return v, nil
end

const function r(s, t)
const u, v = q(s, s == c.ActiveConfig)

if not u then
		return false, v
	end

return k(t, u)
end

const function s(t)
local u = `{t}_copy`
	while isfile(`atlas/{u}.json`) do
		u = `{u}_copy`
	end

const v, w = r(t, u)
	if not v then return false, w end

c.SelectedConfig = u
	return true, nil
end

const function t(u, v)
if isfile(`atlas/{v}.json`) then
		return false, "配置已存在"
	end

const w, x = n(v)
	if not w then return false, x end

const y, z = r(u, v)
	if not y then return false, z end

const A, B = e.Redirect(u, v)
	if not A then return false, B end

if c.ActiveConfig == u then
		c.ActiveConfig = v
	end

c.SelectedConfig = v
	return true, nil
end

const function u(v)
if not isfile(`atlas/{v}.json`) then
		return false, "未找到配置文件"
	end

return k(v)
end

const function v(w, x)

const y, z = pcall(g.JSONDecode, g, w)
	if not y or type(z) ~= "table" then return false, `JSON 解析失败：{z}` end

if x then
		c.ActiveConfig = x
	end

const A

= {}

for B, C in i do
		if not x and d.IsPrivate(B) then
			continue
		end

const D = h[B]
		const E= z[B]
		local F = C

if type(E) == "table" and type(C) == "table" then
			const G= {}

for H, I in E do
				if type(H) == "string" and I == true then
					G[H] = true
				end
			end

F = G
		elseif type(E) == "number" and type(C) == "number" and E == E then
			const G = j[B]
			if G then
				const H = if G.Options then G.Options.Step else nil
				F = d.GetSliderValue(E, G.Min, G.Max, H)
			else
				F = E
			end
		elseif type(E) == "string" and type(C) == "string" then
			if B == "field" then
				if f[E] then
					F = E
				end
			elseif B ~= "color" or pcall(Color3.fromHex, E) then
				F = E
			end
		elseif type(E) == "boolean" and type(C) == "boolean" then
			F = E
		end

if d.Set(B, F, true) then
			table.insert(A, {
				Id = B,
				Value = F,
				Old = D,
			})
		end
	end

for B, C in A do
		task.spawn(d.RunLoadedAction, C.Id, C.Value, C.Old)
	end

if not x then
		return d.SaveConfig(true, true)
	end

return true, nil
end

const function w(x)
const y, z = q(x, true)

if y == nil then
		return false, z
	end

return v(y, x)
end

return {
	ListConfigs = m,
	CreateConfig = o,
	DeleteConfig = p,

DuplicateConfig = s,
	RenameConfig = t,

SaveToConfig = u,
	ImportJSON = v,
	LoadConfig = w,
}
end a.ah=function()local c=a.cache.ah if not c then c={c=b()}a.cache.ah=c end return c.c end end do local function b()
const c = a.f()
const d = a.i()
const e = d.GetUpdateEvent
const f = d.OnChange

const g = a.ag()
const h = a.ah()

const function i()
	d.Set("config_select", c.SelectedConfig, true)
	d.Set("profile_select", c.SelectedProfile.Username, true)

const j = e"config_loaded"
const k = e"profile_current"

if j and k then
		j(`已加载配置：{c.ActiveConfig}`)
		k(`自动加载档案：{c.SelectedProfile.Autoload}`)
	end
end

const function j(k, l, m, n)
	const o = c.Notify
if not l then
		o("错误", m or "配置操作失败", { Type = "error" })
		return
	end

if n then
		const p = n.CloseDropdown
		if p then
			const q = d.Events[p]
			const r = if q then q.DropdownClose else nil

if r then
				r()
			end
		end

const q = n.Message
		if q then
			o(k, if type(q) == "string" then q else q(), {
				Type = "success",
			})
		end
	end

if not (n and n.SkipRefresh) then
		i()
	end
end

const function k(l, m, n, o)
	f(l, function()
		const p, q = n()
		j(m, p, q, o)
	end)
end

const function l(
	m,
	n,
	o,
	p
)
	f(m, function(q)
		if type(q) == "string" then
			const r, s = o(q)
			j(n, r, s, p)
		end
	end)
end

f("config_select", function(m)
	if type(m) == "string" then
		c.SelectedConfig = m
		i()
	end
end)

k("config_load", "配置已加载", function()
	return h.LoadConfig(c.SelectedConfig)
end, {
	Message = function()
		return `已加载配置：{c.ActiveConfig}`
	end,
})

k("config_duplicate", "配置已复制", function()
	return h.DuplicateConfig(c.SelectedConfig)
end, { CloseDropdown = "config_select" })

k("config_save", "配置已保存", function()
	return h.SaveToConfig(c.SelectedConfig)
end, {
	Message = function()
		return `已保存到配置：{c.SelectedConfig}`
	end,
})

k("config_delete", "配置已删除", function()
	return h.DeleteConfig(c.SelectedConfig)
end, { Message = "已删除配置", CloseDropdown = "config_select" })

l("config_create", "配置已创建", h.CreateConfig, { CloseDropdown = "config_select" })

l("config_rename", "配置已重命名", function(m)
	return h.RenameConfig(c.SelectedConfig, m)
end, { CloseDropdown = "config_select" })

k("config_export", "配置已导出", function()
	setclipboard(d.Export())
	return true, nil
end, { Message = "已复制配置到剪贴板", SkipRefresh = true })

l("config_import", "配置已导入", function(m)
	return h.ImportJSON(m)
end, {
	Message = "已从 JSON 导入配置",
	SkipRefresh = true,
})

l("profile_select", "已选择档案", g.Select)
l("profile_add", "已添加档案", g.Add, { CloseDropdown = "profile_select" })
k("profile_set", "已设置档案", g.Set, { Message = "已为档案设置配置" })

k(
	"profile_delete",
	"已删除档案",
	g.Delete,
	{ Message = "已删除自动加载档案", CloseDropdown = "profile_select" }
)

return i
end a.ai=function()local c=a.cache.ai if not c then c={c=b()}a.cache.ai=c end return c.c end end do local function b()
const c = a.ab()
const d = c.AddCorner

const e = a.a()
const f = e.TweenService
const g = e.RunService.PreRender

local h

const function i()
	if h then
		return h:Clone()
	end

const j = (Instance.new"Frame")
j.Name = "Bar"
	j.Active = true
	j.BorderSizePixel = 0
	j.ClipsDescendants = true
	const k = d(j, 4)
	k.BottomLeftRadius = UDim.new(0, 0)
	k.BottomRightRadius = UDim.new(0, 0)
	j.Size = UDim2.new(1, 0, 0, 25)

const l = Instance.new"TextLabel"
l.BackgroundTransparency = 1
	l.Font = Enum.Font.GothamBold
	l.TextColor3 = Color3.new(1, 1, 1)
	l.TextSize = 14
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Position = UDim2.fromOffset(10, -1.5)
	l.Size = UDim2.new(1, -45, 1, 0)
	l.Parent = j

const m = Instance.new"ImageButton"
m.BackgroundTransparency = 1
	m.Image = c.Indicator
	m.Rotation = 90
	m.Position = UDim2.new(1, -25, 0, 2.5)
	m.Size = UDim2.fromOffset(20, 20)
	m.Parent = j

h = j
	return j:Clone()
end

return function(j, k, l)
	const m = i()
	c.BindMainColor(m)

const n = m.TextLabel
	n.Text = k

do
		const o = Instance.new"UIDragDetector"
o.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		o.Parent = m

local p
local q
local r

const function s(t)
if p and q then
				const u = t - p
				return q + UDim2.fromOffset(u.X, u.Y)
			end
			return nil
		end

const function t()
			if r then
				j.Position = r
				r = nil
			end
		end

o.DragStart:Connect(function(u)
			p = u
			q = j.Position
			r = nil
		end)

o.DragContinue:Connect(function(u)
			const v = r ~= nil
			r = s(u)

if r and not v then
				g:Once(t)
			end
		end)

o.DragEnd:Connect(function(u)
			r = s(u)
			t()

p = nil
			q = nil
		end)
	end

local o = false
	const p = m.UICorner
	const q = m.ImageButton

const function r(s)

if o == s then return end
		o = s

f:Create(q, c.Tween12, {
			Rotation = if o then 180 else 90,
		}):Play()

p.BottomLeftRadius = UDim.new(0, if o then 4 else 0)
		p.BottomRightRadius = UDim.new(0, if o then 4 else 0)
		l(o)
	end

q.Activated:Connect(function()
		r(not o)
	end)

m.Parent = j
	return m, r
end
end a.aj=function()local c=a.cache.aj if not c then c={c=b()}a.cache.aj=c end return c.c end end do local function b()
const c = a.a()
.TweenService
const d = a.aj()
const e = a.ab()

const function f(g)	const h = g:FindFirstChildOfClass"UIScale"
return if h and h:IsA"UIScale"then h.Scale else 1
end

const function g(h, i, j, k)
const l = math.max(120, (h.X - 16) / k)
	const m = math.max(120, (h.Y - 16) / k)
	const n = math.min(i.X, l)
	const o = math.min(i.Y, m)

return Vector2.new(
		math.clamp(j.X, n, l),
		math.clamp(j.Y, o, m)
	)
end

return function(
	h,
	i,
	j,
	k,
	l,
	m
)
	local n = g(j.AbsoluteSize, l, k, f(h))
	local o = false

const function p()
return UDim2.fromOffset(n.X, if o then 25 else n.Y)
	end

const q = if m then m.OnSizeChanged else nil
	h.Size = p()

const r = Instance.new"Frame"
r.AnchorPoint = Vector2.new(1, 1)
	r.BackgroundTransparency = 1
	r.Position = UDim2.fromScale(1, 1)
	r.Size = UDim2.fromOffset(20, 20)
	r.Parent = h

const s, t = d(h, i, function(s)
		o = s
		r.Visible = not o

const t = c:Create(h, e.Tween10, {
			Size = p(),
		})

t:Play()
		return t
	end)

const function u(v, w)
n = g(j.AbsoluteSize, l, Vector2.new(v, w), f(h))
		h.Size = p()

if q then q(n) end
		return n
	end

const v = Instance.new"UIDragDetector"
v.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
	v.Parent = r

local w
local x

v.DragStart:Connect(function(y)
		w = y
		x = h.AbsoluteSize
	end)

v.DragContinue:Connect(function(y)
		const z = f(h)
		const A = (x + (y - w)) / z
		u(A.X, A.Y)
	end)

const function y()
return n
	end

return {
		Bar = s,
		SetCollapsed = t,

SetSize = u,
		GetExpandedSize = y,
	}
end
end a.ak=function()local c=a.cache.ak if not c then c={c=b()}a.cache.ak=c end return c.c end end do local function b()
const c = a.ab()
local d

return function(e, f, g)
	if not d then
		const h = Instance.new"TextButton"
d = h

h.AutoButtonColor = true
		h.BackgroundColor3 = c.ObjectColor
		h.BackgroundTransparency = 0.35
		h.BorderSizePixel = 0
		h.Font = Enum.Font.GothamBold
		h.TextColor3 = Color3.new(1, 1, 1)
		h.TextSize = 12
		h.Size = UDim2.new(0, 60, 0.8, 0)
		c.AddCorner(h, 4)
	end

const h = d:Clone()
	h.Text = f
	h.Position = g
	h.Parent = e
	return h
end
end a.al=function()local c=a.cache.al if not c then c={c=b()}a.cache.al=c end return c.c end end do local function b()
const c = a.a()
const d = c.GuiService

const e = a.ab()
const f = e.AddCorner
const g = e.AddPadding
const h = e.AddListLayout

const i = a.ak()
const j = a.al()

const k = 8
local l

const function m()
	if not l then
		const n = Instance.new"Frame"
n.Name = "Modal"
		n.Active = true
		n.BackgroundColor3 = e.ModalBackgroundColor
		n.BorderSizePixel = 0
		n.ClipsDescendants = true
		f(n, 4)

const o = Instance.new"ScrollingFrame"
o.AutomaticCanvasSize = Enum.AutomaticSize.Y
		o.BackgroundTransparency = 1
		o.BorderSizePixel = 0
		o.CanvasSize = UDim2.new()
		o.ScrollBarThickness = 6
		o.ScrollingDirection = Enum.ScrollingDirection.Y
		o.Size = UDim2.fromScale(1, 1)

const p = h(o, 4)
		p.HorizontalAlignment = Enum.HorizontalAlignment.Center

g(o, { Left = 10, Right = 10, Top = 35, Bottom = 10 })
		o.Parent = n

const q = Instance.new"TextBox"
q.BackgroundColor3 = e.ObjectColor
		q.BorderSizePixel = 0
		q.ClearTextOnFocus = true
		q.Font = Enum.Font.GothamBold
		q.TextColor3 = Color3.new(1, 1, 1)
		q.TextSize = 13
		q.PlaceholderText = "搜索"
		q.Text = ""
		q.Size = UDim2.fromOffset(150, 20)
		f(q, 4)
		g(q, { Bottom = 4 })
		q.Parent = o

l = n
	end

return (l

):Clone()
end

return function(n, o, p, q)
	const r = m()
	const s = r.ScrollingFrame
	q = q or Vector2.new(300, 200)

const t = Vector2.new(q.X, if o then o.AbsoluteSize.Y else 520)
	const u = i(r, p, n, t, q)
	const v = u.GetExpandedSize().X

const w = n.AbsoluteSize
	local x = if o then o.AbsolutePosition.X + o.AbsoluteSize.X + k else k

if x + v > w.X then
		x = math.max(8, w.X - v - k)
	end

const y = if o then o.AbsolutePosition.Y + d:GetGuiInset().Y else k
	r.Position = UDim2.fromOffset(x, y)
	r.Parent = n

const z = j(u.Bar, "关闭", UDim2.new(1, -90, 0, 3.5))
	z.Activated:Once(function()
		r:Destroy()
	end)

return {
		Instance = r,
		Box = s,
		Bar = u.Bar,
	}
end
end a.am=function()local c=a.cache.am if not c then c={c=b()}a.cache.am=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = a.a()
.TweenService
const f = a.ab()

const g= setmetatable({}, { __mode = "k" })

const function h(i, j, k)
	const l = i.Parent
	const m = if l then g[l] else nil

if m then
		m(i, j, k)
	else
		i.Visible = j
	end
end

const function i(j, k, l)
	if not k then
		return
	end

const m = k.Id
	const n = if k.Value ~= nil then k.Value else true

const function o(p, q)
		if l then
			l(p)
		else
			h(j, p, q)
		end
	end

if type(m) == "boolean" then
		o(m == n, false)
	else
		o(d.Values[m] == n, false)
		j.Destroying:Once(d.Subscribe(m, function(p)
			o(p == n, true)
		end))
	end
end

const function j(k, l)
	const m= {}

const function n(o)
		const p = o.Animation
		o.Animation = nil

if p then
			p.Tween:Cancel()
			p.Tween:Destroy()
		end
	end

const function o(p)
		const q = m[p]
		if not q then
			return
		end

m[p] = nil
		n(q)

p.ClipsDescendants = q.Clipped
		p.Size = q.Size
		p.Visible = q.Visible
	end

g[k] = function(p, q, r)
		const s = m[p]

if not r then
			if s then
				s.Visible = q
				o(p)
			elseif p.Visible ~= q then
				p.Visible = q
			else
				return
			end
		elseif s then
			if s.Visible == q then
				return
			end

s.Visible = q
		elseif p.Visible ~= q then
			m[p] = {
				Visible = q,
				Size = p.Size,
				Clipped = p.ClipsDescendants,
			}
		else
			return
		end

l()
	end

const function p(q)
const r = m[q]

return if r
			then if r.Visible then r.Size.Y.Offset else nil
			else if q.Visible then q.Size.Y.Offset else nil
	end

const function q(r)
		for s, t in m do
			if not r or s.Parent ~= k then
				o(s)
				continue
			end

const u = t.Visible
			const v = t.Animation
			const w = if v then v.Visible else s.Visible

if w == u then
				if not v then
					o(s)
				end
				continue
			end

n(t)
			const x = UDim2.new(t.Size.X.Scale, t.Size.X.Offset, 0, 0)
			s.ClipsDescendants = true

if not s.Visible then
				s.Size = x
				s.Visible = true
			end

const y = e:Create(s, f.LayoutTween, {
				Size = if u then t.Size else x,
			})

y.Completed:Once(function()
				const z = t.Animation

if z and z.Tween == y and t.Visible == u then
					t.Animation = nil
					y:Destroy()
					o(s)
				end
			end)

t.Animation = { Tween = y, Visible = u }
			y:Play()
		end
	end

k.ChildAdded:Connect(l)
	k.ChildRemoved:Connect(function(r)
		if r:IsA"GuiObject"then
			o(r)
		end

l()
	end)

k.Destroying:Once(function()
		g[k] = nil
		q(false)
	end)

return {
		GetTargetHeight = p,
		ApplyPending = q,
		FinishTransition = o,
	}
end

return {
	Bind = i,
	Track = j,
	SetVisible = h,
}
end a.an=function()local c=a.cache.an if not c then c={c=b()}a.cache.an=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = d.GetSliderValue

const f = a.an()
const g = a.ab()
const h = g.AddCorner

const i = 56
local j

const function k()
	if not j then
		const l = Instance.new"Frame"
j = l

l.BackgroundColor3 = g.ObjectColor
		l.BorderSizePixel = 0
		l.Size = UDim2.new(1, -15, 0, 20)
		h(l, 4)

const m = Instance.new"Frame"
m.BackgroundColor3 = g.ObjectLightColor
		m.BorderSizePixel = 0
		m.Size = UDim2.fromOffset(0, 20)
		h(m, 4)
		m.Parent = l

const n = Instance.new"TextLabel"
n.Name = "Title"
		n.BackgroundTransparency = 1
		n.Font = Enum.Font.GothamBold
		n.TextColor3 = Color3.fromRGB(200, 200, 200)
		n.TextSize = 13
		n.TextXAlignment = Enum.TextXAlignment.Left
		n.Position = UDim2.new(0, 0, 0.5, -10)
		n.Size = UDim2.fromOffset(0, 20)
		n.Parent = l

const o = n:Clone()
		o.Name = "Value"
		o.TextXAlignment = Enum.TextXAlignment.Right
		o.Text = "0"
		o.Position = UDim2.new(1, -50, 0.5, -10)
		o.Size = UDim2.fromOffset(45, 20)
		o.Parent = l

const p = Instance.new"Frame"
p.Name = "Drag"
		p.BackgroundTransparency = 1
		p.Size = UDim2.fromScale(1, 1)
		p.Parent = l

const q = Instance.new"UIDragDetector"
q.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		q.DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine
		q.Parent = p

const r = Instance.new"TextBox"
r.BackgroundColor3 = g.ObjectLightColor
		r.BorderSizePixel = 0
		r.ClearTextOnFocus = false
		r.Font = n.Font
		r.TextColor3 = n.TextColor3
		r.TextSize = n.TextSize
		r.Size = UDim2.fromOffset(i - 4, 16)
		r.Position = UDim2.new(1, -i + 2, 0, 2)
		h(r, 4)
		r.Parent = l
	end

return (j

):Clone()
end

return function(
	l,
	m,
	n,
	o,
	p,
	q,
	r,
	s
)
	const t = k()
	const u = t.Frame
	const v = t.Value

const w = t.Drag
	const x = t.TextBox

t.Title.Text = `   {m}`

const y = if s then s.Indent else nil
	const z = if s then s.Scale else nil
	const A = if s then s.Step else nil
	const B = if s then s.Release else nil

local C
local D = 0

const function E()
		if z then
			u.Size = UDim2.new(D, w.Size.X.Offset * D, 0, 20)
		else
			u.Size = UDim2.fromOffset(D * w.AbsoluteSize.X, 20)
		end
	end

const function F(G, H)

const I = e(G, o, p, A)
		if I == C then return end

C = I
		v.Text = tostring(I)
		x.Text = v.Text

D = if I == p then 1 else math.clamp((I - o) / (p - o), 0, 1)
		E()

if H and r then
			r(n, I)
		end
	end

const G = w.UIDragDetector
	local H, I

G.DragStart:Connect(function()
		H = w.AbsolutePosition.X
		I = w.AbsoluteSize.X
	end)

G.DragContinue:Connect(function(J)
		if H and I and I > 0 then
			const K = math.clamp((J.X - H) / I, 0, 1)
			F(o + K * (p - o), not B)
		end
	end)

if B and r then
		G.DragEnd:Connect(function()
			r(n, C or o)
		end)
	end

x.FocusLost:Connect(function()
		const J = tonumber(x.Text)
		if J and math.abs(J) < math.huge then
			F(J, true)
		end
		x.Text = v.Text
	end)

if not z then
		w:GetPropertyChangedSignal"AbsoluteSize":Connect(E)
	end
	F(q)

if not (s and s.NoTextBox) then
		const function J(K)
			const L = K == true
			w.Size = UDim2.new(1, if L then -i - 2 else 0, 1, 0)

v.Visible = not L
			x.Visible = L
			E()
		end

J(d.State.slider_text_boxes)
		t.Destroying:Once(d.Subscribe("slider_text_boxes", J))
	end

d.BindUpdate(t, n, function(J)
		if type(J) == "number" then
			F(J)
		end
	end)

local J= t
	if y then
		J = Instance.new"Frame"
J.BackgroundTransparency = 1
		J.Size = t.Size

const K = Instance.new"ImageLabel"
K.BackgroundTransparency = 1
		K.Image = g.IndentIcon
		K.Position = UDim2.fromOffset(5, 4)
		K.Size = UDim2.fromOffset(12, 12)
		K.Parent = J

t.Position = UDim2.fromOffset(22, 0)
		t.Size = UDim2.new(1, -22, 1, 0)
		t.Parent = J
	end

f.Bind(J, s and s.ShowIf)
	J.Parent = l
	return J
end
end a.ao=function()local c=a.cache.ao if not c then c={c=b()}a.cache.ao=c end return c.c end end do local function b()a.b()

const d = a.f()

return function(e, f, g)
local h = 0

return function(i)
if (g == "Enable" and i == false) or (g == "Disable" and i == true) then
			h = 0
			return true
		end

const j = if type(f) == "function" then f() else f
		const k = os.clock()

if k < h then
			h = 0
			return true
		end

h = k + 4
		const l = d.Notify
l(e, j, { Type = "warning" })
		return false
	end
end
end a.ap=function()local c=a.cache.ap if not c then c={c=b()}a.cache.ap=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.d()
.Cache
const f = a.a()
.TweenService

const g = a.i()const h = g.State

const i = a.ap()
const j = a.an()
const k = a.ab()
const l = k.AddCorner

const m = 3982592
local n

const function o()
	if n then
		return n:Clone()
	end

const p = (Instance.new"Frame")
p.BackgroundTransparency = 1
	p.Size = UDim2.new(1, -20, 0, 20)

const q = Instance.new"TextButton"
q.AutoButtonColor = false
	q.BackgroundTransparency = 0.4
	q.BorderSizePixel = 0
	q.Font = Enum.Font.SourceSans
	q.TextColor3 = Color3.new(1, 1, 1)
	q.TextSize = 18
	q.Size = UDim2.fromOffset(20, 20)
	l(q, 4)
	q.Parent = p

const r = Instance.new"TextLabel"
r.BackgroundTransparency = 1
	r.Font = Enum.Font.GothamMedium
	r.TextColor3 = Color3.fromRGB(200, 200, 200)
	r.TextSize = 13
	r.TextXAlignment = Enum.TextXAlignment.Left
	r.Position = UDim2.fromOffset(25, 0)
	r.Size = UDim2.fromOffset(0, 20)
	r.Parent = q

n = p
	return p:Clone()
end

return function(
	p,
	q,
	r,
	s,
	t,
	u
)
	const v = o()
	local w = s == true

const x = if u then u.Confirm else nil
	const y = if u then u.ConfirmOn else nil
	const z = if x then i(q, x, y) else nil

const A = v.TextButton
	k.BindMainColor(A)

const B = A.TextLabel
	B.Text = q

const C = if u then u.Indent else nil
	const D = if u then u.Tooltip else nil
	const E = if u then u.Settings else nil

if C then
		const F = Instance.new"ImageLabel"
F.BackgroundTransparency = 1
		F.Image = k.IndentIcon
		F.Position = UDim2.fromOffset(5, 4)
		F.Size = UDim2.fromOffset(12, 12)
		F.Parent = v
		A.Position = UDim2.fromOffset(22, 0)
	end

if D then
		const F = Instance.new"ImageButton"
F.AutoButtonColor = false
		F.BackgroundTransparency = 1
		F.Image = "rbxassetid://10723415903"
		F.ImageTransparency = 0.5
		F.Position = UDim2.new(1, if E then -39 else -15, 0, 2.5)
		F.Size = UDim2.fromOffset(15, 15)
		F.Parent = v

F.Activated:Connect(function()
			const G = d.Notify
G(q, D)
		end)
	end

if E then
		const F = if C then 47 else 25
		const G = if D then 43 else 24
		B.Position = UDim2.fromOffset(F, 0)
		B.Size = UDim2.new(1, -F - G, 0, 20)
		B.Parent = v

const H = Instance.new"TextButton"
H.AutoButtonColor = false
		H.BackgroundColor3 = k.ObjectColor
		H.BackgroundTransparency = 0.35
		H.BorderSizePixel = 0
		H.Text = ""
		H.Position = UDim2.new(1, -13, 0, 0)
		H.Size = UDim2.fromOffset(20, 20)
		l(H, 4)
		H.Parent = v

const I = Instance.new"ImageLabel"
I.BackgroundTransparency = 1
		I.Image = k.SettingsIcon
		I.ImageColor3 = Color3.fromRGB(200, 200, 200)
		I.Position = UDim2.fromOffset(3, 3)
		I.Size = UDim2.fromOffset(14, 14)
		I.Parent = H

H.Activated:Connect(function()
			g.RunAction(E)
		end)

H.MouseEnter:Connect(function()
			f:Create(H, k.Tween16, {
				BackgroundColor3 = k.ObjectLightColor,
				BackgroundTransparency = 0,
			}):Play()
		end)

H.MouseLeave:Connect(function()
			f:Create(H, k.Tween16, {
				BackgroundColor3 = k.ObjectColor,
				BackgroundTransparency = 0.35,
			}):Play()
		end)
	end

const function F() A.Text = if w then utf8.char(10003) else "" end
	F()

const function G()
if not u then
			return true
		end

local H

if u.Cannon and not h.cannon then
			H = "必须先开启“使用红色大炮”"
		elseif u.Bee then

elseif u.Group then
			local I

for J, K in e().Groups do
				if K == m then
					I = true
					break
				end
			end

if not I then
				H = "你必须加入 BSS 群组"
			end
		end

if H then
			const I = d.Notify
I(q, H, { Type = "warning" })
			return false
		end

return true
	end

const function H(I, J)
		if w == I or I and J and not G() then
			return
		end

w = I
		F()

if J and t then
			t(r, w)
		end
	end

A.Activated:Connect(function()
		const I = not w
		if not z or z(I) then
			H(I, true)
		end
	end)

g.BindUpdate(v, r, function(I)
		if type(I) == "boolean" then
			H(I)
		end
	end)

j.Bind(v, u and u.ShowIf)
	v.Parent = p
	return v
end
end a.aq=function()local c=a.cache.aq if not c then c={c=b()}a.cache.aq=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = a.an()
const f = a.ab()

local g

return function(h, i, j, k)
	if not g then
		const l = Instance.new"TextLabel"
g = l

l.BackgroundTransparency = 1
		l.Font = Enum.Font.GothamMedium
		l.TextColor3 = Color3.new(1, 1, 1)
		l.TextSize = 13
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.Size = UDim2.new(1, 0, 0, 17)
	end

const l = g:Clone()
	l.Text = i

if j then
		d.GetEvents(j).Update = function(m)
			if type(m) == "string" then
				l.Text = m
			end
		end
	end

local m = l
	if k and k.Indent then
		m = Instance.new"Frame"
m.BackgroundTransparency = 1
		m.Size = l.Size

const n = Instance.new"ImageLabel"
n.BackgroundTransparency = 1
		n.Image = f.IndentIcon
		n.Position = UDim2.fromOffset(5, 2.5)
		n.Size = UDim2.fromOffset(12, 12)
		n.Parent = m

l.Position = UDim2.fromOffset(22, 0)
		l.Size = UDim2.new(1, -22, 1, 0)
		l.Parent = m
	end

e.Bind(m, k and k.ShowIf)
	m.Parent = h
	return l
end
end a.ar=function()local c=a.cache.ar if not c then c={c=b()}a.cache.ar=c end return c.c end end do local function b()a.b()

const d = a.i()

const e = a.am()
const f = a.ao()
const g = a.aq()
const h = a.ar()

const i = a.an()
const j = a.ab()
const k = j.AddListLayout

const l = 4

const function m(n, o, p)
	d.Set(n, o, p)
end

return function(n, o)
	local p

return function(q)
		if p then
			p:Destroy()
			p = nil
			return
		end

const r = e(q.Screen, q.Main, n.Title)
		p = r.Instance

const s = r.Box
		s.TextBox:Destroy()

for t, u in n.Children do
			const v = u.Children

if not v or #v == 0 then
				continue
			end

const w = Instance.new"Frame"
w.AutomaticSize = Enum.AutomaticSize.Y
			w.BackgroundTransparency = 1
			w.Size = UDim2.new(1, -20, 0, 0)
			k(w, l)
			w.Parent = s

if t == 1 then
				const x = h(w, o or "Higher priority is farmed first.")
				if o then
					x.AutomaticSize = Enum.AutomaticSize.Y
					x.TextWrapped = true
				end
			end

for x, y in v do
				const z = y.Kind

if z == "switch" or z == "slider" then
					const A = y.ID
					const B = d.Values[A]
					local C

if z == "switch" then
						C = g(w, y.Title, A, B == true, m, y.Options)
					elseif z == "slider" then

const D = if type(B) == "number" then B else y.Default or y.Min
						C = f(w, y.Title, A, y.Min, y.Max, D, m, y.Options)
					end

C.Size = UDim2.new(1, 0, 0, 20)
				end
			end

local x
local y = false

const function z()
				if y then
					return
				end

y = true
				task.defer(function()
					y = false

if w.Parent then
						x(true)
					end
				end)
			end

x = i.Track(w, z).ApplyPending
		end

r.Instance.Destroying:Once(function()
			p = nil
		end)
	end
end
end a.as=function()local c=a.cache.as if not c then c={c=b()}a.cache.as=c end return c.c end end do local function b()a.b()

const function d(
	e,
	f,
	g
)
return {
		Kind = "tab",
		Title = e,
		Icon = f,
		Children = g,
	}
end

const function e(f, g)
return {
		Kind = "navbar",
		Title = f,
		Children = g,
	}
end

const function f(
	g,
	h,
	i
)
return {
		Kind = "folder",
		Title = g,
		Children = h,
		Options = i,
	}
end

const function g(h)
return {
		Kind = "space",
		Height = h,
	}
end

const function h(i, j, k)
return {
		Kind = "label",
		Text = i,
		ID = j,
		Options = k,
	}
end

const function i(j, k, l)
return {
		Kind = "button",
		Title = j,
		ID = k,
		Options = l,
	}
end

const function j(k, l, m, n)
return {
		Kind = "switch",
		Title = k,
		ID = l,
		Default = m,
		Options = n,
	}
end

const function k(
	l,
	m,
	n,
	o,
	p
)
return {
		Kind = "dropdown",
		Title = l,
		ID = m,
		Values = n,
		Default = o,
		Options = p,
	}
end

const function l(
	m,
	n,
	o,
	p,
	q,
	r
)
return {
		Kind = "slider",
		Title = m,
		ID = n,
		Min = o,
		Max = p,
		Default = q,
		Options = r,
	}
end

const function m(
	n,
	o,
	p,
	q
)
return {
		Kind = "textbox",
		Title = n,
		ID = o,
		Default = p,
		Options = q,
	}
end

const function n(
	o,
	p,
	q,
	r
)
return {
		Kind = "colorpicker",
		Title = o,
		ID = p,
		Default = q,
		Options = r,
	}
end

return {
	Tab = d,
	NavBar = e,
	Folder = f,
	Space = g,
	Label = h,
	Button = i,
	Switch = j,
	Dropdown = k,
	Slider = l,
	TextBox = m,
	ColorPicker = n,
}
end a.at=function()local c=a.cache.at if not c then c={c=b()}a.cache.at=c end return c.c end end do local function b()

const c= {

["Beesmas Cheer"] = "圣诞欢呼",
Blueberry="蓝莓",
	["Caustic Wax"] = "腐蚀蜡",
Coconut="椰子",
Cog="齿轮",
	["Festive Blessing"] = "节日祝福",
	["Festive Nymph Blessing"] = "节日若虫祝福",
	["Gingerbread Bear"] = "姜饼熊",
	["Hard Wax"] = "硬蜡",
Impale="刺穿",
	["Magic Bean"] = "魔法豆",
	["Marshmallow Bee"] = "棉花糖蜜蜂",
	["Moon Charm"] = "月亮护符",
Neonberry="霓虹莓",
Pineapple="菠萝",
	["Star Jelly"] = "星星果冻",
	["Star Treat"] = "星星糖果",
Strawberry="草莓",
	["Sunflower Seed"] = "葵花籽",
	["Swirled Wax"] = "漩涡蜡",
Ticket="车票",
Turpentine="松节油",
	["Total Honey"] = "总蜂蜜",
	["Honey Update"] = "蜂蜜更新",
	["Quests Done"] = "已完成任务",
	["Single Quest"] = "单个任务",
	["Dapper Shop:"] = "Dapper Bear 商店：",
	["Balloon:"] = "气球：",
	["Drives:"] = "驱动器：",
	["Items:"] = "物品：",
	["Nectars:"] = "花蜜：",
	["Planters:"] = "种植器：",
	["Session Honey:"] = "本次会话蜂蜜：",
	["Honey Per Hour:"] = "每小时蜂蜜：",
	["Uptime:"] = "运行时间：",
	["Dapper Bear"] = "Dapper Bear",
Flames=
"火焰",
Lobs="代币",
	["Lob Priorities"] = "代币优先级",
Glob="黏球",
	["White Boost"] = "白色增益",
	["Buzz Bomb"] = "嗡嗡炸弹",
	["Buzz Bomb+"] = "嗡嗡炸弹+",
	["Red Bomb"] = "红色炸弹",
	["Red Bomb+"] = "红色炸弹+",
	["Blue Bomb"] = "蓝色炸弹",
	["Blue Bomb+"] = "蓝色炸弹+",
Rage="狂暴",
	["Honey Gift"] = "蜂蜜礼物",
SnowFlake="雪花",
Treats="糖果",
Petals="花瓣",
All=
"全部",
Enabled="已启用",
Disabled="已禁用",
Auto="自动",
None="无",
Manual="手动",
Nectar="花蜜",
Cycles="循环",
Custom="自定义",
Passive="被动",
Gumdrops="软糖",
	["Royal Jelly"] = "皇家果冻",
Bitterberry="苦莓",
North=

"北",
South="南",
East="东",
West="西",
	["Shift Lock"] = "锁定视角",
BodyGyro="身体陀螺仪",
Red=

"红色",
Blue="蓝色",
White="白色",
Green="绿色",
Black="黑色",
Yellow="黄色",
Scarlet="猩红",
Cyan="青色",
Grey="灰色",
Violet="紫罗兰",
Pink="粉色",
Merigold="金盏花",
Periwinkle="长春花",
Glitched="故障",

["Ant Field"] = "蚂蚁田",
	["Bamboo Field"] = "竹林",
	["Blue Flower Field"] = "蓝花田",
	["Cactus Field"] = "仙人掌田",
	["Clover Field"] = "三叶草田",
	["Coconut Field"] = "椰子田",
	["Dandelion Field"] = "蒲公英田",
	["Mountain Top Field"] = "山顶田",
	["Mushroom Field"] = "蘑菇田",
	["Pepper Patch"] = "辣椒地",
	["Pine Tree Forest"] = "松树林",
	["Pineapple Patch"] = "菠萝地",
	["Pumpkin Patch"] = "南瓜地",
	["Rose Field"] = "玫瑰田",
	["Spider Field"] = "蜘蛛田",
	["Strawberry Field"] = "草莓田",
	["Stump Field"] = "树桩田",
	["Sunflower Field"] = "向日葵田",

["Paper Planter"] = "纸种植器",
	["Ticket Planter"] = "票券种植器",
	["Sticker Planter"] = "贴纸种植器",
	["Festive Planter"] = "节日种植器",
	["Plastic Planter"] = "塑料种植器",
	["Candy Planter"] = "糖果种植器",
	["Red Clay Planter"] = "红黏土种植器",
	["Blue Clay Planter"] = "蓝黏土种植器",
	["Tacky Planter"] = "黏性种植器",
	["Pesticide Planter"] = "杀虫剂种植器",
	["Petal Planter"] = "花瓣种植器",
	["Heat-Treated Planter"] = "热处理种植器",
	["Hydroponic Planter"] = "水培种植器",
	["The Planter Of Plenty"] = "丰饶种植器",
Stinger=

"毒刺",
Enzymes="酶",
Glue="胶水",
Oil="油",
Snowflake="雪花",
	["Blue Extract"] = "蓝色提取物",
	["Red Extract"] = "红色提取物",
	["Jelly Beans"] = "果冻豆",
	["Cloud Vial"] = "云瓶",
	["Tropical Drink"] = "热带饮料",
	["Purple Potion"] = "紫色药水",
	["Super Smoothie"] = "超级冰沙",
	["Pop Star"] = "流行之星",
	["Scorching Star"] = "灼热之星",
	["Gummy Star"] = "软糖之星",
Comforting=

"安抚",
Motivating="激励",
Satisfying="满足",
Refreshing="清爽",
Invigorating="振奋",
Basic=

"基础",
Common="普通",
Rare="稀有",
Epic="史诗",
	["Epic+"] = "史诗+",
	["Any Common"] = "任意普通",
	["Any Rare"] = "任意稀有",
	["Any Epic"] = "任意史诗",
	["Any Legendary"] = "任意传说",
	["Any Mythic"] = "任意神话",
Moon="月亮",
Gummy="软糖",
BasicBee=

"基础蜜蜂",
BomberBee="轰炸蜂",
BraveBee="勇敢蜂",
BumbleBee="大黄蜂",
CoolBee="冷静蜂",
HastyBee="匆忙蜂",
LookerBee="观察蜂",
RadBee="酷炫蜂",
RascalBee="淘气蜂",
StubbornBee="固执蜂",

["Diamond Mask"] = "钻石面具",
	["Bubble Mask"] = "气泡面具",
	["Demon Mask"] = "恶魔面具",
	["Fire Mask"] = "火焰面具",
	["Gummy Mask"] = "软糖面具",
	["Honey Mask"] = "蜂蜜面具",
	["Dark Scythe"] = "暗影镰刀",
Gummyballer="软糖弹射器",
	["Tide Popper"] = "潮汐爆破器",
	["Petal Wand"] = "花瓣法杖",

["Basic Egg"] = "基础蛋",
	["Silver Egg"] = "银蛋",
	["Gold Egg"] = "金蛋",
	["Diamond Egg"] = "钻石蛋",
	["Mythic Egg"] = "神话蛋",
	["Star Egg"] = "星之蛋",
	["Gifted Silver Egg"] = "天赋银蛋",
	["Gifted Gold Egg"] = "天赋金蛋",
	["Gifted Diamond Egg"] = "天赋钻石蛋",
	["Gifted Mythic Egg"] = "天赋神话蛋",
	["Field Booster"] = "田地增益",
	["Blue Field Booster"] = "蓝色田地增益",
	["Red Field Booster"] = "红色田地增益",
	["Loaded Dice"] = "灌铅骰子",
	["Smooth Dice"] = "平滑骰子",
	["Field Dice"] = "田地骰子",
Glitter="闪光粉",
	["Honey Wreath"] = "蜂蜜花环",
	["Micro Converter"] = "微型转化器",
	["Ticket Converters"] = "票券转化器",
Whirligig="旋转风车",

["Ant Challenge"] = "蚂蚁挑战",
	["Coconut Crab"] = "椰子蟹",
	["Commando Chick"] = "突击小鸡",
	["King Beetle"] = "甲虫王",
	["Mondo Chick"] = "Mondo 小鸡",
	["Robo Party"] = "Robo 派对",
Snowbear="雪熊",
	["Stick Bug"] = "竹节虫",
	["Stump Snail"] = "树桩蜗牛",
	["Tunnel Bear"] = "隧道熊",
	["Party Cogmower"] = "派对齿轮割草机",
	["Party Cogturret"] = "派对齿轮炮塔",
	["Party Mechsquito"] = "派对机械蚊子",
	["Party Mega Mechsquito"] = "派对巨型机械蚊子",

["Highest Level"] = "最高等级",
	["Lowest Level"] = "最低等级",
	["Lowest Pollen Needed"] = "所需花粉最少",
Combat="战斗",
Planters="种植器",
Quests="任务",
Toys="玩具",
	["Precise Targets"] = "精准目标",
	["Combo Coconuts"] = "连击椰子树",
Coconuts="椰子树",
Bubbles="气泡",
Showers="阵雨",
	["Star Saw"] = "星锯",

["Bear morph"] = "熊形态",
	["Baby love"] = "幼年之爱",
	["Scorching star aura"] = "灼热之星光环",
Inspire="灵感",
Focus="专注",
	["Red boost"] = "红色增益",
	["Blue boost"] = "蓝色增益",
	["Duped tokens in field"] = "田中的复制代币",
	["Marks in field"] = "田中的印记",
Scratch=

"抓痕",
	["Festive Mark"] = "节日印记",
	["Blue Boost"] = "蓝色增益",
	["Red Boost"] = "红色增益",
	["Baby Love"] = "幼年之爱",
Haste="急速",
Melody="旋律",
	["Inflate Balloon"] = "充气气球",
	["Surprise Party"] = "惊喜派对",
	["Fuzz Bombs"] = "绒毛炸弹",
	["Pollen Haze"] = "花粉雾",
	["Target Practice"] = "靶心练习",
	["Flame Fuel"] = "火焰燃料",
	["Summon Frog"] = "召唤青蛙",
	["Pollen Mark"] = "花粉印记",
	["Honey Mark"] = "蜂蜜印记",
	["Mark Surge"] = "印记涌动",
	["Festive Gift"] = "节日礼物",
Inferno="炼狱",
Triangulate="三角定位",
Tornado="龙卷风",
}

const function d(e)
return c[e] or e
end

return {
	Option = d,
}
end a.au=function()local c=a.cache.au if not c then c={c=b()}a.cache.au=c end return c.c end end do local function b()
return {
	"Red",
	"Blue",
	"White",
	"Green",
	"Black",
	"Yellow",
	"Scarlet",
	"Cyan",
	"Grey",
	"Violet",
	"Pink",
	"Merigold",
	"Periwinkle",
}
end a.av=function()local c=a.cache.av if not c then c={c=b()}a.cache.av=c end return c.c end end do local function b()a.b()

const d = a.at()
const e = a.au()

const f = a.av()
const g = #f

const function h(i, j)
const k= {}

for l, m in f do
		const n = string.lower(m)

const o = e.Option(m)

const p= {
			d.Switch(o, j .. n, true),

d.Slider("优先级", j .. n .. "_prio", 1, g, 1, {
				Scale = true,
				Indent = true,
				ShowIf = { Id = j .. n },
			}),
		}

table.insert(k, d.Folder(o, p))
	end

return d.Tab(i, "", k)
end

return {
	h("花簇优先级", "blooms_"),
	h("花瓣优先级", "petals_"),
}
end a.aw=function()local c=a.cache.aw if not c then c={c=b()}a.cache.aw=c end return c.c end end do local function b()
return {
	{
		Version = "v1.3.0",
		Changes = {
			"初始版本——几乎所有功能都尚未实现",
		},
	},
}
end a.ax=function()local c=a.cache.ax if not c then c={c=b()}a.cache.ax=c end return c.c end end do local function b()a.b()

const d = a.am()
const e = a.ax()

const function f(g, h, i)
	const j = Instance.new"TextLabel"
j.AutomaticSize = Enum.AutomaticSize.Y
	j.BackgroundTransparency = 1
	j.Font = if i then Enum.Font.GothamBold else Enum.Font.GothamMedium
	j.TextColor3 = Color3.new(1, 1, 1)
	j.TextSize = if i then 14 else 13
	j.TextXAlignment = Enum.TextXAlignment.Left
	j.TextWrapped = true
	j.Text = h
	j.Size = UDim2.new(1, 0, 0, if i then 22 else 17)
	j.Parent = g
end

local g

return function(h)
	if g then
		g:Destroy()
		g = nil
		return
	end

const i = d(h.Screen, h.Main, "更新日志")
	g = i.Instance

const j = i.Box
	j.TextBox:Destroy()

for k, l in e do
		f(j, l.Version, true)

for m, n in l.Changes do
			f(j, `• {n}`, false)
		end
	end
end
end a.ay=function()local c=a.cache.ay if not c then c={c=b()}a.cache.ay=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = a.au()
const f = a.am()
const g = a.aq()

const h = a.S()
local i

return function(j)
	if i then
		i:Destroy()
		i = nil
		return
	end

const k = d.State.duped_tokens_wl
	const l = f(j.Screen, j.Main, "允许的复制代币")
	i = l.Instance

const m = l.Box
	const n = m.TextBox

const o= {}
	const p= {}

for q, r in h do
		const s = r.Name
		const t = `duped_tokens_wl_{s}`
		const u = type(k) == "table" and k[s] == true

const v = g(m, e.Option(s), t, u, function(v, w)
			const x = table.clone(d.State.duped_tokens_wl)
			x[s] = if w then true else nil
			d.Set("duped_tokens_wl", x)
		end)

p[s] = d.GetUpdateEvent(t)
		o[v] = string.lower(`{s} {e.Option(s)}`)
	end

n:GetPropertyChangedSignal"Text":Connect(function()
		const q = string.lower(n.Text)

for r, s in o do
			r.Visible = string.find(s, q, 1, true) ~= nil
		end
	end)

const q = d.Subscribe("duped_tokens_wl", function(q)
		if type(q) == "table" then
			for r, s in p do
				s(q[r] == true)
			end
		end
	end)

l.Instance.Destroying:Once(function()
		i = nil
		q()
	end)
end
end a.az=function()local c=a.cache.az if not c then c={c=b()}a.cache.az=c end return c.c end end do local function b()a.b()

const d = a.i()

const e = a.a()
const f = e.TextService
const g = e.TweenService

const h = a.ap()
const i = a.an()
const j = a.ab()
const k = j.AddCorner

const l = "rbxassetid://266543268"
local m

return function(n, o, p, q)
	if not m then
		const r = Instance.new"TextButton"
m = r

r.AutoButtonColor = false
		r.BorderSizePixel = 0
		r.ClipsDescendants = true
		r.Font = Enum.Font.GothamBold
		r.TextColor3 = Color3.new(1, 1, 1)
		r.TextSize = 13
		r.Size = UDim2.fromOffset(91, 20)
		k(r, 4)
	end

const r = m:Clone()
	j.BindMainColor(r)
	r.Text = o

const s = if q then q.Confirm else nil
	const t = if s then h(o, s) else nil

const u = f:GetTextSize(o, 13, Enum.Font.GothamBold, Vector2.new(300, 0)).X + 20
	r.Size = UDim2.fromOffset(u, 20)

r.Activated:Connect(function()
		const v = Instance.new"ImageLabel"
v.BackgroundTransparency = 1
		v.ImageTransparency = 0.5
		v.Image = l
		v.Parent = r

const w = e.UserInputService:GetMouseLocation()
		v.Position = UDim2.fromOffset(w.X - v.AbsolutePosition.X, w.Y - v.AbsolutePosition.Y)

const x = r.AbsoluteSize.X * 1.5
		const y = g:Create(v, j.Tween16, {
			Size = UDim2.fromOffset(x, x),
			Position = UDim2.new(0.5, -x / 2, 0.5, -x / 2),
			ImageTransparency = 1,
		})

y.Completed:Once(function() v:Destroy() end)
		y:Play()

if p and (not t or t()) then
			d.RunAction(p)
		end
	end)

i.Bind(r, q and q.ShowIf)
	r.Parent = n
	return r
end
end a.aA=function()local c=a.cache.aA if not c then c={c=b()}a.cache.aA=c end return c.c end end do local function b()a.b()

const d = a.f()

const e = a.a()
const f = e.TweenService

const g = a.an()
const h = a.ab()
const i = h.AddCorner
const j = h.AddPadding
const k = h.AddListLayout

local l
const function m()
	if not l then
		const n = Instance.new"Frame"
l = n

n.BackgroundColor3 = h.TabsBackColor
		n.BackgroundTransparency = 1
		n.BorderSizePixel = 0
		n.ClipsDescendants = true
		n.Size = UDim2.new(1, 0, 0, 23)
		i(n, 4)

const o = Instance.new"TextButton"
o.AutoButtonColor = false
		o.BackgroundColor3 = h.FolderColor
		o.BorderSizePixel = 0
		o.ClipsDescendants = true
		o.Size = UDim2.new(1, 0, 0, 23)
		i(o, 4)
		o.Parent = n

const p = Instance.new"TextLabel"
p.BackgroundTransparency = 1
		p.Font = Enum.Font.GothamBold
		p.TextColor3 = Color3.fromRGB(200, 200, 200)
		p.TextSize = 13
		p.TextXAlignment = Enum.TextXAlignment.Left
		p.Position = UDim2.fromOffset(9, 0)
		p.Size = UDim2.new(1, -38, 1, 0)
		p.Parent = o

const q = Instance.new"ImageLabel"
q.BackgroundTransparency = 1
		q.Image = h.Indicator
		q.Rotation = 180
		q.Position = UDim2.new(1, -25, 0, 1)
		q.Size = UDim2.fromOffset(20, 20)
		q.Parent = o

const r = Instance.new"Frame"
r.Name = "Box"
		r.BackgroundTransparency = 1
		r.ClipsDescendants = true
		r.Position = UDim2.fromOffset(0, 21)
		r.Size = UDim2.new(1, 0, 1, -21)
		r.Visible = false
		i(r, 4)
		k(r, 4)
		j(r, { Top = 12, Left = 12 })
		r.Parent = n
	end

return (l

):Clone()
end

return function(
	n,
	o,
	p,
	q,
	r
)
	const s = m()
	const t = s.Box
	const u = t.UIPadding
	const v = t.UIListLayout

const w = s.TextButton
	const x = w.UICorner
	const y = w.ImageLabel

const z = if r then r.Right else nil
	const A = if r then r.Enabled else nil
	const B = if r then r.Enabled_D else nil

w.TextLabel.Text = o
	s.Parent = if d.Desktop and z then q else p

local C = false
	const D= {}
	setmetatable(D, { __mode = "k" })

const function E(F, G)
		const H = f:Create(s, h.LayoutTween, {
			Size = UDim2.new(1, 0, 0, F),
			BackgroundTransparency = if G then 1 else 0,
		})

if G then
			H.Completed:Once(function(I)
				if I == Enum.PlaybackState.Completed and not C then
					t.Visible = false
					x.BottomLeftRadius = UDim.new(0, 4)
					x.BottomRightRadius = UDim.new(0, 4)
				end
			end)
		end

H:Play()
	end

local F

const G = g.Track(t, function()
		F()
	end)

const function H()
local I = 31+ u.PaddingTop.Offset + u.PaddingBottom.Offset
		local J = 0

for K, L in t:GetChildren() do
			if L:IsA"GuiObject"then
				const M = G.GetTargetHeight(L)
				if M ~= nil then
					I += D[L] or M
					J += 1
				end
			end
		end

if J > 1 then
			I += (J - 1) * v.Padding.Offset
		end

return I
	end

local I = false

F = function()

if I then return end
		I = true

task.defer(function()
			I = false

if C and s.Parent then
				const J = H()
				G.ApplyPending(true)
				E(J)
			else
				G.ApplyPending(false)
			end
		end)
	end

const function J(K, L)
		G.FinishTransition(K)
		D[K] = L
		F()
	end

const function K(L)
		s.Parent = if d.Desktop and z then q else p
	end

const function L(M)

if C == M then return end
		C = M

if M then
			t.Visible = true
			x.BottomLeftRadius = UDim.new(0, 0)
			x.BottomRightRadius = UDim.new(0, 0)
		end

E(if M then H() else 23, not M)

f:Create(y, h.Tween08, {
			Rotation = if M then 90 else 180,
		}):Play()
	end

w.Activated:Connect(function()
		L(not C)
	end)

if A or B and d.Desktop then
		L(true)
	end

local M = false
	local N = false
	local O

const function P(Q)
		O = Q
	end

const function Q()
return M
	end

const function R(S)
		N = S
		s.Visible = not M and not N
	end

g.Bind(s, r and r.ShowIf, function(S)
		const T = M == S
		M = not S
		s.Visible = not M and not N

if T and O then
			O()
		end
	end)

const S= {
		Instance = s,
		Box = t,
		IsHidden = Q,
		OnAvailabilityChanged = P,
		SetFiltered = R,
		SetLayout = K,
		SetOpen = L,
		SetChildHeight = J,
	}

if n then
		table.insert(n.Folders, S)
	end
	return S
end
end a.aB=function()local c=a.cache.aB if not c then c={c=b()}a.cache.aB=c end return c.c end end do local function b()

const c= {
	{
		Name = "Impale",
		Icon = "2319083910",
		Color = Color3.fromRGB(2, 2, 5),
		IconColor = Color3.fromRGB(152, 211, 255),
	},
	{ Name = "Festive Nymph Blessing", Icon = "6299503651", Color = Color3.fromRGB(71, 172, 83) },
	{ Name = "Festive Blessing", Icon = "2652424740", Default = true, Color = Color3.fromRGB(23, 181, 45) },
	{ Name = "Beesmas Cheer", Icon = "2652364563", Default = true, Color = Color3.fromRGB(23, 181, 45) },
}

const d= {
	{ Name = "Ticket", Icon = "1674871631" },
	{ Name = "Cog", Icon = "11804999942" },
	{ Name = "Snowflake", Icon = "6087969886" },
	{ Name = "Gingerbread Bear", Icon = "6077173317" },

{ Name = "Silver Egg", Icon = "1471848094" },
	{ Name = "Gold Egg", Icon = "1471849394" },
	{ Name = "Diamond Egg", Icon = "1471850677" },
	{ Name = "Mythic Egg", Icon = "4520739302", Default = true },

{ Name = "Gifted Silver Egg", Icon = "1987253833" },
	{ Name = "Gifted Gold Egg", Icon = "1987255318" },
	{ Name = "Gifted Diamond Egg", Icon = "1987257040", Default = true },
	{ Name = "Gifted Mythic Egg", Icon = "6134473023", Default = true },

{ Name = "Star Jelly", Icon = "2319943273" },
	{ Name = "Star Treat", Icon = "2028603146", Default = true },

{ Name = "Hard Wax", Icon = "8277780065" },
	{ Name = "Caustic Wax", Icon = "8277781666" },
	{ Name = "Swirled Wax", Icon = "8277783113" },
	{ Name = "Turpentine", Icon = "8310376128", Default = true },

{ Name = "Marshmallow Bee", Icon = "3027672238", Default = true },
	{ Name = "Red Extract", Icon = "2495935291" },
	{ Name = "Blue Extract", Icon = "2495936060" },
	{ Name = "Glue", Icon = "2504978518" },
	{ Name = "Oil", Icon = "2545746569" },
	{ Name = "Enzymes", Icon = "2584584968" },
	{ Name = "Glitter", Icon = "2542899798" },
	{ Name = "Magic Bean", Icon = "2529092020" },
	{ Name = "Cloud Vial", Icon = "3030569073" },
	{ Name = "Smooth Dice", Icon = "8054996680" },
}

const e= {
	{ Name = "Sunflower Seed", Icon = "1952682401" },
	{ Name = "Strawberry", Icon = "1952740625" },
	{ Name = "Pineapple", Icon = "1952796032" },
	{ Name = "Blueberry", Icon = "2028453802" },
	{ Name = "Coconut", Icon = "3012679515" },
	{ Name = "Neonberry", Icon = "4483267595" },
	{ Name = "Bitterberry", Icon = "4483236276" },
	{ Name = "Moon Charm", Icon = "2306224708" },
}

return {
	Ability = c,
	Loot = d,
	Treats = e,
}
end a.aC=function()local c=a.cache.aC if not c then c={c=b()}a.cache.aC=c end return c.c end end do local function b()a.b()

const d = a.i()

const e = a.an()
const f = a.ab()

const g = a.aA()
const h = a.am()
const i = a.aB()
const j = a.aq()

const k = a.S()
const l = a.aC()

const m = {
	{ Title = "能力代币", Lists = { k, l.Ability } },
	{ Title = "Loot", Lists = { l.Loot } },
	{ Title = "Treats", Lists = { l.Treats } },
}

local n

const function o(p, q)
	const r = Instance.new"Frame"
r.BackgroundTransparency = 1
	r.Size = UDim2.new(1, 0, 0, 20)
	f.AddListLayout(r, 4).FillDirection = Enum.FillDirection.Horizontal
	r.Parent = p

const function s(t, u)
		g(r, t).Activated:Connect(function()
			const v = table.clone(d.State.priority_tokens)

for w, x in q do
				for y, z in x do
					v[z.Name] = u(z.Default)
				end
			end

d.Set("priority_tokens", v)
		end)
	end

s("Enable All", function() return true end)
	s("Disable All", function() return nil end)
	s("重置", function(t) return t end)

end

return function(p)
	if n then
		n:Destroy()
		n = nil
		return
	end

const q = d.State.priority_tokens
	const r = h(p.Screen, p.Main, "优先代币", Vector2.new(270, 200))
	n = r.Instance

const s = r.Box
	const t = s.TextBox

const u= {}
	const v= {}

for w, x in m do
		const y = i(nil, x.Title, s, nil, { Enabled = true })
		y.Instance.BackgroundColor3 = f.ModalTabsBackColor
		o(y.Box, x.Lists)

for z, A in x.Lists do
			for B, C in A do
				const D = C.Name
				const E = `priority_tokens_{D}`
				const F = type(q) == "table" and q[D] == true

const G = j(y.Box, D, E, F, function(G, H)
					const I = table.clone(d.State.priority_tokens)
					I[D] = if H then true else nil
					d.Set("priority_tokens", I)
				end)

const H = f.AddSwitchIcon(G, `rbxassetid://{C.DisplayIcon or C.Icon}`)
				if w == 1 then
					if C.Color then
						H.BackgroundTransparency = 0
						H.BackgroundColor3 = C.Color
					end

if C.IconColor then
						H.ImageColor3 = C.IconColor
					end

const I = Instance.new"UICorner"
I.CornerRadius = UDim.new(0.5, 0)
					I.Parent = H
				end

v[D] = d.GetUpdateEvent(E)
				u[G] = string.lower(D)
			end
		end
	end

t:GetPropertyChangedSignal"Text":Connect(function()
		const w = string.lower(t.Text)

for x, y in u do
			e.SetVisible(x, string.find(y, w, 1, true) ~= nil, false)
		end
	end)

const w = d.Subscribe("priority_tokens", function(w)
		if type(w) == "table" then
			for x, y in v do
				y(w[x] == true)
			end
		end
	end)

r.Instance.Destroying:Once(function()
		n = nil
		w()
	end)
end
end a.aD=function()local c=a.cache.aD if not c then c={c=b()}a.cache.aD=c end return c.c end end do local function b()a.b()

const d = a.k()

const e= {
	showers = "Showers",
	precise = "Precise",
	duped_smiley = "Digital Smiley",
	duped_bear = "Digital Bear Morphs",
	petals = "Petals",
	duped_tokens = "Digital Duped Tokens",
	coconuts = "Coconuts",
	lobs = "Lobs",
	token_link = "Token Link",
	prio_token = "Priority Tokens",
	clouds = "Clouds",
	blooms = "Blooms",
	fuzz_bombs = "Fuzz Bombs",
	bubbles = "Bubbles",
	flames = "Fires",
	token = "Other Tokens",
	leaves = "Leaves",
	flower = "Flowers",
}

const f= {}
const g= {}

for h, i in d.farm do
	const j = e[i]

if j then
		table.insert(f, { Name = i, Title = j })
		table.insert(g, i)
	end
end

const function h(i)
const j= {}

for k in string.gmatch(i, "[^,]+") do
		if table.find(g, k) and not table.find(j, k) then
			table.insert(j, k)
		end
	end

for k, l in g do
		if not table.find(j, l) then
			const m = if k > 1 then table.find(j, g[k - 1]) else nil
			table.insert(j, (m or 0) + 1, l)
		end
	end

return j
end

return {
	Tasks = f,
	Default = table.concat(g, ","),
	Parse = h,
}
end a.aE=function()local c=a.cache.aE if not c then c={c=b()}a.cache.aE=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = a.aE()

const f = a.al()
const g = a.am()
const h = a.ao()

local i

return function(j)
	if i then
		i:Destroy()
		i = nil
		return
	end

const k = g(j.Screen, j.Main, "采集优先级")
	i = k.Instance

const l = k.Box
	l.TextBox:Destroy()

const m = f(k.Bar, "重置", UDim2.new(1, -155, 0, 3.5))
	m.Activated:Connect(function()
		d.Set("farm_priorities", e.Default)
	end)

local n = e.Parse(d.State.farm_priorities)
	const o= {}

const function p()
		for q, r in n do
			const s = d.GetUpdateEvent(`farm_priorities_{r}`)
			o[r].LayoutOrder = q

if s then
				s(q)
			end
		end
	end

for q, r in e.Tasks do
		const s = r.Name
		const t = table.find(n, s) or 1

const u = h(l, r.Title, `farm_priorities_{s}`, 1, #n, t, function(u, v)
			const w = table.clone(n)
			table.remove(w, table.find(w, s))
			table.insert(w, v, s)
			d.Set("farm_priorities", table.concat(w, ","))
		end, { Scale = true, Release = true })

u.Size = UDim2.new(1, -20, 0, 20)
		o[s] = u
	end
	p()

const q = d.Subscribe("farm_priorities", function(q)
		if type(q) == "string" then
			n = e.Parse(q)
			p()
		end
	end)

k.Instance.Destroying:Once(function()
		i = nil
		q()
	end)
end
end a.aF=function()local c=a.cache.aF if not c then c={c=b()}a.cache.aF=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.i().Values

const f = a.d()
const g = f.GetBuffInfo

const h= {
	{ Name = "Gumdrops", DefaultInterval = 2, Seconds = 2 },
	{ Name = "Stinger", DefaultInterval = 30, Seconds = 10 },
	{ Name = "Enzymes", DefaultInterval = 10 },
	{ Name = "Glue", DefaultInterval = 10 },
	{ Name = "Oil", DefaultInterval = 10 },
	{ Name = "Snowflake", DefaultInterval = 3, Seconds = 3 },
	{ Name = "Blue Extract", DefaultInterval = 10 },
	{ Name = "Red Extract", DefaultInterval = 10 },
	{ Name = "Jelly Beans", DefaultInterval = 1 },
	{ Name = "Cloud Vial", DefaultInterval = 3 },
	{ Name = "Tropical Drink", DefaultInterval = 10 },
	{ Name = "Purple Potion", DefaultInterval = 15 },
	{ Name = "Super Smoothie", DefaultInterval = 20 },
}

const function i(j)
return (string.gsub(j, " ", ""))
end

const function j(k)
return "materials_" .. string.lower(i(k))
end

const k = {}
for l, m in h do
	const n = j(m.Name)

k[l] = {
		Name = m.Name,
		EggType = i(m.Name),
		Seconds = if m.Seconds then 1 else 60,
		DefaultInterval = m.DefaultInterval,

Enabled = n,
		Interval = n .. "_interval",
		UseAfterInterval = n .. "_after_interval",

StarSaw = n .. "_star_saw",
		Pop = n .. "_pop",
		Scorch = n .. "_scorch",
		Gummy = n .. "_gummy",
	}
end

const function l(m)
if m == "Cloud Vial" then
		return g"Cloud Boost"~= nil or g"Cloud Boost+"~= nil
	elseif m == "Snowflake" then
		return g"Cool Breeze"~= nil
	end

return g(m) ~= nil
end

const function m(
	n,
	o,
	p,
	q
)
const r = p or f.Cache()
	const s = r.PlayerActiveTimes

const t = e.materials and not (o and o.Skip)
	const u = r.Abilities and r.Abilities["Star Saw"] ~= nil

const v = workspace:GetServerTimeNow()
	local w, x, y

for z, A in k do
		if (r.Eggs[A.EggType] or 0) <= 0 then
			continue
		end

const B = A.Name
		const C = s[B]

const D = if C then v - C else math.huge
		local E = false

if B == "Gumdrops" and D > 2.5 then
			E = (o and o.Gumdrops) or g"Unlimited Gumdrops"~= nil
		elseif B == "Stinger" and o then
			E = (o.Stingers and D > 29) or (o.StarSaw and u and D > 10)
		elseif B == "Enzymes" and o then
			E = o.Enzymes and D > 600
		elseif B == "Oil" and o then
			E = o.Oil and D > 600
		end

if not E and t and e[A.Enabled] then
			const F = e[A.Interval]
			const G = if type(F) == "number" then F else A.DefaultInterval

const H = G * A.Seconds
			E = if e[A.UseAfterInterval] then D >= H else nil

const I = B == "Stinger" and u
				and e[A.StarSaw] == true

const J = e[A.Pop] == true
			const K = e[A.Scorch] == true
			const L = e[A.Gummy] == true

if
				not E
				and D >= (if I then 10 else H)
				and (I or J or K or L)
			then
				if w == nil then
					w = g"Pop Star Aura"~= nil
					x = g"Scorching Star Aura"~= nil
					y = g"Gummy Star Aura"~= nil
				end

if I then
					E = w or x or y
				elseif (J and w) or (K and x) or (L and y) then
					E = not l(B)
				end
			end
		end

if E then
			const F = d.Console
F.Log("使用材料：", B)

f.Event.PlayerActivesCommand{ Name = B }
s[B] = v
		end
	end

return true
end

return {
	List = h,
	EggType = i,
	ConfigPrefix = j,
	Run = m,
}
end a.aG=function()local c=a.cache.aG if not c then c={c=b()}a.cache.aG=c end return c.c end end do local function b()a.b()

const d = a.at()
const e = a.aG()
const f = a.au()

const g = {
	{ Suffix = "pop", Name = "Pop Star" },
	{ Suffix = "scorch", Name = "Scorching Star" },
	{ Suffix = "gummy", Name = "Gummy Star" },
}

const h= {}

for i, j in e.List do
	const k = j.Name
	const l = e.ConfigPrefix(k)
	const m = if j.Seconds then "秒" else "分钟"

const n= {
		d.Switch(f.Option(k), l, false),
		d.Slider(`间隔（{m}）`, l .. "_interval", j.Seconds or 1, 60, j.DefaultInterval, {
			Scale = true,
		}),
		d.Switch("间隔后使用", l .. "_after_interval", false),
	}

if k == "Stinger" then

table.insert(n, d.Switch("自动星锯", l .. "_star_saw", false, {
			Tooltip = "拥有星锯且另一个 SSA 被动生效时使用毒刺。",
		}))
	else
		for o, p in g do
			table.insert(n, d.Switch("生效时使用：" .. f.Option(p.Name), `{l}_{p.Suffix}`, false))
		end
	end

table.insert(h, d.Folder(f.Option(k), n))
end

return d.Tab("材料", "", h)
end a.aH=function()local c=a.cache.aH if not c then c={c=b()}a.cache.aH=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = a.aG()
const f = a.aH().Children
const g = a.a()
.ReplicatedStorage.EggTypes

const h = a.am()
const i = a.ao()
const j = a.aq()

const k = a.ab()
const l = k.AddListLayout

const m = 4
local n
const function o(p, q, r)
	d.Set(p, q, r)
end

return function(p)
	if n then
		n:Destroy()
		n = nil
		return
	end

const q = h(p.Screen, p.Main, "材料")
	n = q.Instance

const r = q.Box
	const s = r.TextBox

const t = {}

for u, v in f do
		const w = e.List[u]
		const x = v.Children

if not x or #x == 0 then
			continue
		end

const y = Instance.new"Frame"
y.BackgroundColor3 = k.ObjectColor
		y.BorderSizePixel = 0
		y.Size = UDim2.new(1, -20, 0, 2)
		y.Visible = u ~= 1
		y.Parent = r

const z = Instance.new"Frame"
z.BackgroundTransparency = 1
		z.Size = UDim2.new(1, -20, 0, #x * (20 + m) - m)
		l(z, m)
		z.Parent = r

table.insert(t, {
			Name = string.lower(v.Title),
			Divider = y,
			Frame = z,
		})

for A, B in x do
			const C = B.Kind

if C == "switch" or C == "slider" then
				const D = B.ID
				const E = d.Values[D]
				local F

if C == "switch" then
					const G = j(z, B.Title, D, E == true, o, B.Options)
					F = G

if A == 1 then
						const H = e.EggType(w.Name)
						const I = g:FindFirstChild(H .. "Icon")

if I and I:IsA"Decal"then
							k.AddSwitchIcon(G, I.Texture)
						end
					end
				elseif C == "slider" then
					const G = if type(E) == "number" then E else B.Default or B.Min
					F = i(z, B.Title, D, B.Min, B.Max, G, o, B.Options)
				end

F.Size = UDim2.new(1, 0, 0, 20)
			end
		end
	end

s:GetPropertyChangedSignal"Text":Connect(function()
		const u = string.lower(s.Text)
		local v = true

for w, x in t do
			const y = string.find(x.Name, u, 1, true) ~= nil
			x.Frame.Visible = y
			x.Divider.Visible = y and not v

if y then
				v = false
			end
		end
	end)

q.Instance.Destroying:Once(function()
		n = nil
	end)
end
end a.aI=function()local c=a.cache.aI if not c then c={c=b()}a.cache.aI=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = a.a()
.ReplicatedStorage.EggTypes

const f = a.d()
const g = f.MemoryMatchGameTypes
const h = f.StickerTypes

const i = a.an()
const j = a.ab()
const k = a.au()
const l = a.am()
const m = a.aB()
const n = a.aq()

const o = {
	Basic = "记忆配对",
	BadgeGuild = "超级记忆配对",
	Night = "夜间记忆配对",
	["35Zone"] = "极限记忆配对",
	Winter = "冬季记忆配对",
}

const p = {
	"Basic",
	"BadgeGuild",
	"Night",
	"35Zone",
	"Winter",
}

local q
return function(r)
	if q then
		q:Destroy()
		q = nil
		return
	end

const s = l(r.Screen, r.Main, "记忆配对物品黑名单")
	q = s.Instance

const t = s.Box
	const u = t.TextBox

const v= {}
	const w= {}

for x, y in g do
		const z = o[x]
		if not z then
			continue
		end

const A = m(
			nil,
			z,
			t,
			nil,
			if x == "Basic"
				then {
					Enabled = true,
				}
				else nil
		)

const B = A.Box
		A.Instance.BackgroundColor3 = j.ModalTabsBackColor
		A.Instance.LayoutOrder = table.find(p, x) or 10

const C = `memorymatch_bl_{x}`
		const D = d.Values[C]
		const E= {}

for F, G in y.Pool do
			const H = G.Name
			const I = `memorymatch_bl_{x}_{H}`
			const J = type(D) == "table" and D[H] == true

const K = n(B, k.Option(H), I, J, function(K, L)
				const M = d.Values[C]
local _=type(M) == "table"

const N = table.clone(M)
				N[H] = if L then true else nil
				d.Set(C, N)
			end)

const L = G.Prize.Category
			const M = if L == "Sticker" then h[G.Prize.Type ] else nil
			const N = if L == "Eggs" then e:FindFirstChild(G.Prize.Type .. "Icon") else nil

const O = if M
				then M.Image
				elseif N and N:IsA"Decal"then N.Texture
				else nil

if O then
				j.AddSwitchIcon(K, O)
			end

v[K] = string.lower(G.Prize.Type) .. string.lower(x)
			E[H] = d.GetUpdateEvent(I)
		end

const F = d.Subscribe(C, function(F)
			if type(F) == "table" then
				for G, H in E do
					H(F[G] == true)
				end
			end
		end)

table.insert(w, F)
	end

u:GetPropertyChangedSignal"Text":Connect(function()
		const x = string.lower(u.Text)

for y, z in v do
			i.SetVisible(y, string.find(z, x, 1, true) ~= nil, false)
		end
	end)

s.Instance.Destroying:Once(function()
		q = nil
		for x, y in w do
			y()
		end
	end)
end
end a.aJ=function()local c=a.cache.aJ if not c then c={c=b()}a.cache.aJ=c end return c.c end end do local function b()a.b()

const d = a.i()
const e = a.au()

const f = a.a()
const g = f.TweenService

const h = a.an()
const i = a.ab()
const j = i.AddCorner
const k = i.AddPadding
const l = i.AddListLayout

local m
local n

const o = `  {utf8.char(10003)}  `

const p = {
	["Dandelion 田地"] = "rbxassetid://2908769047",
	["Sunflower Field"] = "rbxassetid://2908769405",
	["Mushroom Field"] = "rbxassetid://2908769124",
	["Clover Field"] = "rbxassetid://2908768973",
	["Blue Flower Field"] = "rbxassetid://2908768899",
	["Bamboo Field"] = "rbxassetid://2908768829",
	["Spider Field"] = "rbxassetid://2908769301",
	["Strawberry Field"] = "rbxassetid://2908769330",
	["Pineapple Patch"] = "rbxassetid://2908769153",
	["Stump Field"] = "rbxassetid://2908769372",
	["Cactus Field"] = "rbxassetid://2908768937",
	["Pumpkin Patch"] = "rbxassetid://2908769220",
	["Pine Tree Forest"] = "rbxassetid://2908769190",
	["Rose Field"] = "rbxassetid://2908818982",
	["Mountain Top Field"] = "rbxassetid://2908769086",
	["Coconut Field"] = "rbxassetid://2908769010",
	["Pepper Patch"] = "http://www.roblox.com/asset/?id=3835712489",
	None = "rbxassetid://10747384394",
}

const q = {
	["Paper Planter"] = "rbxassetid://8310368347",
	["Ticket Planter"] = "rbxassetid://8346910600",
	["Sticker Planter"] = "rbxassetid://15742519363",
	["Festive Planter"] = "rbxassetid://8310370747",
	["Plastic 种植器"] = "rbxassetid://8284642158",
	["Candy Planter"] = "rbxassetid://8284643507",
	["Red Clay Planter"] = "rbxassetid://8284644329",
	["Blue Clay Planter"] = "rbxassetid://8284645953",
	["Tacky Planter"] = "rbxassetid://8284648621",
	["Pesticide Planter"] = "rbxassetid://8284650236",
	["Petal Planter"] = "rbxassetid://8284657454",
	["Heat-Treated Planter"] = "rbxassetid://8284652694",
	["Hydroponic Planter"] = "rbxassetid://8284655951",
	["The Planter Of Plenty"] = "rbxassetid://8310373847",
	None = "rbxassetid://10747384394",
}

const r = {
	Blue = "rbxassetid://11782096305",
	Red = "rbxassetid://11782094454",
	White = "rbxassetid://11782092199",
	Glitched = "rbxassetid://11782097887",
}

const function s()
	if not m then
		const t = Instance.new"Frame"
m = t

t.BackgroundTransparency = 1
		t.ClipsDescendants = false
		t.Size = UDim2.fromOffset(200, 20)

const u = Instance.new"TextButton"
u.AutoButtonColor = false
		u.BackgroundColor3 = i.ObjectColor
		u.BorderSizePixel = 0
		u.Font = Enum.Font.GothamBold
		u.TextColor3 = Color3.fromRGB(200, 200, 200)
		u.TextSize = 13
		u.TextXAlignment = Enum.TextXAlignment.Left
		u.Size = UDim2.new(1, 0, 0, 20)
		j(u, 4)
		u.Parent = t

const v = Instance.new"ImageLabel"
v.BackgroundTransparency = 1
		v.Image = i.Indicator
		v.Rotation = 180
		v.Position = UDim2.new(1, -20, 0, 3)
		v.Size = UDim2.fromOffset(15, 15)
		v.Parent = u

const w = Instance.new"Frame"
w.AnchorPoint = Vector2.new(1, 0.5)
		w.AutomaticSize = Enum.AutomaticSize.X
		w.BackgroundColor3 = i.ObjectLightColor
		w.BorderSizePixel = 0
		w.Position = UDim2.new(1, -25, 0.5, 0)
		w.Size = UDim2.fromOffset(0, 14)
		w.Visible = false
		j(w, 4)
		k(w, { Left = 5, Right = 5 })
		w.Parent = u

const x = Instance.new"TextLabel"
x.AutomaticSize = Enum.AutomaticSize.X
		x.BackgroundTransparency = 1
		x.Font = Enum.Font.GothamBold
		x.TextColor3 = Color3.fromRGB(200, 200, 200)
		x.TextSize = 11
		x.Text = "0/0"
		x.Size = UDim2.new(1, 0, 1, 0)
		x.Parent = w

const y = Instance.new"Frame"
y.BackgroundColor3 = i.ObjectColor
		y.BorderSizePixel = 0
		y.Position = UDim2.fromOffset(0, 24)
		y.Size = UDim2.new(1, 0, 1, -20)
		j(y, 4)
		y.Parent = t

const z = Instance.new"TextBox"
z.BackgroundColor3 = i.ObjectLightColor
		z.BorderSizePixel = 0
		z.Font = Enum.Font.GothamMedium
		z.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
		z.PlaceholderText = "搜索..."
		z.TextColor3 = Color3.fromRGB(200, 200, 200)
		z.TextSize = 13
		z.TextXAlignment = Enum.TextXAlignment.Left
		z.Text = ""
		z.Position = UDim2.fromOffset(4, 4)
		z.Size = UDim2.new(1, -8, 0, 20)
		z.Visible = false
		j(z, 4)
		k(z, { Left = 7 })
		z.Parent = y

const A = Instance.new"ScrollingFrame"
A.BackgroundTransparency = 1
		A.BorderSizePixel = 0
		A.CanvasSize = UDim2.new()
		A.ScrollBarThickness = 6
		A.ScrollingDirection = Enum.ScrollingDirection.Y
		A.ScrollingEnabled = false
		A.Size = UDim2.fromScale(1, 1)
		A.Visible = false
		j(A, 4)
		l(A, 0)
		A.Parent = y
	end

return (m

):Clone()
end

const function t()
	if n then
		return n:Clone()
	end

const u = Instance.new"TextButton"
u.AutoButtonColor = false
	u.BackgroundTransparency = 1
	u.BorderSizePixel = 0
	u.Font = Enum.Font.GothamBold
	u.TextColor3 = Color3.fromRGB(200, 200, 200)
	u.TextSize = 14
	u.TextXAlignment = Enum.TextXAlignment.Left
	u.Size = UDim2.new(1, 0, 0, 20)
	j(u, 4)

n = u
	return u:Clone()
end

const function u(v, w)
const x= {}
	const y = {}

if type(v) == "table" then
		const z = #v > 0

for A, B in v do
			const C = if z then B else A
			if type(C) == "string" and not x[C] then
				x[C] = true
				table.insert(y, C)
			end
		end

if not z then
			table.sort(y)
		end
	end

if w and not x[w] then
		table.insert(y, 1, w)
	end

return y
end

return function(
	v,
	w,
	x,
	y,
	z,
	A,
	B,
	C
)
	const D= B or {}
	local E = u(y, D.Start)

if #E == (D.Start and 1 or 0) and D.Values then
		E = u(D.Values(), D.Start)
	end

const F = D.Indent == true
	const G = D.Multiple == true or D.Blacklist == true
	const H = D.Blacklist == true
	const I = D.Clear == true
	const J = D.Field or D.Planter or D.Drives
	const K = D.Raw == true

const function L(M)
return if K then M else e.Option(M)
	end

const M = s()
	h.Bind(M, D.ShowIf)

const N = M.TextButton
	const O = N.ImageLabel
	const P = N.Frame
	const Q = P.TextLabel

const R = M.Frame
	const S = R.ScrollingFrame

const T = R.TextBox

if D.Full then
		M.Size = UDim2.new(1, -20, 0, 20)
	elseif D.Width then
		M.Size = UDim2.fromOffset(D.Width, 20)
	end

if F then
		const U = Instance.new"ImageLabel"
U.BackgroundTransparency = 1
		U.Image = i.IndentIcon
		U.Position = UDim2.fromOffset(5, 4)
		U.Size = UDim2.fromOffset(12, 12)
		U.Parent = M

R.Position = UDim2.fromOffset(22, 24)
		N.Position = UDim2.fromOffset(22, 0)
	end

local U = false
	local V = ""
	local W = if I then nil else z

const X= {}
	const Y= {}

const function Z(_)
if G then
			const aa = type(W) == "table" and W[_] == true
			return if H then not aa else aa
		end

return W == _
	end

const function aa()
		if G then
			local _ = 0
			for ab, ac in E do
				if Z(ac) then
					_ += 1
				end
			end

P.Visible = true
			Q.Text = `{_}/{#E}`
			N.Text = `   {w}`
		else
			const ab = if type(W) == "string" then W else nil
			N.Text = if ab then `   {w}: {L(ab)}` else `   {w}`
		end

for ab, ac in X do
			const _ = ac.Name
			const ad = Z(_)
			const ae = if J then ac:FindFirstChildOfClass"ImageLabel"else nil

const af = if ad then o else "      "
			const ag = if ae and ad then "     " else ""
			ac.Text = af .. ag .. L(_)

if ae then
				ae.Position = UDim2.new(0, if ad then 20 else 5, 0.5, -7.5)
			end
		end
	end

local ab = 0
	const function ac()
		ab = 0

for ad, ae in X do
			const af = V == "" or string.find(Y[ad], V, 1, true) ~= nil
			ae.Visible = af

if af then
				ab += 1
			end
		end
	end

const function ad(ae, af)
		const ag = math.max(0, ae - af)
		S.CanvasSize = UDim2.fromOffset(0, ae)
		S.ScrollingEnabled = ag > 0
		S.CanvasPosition = Vector2.new(0, math.clamp(S.CanvasPosition.Y, 0, ag))
	end

const function ae(af)

if U == af then return end
		U = af

if not af then
			V = ""
			T.Text = ""

if T:IsFocused() then
				T:ReleaseFocus()
			end
		end

g:Create(O, i.Tween08, {
			Rotation = if af then 90 else 180,
		}):Play()

const ag = #E > 8
		const _ = if af then ab * 20 else 0
		const ah = math.min(_, 160)
		S.Size = UDim2.new(1, 0, 0, ah)
		ad(_, ah)

S.Position = UDim2.fromOffset(0, if ag then 28 else 0)
		T.Visible = af and ag
		S.Visible = af

const ai = (if ag then 28 else 0) + ah
		R.Size = UDim2.new(1, 0, 0, if af then ai else 0)

const aj = if af then 24 + ai else 20
		if C then C(aj) end

const ak = g:Create(M, i.LayoutTween, {
			Size = UDim2.new(M.Size.X.Scale, M.Size.X.Offset, 0, aj),
		})
		ak:Play()
	end

const function af(ag, ah)
		if W ~= ag then
			W = ag
			aa()
		end

if ah and A then
			A(x, ag)
		end
	end

const function ag(ah)
		const ai = Z(ah)

if G then
			const aj = if type(W) == "table" then table.clone(W) else {}
			aj[ah] = if H == ai then true else nil
			af(aj, true)
		else
			ae(false)

if I then
				if A then
					A(x, ah)
				end
			elseif not ai then
				af(ah, true)
			end
		end
	end

if D.Values or #E > 8 then
		T:GetPropertyChangedSignal"Text":Connect(function()
			if U then
				V = string.lower(T.Text)
				ac()
				ad(ab * 20, S.Size.Y.Offset)
			end
		end)

T.FocusLost:Connect(function(ah)
			if ah and U and not G then
				for ai, aj in X do
					if aj.Visible then
						ag(E[ai])
						break
					end
				end
			end
		end)
	end

aa()
	local ah = true

N.Activated:Connect(function()
		if U then
			ae(false)
			return
		end

if D.Values then
			const ai = D.Values()
			const aj = u(ai, D.Start)

local ak = #aj ~= #E
			if not ak then
				for _, al in aj do
					if E[_] ~= al then
						ak = true
						break
					end
				end
			end

if ak then
				E = aj
				ah = true
			end
		end

if ah then
			const ai = #E > 8
			const aj= {}

for ak, al in X do
				aj[al.Name] = al
			end

table.clear(X)
			table.clear(Y)

for ak, al in E do
				if ai then
					Y[ak] = string.lower(`{al} {L(al)}`)
				end

const _ = aj[al]
				if _ then
					_.LayoutOrder = ak
					X[ak] = _
					aj[al] = nil
				else
					const am = t()
					X[ak] = am

am.Name = al
					i.BindMainColor(am)
					am.LayoutOrder = ak
					am.Parent = S

if J then

const an = if D.Field then p[al]
							elseif D.Planter then q[al]
							else r[al]

if an then
							const ao = Instance.new"ImageLabel"
ao.BackgroundTransparency = 1
							ao.Image = an
							ao.Size = UDim2.fromOffset(15, 15)
							ao.ZIndex = 2
							ao.Parent = am
						end
					end

am.MouseEnter:Connect(function() am.BackgroundTransparency = 0 end)
					am.MouseLeave:Connect(function() am.BackgroundTransparency = 1 end)

am.Activated:Connect(function()
						ag(al)
					end)
				end
			end

for ak, al in aj do al:Destroy() end
			ah = false
			aa()
		end

if #E > 0 then
			ac()
			ae(true)
		end
	end)

const ai = d.GetEvents(x)

ai.Update = function(aj)
		if not I then
			af(aj)
		end
	end
	ai.DropdownClose = function()
		ae(false)
	end

M.Parent = v
	return M
end
end a.aK=function()local aa=a.cache.aK if not aa then aa={c=b()}a.cache.aK=aa end return aa.c end end do local function aa()a.b()

const ac = a.i()
const ad = a.d()
.StickerTypes

const ae = a.ab()
const af = a.am()
const ag = a.aK()

const ah = a.a()
const ai = ah.TextService
const aj = ah.TweenService
const ak = ah.GuiService

const al = 4
const am = UDim2.fromScale(1, 1)
const an = UDim2.fromScale(1.3, 1.3)
local ao = 0
const b= {}

return function(c, d)
	const e = b[d]
	if e then
		e:Destroy()
		b[d] = nil
		return
	end

const f = d == "stacker"
	const g = if f then "stacker_stickers" else "discard_stickers"

const h = c.Screen
	const i = af(h, c.Main, if f then "堆叠器贴纸" else "丢弃贴纸")
	b[d] = i.Instance

const j = i.Box
	const k = j.TextBox

const l= {}
	for m, n in ad do
		if
			n.CosmeticType == "Sticker"
			and not (n.Test or n.System or n.HiddenFromIndex)
			and not string.find(m, "Star Sign", 1, true)
			and (not f or n.StackBuffDesc)
		then
			table.insert(l, m)
		end
	end

table.sort(l, function(m, n)
		const o = ad[m].SortID or math.huge
		const p = ad[n].SortID or math.huge
		return if o == p then m < n else o < p
	end)

const m = Instance.new"Frame"
m.AutomaticSize = Enum.AutomaticSize.XY
	m.BackgroundTransparency = 1
	m.LayoutOrder = 2
	m.Parent = j

const n = Instance.new"UIGridLayout"
n.CellSize = UDim2.fromOffset(52, 52)
	n.CellPadding = UDim2.fromOffset(4, 4)
	n.FillDirectionMaxCells = 20
	n.HorizontalAlignment = Enum.HorizontalAlignment.Center
	n.SortOrder = Enum.SortOrder.LayoutOrder
	n.Parent = m

const o = Instance.new"TextLabel"
o.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
	o.BackgroundTransparency = 0.3
	o.BorderSizePixel = 0
	o.Font = Enum.Font.Highway
	o.TextColor3 = Color3.new(1, 1, 1)
	o.TextSize = 20
	o.TextWrapped = true
	o.Visible = false
	o.ZIndex = 10
	ae.AddCorner(o, 4)
	ae.AddPadding(o, { Left = 5, Right = 5, Top = 3, Bottom = 3 })
	o.Parent = h

const function p(q)
		aj:Create(q.Icon, ae.Tween10, { Size = am }):Play()
		o.Visible = false
	end

const function q(r)
		aj:Create(r.Icon, ae.Tween16, {
			Size = an,
		}):Play()

const s = if r.Buff then `{r.Name}\n{r.Buff}` else r.Name
		const t = ai:GetTextSize(s, o.TextSize, o.Font, Vector2.new(500, 200))
		o.Size = UDim2.fromOffset(t.X + 10, t.Y + 6)

const u = r.Button
		const v = ak:GetGuiInset()
		const w = u.AbsolutePosition + v

o.Position = UDim2.fromOffset(
			w.X + u.AbsoluteSize.X / 2 - o.Size.X.Offset / 2,
			w.Y - o.Size.Y.Offset - al
		)

o.Text = s
		o.Visible = true
	end

const r= {}
	local s = "All"

const function t()
		const u = ac.Values[g]
local _=type(u) == "table"

const v = string.lower(k.Text)

for w, x in r do
			const y = u[x.Name] == true
			const z = string.find(x.SearchName, v, 1, true) ~= nil

const A = z
				and (s == "All" or s == "Enabled" and y or s == "Disabled" and not y)

x.Check.Visible = y
			x.Button.Visible = A
		end
	end

ao += 1
	const u = `sticker_modal_filter_{ao}`

ag(j, "筛选", u, { "All", "Enabled", "Disabled" }, s, function(v, w)
		if type(w) == "string" then
			s = w
			j.CanvasPosition = Vector2.zero
			t()
		end
	end, { Width = 150 })

for v, w in ad do
		if
			w.CosmeticType ~= "Sticker"
			or w.Test
			or w.System
			or w.HiddenFromIndex
			or string.find(v, "Star Sign", 1, true)
		then
			continue
		end

const x = Instance.new"ImageButton"
x.BackgroundTransparency = 1
		x.LayoutOrder = w.SortID

const y = Instance.new"ImageLabel"
y.AnchorPoint = Vector2.new(0.5, 0.5)
		y.BackgroundTransparency = 1
		y.Image = w.Image
		y.Position = UDim2.fromScale(0.5, 0.5)
		y.Size = am
		y.Parent = x

const z = Instance.new"TextLabel"
z.AnchorPoint = Vector2.new(1, 1)
		z.BackgroundTransparency = 1
		z.TextScaled = true
		z.Text = "✅"
		z.Position = UDim2.fromScale(1, 1)
		z.Size = UDim2.fromScale(0.3, 0.3)
		z.Parent = x
		z.ZIndex = 2

const A= {
			Button = x,
			Icon = y,
			Check = z,

Name = v,
			SearchName = string.lower(v),
			Buff = w.StackBuffDesc,
		}

r[v] = A
		x.Parent = m

x.MouseEnter:Connect(function()
			q(A)
		end)

x.MouseLeave:Connect(function()
			p(A)
		end)

x.Activated:Connect(function()
			const B = ac.Values[g]
local _=type(B) == "table"

const C = table.clone(B)
			C[v] = not C[v] or nil
			ac.Set(g, C)
		end)
	end

k:GetPropertyChangedSignal"Text":Connect(function()
		j.CanvasPosition = Vector2.zero
		t()
	end)

const v = ac.Subscribe(g, t)
	t()

i.Instance.Destroying:Once(function()
		b[d] = nil
		v()
		o:Destroy()
	end)
end
end a.aL=function()local ab=a.cache.aL if not ab then ab={c=aa()}a.cache.aL=ab end return ab.c end end do local function aa()
const ab= {
	{ Name = "Inspire", Icon = "rbxassetid://2000457501" },
	{ Name = "Glob", Icon = "rbxassetid://177997841" },

{ Name = "Red Boost", Icon = "rbxassetid://1442859163" },
	{ Name = "Blue Boost", Icon = "rbxassetid://1442863423" },
	{ Name = "White Boost", Icon = "http://www.roblox.com/asset/?id=3877732821" },

{ Name = "Buzz Bomb", Icon = "rbxassetid://1442725244" },
	{ Name = "Buzz Bomb+", Icon = "rbxassetid://1442725244" },
	{ Name = "Red Bomb", Icon = "" },
	{ Name = "Red Bomb+", Icon = "" },
	{ Name = "Blue Bomb", Icon = "" },
	{ Name = "Blue Bomb+", Icon = "" },

{ Name = "Focus", Icon = "rbxassetid://1629649299" },
	{ Name = "Rage", Icon = "rbxassetid://1442700745" },
	{ Name = "Honey Gift", Icon = "rbxassetid://1472135114" },

{ Name = "SnowFlake", Icon = "rbxassetid://6087969886" },
	{ Name = "Treats", Icon = "rbxassetid://2028574353" },
}

return ab
end a.aM=function()local ab=a.cache.aM if not ab then ab={c=aa()}a.cache.aM=ab end return ab.c end end do local function aa()a.b()

const ac = a.at()
const ad = a.au()

const ae = a.aM()
const af = #ae

const ag= {}
const ah = "lobs_"

for ai, aj in ae do
	const ak = aj.Name
	const al = ak:gsub(" ", "_"):lower()

const am= {
		ac.Switch(ad.Option(ak), ah .. al, true),

ac.Slider("优先级", ah .. al .. "_prio", 1, af, 1, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = ah .. al },
		}),
	}

table.insert(ag, ac.Folder(ad.Option(ak), am))
end

return ac.Tab("代币优先级", "", ag)
end a.aN=function()local ab=a.cache.aN if not ab then ab={c=aa()}a.cache.aN=ab end return ab.c end end do local function aa()

const ab= {
	{ title = "Bear morph", value = "morph" },
	{ title = "Baby love", value = "love" },
	{ title = "Scorching star aura", value = "scorching" },
	{ title = "Inspire", value = "inspire" },
	{ title = "Focus", value = "focus" },
	{ title = "Red boost", value = "red" },
	{ title = "Blue boost", value = "blue" },
	{ title = "Duped tokens in field", value = "duped" },
	{ title = "Marks in field", value = "marks" },
}

return ab
end a.aO=function()local ab=a.cache.aO if not ab then ab={c=aa()}a.cache.aO=ab end return ab.c end end do local function aa()a.b()

const ac = a.at()
const ad = a.aO()
const ae = a.au()

const af= {}
const ag = "smiley_"

for ah, ai in ad do
	const aj = ae.Option(ai.title)
	const ak = ai.value

const al= {
		ac.Switch(aj, ag .. ak, false),
	}

if ak ~= "love" and ak ~= "morph" then
		const am = if ak == "scorching" then 1 else 0
		const an = if ak == "scorching" then 250 else 10
		const ao = if ak == "scorching" then 100 else 2

table.insert(al, ac.Slider("最小值", ag .. ak .. "_min", am, an, ao, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = ag .. ak }
		}))
	end

table.insert(af, ac.Folder(aj, al))
end

return ac.Tab("笑脸条件", "", af)
end a.aP=function()local ab=a.cache.aP if not ab then ab={c=aa()}a.cache.aP=ab end return ab.c end end do local function aa()
const ab = a.at()
const ac = a.S()

const ad= {}
const ae= {}

for af, ag in ac do
	table.insert(ad, ag.Name)

if ag.Default then
		ae[ag.Name] = true
	end
end

return ab.Tab("复制代币", "", {
	ab.Folder("复制代币", {
		ab.Dropdown("允许的复制代币", "duped_tokens_wl", ad, ae, {
			Multiple = true,
		}),
	}),
})
end a.aQ=function()local ab=a.cache.aQ if not ab then ab={c=aa()}a.cache.aQ=ab end return ab.c end end do local function aa()
const ab = a.at()
const ac = a.aE()
.Default

return ab.Tab("采集优先级", "", {
	ab.Folder("采集优先级", {
		ab.TextBox("采集优先级", "farm_priorities", ac),
	}),
})
end a.aR=function()local ab=a.cache.aR if not ab then ab={c=aa()}a.cache.aR=ab end return ab.c end end do local function aa()a.b()
const ac = a.at()
const ad = a.d()
.MemoryMatchGameTypes

const ae= {}

for af, ag in ad do
	const ah = ac.Folder(af, {
		ac.Dropdown("黑名单物品", `memorymatch_bl_{af}`, {}, nil, {
			Multiple = true,
			Width = 250,
		}),
	})

table.insert(ae, ah)
end

return ac.Tab("记忆配对物品黑名单", "", ae)
end a.aS=function()local ab=a.cache.aS if not ab then ab={c=aa()}a.cache.aS=ab end return ab.c end end do local function aa()const ab = a.at()
const ac = a.S()
const ad = a.aC()

const ae= {}
const af= {}

for ag, ah in { ac, ad.Ability, ad.Loot, ad.Treats } do
	for ai, aj in ah do
		table.insert(ae, aj.Name)

if aj.Default then
			af[aj.Name] = true
		end
	end
end

return ab.Tab("优先级 代币", "", {
	ab.Folder("优先级 代币", {
		ab.Dropdown("优先级 代币", "priority_tokens", ae, af, {
			Multiple = true,
		}),
	}),
})
end a.aT=function()local ab=a.cache.aT if not ab then ab={c=aa()}a.cache.aT=ab end return ab.c end end do local function aa()
const ab = a.at()

return ab.Tab("贴纸", "", {
	ab.Folder("贴纸", {
		ab.Dropdown("堆叠器贴纸", "stacker_stickers", {}, nil, { Multiple = true }),
		ab.Dropdown("丢弃贴纸", "discard_stickers", {}, nil, { Multiple = true }),
	}),
})
end a.aU=function()local ab=a.cache.aU if not ab then ab={c=aa()}a.cache.aU=ab end return ab.c end end do local function aa()
const ab = a.as()
const ac, ad = unpack(a.aw())

return {

Changelogs = a.ay(),

DupedTokens = a.az(),
	PriorityTokens = a.aD(),
	FarmPriorities = a.aF(),

Materials = a.aI(),
	MemoryMatch = a.aJ(),
	Stickers = a.aL(),

Blooms = ab(ac),
	Lobs = ab(a.aN()),
	Petals = ab(ad),
	Smiley = ab(
a.aP(),
		"若笑脸剩余时间不足 6 秒则始终采集"
	),

Schemas = {
		ac,
a.aQ(),
a.aR(),
a.aN(),
a.aH(),
a.aS(),
		ad,
a.aT(),
a.aP(),
a.aU(),
	},
}
end a.aV=function()local ab=a.cache.aV if not ab then ab={c=aa()}a.cache.aV=ab end return ab.c end end do local function aa()a.b()

const ac = a.aV()

const ad = a.i()
const ae = ad.State
const af = ad.OnChange

return function(ag)
	const function ah(ai)
		ag.SetTitle(if type(ai) == "string" then ai else nil)
	end

af("window_title", ah)
	ah(ae.window_title)

const function ai(aj)
		ag.SetMobileToggle(aj == true)
	end

af("mobile_toggle", ai)
	ai(ae.mobile_toggle)

if ae.mobile_toggle and ae.start_minimized then
		ag.Main.Visible = false
	end

af("duped_tokens_open", function()
		ac.DupedTokens(ag)
	end)

af("smiley_open", function()
		ac.Smiley(ag)
	end)

af("priority_tokens_open", function()
		ac.PriorityTokens(ag)
	end)

af("farm_priorities_open", function()
		ac.FarmPriorities(ag)
	end)

af("blooms_open", function()
		ac.Blooms(ag)
	end)

af("petals_open", function()
		ac.Petals(ag)
	end)

af("lobs_open", function()
		ac.Lobs(ag)
	end)

af("memorymatch_bl_open", function()
		ac.MemoryMatch(ag)
	end)

af("materials_open", function()
		ac.Materials(ag)
	end)

af("sticker_stacker_open", function()
		ac.Stickers(ag, "stacker")
	end)

af("sticker_discard_open", function()
		ac.Stickers(ag, "discard")
	end)

af("changelogs_open", function()
		ac.Changelogs(ag)
	end)
end
end a.aW=function()local ab=a.cache.aW if not ab then ab={c=aa()}a.cache.aW=ab end return ab.c end end do local function aa()a.j()
a.W()
a.X()
a.Y()
a.Z()
a._()
a.aa()
a.af()
a.ai()

return a.aW()
end a.aX=function()local ab=a.cache.aX if not ab then ab={c=aa()}a.cache.aX=ab end return ab.c end end do local function aa()const ab = a.at()

return ab.Tab("主页", "rbxassetid://10723415903", {
	ab.Folder("主页", {
		ab.Label("运行时间：00:00:00", "uptime"),
		ab.Label("服务器运行时间：00:00:00", "server_uptime"),
		ab.Label("总蜂蜜：0?", "total_honey"),
		ab.Label("本次会话蜂蜜：0?", "session_honey"),
		ab.Label("每小时蜂蜜：0?", "honey_per_hour"),
		ab.Label("最近一小时蜂蜜：0?", "honey_last_hour"),
		ab.Button("重置统计", "reset_stats"),
	}, { Enabled = true }),

ab.Folder("致谢", {
		ab.Label"脚本作者：chris12089",
		ab.Label"仪表盘作者：rosegoldisntgay",
		ab.Label"感谢所有捐赠者！",
		ab.Button("复制 Discord 链接", "discord_copy"),
	}, { Right = true, Enabled = true }),
})
end a.aY=function()local ab=a.cache.aY if not ab then ab={c=aa()}a.cache.aY=ab end return ab.c end end do local function aa()const ab = a.at()
const ac = a.q()const ad = a.d()
.IsBeesmas

const ae = a.a()
const af = ae.Players
const ag = ae.LocalPlayer

const function ah()	const ai = {}
	for aj, ak in af:GetPlayers() do
		if ak ~= ag then
			table.insert(ai, ak.Name)
		end
	end
	return ai
end

return ab.Tab("采集", "rbxassetid://10723407389", {
	ab.NavBar("功能", {
		ab.Folder("采集", {
			ab.Dropdown("田地", "field", nil, "Dandelion 田地", {
				Field = true,
				Values = ac.List,
			}),
			ab.Switch("自动采集", "autofarm", false),
		}, { Enabled = true }),

ab.Folder("面向设置", {
			ab.Switch("潮汐涌动时面向气球", "face_balloons", false),
			ab.Switch("潮汐涌动时面向金色气球", "face_gballoons", false),

ab.Switch("面向气泡", "face_bubbles", false),
			ab.Switch("面向金色气泡", "face_gbubbles", false),

ab.Switch("面向花簇", "face_blooms", false),
			ab.Switch("面向中心", "face_center", false),

ab.Switch("面向指定方向", "face_direction", false),
			ab.Dropdown("朝向", "face_direction_dir", { "North", "West", "South", "East" }, "North", {
				ShowIf = { Id = "face_direction" },
			}),

ab.Switch("面向火焰", "face_fires", false),
			ab.Switch("刷新火焰", "face_refresh", false, { Indent = true }),
			ab.Dropdown("面向方式", "face_method", { "Shift Lock", "BodyGyro" }, "Shift Lock"),
		}, { Right = true, Enabled_D = true }),

ab.Folder("指引之星设置", {
			ab.Switch("采集指引之星", "guiding", false),
			ab.Dropdown(
				"允许的田地",
				"guidingfieldsbl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true, Width = 250 }
			),
		}, { Enabled_D = true }),

ab.Folder("跟随玩家", {
			ab.Label"以下两项同时为真时不会生效：",
			ab.Label"- 已开启“隐藏其他玩家”",
			ab.Label"- WebSocket 已禁用",

ab.Dropdown("跟随玩家", "follow", nil, "None", { Start = "None", Values = ah }),
			ab.Dropdown(
				"允许的田地",
				"follow_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Switch("仅放置洒水器", "follow_sprinkler_only", false),
		}),

ab.Folder("徽章", {
			ab.Switch("采集徽章", "badges", false),
			ab.Dropdown(
				"允许的徽章",
				"badges_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown("优先级", "badges_prio", {
				"Highest Level",
				"Lowest Level",
				"Lowest Pollen Needed",
			}, "Lowest Pollen Needed"),
			ab.Switch("自动领取徽章", "badges_claim", false),
		}),
	}),
	ab.NavBar("代币", {
		ab.Folder("代币", {
			ab.Switch("采集数字笑脸", "smiley", true, { Settings = "smiley_open" }),
			ab.Switch("采集数字复制代币", "duped_tokens", false, { Settings = "duped_tokens_open" }),

ab.Switch("采集蜂蜜代币", "honey_tokens", false),
			ab.Button("优先代币", "priority_tokens_open"),
		}, { Enabled = true }),

ab.Folder("采集设置", {
			ab.Button("采集优先级", "farm_priorities_open"),
			ab.Switch("自动触发软糖之星", "gummy_star", true),

ab.Switch("采集花簇", "blooms", false, { Settings = "blooms_open" }),
			ab.Switch("采集花瓣", "petals", true, { Settings = "petals_open" }),
			ab.Switch("采集代币", "lobs", true, { Settings = "lobs_open" }),

ab.Switch("采集绒毛炸弹", "fuzz_bombs", false),
			ab.Switch("采集树叶", "leaves", false),
			ab.Switch("采集印记", "marks", false),

ab.Switch("在云朵下采集", "clouds", true),
			ab.Switch("在气球下采集", "balloons", false),
		}, { Right = true, Enabled_D = true }),

ab.Folder("红色", {
			ab.Switch("自动触发灼热之星（0 = 不限制）", "scorching", true),
			ab.Slider("最大灼热分数", "scorching_score", 0, 250, 250, {
				Indent = true,
				ShowIf = { Id = "scorching" },
			}),

ab.Switch("自动对齐 X 火焰（≥ 18 时）", "xflame", false),
			ab.Slider("对齐所需最少灼热代币", "xflame_tokens", 0, 29, 25, {
				Indent = true,
				ShowIf = { Id = "xflame" },
			}),

ab.Switch("采集火焰", "flames", false),
			ab.Switch("采集精准目标", "precise", true),

ab.Switch("采集精准印记", "precise_mark", true, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
			ab.Switch("站在印记处叠灼热增益代币", "precise_mark_stand", false, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
		}, { Enabled_D = true }),

ab.Folder("蓝色", {
			ab.Switch("自动触发流行之星", "pop_star", true),
			ab.Switch("采集气泡", "bubbles", false),
		}, { Enabled_D = true }),

ab.Folder("椰子树与阵雨", {
			ab.Switch("采集连击椰子树", "combo", true),
			ab.Switch("更换田地（备用）", "combo_field", false, { Indent = true }),
			ab.Slider("最大连击数量", "combo_amount", 1, 100, 100),
			ab.Label"设为 100 以始终采集",

ab.Switch("采集椰子树", "coconuts", true),
			ab.Switch("采集阵雨", "showers", true),
		}, { Right = true, Enabled_D = true }),
	}),

ab.NavBar("转化", {
		ab.Folder("转化设置", {
			ab.Switch("转化蜂蜜", "convert_honey", true),
			ab.Slider("转化蜂蜜时机", "convert_honey_at", 1, 100, 100, {
				Indent = true,
				ShowIf = { Id = "convert_honey" },
			}),

ab.Switch("转化前等待", "convert_wait", false),
			ab.Slider("等待时间（秒）", "convert_wait_time", 1, 60, 15, {
				Indent = true,
				ShowIf = { Id = "convert_wait" },
			}),

ab.Switch("站在精准准星处", "convert_precise_stand", true),
			ab.Slider("站在精准准星处的时机", "convert_precise_stand_at", 1, 100, 75, {
				Indent = true,
				ShowIf = { Id = "convert_precise_stand" },
			}),

ab.Switch("站在椰子树处转化", "convert_coconut_stand", false),
			ab.Slider("在椰子树处站立时机", "convert_coconut_stand_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			ab.Switch("使用椰子树", "convert_coconut_use", false, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			ab.Slider("使用椰子树时机", "convert_coconut_use_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),

ab.Switch("立即转化", "convert_instant", false),
			ab.Dropdown("立即转化类型", "convert_allowed_instants", {
				"Honey Wreath",
				"Micro Converter",
				"Ticket Converters",
				"Whirligig",
			}, nil, { Multiple = true, Width = 250, Indent = true, ShowIf = { Id = "convert_instant" } }),

ab.Switch("收集节日祝福", "convert_festive_gift", false),
			ab.Switch("仅在田地内转化", "convert_field", false),
			ab.Switch("转化时重置", "convert_reset", false),
		}, { Enabled = true }),

ab.Folder("气球设置", {
			ab.Switch("转化蜂巢气球", "convert_balloon", false),
			ab.Slider(
				"转化气球时机（祝福剩余分钟）",
				"convert_balloon_at",
				5,
				55,
				30,
				{ Indent = true, ShowIf = { Id = "convert_balloon" } }
			),
			ab.Switch("使用酶转化气球", "convert_enzymes", false),

ab.Switch("背包满时转化气球", "convert_balloon_bag", false),
			ab.Switch("需要最大气泡膨胀", "convert_balloon_bloat", false, {
				Indent = true,
				ShowIf = { Id = "convert_balloon_bag" },
			}),

ab.Switch("气球转化自动戴蜂蜜面具", "convert_honey_mask", false),
			ab.Switch("蜂蜜花环转化自动戴蜂蜜面具", "convert_honey_mask_wreath", false, {
				Tooltip = "立即转化 also needs to be enabled with Honey Wreath selected",
				ShowIf = { Id = ad },
			}),

ab.Dropdown("默认面具", "convert_default_mask", {
				"Demon Mask",
				"Diamond Mask",
				"Gummy Mask",
				"Bubble Mask",
				"Fire Mask",
			}, "Diamond Mask", { Width = 250 }),
		}, { Right = true, Enabled_D = true }),

ab.Folder("圣诞活动设置", {
			ab.Switch("转化时维持清凉微风", "convert_cool_breeze", false),
			ab.Switch("使用雪花转化", "convert_snowflake", false),
			ab.Slider("使用雪花时机", "convert_snowflake_at", 1, 100, 95, {
				Indent = true,
				ShowIf = { Id = "convert_snowflake" },
			}),
		}, { Right = true, Enabled_D = true, ShowIf = { Id = ad } }),
	}),

ab.NavBar("幼苗与砰砰蘑菇", {
		ab.Folder("幼苗设置", {
			ab.Switch("采集幼苗", "sprouts_enabled", false),
			ab.Dropdown(
				"允许的田地",
				"sprouts_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown("幼苗稀有度", "sprouts_rarity_bl", {
				"Basic",
				"Rare",
				"Moon",
				"Gummy",
				"Epic+",
			}, nil, { Multiple = true, Blacklist = true }),

ab.Switch("自动种植幼苗", "sprouts_plant", false),
			ab.Switch("仅白天", "sprouts_plant_day", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.Switch("仅夜晚", "sprouts_plant_night", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.Switch("收集代币", "sprouts_collect", true, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.TextBox("种植数量", "sprouts_amount", nil, {
				Number = true,
				Clear = true,
				Width = 178,
				Indent = true,
				ShowIf = { Id = "sprouts_plant" },
			}),
			ab.Label("剩余数量：0?", "sprouts_left", { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
		}, { Enabled = true }),

ab.Folder("砰砰蘑菇", {
			ab.Switch("采集砰砰蘑菇", "puffs_enabled", false),
			ab.Switch("高等级优先", "puffs_high_lvl_priority", false),
			ab.Switch("维持 100 层祝福", "puffs_maintain", false),
			ab.Slider("最小等级", "puffs_min_lvl", 1, 30, 1),
			ab.Slider("最大等级", "puffs_max_lvl", 1, 30, 15),
			ab.Slider("最短时间（秒）", "puffs_min_time", 1, 60, 30),

ab.Dropdown("最低稀有度", "puffs_min_rarity", {
				"Common",
				"Rare",
				"Epic",
			}, "Common"),

ab.Dropdown(
				"允许的田地",
				"puffs_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown(
				"优先田地",
				"puffs_priority_fields",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true }
			),
		}, { Right = true, Enabled_D = true }),
	}),
})
end a.aZ=function()local ab=a.cache.aZ if not ab then ab={c=aa()}a.cache.aZ=ab end return ab.c end end do local function aa()const ab = a.at()
const ac = a.d()
.IsBeesmas

return ab.Tab("战斗", "rbxassetid://10734975692", {
	ab.Folder("战斗", {

ab.Switch("自动使用毒刺", "stingers", false),
		ab.Dropdown("毒刺白名单", "stingers_wl", {
			"Ant Challenge",
			"Coconut Crab",
			"Commando Chick",
			"King Beetle",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
			"Tunnel Bear",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "stingers" } }),

ab.Switch("自动星锯", "starsaw", false),
		ab.Dropdown("星锯白名单", "starsaw_wl", {
			"Ant Challenge",
			"Commando Chick",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "starsaw" } }),
	}, { Enabled = true }),

ab.Folder("Boss 计时", {
		ab.Label("突击小鸡：0?", "boss_timer_commando"),
		ab.Label("椰子蟹：0?", "boss_timer_crab"),
		ab.Label("隧道熊：0?", "boss_timer_tunnel"),
		ab.Label("甲虫王：0?", "boss_timer_kb"),
		ab.Label("树桩蜗牛：0?", "boss_timer_snail"),
	}, { Right = true, Enabled_D = true }),

ab.Folder("首领", {
		ab.Switch("等待幼年之爱", "baby_love", false),
		ab.Switch("采集幼年之爱", "baby_love_farm", false, { Indent = true, ShowIf = { Id = "baby_love" } }),
		ab.Switch("自动击杀隧道熊", "tunnel_bear", false),
		ab.Switch("自动击杀甲虫王", "king_beetle", false),
		ab.Switch("自动甲虫王护符", "amulet_kb", false),
		ab.Switch("自动保留旧护符", "amulet_kb_old", false),
		ab.Button("配置护符", "amulet_kb_open"),
	}),

ab.Folder("怪物", {
		ab.Switch("自动躲避怪物", "avoid_mobs", true),
		ab.Switch("自动击杀蚜虫", "aphid", true),
		ab.Switch("自动击杀瓢虫", "ladybug", false),
		ab.Switch("自动击杀犀牛甲虫", "beetle", false),
		ab.Switch("自动击杀蜘蛛", "spider", false),
		ab.Switch("自动击杀螳螂", "mantis", false),
		ab.Switch("自动击杀蝎子", "scorpion", false),
		ab.Switch("自动击杀狼人", "werewolf", false),
	}),

ab.Folder("凶恶蜜蜂", {
		ab.Switch("自动击杀凶恶蜜蜂", "vicious", false),
		ab.Switch("仅每日奖励", "vicious_daily", false, { Indent = true }),
		ab.Switch("仅天赋凶恶蜜蜂", "vicious_gifted", false, { Indent = true }),
		ab.Switch("若已天赋则忽略每日限制", "vicious_ignore", false, { Indent = true }),
		ab.Slider("最小等级", "vicious_min", 1, 12, 1, { Indent = true }),
		ab.Slider("最大等级", "vicious_max", 1, 12, 12, { Indent = true }),
	}),

ab.Folder("风之蜜蜂", {
		ab.Label"此功能尚未完成",
		ab.Switch("自动击杀风之蜜蜂", "windy", false),
		ab.Slider("最小等级", "windy_min", 1, 25, 1, { Indent = true }),
		ab.Slider("最大等级", "windy_max", 1, 25, 25, { Indent = true }),
		ab.Switch("停止采集降级战利品", "windy_degrade", false, { Indent = true }),
		ab.Slider("每日最大击杀数", "windy_max_kills", 1, 20, 5, { Indent = true, ShowIf = { Id = "windy_degrade" } }),
		ab.Switch("自动捐赠云瓶", "vials_donate", false, {
			Indent = true,
			Tooltip = "还需要开启“自动玩具”",
		}),
		ab.Slider("最少捐赠数量", "vials_min", 1, 10, 5, { Indent = true, ShowIf = { Id = "vials_donate" } }),
	}, { Right = true }),

ab.Folder("Coconut Crab", {
		ab.Switch("自动击杀椰子蟹", "crab", false),
		ab.Switch("自动使用油", "crab_oil", false, { Indent = true }),
	}),

ab.Folder("Mondo Chick", {
		ab.Switch("自动击杀 Mondo 小鸡", "mondo", false),
		ab.Switch("收集 Mondo 小鸡战利品", "mondo_loot", false),
		ab.Slider("击杀 Mondo 小鸡的时间（分钟）", "mondo_time", 1, 15, 15),
		ab.Switch("准备击杀 Mondo 小鸡", "mondo_prep", false),
		ab.Slider("刷新前时间（秒）", "mondo_prep_time", 1, 60, 20, {
			Indent = true,
			ShowIf = { Id = "mondo_prep" },
		}),
	}),

ab.Folder("Stump Snail", {
		ab.Switch("训练树桩蜗牛", "snail", false),
		ab.Switch("自动贝壳护符", "amulet_snail", false),
		ab.Switch("自动保留旧护符", "amulet_snail_old", false),
		ab.Button("配置护符", "amulet_snail_open"),
	}, { Right = true }),

ab.Folder("Ant Challenge", {
		ab.Switch("自动蚂蚁挑战", "ant", false),
		ab.Switch("自动购买蚂蚁通行证", "ant_buy_pass", false),
		ab.Switch("自动蚂蚁护符", "amulet_ant", false),
		ab.Switch("自动保留旧护符", "amulet_ant_old", false),
		ab.Button("配置护符", "amulet_ant_open"),
	}, { Right = true }),

ab.Folder("圣诞活动", {
		ab.Switch("自动雪熊", "snowbear", false),
		ab.Switch("自动参加 Robo 派对", "roboparty", false),
		ab.Switch("自动开启 Robo 派对", "roboparty_spawn", false, {
			Indent = true,
			ShowIf = { Id = "roboparty" },
		}),
		ab.Dropdown("要击杀的怪物", "roboparty_mobs_bl", {
			"Party Cogmower",
			"Party Cogturret",
			"Party Mechsquito",
			"Party Mega Mechsquito",
		}, nil, { Multiple = true, Blacklist = true, Indent = true, ShowIf = { Id = "roboparty" } }),
	}, { Right = true, ShowIf = { Id = ac } }),
})
end a.a_=function()local ab=a.cache.a_ if not ab then ab={c=aa()}a.cache.a_=ab end return ab.c end end do local function aa()
return {
	"Paper Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}
end a.a0=function()local ab=a.cache.a0 if not ab then ab={c=aa()}a.cache.a0=ab end return ab.c end end do local function aa()
const ab = a.at()
const ac = a.q()
const ad = a.a0()
const ae = a.d()
.IsBeesmas

return ab.Tab("任务", "rbxassetid://10709781824", {
	ab.Folder("任务", {
		ab.Switch("自动完成任务", "quest_enabled", false),
		ab.Dropdown("自动领取任务", "quest_claim", {
			"Bee Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Dapper Bear",
			"Honey Bee",
			"Mother Bear",
			"Onett",
			"Panda Bear",
			"Polar Bear",
			"Riley Bee",
			"Science Bear",
			"Spirit Bear",
		}, nil, { Multiple = true }),
	}, { Enabled = true }),

ab.Folder("任务设置", {
		ab.Dropdown("最佳蓝色田地", "quest_best_blue_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = ac.ListBlue,
		}),
		ab.Dropdown("最佳红色田地", "quest_best_red_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = ac.ListRed,
		}),
		ab.Dropdown("最佳白色田地", "quest_best_white_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = ac.ListWhite,
		}),

ab.Dropdown("粘液方式", "quest_goo_method", {
			"Passive",
			"Gumdrops",
		}, "Gumdrops"),

ab.Switch("完成圣诞任务", "quest_xmas", false, { ShowIf = { Id = ae } }),
		ab.Switch("圣诞任务优先", "quest_xmas_prio", false, { ShowIf = { Id = ae } }),
		ab.Switch("采集花粉", "quest_pollen", true),
		ab.Switch("采集粘液", "quest_goo", true),
		ab.Switch("采集怪物", "quest_mobs", true),
		ab.Switch("采集蚂蚁", "quest_ants", false, { Tooltip = "使用“战斗 > 蚂蚁挑战”中的设置" }),
		ab.Switch("采集愤怒代币", "quest_rage_tokens", true),
		ab.Switch("采集砰砰蘑菇", "quest_puffs", true),

ab.Switch("采集花瓣", "quest_petals", false),
		ab.Switch("在花簇附近采集", "quest_near_blooms", false, { Indent = true, ShowIf = { Id = "quest_petals" } }),

ab.Switch("完成复制代币", "quest_duped_tokens", false),
		ab.Switch("完成风之神殿", "quest_windshrine", false),
		ab.Switch("完成记忆配对", "quest_memory_match", true),
		ab.Switch("分享果冻豆", "quest_share_beans", false),
		ab.Switch("制作物品", "quest_craft", false),
		ab.Switch("使用物品", "quest_items", false),
		ab.Switch("使用玩具", "quest_toys", false),
		ab.Switch("使用工具", "quest_tools", false),

ab.Switch("放置种植器", "quest_planters", false),
		ab.Dropdown("允许的种植器", "quest_allowed_planters", ad, nil, {
			ShowIf = { Id = "quest_planters" },
			Planter = true,
			Multiple = true,
			Width = 250,
		}),
		ab.Switch("不收获冒烟的种植器", "quest_planters_ignore_smoking", false, {
			ShowIf = { Id = "quest_planters" },
		}),

ab.Switch("熊任务优先", "quest_bear_priority", false),
		ab.Button("配置熊优先级", "quest_bear_priority_open"),
	}, { Right = true, Enabled_D = true }),

ab.Folder("主线任务开关", {
		ab.Switch("自动完成 Bee Bear 任务", "quest_beebear", false, { ShowIf = { Id = ae } }),
		ab.Switch("自动完成软糖熊任务", "quest_gummybear", false, { ShowIf = { Id = ae } }),

ab.Switch("自动完成黑熊任务", "quest_blackbear", false),
		ab.Switch("自动完成熊妈妈任务", "quest_motherbear", false),
		ab.Switch("自动完成 Panda Bear 任务", "quest_pandabear", false),
		ab.Switch("自动完成科学熊任务", "quest_sciencebear", false),
		ab.Switch("自动完成 Dapper Bear 任务", "quest_dapperbear", false),
		ab.Switch("自动完成 Onett 任务", "quest_onett", false),
		ab.Switch("自动完成灵魂熊任务", "quest_spiritbear", false),
	}),

ab.Folder("可重复任务开关", {
		ab.Switch("自动完成黑熊任务", "quest_blackbear2", false),
		ab.Switch("自动完成棕熊任务", "quest_brownbear", false),
		ab.Switch("自动完成 Bucko Bee 任务", "quest_buckobee", false),
		ab.Switch("自动完成 Riley Bee 任务", "quest_rileybee", false),
		ab.Switch("自动完成 Honey Bee 任务", "quest_honeybee", false),
		ab.Switch("自动完成北极熊任务", "quest_polarbear", false),
	}),

ab.Folder("喂食设置", {
		ab.Switch("喂食蜜蜂", "quest_feed_bees", false),
		ab.Switch("升级蜜蜂", "quest_level_bees", false),
		ab.Switch("购买零食用于升级", "quest_treats", false),
		ab.Switch("使用皇家果冻", "quest_rj", false),

ab.Dropdown("允许使用皇家果冻的蜜蜂", "quest_rj_bee_bl", {
			"BasicBee",
			"BomberBee",
			"BraveBee",
			"BumbleBee",
			"CoolBee",
			"HastyBee",
			"LookerBee",
			"RadBee",
			"RascalBee",
			"StubbornBee",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true }),
})
end a.a1=function()local ab=a.cache.a1 if not ab then ab={c=aa()}a.cache.a1=ab end return ab.c end end do local function aa()return {
	"Comforting",
	"Motivating",
	"Satisfying",
	"Refreshing",
	"Invigorating",
}
end a.a2=function()local ab=a.cache.a2 if not ab then ab={c=aa()}a.cache.a2=ab end return ab.c end end do local function aa()
return {
	"Paper Planter",
	"Ticket Planter",
	"Sticker Planter",
	"Festive Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}
end a.a3=function()local ab=a.cache.a3 if not ab then ab={c=aa()}a.cache.a3=ab end return ab.c end end do local function aa()
return {
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"Petal Planter",
}
end a.a4=function()local ab=a.cache.a4 if not ab then ab={c=aa()}a.cache.a4=ab end return ab.c end end do local function aa()a.b()

const ac = a.at()
const ad = a.q()
const ae = a.au()

const af = a.a2()
const ag = a.a3()
const ah = a.a4()

const ai = { "None" }
for aj, ak in ag do
	table.insert(ai, ak)
end

const function aj(ak, al, am)
	if am then
		return ac.Dropdown(ak, al, nil, "Dandelion 田地", { Field = true, Width = 250, Values = ad.List })
	end

return ac.Dropdown(ak, al, nil, "None", { Field = true, Start = "None", Width = 250, Values = ad.List })
end

const function ak(al)
	local am = `planters_manual_planter{al}_`
	local an= {
		ac.Switch("自动收获", am .. "harvest", false),
		ac.Switch("自动种植", am .. "plant", false),
	}

if al == 1 then
		table.insert(an, ac.Switch("在田地中采集", "planters_manual_farm_field", false))
	end

table.insert(an, ac.Switch("不收获冒烟的种植器", am .. "ignore_smoking", false))
	table.insert(
		an,
		ac.Dropdown("种植器", am .. "planter", ag, "Plastic 种植器", { Planter = true, Width = 250 })
	)

for ao = 1, 4 do
		table.insert(
			an,
			aj(`田地 {ao}`, am .. "field" .. ao, ao == 1)
		)
	end

table.insert(an, ac.Switch("按百分比收获", am .. "harvest_at_percentage", true))
	table.insert(an, ac.Slider("收获时机", am .. "harvest_at", 1, 100, 100))
	table.insert(an, ac.Switch("按时间收获", am .. "harvest_after_time", false))
	table.insert(an, ac.Slider("收获时间（小时）", am .. "time_to_harvest", 1, 16, 4))

return ac.Folder(`种植器 {al}`, an, {
		ShowIf = { Id = "planters_method", Value = "Manual" },
	})
end

const function al(am)
	local an = `planters_cycles_cycle{am}_`
	local ao= {
		ac.Switch("按百分比收获", an .. "harvest_at_percentage", true),
		ac.Slider("收获时机", an .. "harvest_at", 1, 100, 100),
		ac.Switch("按时间收获", an .. "harvest_after_time", false),
		ac.Slider("收获时间（小时）", an .. "time_to_harvest", 1, 6, 2),
		ac.Switch("不收获冒烟的种植器", an .. "ignore_smoking", false),
	}

for b = 1, 3 do
		table.insert(ao, ac.Space(5))
		table.insert(ao, ac.Label(`种植器 {b}`))
		table.insert(
			ao,
			ac.Dropdown("种植器", an .. "planter" .. b, ai, "None", {
				Planter = true,
				Width = 250,
			})
		)
		table.insert(ao, aj("田地", an .. "field" .. b, true))
	end

return ac.Folder(`循环 {am}`, ao, {
		ShowIf = { Id = "planters_method", Value = "Cycles" },
	})
end

return ac.Tab("种植器", "rbxassetid://10747362748", {
	ac.Folder("种植器", {
		ac.Switch("自动种植器", "planters_enabled", false),
		ac.Dropdown("方式", "planters_method", { "Manual", "Nectar", "Cycles" }, "Manual", { Width = 250 }),
	}, { Enabled = true }),

ac.Folder("种植器计时", {
		ac.Label("种植器 1：0?", "planter_timer1"),
		ac.Label("种植器 2：0?", "planter_timer2"),
		ac.Label("种植器 3：0?", "planter_timer3"),
	}, { Right = true, Enabled_D = true }),

ac.Folder(
		"花蜜",
		(function()
			local am= {
				ac.Switch("在田地中采集", "planters_nectar_farm_field", false),
				ac.Switch("不收获冒烟的种植器", "planters_nectar_ignore_smoking", false),
				ac.Switch("忽略田地退化", "planters_nectar_ignore_field_degradation", true),
				ac.Dropdown("预设", "planters_nectar_preset", { "Blue", "Red", "White", "Custom" }, "Custom", {
					Width = 250,
				}),
				ac.Dropdown("允许的种植器", "planters_nectar_allowed_planters", ag, nil, {
					Planter = true,
					Multiple = true,
					Width = 250,
				}),
				ac.Dropdown("允许的田地", "planters_nectar_fields_bl", ad.AllFields, nil, {
					Field = true,
					Multiple = true,
					Blacklist = true,
					Width = 250,
				}),
				ac.Switch("按百分比收获", "planters_nectar_harvest_at_percentage", false),
				ac.Slider("收获时机", "planters_nectar_harvest_at", 1, 100, 100),
				ac.Switch("按时间收获", "planters_nectar_harvest_after_time", true),
				ac.Slider("收获时间（小时）", "planters_nectar_time_to_harvest", 1, 6, 2),
			}

for an, ao in af do
				local b = string.lower(ao)
				table.insert(am, ac.Switch(`采集 {ae.Option(ao)} 花蜜`, `planters_nectar_{b}`, false))
				table.insert(am, ac.Slider("优先级", `planters_nectar_{b}_p`, 1, 5, an))
				table.insert(am, ac.Slider("最小值（小时）", `planters_nectar_{b}_min`, 1, 24, 16))
			end

table.insert(am, ac.Label"优先级 1 最重要")
			return am
		end)(),
		{
			ShowIf = { Id = "planters_method", Value = "花蜜" },
			Enabled_D = true,
		}
	),

ac.Folder("月度奖励", {
		ac.Label"此功能尚未完成",
		ac.Switch("自动月度奖励", "planters_rewards_enabled", false),
		ac.Switch("采集漩涡蜡", "planters_rewards_swirled", false),
		ac.Dropdown("漩涡蜡种植器", "planters_rewards_swirled_p", ah, nil, {
			Planter = true,
			Multiple = true,
		}),
		ac.Switch("采集腐蚀蜡", "planters_rewards_caustic", false),
		ac.Dropdown("腐蚀蜡种植器", "planters_rewards_caustic_p", ah, nil, {
			Planter = true,
			Multiple = true,
		}),
		ac.Button("配置奖励", "planters_rewards_open"),
		ac.Button("打印计时", "planters_rewards_print_timers"),
	}, { Right = true, Enabled_D = true }),

ak(1),
	ak(2),
	ak(3),
	al(1),
	al(2),
	al(3),
	al(4),
	al(5),
})
end a.a5=function()local ab=a.cache.a5 if not ab then ab={c=aa()}a.cache.a5=ab end return ab.c end end do local function aa()
const ab = a.at()
const ac = a.q()
const ad = a.a2()
const ae = a.d()
.IsBeesmas

return ab.Tab("玩具", "rbxassetid://10747361919", {
	ab.NavBar("玩具", {
		ab.Folder("玩具", {
			ab.Switch("自动使用玩具", "toys_enabled", false),
			ab.Switch("自动蜂蜜风暴", "honeystorm", false),
			ab.Switch("自动财富时钟", "wealth_clock", false),
			ab.Switch("自动幼苗召唤器", "sprout_summoner", false),
			ab.Switch("自动流星雨", "meteor", false, { Cannon = true }),
		}, { Enabled = true }),

ab.Folder("发放器", {
			ab.Switch("自动蓝莓发放器", "dispenser_blueberry", false, { Group = true }),
			ab.Switch("自动蜂蜜发放器", "dispenser_honey", false, { Group = true }),
			ab.Switch("自动草莓发放器", "dispenser_strawberry", false, { Group = true }),
			ab.Switch("自动零食发放器", "dispenser_treat", false, { Group = true }),
			ab.Switch("自动椰子发放器", "dispenser_coconut", false),
			ab.Switch("自动蚂蚁通行证发放器", "dispenser_antpass", false),
			ab.Switch("自动 Robo 通行证发放器", "dispenser_robopass", false),
			ab.Switch("自动皇家果冻发放器", "dispenser_royaljelly", false, { Cannon = true }),
			ab.Switch("自动胶水发放器", "dispenser_glue", false),
		}, { Right = true, Enabled_D = true }),

ab.Folder("圣诞活动", {
			ab.Switch("自动圣诞盛宴", "beesmas_feast", false, { ShowIf = { Id = ae } }),
			ab.Switch("自动蜡烛", "candles", false),
			ab.Switch("自动姜饼屋", "gingerbread_house", false),
			ab.Switch("自动 Onett 瓶盖画", "onett_lid_art", false),
			ab.Switch("自动茶炊", "samovar", false),
			ab.Switch("自动袜子", "stockings", false),
			ab.Switch("自动造雪机", "snow_machine", false),
			ab.Button("检查姜饼屋", "check_gingerbread_house"),
		}, { Right = true }),

ab.Folder("记忆配对", {
			ab.Switch("自动记忆配对", "memorymatch_basic", false),
			ab.Switch("自动超级记忆配对", "memorymatch_mega", false),
			ab.Switch("自动夜间记忆配对", "memorymatch_night", false),
			ab.Switch("自动极限记忆配对", "memorymatch_extreme", false),
			ab.Switch("自动冬季记忆配对", "memorymatch_winter", false, { ShowIf = { Id = ae } }),
			ab.Button("配置物品黑名单", "memorymatch_bl_open"),
		}),

ab.Folder("软糖信标", {
			ab.Switch("自动软糖信标", "gummy_beacon", false),
			ab.Switch("自动激活", "gummy_beacon_activate", false),
			ab.Dropdown("允许的田地", "gummy_beacon_fields_bl", nil, {}, {
				Field = true,
				Multiple = true,
				Blacklist = true,
				Values = ac.List,
			}),
		}, { Right = true }),
	}),
	ab.NavBar("田地增益", {
		ab.Folder("增益道具", {
			ab.Switch("自动使用增益道具", "boosters_enabled", false),
			ab.Switch(
				"需要田地增益道具",
				"boosters_required",
				false,
				{ Tooltip = "使用其他增益道具前需要先使用田地增益道具" }
			),
			ab.Dropdown(
				"允许的田地",
				"boosters_fields_bl",
				nil,
				{},
				{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
			),
			ab.Dropdown("允许的增益道具", "boosters_allowed", {
				"Field Booster",
				"Blue Field Booster",
				"Red Field Booster",
				"Loaded Dice",
				"Smooth Dice",
				"Field Dice",
				"Glitter",
			}, nil, { Multiple = true }),

ab.Slider("采集所需最低田地增益", "boosters_min", 1, 4, 1),
			ab.Slider("目标田地增益", "boosters_wanted", 1, 4, 1),
			ab.Slider("剩余可摇骰子的最短时间", "boosters_dice_time", 0, 120, 90),
		}, { Enabled = true }),

ab.Folder("风之神殿", {
			ab.Switch("自动风之神殿", "windshrine", false),
			ab.Switch("采集风", "winds_farm", false),
			ab.Dropdown("允许的田地", "winds_fields_bl", nil, {}, {
				Field = true,
				Multiple = true,
				Blacklist = true,
				Values = ac.List,
			}),
			ab.TextBox("物品名称", "windshrine_item", "Gumdrops", { Width = 200 }),
			ab.TextBox("数量", "windshrine_amount", 1, { Width = 200, Number = true }),
			ab.Button("查看恩惠", "windshrine_check_favour"),
		}, { Right = true, Enabled_D = true }),
	}),
	ab.NavBar("物品", {
		ab.Folder("贴纸", {
			ab.Switch("自动贴纸堆叠器", "stacker", false),
			ab.Switch("无贴纸时使用票券", "stacker_tickets", true, {
				Indent = true,
				ShowIf = { Id = "stacker" },
			}),
			ab.Button("配置贴纸", "sticker_stacker_open"),

ab.Switch("自动丢弃贴纸", "stacker_discard", false, {
				Confirm = "永久丢弃在“配置贴纸（丢弃）”中已选但未放置的贴纸？",
			}),
			ab.Button("配置贴纸 (Discard)", "sticker_discard_open"),

ab.Switch("自动贴纸打印机", "printer", false),
			ab.Dropdown("蛋的种类", "printer_eggs", {
				"Basic Egg",
				"Silver Egg",
				"Gold Egg",
				"Diamond Egg",
				"Mythic Egg",
				"Star Egg",
				"Gifted Silver Egg",
				"Gifted Gold Egg",
				"Gifted Diamond Egg",
				"Gifted Mythic Egg",
			}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "printer" } }),
		}, { Enabled = true }),

ab.Folder("Dapper Bear 商店", {
			ab.Switch("自动购买蜜蜂装备", "dapper", false),
			ab.Slider("允许的槽位", "dapper_slots", 1, 5, 5),
			ab.Button("待购买的蜜蜂装备", "bqs_buy_open"),

ab.Switch("自动删除蜜蜂装备", "bq_del", false),
			ab.Button("配置删除", "bqs_del_open"),

ab.Switch("显示真实潜力", "bq_real_pot", false),
			ab.Switch("显示蜡预测", "bq_wax_predictor", false),
		}, { Right = true, Enabled_D = true }),
	}),

ab.NavBar("制作", {
		ab.Folder("材料", {
			ab.Switch("自动使用材料", "materials", false),
			ab.Button("配置材料", "materials_open"),
		}, { Enabled = true }),

ab.Folder("花蜜冷凝器", {
			ab.Switch("自动花蜜冷凝器", "condenser", false),
			ab.Dropdown("花蜜类型", "condenser_nectars", ad, nil, { Multiple = true }),
		}, { Right = true, Enabled_D = true }),

}),

})
end a.a6=function()local ab=a.cache.a6 if not ab then ab={c=aa()}a.cache.a6=ab end return ab.c end end do local function aa()
const ab = a.at()
const ac = a.q()

return ab.Tab("Robo Bear 挑战", "rbxassetid://113324128574355", {
	ab.Folder("Robo Bear 挑战", {
		ab.Switch("自动 Robo Bear 挑战", "rbc_enabled", false),
		ab.Dropdown("预设", "rbc_preset", {
			"Blue",
			"Red",
			"White",
		}, "Red"),
		ab.Dropdown("待购买的驱动器", "rbc_buy_drives", {
			"Blue",
			"Red",
			"White",
			"Glitched",
		}, nil, { Drives = true, Multiple = true }),
		ab.Switch("达到轮次时退出", "rbc_quit_at_round", false),
		ab.Switch(
			"达到轮次时禁用 Robo Bear 挑战",
			"rbc_disable_at_round",
			false,
			{ Tooltip = "适合想手动进行下一轮时使用" }
		),
		ab.Slider("最小轮次", "rbc_disable_at_round_min", 4, 25, 15),
		ab.Switch("自动购买 Robo 通行证", "rbc_buy_pass", false),
		ab.Slider("购买冷却（分钟）", "rbc_pass_cooldown", 0, 120, 0),
		ab.Switch("维持 10 层精准", "rbc_precise", false, { Remote = true }),
		ab.Slider("最小轮次（精准）", "rbc_precise_min", 1, 15, 5),
		ab.Switch("为数字蜜蜂重摇蜜蜂", "rbc_reroll_bees", false),
		ab.Slider("最大重摇次数（蜜蜂）", "rbc_reroll_bees_max", 0, 5, 2),
		ab.Switch("击杀金色齿轮割草机", "rbc_gold_cog", true),
		ab.Slider("最大轮次（金色齿轮）", "rbc_gold_cog_max", 1, 22, 6),
		ab.Switch("自动使用材料", "rbc_materials", false),
		ab.Button("配置材料（Robo Bear 挑战）", "rbc_materials_open"),
		ab.Button("配置蜜蜂优先级", "rbc_beepriority_open"),
	}, { Enabled = true }),

ab.Folder("玩具", {
		ab.Switch("自动使用增益道具", "rbc_boosters", false),
		ab.Switch("仅在 Robo Bear 挑战 中使用增益道具", "rbc_booster_srbc", false, { Indent = true }),
		ab.Slider("最小轮次（增益道具）", "rbc_boosters_round", 1, 25, 20),
		ab.Switch("自动贴纸堆叠器", "rbc_stacker", false),
		ab.Switch("仅在 Robo Bear 挑战 中使用堆叠器", "rbc_stacker_rbc", false, { Indent = true }),
		ab.Slider("最小轮次（堆叠器）", "rbc_stacker_round", 1, 25, 20),
	}, { Enabled_D = true }),

ab.Folder("任务设置", {
		ab.Dropdown(
			"最佳蓝色田地",
			"rbc_best_blue_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListBlue }
		),
		ab.Dropdown(
			"最佳红色田地",
			"rbc_best_red_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListRed }
		),
		ab.Dropdown(
			"最佳白色田地",
			"rbc_best_white_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListWhite }
		),
		ab.Dropdown("粘液方式", "rbc_goo_method", { "Passive", "Gumdrops" }, "Gumdrops"),
		ab.Switch("自动主页任务", "rbc_homepage", false),
		ab.Slider("最小等级（主页任务）", "rbc_homepage_min", 1, 10, 1),
		ab.Switch("选择最高齿轮任务", "rbc_highest_cog", false),
		ab.Switch("允许转化类任务", "rbc_cog_convert", false, { Indent = true }),
		ab.Slider("齿轮任务最大轮次", "rbc_cog_max_round", 1, 15, 9),

ab.Switch("蜂巢颜色不符时重摇", "rbc_reroll_quests", false),
		ab.Slider("重摇所需最小轮次", "rbc_reroll_quests_min", 4, 25, 10),
	}, { Right = true, Enabled_D = true }),

ab.Folder("升级设置", {
		ab.Switch("购买齿轮升级", "rbc_cog_upgrades", true),
		ab.Switch("购买后重摇", "rbc_reroll_upgrades", false),
		ab.Slider("最大重摇次数（升级）", "rbc_reroll_upgrades_max", 0, 5, 2),
		ab.Switch("购买自定义升级", "rbc_upgrades", false),
		ab.Button("配置升级", "rbc_upgrades_open"),
	}, { Right = true }),

ab.Folder("装备设置", {
		ab.Switch("自动装备面具", "rbc_mask", false),
		ab.Slider("最小轮次（面具）", "rbc_mask_min_round", 4, 25, 5),
		ab.Dropdown(
			"最佳蓝色面具",
			"rbc_blue_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Diamond Mask",
			{ Width = 250 }
		),
		ab.Dropdown(
			"最佳红色面具",
			"rbc_red_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Demon Mask",
			{ Width = 250 }
		),
		ab.Dropdown(
			"最佳白色面具",
			"rbc_white_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Gummy Mask",
			{ Width = 250 }
		),
		ab.Switch("自动装备工具", "rbc_tool", false),
		ab.Slider("最小轮次（工具）", "rbc_tool_min_round", 4, 25, 4),
		ab.Dropdown(
			"最佳蓝色工具",
			"rbc_blue_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Tide Popper",
			{ Width = 250 }
		),
		ab.Dropdown(
			"最佳红色工具",
			"rbc_red_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Dark Scythe",
			{ Width = 250 }
		),
		ab.Dropdown(
			"最佳白色工具",
			"rbc_white_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Gummyballer",
			{ Width = 250 }
		),
	}, { Right = true }),

ab.Folder("护符设置", {
		ab.Switch("自动齿轮护符", "amulet_cog", false),
		ab.Switch("自动保留旧护符", "amulet_cog_old", false),
		ab.Button("配置护符（齿轮）", "amulet_cog_open"),
	}, { Right = true }),
})
end a.a7=function()local ab=a.cache.a7 if not ab then ab={c=aa()}a.cache.a7=ab end return ab.c end end do local function aa()
const ab = a.at()

return ab.Tab("Webhook", "rbxassetid://10723426722", {
	ab.Folder("Webhook", {
		ab.Switch("启用 Webhook", "webhook", false),
		ab.TextBox("Webhook 地址", "webhook_url", ""),
		ab.Slider("Webhook 间隔（分钟）", "webhook_interval", 1, 60, 5),
		ab.Button("发送测试", "webhook_test"),
	}, { Enabled = true }),

ab.Folder("Webhook 设置", {
		ab.Switch("发送气球花粉", "webhook_balloon", true),
		ab.Switch("发送花蜜", "webhook_nectars", true),
		ab.Switch("发送种植器", "webhook_planters", true),
		ab.Switch("发送物品", "webhook_items", true),
		ab.Switch("发送控制台", "webhook_console", false),
		ab.Switch("发送任务完成", "webhook_quest_done", false),
		ab.Switch("发送贴纸", "webhook_stickers", false),
		ab.Switch("发送蜜蜂装备", "webhook_beequips", false),
		ab.Switch("发送数字蜜蜂驱动器", "webhook_drives", true),
		ab.Switch("发送树桩蜗牛血量", "webhook_snail", true),
		ab.Switch("仅战斗时", "webhook_snail_fighting", false, {
			Indent = true,
			ShowIf = { Id = "webhook_snail" },
		}),
		ab.Switch("发送突击小鸡血量", "webhook_commando", true),
		ab.Switch("仅战斗时", "webhook_commando_fighting", false, {
			Indent = true,
			ShowIf = { Id = "webhook_commando" },
		}),
		ab.Switch("发送 Dapper Bear 商店", "webhook_dappershop", true),
		ab.Switch("发送断开连接通知", "webhook_disconnect", false),
		ab.TextBox("断开连接 Ping ID", "webhook_disconnect_id", "", {
			Indent = true,
			ShowIf = { Id = "webhook_disconnect" },
		}),
	}, { Right = true, Enabled_D = true }),

ab.Folder("图表设置", {
		ab.Switch("已启用", "webhook_graph", false),
		ab.TextBox("Webhook 地址", "webhook_graph_url", ""),
		ab.Button("发送测试（图表）", "webhook_graph_test"),
	}),

ab.Folder("仪表盘", {
		ab.Switch("启用仪表盘", "dashboard", false),
		ab.TextBox("API 密钥", "dashboard_key", ""),
		ab.Button("复制链接", "dashboard_copy"),
	}),
})
end a.a8=function()local ab=a.cache.a8 if not ab then ab={c=aa()}a.cache.a8=ab end return ab.c end end do local function aa()
const ab = a.at()
const ac = a.ab()

return ab.Tab("设置", ac.SettingsIcon, {
	ab.Folder("移动", {
		ab.Switch("使用红色大炮", "cannon", false),
		ab.Switch("使用跳跃捷径", "jump_shortcuts", false),
		ab.Switch("使用滑翔翼", "glider", false),
	}, { Enabled = true }),

ab.Folder("设置", {
		ab.Switch("匿名模式", "anonymous", false, {
			Tooltip = "在蜂巢和警报中隐藏名称（仅客户端）",
		}),
		ab.Switch("启用 WebSocket", "enable_websocket", true, {
			Confirm = "这将禁用跟随其他 Atlas 玩家时的图表和实时田地更新。",
			ConfirmOn = "Disable",
		}),
		ab.Button("打开更新日志", "changelogs_open"),
	}, { Enabled_D = true }),

ab.Folder("自动重新加入", {
		ab.Switch("自动重新加入", "auto_rejoin", false),
		ab.Switch("公共服务器回退", "auto_rejoin_public_fallback", true, {
			Tooltip = "私服不可用或无法重新加入原服务器时，自动加入公共服务器。",
		}),
		ab.TextBox("私服链接", "private_server_link", ""),
		ab.Button("加入私服", "private_server_join"),
	}, { Enabled_D = true }),

ab.Folder("用户界面", {
		ab.Switch("滑块文本框", "slider_text_boxes", false),
		ab.Switch("移动端切换按钮", "mobile_toggle", false),
		ab.Switch("启动时最小化", "start_minimized", false, { Indent = true, ShowIf = { Id = "mobile_toggle" } }),

ab.TextBox("窗口标题", "window_title", ""),
		ab.TextBox("窗口背景", "window_background", ""),
		ab.TextBox("窗口缩放", "window_scale", 1, { Number = true }),
		ab.ColorPicker("配置颜色", "color", `#{ac.OriginalColor:ToHex()}`),
	}, { Enabled_D = true }),

ab.Folder("防卡顿", {
		ab.Switch("隐藏代币", "hide_tokens", false),
		ab.Switch("仅隐藏蜂蜜代币", "hide_honey_tokens", false, {
			Indent = true,
			ShowIf = { Id = "hide_tokens" },
		}),

ab.Switch("隐藏特效", "hide_particles", false),
		ab.Dropdown("隐藏的特效", "hide_particles_bl", {
			"Precise Targets",
			"Flames",
			"Combo Coconuts",
			"Coconuts",
			"Lobs",
			"Bubbles",
			"Showers",
			"Star Saw",
			"Petals",
			"Triangulate",
		}, nil, { Multiple = true, Blacklist = true, Width = 250 }),

ab.Switch("隐藏复制代币", "hide_duped_tokens", false),
		ab.Switch("隐藏花簇", "hide_blooms", false),
		ab.Switch("隐藏印记", "hide_marks", false),
		ab.Switch("销毁蜜蜂", "hide_bees", false),
		ab.Switch("销毁花朵", "hide_flowers", false),
		ab.Switch("销毁气球", "hide_balloons", false),
		ab.Switch("销毁贴图", "hide_textures", false, {
			Confirm = "Turn this off and rejoin to restore textures. Press again within 4 秒 to confirm.",
			ConfirmOn = "Enable",
		}),
		ab.Switch("销毁装饰物", "hide_decorations", false, {
			Confirm = "Turn this off and rejoin to restore decorations. Press again within 4 秒 to confirm.",
			ConfirmOn = "Enable",
		}),
		ab.Switch("隐藏其他玩家", "hide_other_players", false),
		ab.Switch("隐藏游戏 UI", "hide_bss_ui", false),
		ab.Switch("防卡顿", "hide_main", false),
	}, { Right = true, Enabled_D = true }),
})
end a.a9=function()local ab=a.cache.a9 if not ab then ab={c=aa()}a.cache.a9=ab end return ab.c end end do local function aa()
const ab = a.at()
const ac = a.f()

const ad = a.ag()
const ae = a.ah()

return ab.Tab("配置", "rbxassetid://10747372167", {
	ab.Folder("配置", {
		ab.Label("已加载配置：?", "config_loaded"),
		ab.Dropdown("选择配置", "config_select", nil, nil, { Raw = true, Values = ae.ListConfigs }),
		ab.Button("加载配置", "config_load"),
		ab.Button("复制配置", "config_duplicate"),
		ab.Button("保存到配置", "config_save", {
			Confirm = function()
				return `再次按下以保存到 {ac.SelectedConfig}`
			end,
		}),
		ab.Button("删除配置", "config_delete", {
			Confirm = function()
				return `再次按下以删除 {ac.SelectedConfig}`
			end,
		}),
	}, { Enabled = true }),

ab.Folder("创建与重命名", {
		ab.TextBox("创建新配置", "config_create", nil, { Clear = true }),
		ab.TextBox("重命名选中的配置", "config_rename", nil, { Clear = true }),
	}, { Enabled = true }),

ab.Folder("自动加载", {
		ab.Label("自动加载档案：?", "profile_current"),
		ab.Dropdown("选择档案", "profile_select", nil, nil, { Raw = true, Values = ad.GetMap }),
		ab.TextBox("添加档案（用户名）", "profile_add", nil, { Clear = true }),
		ab.Button("为档案设置配置", "profile_set"),
		ab.Button("删除档案", "profile_delete", {
			Confirm = function()
				return `再次按下以删除 {ac.SelectedProfile.Username}`
			end,
		}),
	}, { Right = true, Enabled_D = true }),

ab.Folder("导入与导出", {
		ab.Label"以下内容不会保存/导入：",
		ab.Label"- Webhook 地址、仪表盘 API 密钥",
		ab.Label"- 贴纸丢弃与蜜蜂装备丢弃设置",
		ab.Button("导出配置到剪贴板", "config_export"),
		ab.Label"这将替换当前已加载的配置",
		ab.TextBox("导入配置", "config_import", nil, { Clear = true }),
	}, { Right = true, Enabled_D = true }),
})
end a.ba=function()local ab=a.cache.ba if not ab then ab={c=aa()}a.cache.ba=ab end return ab.c end end do local function aa()
return {
a.aY(),
a.aZ(),
a.a_(),
a.a1(),
a.a5(),
a.a6(),
a.a7(),
a.a8(),
a.a9(),
a.ba(),
nil,
}
end a.bb=function()local ab=a.cache.bb if not ab then ab={c=aa()}a.cache.bb=ab end return ab.c end end do local function aa()
return "Atlas 简体中文版 v1.3.0"
end a.bc=function()local ab=a.cache.bc if not ab then ab={c=aa()}a.cache.bc=ab end return ab.c end end do local function aa()
const ab = a.ab()

const ac = Color3.fromRGB(44, 47, 61)
const ad = 8

const function ae(af, ag, ah, ai)
const aj = Instance.new"TextLabel"
aj.Name = ag
	aj.BackgroundTransparency = 1
	aj.Font = ah
	aj.TextColor3 = Color3.new(1, 1, 1)
	aj.TextSize = ai
	aj.TextXAlignment = Enum.TextXAlignment.Left
	aj.TextYAlignment = Enum.TextYAlignment.Top
	aj.Text = ""
	aj.Parent = af
	return aj
end

const function af(ag, ah, ai)
const aj = Instance.new"Frame"
aj.Name = ah
	aj.BackgroundTransparency = 1
	aj.BorderSizePixel = 0
	aj.Size = UDim2.new(1, 0, 0, ai)
	aj.Parent = ag
	return aj
end

local ag
const function ah()
	if not ag then
		const ai = Instance.new"Frame"
ag = ai

ai.Active = true
		ai.AutomaticSize = Enum.AutomaticSize.Y
		ai.BackgroundTransparency = 0.05
		ai.BorderSizePixel = 0
		ai.Size = UDim2.fromScale(1, 0)
		ab.AddCorner(ai, 10)
		ab.AddPadding(ai, { Top = 14, Bottom = 14, Left = 14, Right = 14 })
		ab.AddListLayout(ai, 8)

const aj = af(ai, "Message", 0)
		aj.AutomaticSize = Enum.AutomaticSize.Y
		ab.AddListLayout(aj, 3)

const ak = af(aj, "Header", 18)
		ak.AutomaticSize = Enum.AutomaticSize.Y

const al = ae(ak, "Title", Enum.Font.GothamBold, 14)
		al.AutomaticSize = Enum.AutomaticSize.Y
		al.Size = UDim2.fromScale(1, 0)
		al.TextWrapped = true

const am = ae(ak, "Countdown", Enum.Font.GothamMedium, 11)
		am.AnchorPoint = Vector2.new(1, 0)
		am.TextXAlignment = Enum.TextXAlignment.Right
		am.TextYAlignment = Enum.TextYAlignment.Center
		am.Position = UDim2.new(1, -20, 0, -3)
		am.Size = UDim2.fromOffset(56, 18)

const an = Instance.new"ImageButton"
an.AnchorPoint = Vector2.new(1, 0)
		an.BackgroundTransparency = 1
		an.Image = ab.Indicator
		an.Rotation = 90
		an.Position = UDim2.fromScale(1, 0)
		an.Size = UDim2.fromOffset(16, 16)
		an.Parent = ak

const ao = ae(aj, "Description", Enum.Font.Gotham, 12)
		ao.AutomaticSize = Enum.AutomaticSize.Y
		ao.Size = UDim2.fromScale(1, 0)
		ao.TextWrapped = true

const b = af(ai, "Actions", 30)
		ab.AddListLayout(b, ad).FillDirection = Enum.FillDirection.Horizontal

const c = af(ai, "Progress", 3)
		c.BackgroundColor3 = ac
		c.BackgroundTransparency = 0
		ab.AddCorner(c, 2)

const d = af(c, "Fill", 3)
		d.BackgroundTransparency = 0
		ab.AddCorner(d, 2)
	end

const ai = ag

const aj = ai:Clone()
	ab.BindBackgroundColor(aj)
	return aj
end

const function ai(aj, ak, al)
const am = Instance.new"TextButton"
am.AutoButtonColor = true
	am.BackgroundColor3 = if ak == 1 then ab.OriginalColor else ac
	am.BorderSizePixel = 0
	am.Font = Enum.Font.GothamMedium
	am.TextColor3 = Color3.new(1, 1, 1)
	am.TextSize = 12
	am.Text = aj
	am.TextTruncate = Enum.TextTruncate.AtEnd

const an = ad * (al - 1)
	am.Size = UDim2.new(1 / al, -an / al, 1, 0)
	ab.AddCorner(am, 6)
	return am
end

return {
	CloneNotification = ah,
	CreateAction = ai,
}
end a.bd=function()local ab=a.cache.bd if not ab then ab={c=aa()}a.cache.bd=ab end return ab.c end end do local function aa()
const ab = a.bd()
const ac = a.a()
.RunService
const ad = a.ab()

const ae = {
	info = ad.OriginalColor,
	success = Color3.fromRGB(94, 196, 139),
	warning = Color3.fromRGB(240, 177, 79),
	error = Color3.fromRGB(234, 107, 112),
}

return function(af)
const ag = Instance.new"Frame"
ag.AnchorPoint = Vector2.new(0, 1)
	ag.BackgroundTransparency = 1
	ag.Position = UDim2.new(0, 12, 1, -12)
	ag.Size = UDim2.new(1, -24, 1, -24)
	ag.Parent = af

const ah = Instance.new"UISizeConstraint"
ah.MaxSize = Vector2.new(390, math.huge)
	ah.Parent = ag

const ai = Instance.new"UIListLayout"
ai.VerticalAlignment = Enum.VerticalAlignment.Bottom
	ai.HorizontalAlignment = Enum.HorizontalAlignment.Left
	ai.SortOrder = Enum.SortOrder.LayoutOrder
	ai.Padding = UDim.new(0, 8)
	ai.Parent = ag

const function aj(ak, al, am)
const an = ab.CloneNotification()
		const ao = an.Progress
		const b = ao.Fill

const c = (am and am.Type) or "info"
		b.BackgroundColor3 = ae[c] or ae.info

const d = if am then am.Actions else nil
		const e = if d then #d else 0
		an.Actions.Visible = e > 0

const f = (am and am.Duration) or 4
		const g = not (am and am.Persistent) and f > 0 and f < math.huge
		ao.Visible = g

const h = an.Message
		h.Description.Text = al
		h.Description.Visible = al ~= ""

const i = h.Header
		i.Title.Text = ak
		i.Title.Size = UDim2.new(1, if g then -84 else -23, 0, 18)
		i.Countdown.Visible = g

const function j()
			if an.Parent then
				an:Destroy()
			end
		end

if d then
			for k, l in d do
				const m = ab.CreateAction(l.Text, k, e)
				m.Parent = an.Actions

m.Activated:Once(function()
					j()
					const n, o = pcall(l.Callback)

if not n then
						aj("操作失败", `通知操作失败：{o}`, { Type = "error" })
					end
				end)
			end
		end

if g then
			const k = os.clock() + f
			local l = math.ceil(f)
			i.Countdown.Text = `{l} 秒`

const m = ac.Heartbeat:Connect(function()
				const m = k - os.clock()
				if m <= 0 then
					j()
					return
				end

b.Size = UDim2.fromScale(m / f, 1)
				const n = math.ceil(m)

if n ~= l then
					l = n
					i.Countdown.Text = `{l} 秒`
				end
			end)

an.Destroying:Once(function()
				m:Disconnect()
			end)
		end

i.ImageButton.Activated:Once(j)
		an.Parent = ag
		return j
	end

return aj
end
end a.be=function()local ab=a.cache.be if not ab then ab={c=aa()}a.cache.be=ab end return ab.c end end do local function aa()
const ab = a.ab()
const ac = a.al()

local ad

const function ae(af, ag, ah, ai)
const aj = ac(af, ag, UDim2.fromOffset(ah, 2))
	aj.Name = ag .. "Button"
	aj.BackgroundTransparency = 0
	aj.Size = UDim2.fromOffset(ai or 60, 20)
	return aj
end

const function af()
	const ag = Instance.new"Frame"
ag.Active = true
	ab.BindBackgroundColor(ag)
	ag.BackgroundTransparency = 0.05
	ag.BorderSizePixel = 0
	ag.ClipsDescendants = true
	ag.Visible = false
	ab.AddCorner(ag, 5)

const ah = Instance.new"Frame"
ah.Name = "Controls"
	ah.BackgroundTransparency = 1
	ah.Position = UDim2.fromOffset(5, 29)
	ah.Size = UDim2.new(1, -10, 0, 24)
	ah.Parent = ag

const ai = Instance.new"ScrollingFrame"
ai.AutomaticCanvasSize = Enum.AutomaticSize.XY
	ai.BackgroundTransparency = 1
	ai.BorderSizePixel = 0
	ai.CanvasSize = UDim2.new()
	ai.ElasticBehavior = Enum.ElasticBehavior.Never
	ai.ScrollBarThickness = 6
	ai.ScrollingDirection = Enum.ScrollingDirection.XY
	ai.Position = UDim2.fromOffset(5, 58)
	ai.Size = UDim2.new(1, -10, 1, -63)
	const aj = ab.AddListLayout(ai, 4)
	ai.Parent = ag

return {
		Main = ag,
		Box = ai,
		Layout = aj,
		CopyButton = ae(ah, "复制", 0),
		ClearButton = ae(ah, "清空", 64),
		FilterButton = ae(ah, "仅警告/错误", 128, 90),
	}
end

const function ag()

const ah = ad
	if ah then return ah:Clone() end

const ai = Instance.new"TextLabel"
ai.AutomaticSize = Enum.AutomaticSize.X
	ai.BackgroundTransparency = 1
	ai.Font = Enum.Font.Ubuntu
	ai.RichText = true
	ai.TextSize = 14
	ai.TextXAlignment = Enum.TextXAlignment.Left
	ai.Size = UDim2.fromOffset(0, 15)

ad = ai
	return ai:Clone()
end

return {
	CreateConsole = af,
	CloneLogLabel = ag,
}
end a.bf=function()local ab=a.cache.bf if not ab then ab={c=aa()}a.cache.bf=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.i().State
const ad = a.a()
.HttpService

const ae = a.ac()
const af = ae.Req
const ag = ae.GetUrl

const function ah()
return ab.Active and ac.webhook and ac.webhook_url ~= ""
end

const function ai(aj, ak)
return {
		author = { name = aj, icon_url = ag"icon.png"},
		description = ak,
	}
end

const function aj(ak, al, am)
const an = ad:JSONEncode{
		username = "Atlas BSS",
		avatar_url = ag"icon.png",
		content = am,
		embeds = ak,
	}

local ao = "application/json"
	local b = an

if al then
		ao = "multipart/form-data; boundary=boundary"
		b = '--boundary\nContent-Disposition: form-data; name="payload_json"\n\n'
			.. an
			.. "\n"
			.. '--boundary\nContent-Disposition: form-data; name="file[0]"; filename="image.png"\n'
			.. "Content-Type: image/png\n\n"
			.. al
			.. "\n--boundary--"
	end

return af({
		Method = "POST",
		Url = ac.webhook_url,
		Headers = { ["Content-Type"] = ao },
		Body = b,
	}, "发送 Webhook 失败：") ~= nil
end

const function ak(al, am)
return aj{ ai(al, am) }
end

return {
	CanSend = ah,
	CreateEmbed = ai,
	Post = aj,
	SendEmbed = ak,
}
end a.bg=function()local ab=a.cache.bg if not ab then ab={c=aa()}a.cache.bg=ab end return ab.c end end do local function aa()

local ab = { spaces = 4, highlighting = true }
local ac = clonefunction
local ad = string
local ae = game
local af = ac(ad.sub)
local ag = ac(ad.format)
local ah = ac(ad.rep)
local ai = ac(ad.byte)
local aj = ac(ad.match)
local ak = ac(ae.GetFullName)
local al = ac(debug.getinfo)
local am = math.huge
local an = ac(typeof)
local ao = ac(pairs)
local b = ac(assert)
local c = ac(tostring)
local d = ac(table.concat)
local e = ac(getmetatable)
local f = ac(rawget)
local g = ac(rawset)
local h = ah(" ", ab.spaces or 4)
local i

local j = {
	Axes = true,
	BrickColor = true,
	CatalogSearchParams = true,
	CFrame = true,
	Color3 = true,
	ColorSequence = true,
	ColorSequenceKeypoint = true,
	DateTime = true,
	DockWidgetPluginGuiInfo = true,
	Enum = true,
	Faces = true,
	Instance = true,
	NumberRange = true,
	NumberSequence = true,
	NumberSequenceKeypoint = true,
	OverlapParams = true,
	PathWaypoint = true,
	PhysicalProperties = true,
	Random = true,
	Ray = true,
	RaycastParams = true,
	RaycastResult = true,
	Rect = true,
	Region3 = true,
	Region3int16 = true,
	TweenInfo = true,
	UDim = true,
	UDim2 = true,
	Vector2 = true,
	Vector2int16 = true,
	Vector3 = true,
	Vector3int16 = true,
}

local function k(l)
	local m, n, o = e(l)
	if not m or an(m) ~= "table" then
		return c(l)
	end

o = f(m, "__tostring")
	g(m, "__tostring", nil)
	n = c(l)
	g(m, "__tostring", o)
	return n
end

local function l(...)
	local m = {}

for n, o in ao{ ... }do
		local p = an(o)
		local q = #m + 1
		if p == "string" then
			m[q] = ag('<font color="#00ff00">"%s"</font>', o)
		elseif p == "table" then
			m[q] = i(o, 0)
		else
			m[q] = k(o)
		end
	end

return d(m, ", ")
end

local function m(n)
	if al then
		local o = al(n)
		local p = {}

if o.nparams then
			for q = 1, o.nparams do
				p[q] = ag("p%d", q)
			end
			if o.isvararg then
				p[#p + 1] = "..."
			end
		end

return ag(
			'function (%s) --[[ Function Name: "%s" ]] end',
			d(p, ", "),
			o.namewhat or o.name or ""
		)
	end
	return "function () end"
end

local function n(o)
	local p = 1
	local q = {}
	while p <= #o do
		local r = af(o, p, p)
		if r == "\n" then
			q[p] = "\\n"
		elseif r == "\t" then
			q[p] = "\\t"
		elseif r == '"' then
			q[p] = '\\"'
		else
			local s = ai(r)
			if s < 32 or s > 126 then
				q[p] = ag("\\%d", s)
			else
				q[p] = r
			end
		end
		p = p + 1
	end
	return d(q)
end

local function o(p)
	if p == am then
		return "math.huge"
	elseif p == -am then
		return "-math.huge"
	end
	return k(p)
end

local function p(q, r)
	local s = an(q)
	local t = q

if s == "string" then
		if aj(q, "[^_%a%d]+") then
			t =
				ag(ab.highlighting and '<font color="#00ff00">"%s"</font>' or '"%s"', n(q))
		else
			return q
		end
	elseif s == "table" then
		r = r + 1
		t = i(q, r)
	elseif s == "number" or s == "boolean" then
		if ab.highlighting then
			t = ag('<font color="#ffff00">%s</font>', o(q))
		else
			t = o(q)
		end
	elseif s == "function" then
		t = m(q)
	elseif s == "Instance" then
		t = ak(q)
	else
		t = k(q)
	end

return ag("[%s]", t)
end

i = function(q, r, s)
	s = s or {}

if s[q] then
		return ag('"%s -- recursive table"', k(q))
	end

s[q] = true
	r = r or 0

local t = {}
	local u = ah(h, r)
	local v = ah(h, r + 1)

local w = 0
	for x, y in ao(q) do
		local z = w + 1 ~= x
		local A = ag(z and "%s = " or "", p(x, r))
		local B = an(y)
		local C = #t + 1

if B == "string" then
			t[C] = ag(
				ab.highlighting and '%s%s<font color="#00ff00">"%s"</font>,\n' or '%s%s"%s",\n',
				v,
				A,
				n(y)
			)
		elseif B == "number" or B == "boolean" then
			t[C] = ag(
				ab.highlighting and '%s%s<font color="#ffff00">%s</font>,\n' or "%s%s%s,\n",
				v,
				A,
				o(y)
			)
		elseif B == "table" then
			t[C] =
				ag("%s%s%s,\n", v, A, i(y, r + 1, s))
		elseif B == "userdata" then
			t[C] = ag("%s%s newproxy(),\n", v, A)
		elseif B == "function" then
			t[C] = ag("%s%s%s,\n", v, A, m(y))
		elseif B == "Instance" then
			t[C] = ag("%s%s%s,\n", v, A, ak(y))
		elseif j[B] then
			t[C] = ag("%s%s%s.new(%s),\n", v, A, B, k(y))
		else
			t[C] = ag('%s%s"%s",\n', v, A, k(y))
		end

w = w + 1
	end

local x = t[#t]
	if x then
		t[#t] = `{af(x, 0, -3)}\n`
	end

if w > 0 then
		if r < 1 then
			return ag("{\n%s}", d(t))
		else
			return ag("{\n%s%s}", d(t), u)
		end
	else
		return "{}"
	end
end

local q = {}

q.Serialize=function(r)
if an(r) ~= "table" then
		error"invalid argument #1 to 'Serialize' (table expected)"
end
	b(an(r) == "table", "")
	return i(r)
end

q.FormatArguments=function(...)
return l(...)
end

q.FormatString=function(r)
if an(r) ~= "string" then
		error"invalid argument #1 to 'FormatString' (string expected)"
end
	return n(r)
end

q.UpdateConfig=function(r)
b(an(r) == "table", "invalid argument #1 to 'UpdateConfig' (table expected)")
	ab.spaces = r.spaces or 4
	ab.highlighting = r.highlighting
	h = ah(" ", ab.spaces or 4)
end

return q
end a.bh=function()local ab=a.cache.bh if not ab then ab={c=aa()}a.cache.bh=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.i().State

const ad = a.a()
.RunService
const ae = a.bg()

const af = a.bh()
const ag = a.bf()

const ah = 30
const ai = Color3.new(1, 1, 1)
const aj = Color3.fromRGB(255, 230, 30)
const ak = Color3.fromRGB(255, 0, 0)
const al = Color3.fromRGB(200, 200, 255)
const am = "AtlasLogLevel"

const function an(ao)	local b = string.gsub(ao, '<font color="#00ff00">', "")
	b = string.gsub(b, '<font color="#ffff00">', "")
	b = string.gsub(b, "</font>", "")
	return b
end

const ao = 20
const b = 4000
const c= {}

const function d(e)
	if not ac.webhook_console or not ae.CanSend() then
		return
	end

table.insert(c, an(e))

if #c >= ao then
		const f = string.sub(table.concat(c, "\n"), 1, b)
		table.clear(c)
		task.spawn(ae.SendEmbed, `Atlas Console - {identifyexecutor()}`, `\`\`\`{f}\`\`\``)
	end
end

const function e(...)

const f = select("#", ...)
	if f == 1 then return tostring((...)) end

const g = table.create(f)

for h = 1, f do
		g[h] = tostring(select(h, ...))
	end

return table.concat(g, " ")
end

return function(f, g)
	const h= {}
	const i= {}

local j
local k
local l = false

const function m()
return table.remove(h) or ag.CloneLogLabel()
	end

local n = true
	local o = false

const function p()
return f.CanvasPosition.Y >= f.AbsoluteCanvasSize.Y - f.AbsoluteWindowSize.Y - 1
	end

f:GetPropertyChangedSignal"CanvasPosition":Connect(function()
		n = p()
	end)

const function q()
		if o then
			return
		end

o = true
		ad.Heartbeat:Once(function()
			o = false
			const r = math.max(0, g.AbsoluteContentSize.Y - f.AbsoluteWindowSize.Y)
			f.CanvasPosition = Vector2.new(f.CanvasPosition.X, r)
			n = true
		end)
	end

const function r()
return n or p()
	end

local s = false

const function t(u)
if not s then
			return true
		end

return u == "warn" or u == "error"
	end

const function u(v, w)
		v:SetAttribute(am, w)

if t(w) then
			v.Visible = true

if v.Parent ~= f then
				v.Parent = f
			end
		else
			v.Visible = false
			v.Parent = nil
		end
	end

const function v()
		for w, x in i do
			x.Parent = nil
			table.insert(h, x)
		end
		table.clear(i)

if j then
			j.Parent = nil
			table.insert(h, j)
			j = nil

k = nil
			l = false
		end
	end

const function w()
		const x = ab.Notify
const y = {}

for z, A in i do
			const B = A:GetAttribute(am)
			if type(B) == "string" and not t(B) then
				continue
			end
			table.insert(y, an(A.Text))
		end

if #y == 0 then
			x("控制台", "没有可复制的内容", { Type = "warning" })
			return
		end

const z, A = pcall(setclipboard, table.concat(y, "\n"))
		if z then
			x("控制台", "控制台输出已复制", { Type = "success" })
		else
			x("控制台", `复制失败：{A}`, { Type = "error" })
		end
	end

const function x(y, z, A)
		const B = r()
		local C = if #i == 0 then 1 else i[#i].LayoutOrder + 1

for D, E in y do
			const F = if #i == ah then table.remove(i, 1) else nil
			const G = F or m()

if F then
				d(F.Text)
			end

G.LayoutOrder = C
			C += 1

G.TextColor3 = z
			G.Text = E
			u(G, A)
			table.insert(i, G)
		end

if j then
			j.LayoutOrder = C
		end

if B then
			q()
		end
	end

const function y(z, A, B, ...)
		const C = `[{os.date"%X"}] [{A}] `
		const D = e(...):split"\n"
D[1] = C .. D[1]
		x(D, B, z)
	end

const function z(...)

const A = select("#", ...)
		if A == 0 then return end

const B = `[{os.date"%X"}] [Table] `
		const C= {}

for D = 1, A do
			const E = select(D, ...)
			const F = tostring(if type(E) == "table" then af.Serialize(E) else E)
			const G = F:split"\n"
G[1] = B .. G[1]

if #G >= ah then

table.move(G, #G - ah + 1, #G, 1, C)
			else
				const H = math.max(0, #C + #G - ah)
				const I = #C - H

if H > 0 then

table.move(C, H + 1, #C, 1)
				end

table.move(G, 1, #G, I + 1, C)
			end
		end

x(C, al, "table")
	end

const function A(B, ...)
		const C = e(...)
		if j and k == C then
			l = not B
			return
		end

if l and k then
			y("info", "信息", ai, k)
		end

const D = j or m()
		if not j then
			D.LayoutOrder = if #i == 0 then 1 else i[#i].LayoutOrder + 1
			D.TextColor3 = ai
			j = D
		end

D.Text = C
		l = not B
		k = C
		u(D, "info")

if r() then
			q()
		end
	end

const function B(C)
		if s == C then
			return
		end

s = C

for D, E in i do
			const F = E:GetAttribute(am)
			u(E, if type(F) == "string" then F else "info")
		end

if j then
			u(j, "info")
		end

if r() then
			q()
		end
	end

return {
		Clear = v,
		Copy = w,
		SetFilter = B,
		Log = function(...) y("info", "信息", ai, ...) end,
		Warn = function(...) y("warn", "警告", aj, ...) end,
		Error = function(...) y("error", "错误", ak, ...) end,
		Table = z,
		Status = A,
	}
end
end a.bi=function()local ab=a.cache.bi if not ab then ab={c=aa()}a.cache.bi=ab end return ab.c end end do local function aa()
const ab = a.ak()
const ac = a.bf()
const ad = a.bi()
const ae = a.ab()

const af = a.a()
const ag = af.GuiService
const ah = 8

return function(ai, aj)
const ak = ac.CreateConsole()
	const al = ak.Main

const function am()
const an = aj:FindFirstChildOfClass"UIScale"
return if an and an:IsA"UIScale"then an.Scale else 1
	end

const an = Vector2.new(450, aj.AbsoluteSize.Y / am())
	const ao = ab(al, "Atlas 控制台", ai, an, Vector2.new(300, 180))

const b = ad(ak.Box, ak.Layout)
	ak.CopyButton.Activated:Connect(b.Copy)
	ak.ClearButton.Activated:Connect(b.Clear)

local c = false
	const d = ak.FilterButton

const function e()
		d.TextColor3 = if c then Color3.fromRGB(255, 230, 30) else Color3.new(1, 1, 1)
		d.BackgroundColor3 = if c then ae.MainColor() else ae.ObjectColor
	end
	e()

d.Activated:Connect(function()
		c = not c
		b.SetFilter(c)
		e()
	end)

const function f()
		if al.Visible then
			al.Visible = false
		else
			const g = ao.SetSize(ao.GetExpandedSize().X, aj.AbsoluteSize.Y / am())
			const h = g.X

const i = ai.AbsoluteSize
			const j = aj.AbsolutePosition.X + aj.AbsoluteSize.X + ah
			const k = math.clamp(j, ah, math.max(ah, i.X - h - ah))

al.Position = UDim2.fromOffset(k, aj.AbsolutePosition.Y + ag:GetGuiInset().Y)
			al.Visible = true
		end
	end

const g= {
		Toggle = f,

Log = b.Log,
		Warn = b.Warn,
		Error = b.Error,
		Table = b.Table,
		Status = b.Status,
	}

al.Parent = ai
	return g
end
end a.bj=function()local ab=a.cache.bj if not ab then ab={c=aa()}a.cache.bj=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.a()
.TweenService

const ae = a.ab()
const af = ae.AddCorner
const ag = ae.AddPadding
const ah = ae.AddListLayout

const ai = 95
const aj = 30
const ak = 23

local al
local am

local an
local ao

const function b()
	if al then
		return al:Clone()
	end

const c = (Instance.new"TextButton")
c.AutoButtonColor = false
	c.BackgroundColor3 = Color3.new(1, 1, 1)
	c.BackgroundTransparency = 0.96
	c.BorderSizePixel = 0
	c.Text = ""
	c.Size = UDim2.new(1, 0, 0, 23)
	af(c, 4)

const d = Instance.new"ImageLabel"
d.BackgroundTransparency = 1
	d.Position = UDim2.fromOffset(6, 6)
	d.Size = UDim2.fromOffset(12, 12)
	d.Parent = c

const e = Instance.new"TextLabel"
e.BackgroundTransparency = 1
	e.Font = Enum.Font.GothamBold
	e.TextColor3 = Color3.fromRGB(237, 237, 237)
	e.TextSize = 11.5
	e.TextXAlignment = Enum.TextXAlignment.Left
	e.Position = UDim2.fromOffset(22, 0)
	e.Size = UDim2.new(1, -24, 1, 0)
	e.Parent = c

al = c
	return c:Clone()
end

const function c()
	if am then
		return am:Clone()
	end

const d = (Instance.new"ScrollingFrame")
d.AutomaticCanvasSize = Enum.AutomaticSize.Y
	d.BackgroundTransparency = 1
	d.BorderSizePixel = 0
	d.CanvasSize = UDim2.new()
	d.ScrollBarThickness = 5
	d.ScrollBarImageTransparency = 1
	d.ScrollingDirection = Enum.ScrollingDirection.Y
	d.VerticalScrollBarInset = Enum.ScrollBarInset.None
	d.Position = UDim2.fromOffset(ai, aj)
	d.Size = UDim2.new(1, -ai, 1, -aj)
	ag(d, { Bottom = 5 })

const e = Instance.new"Frame"
e.BackgroundTransparency = 1
	e.BorderSizePixel = 0
	e.Size = UDim2.new(1, -5, 1, 0)
	ah(e, 5)
	e.Parent = d

am = d
	return d:Clone()
end

const function d()
if an then
		return an:Clone()
	end

const e = Instance.new"Frame"
e.BackgroundTransparency = 1
	e.BorderSizePixel = 0
	e.ClipsDescendants = true
	e.Position = UDim2.fromOffset(ai, aj)
	e.Size = UDim2.new(1, -ai - 5, 0, ak)
	e.Visible = false
	ah(e, 4).FillDirection = Enum.FillDirection.Horizontal

an = e
	return e:Clone()
end

const function e()
if ao then
		return ao:Clone()
	end

const f = Instance.new"TextButton"
f.AutoButtonColor = false
	f.AutomaticSize = Enum.AutomaticSize.X
	f.BackgroundColor3 = ae.FolderColor
	f.BorderSizePixel = 0
	f.Font = Enum.Font.GothamBold
	f.TextColor3 = Color3.fromRGB(237, 237, 237)
	f.TextSize = 12
	f.Size = UDim2.fromOffset(0, ak)
	af(f, 4)
	ag(f, { Left = 9, Right = 9 })

ao = f
	return f:Clone()
end

const function f(g, h)

if not g.Parent then
		return
	end

ad:Create(g, ae.Tween16, {
		BackgroundTransparency = h,
	}):Play()
end

const function g(h, i, j)
	h.Visible = j
	h.Parent = if j then i else nil
end

return function(h, i, j, k, l)
	const m = b()
	m.TextLabel.Text = i
	m.ImageLabel.Image = j or ""
	m.Parent = h.TabButtons

const n = h.Tabs
	const o = #n + 1

const p = if l then d() else nil
	const q = if p then aj + ak + 4 else aj

if p then
		p.Parent = h.Main
	end

const r= {}
	const s= {}
	const t= {}
	local u

const v = c()
	v.Position = UDim2.fromOffset(ai, q)
	v.Size = UDim2.new(1, -ai, 1, -q)
	v.Visible = false
	local w

if k then
		const x = c()
		x.Visible = false
		w = x
	end

h.Main.Destroying:Once(function()
		v:Destroy()
		if w then
			w:Destroy()
		end
	end)

m.MouseEnter:Connect(function()
		const x = ac.SelectedTab
		if not x or x.Index ~= o then
			f(m, 0.9)
		end
	end)

m.MouseLeave:Connect(function()
		const x = ac.SelectedTab
		if not x or x.Index ~= o then
			f(m, 0.96)
		end
	end)

const function x(y)
		if not w then
			return
		end

const z = y == true
		const A = ai / 2
		v.Size = if z
			then UDim2.new(0.5, -A, 1, -q)
			else UDim2.new(1, -ai, 1, -q)

w.Position = UDim2.new(0.5, A, 0, q)
		w.Size = UDim2.new(0.5, -A, 1, -q)
		g(w, h.Main, v.Visible and z)

for B, C in r do
			C.SetLayout(z)
		end
	end

const function y(z)

if u == z then return end
		u = z

for A, B in t do
			const C = z == B
			B.Button.BackgroundColor3 = if C then ae.ObjectLightColor else ae.FolderColor
			B.Button.BackgroundTransparency = 0

for D, E in B.Folders do
				E.SetFiltered(not C)
			end
		end

v.CanvasPosition = Vector2.new()
		if w then
			w.CanvasPosition = Vector2.new()
		end
	end

const function z()
		for A, B in t do
			if B.Button.Visible then
				y(B)
				return
			end
		end

y(nil)
	end

const function A(B, C)
		const D = e()
		D.Text = B
		D.Parent = p

const E= { Button = D, Folders = C }
		table.insert(t, E)

D.MouseEnter:Connect(function()
			if u ~= E then
				ad:Create(D, ae.Tween16, {
					BackgroundColor3 = ae.ObjectLightColor,
					BackgroundTransparency = 0.3,
				}):Play()
			end
		end)

D.MouseLeave:Connect(function()
			if u ~= E then
				ad:Create(D, ae.Tween16, {
					BackgroundColor3 = ae.FolderColor,
					BackgroundTransparency = 0,
				}):Play()
			end
		end)

const function F()
			local G = false
			for H, I in C do
				if not I.IsHidden() then
					G = true
					break
				end
			end

D.Visible = G
			if (not G and u == E) or (G and not u) then
				z()
			end
		end

for G, H in C do
			s[H] = E
			H.SetFiltered(true)
			H.OnAvailabilityChanged(F)
		end
		F()

D.Activated:Connect(function()
			y(E)
		end)
	end

const function B(C)
		const D = s[C]

if D and not C.IsHidden() then
			y(D)
		end
	end

const function C(D)
		if p then
			p.Visible = D
		end

if w then
			g(w, h.Main, D and ac.Desktop == true)
		end

g(v, h.Main, D)
		f(m, if D then 0.85 else 0.96)
	end

const function D()
		const E = ac.SelectedTab
		x(ac.Desktop)

if E then
			if E.Index ~= o then
				const F = n[E.Index]

if F then
					F.SetVisible(false)
				end
			end

E.Name = i
			E.Index = o
		else
			ac.SelectedTab = {
				Name = i,
				Index = o,
			}
		end

C(true)
	end

if #n == 1 then D() end
	m.Activated:Connect(D)

const E= {
		Folders = r,
		Button = m,
		Left = v,
		Right = w,

AddNavGroup = A,
		SelectGroup = B,

SetVisible = C,
		SetLayout = x,
		Select = D,
	}

x(ac.Desktop)
	table.insert(n, E)
	return E
end
end a.bk=function()local ab=a.cache.bk if not ab then ab={c=aa()}a.cache.bk=ab end return ab.c end end do local function aa()
const ab = a.ab()
const ac = ab.AddCorner
const ad = ab.AddPadding
local ae

const function af(ag)
	const ah = Instance.new"TextBox"
ah.BackgroundColor3 = ab.ObjectColor
	ah.BorderSizePixel = 0
	ah.ClearTextOnFocus = false
	ah.Font = Enum.Font.GothamMedium
	ah.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
	ah.PlaceholderText = "搜索"
	ah.TextColor3 = Color3.fromRGB(200, 200, 200)
	ah.TextSize = 13
	ah.TextXAlignment = Enum.TextXAlignment.Left
	ah.Size = UDim2.new(1, -15, 0, 30)
	ac(ah, 4)
	ad(ah, { Left = 7 })
	ah.Parent = ag

const ai = Instance.new"TextLabel"
ai.BackgroundTransparency = 1
	ai.Font = Enum.Font.GothamMedium
	ai.TextColor3 = Color3.fromRGB(200, 200, 200)
	ai.TextSize = 13
	ai.TextXAlignment = Enum.TextXAlignment.Left
	ai.Text = "按名称或分组搜索设置。"
	ai.Size = UDim2.new(1, -15, 0, 16)
	ai.Parent = ag

return {
		TextBox = ah,
		TextLabel = ai,
	}
end

const function ag()
	if not ae then
		const ah = Instance.new"TextButton"
ah.AutoButtonColor = false
		ah.BackgroundColor3 = ab.FolderColor
		ah.BackgroundTransparency = 0
		ah.BorderSizePixel = 0
		ah.Text = ""
		ah.Size = UDim2.new(1, -15, 0, 48)
		ac(ah, 4)

const ai = Instance.new"UIStroke"
ai.Name = "SelectionOutline"
		ai.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		ai.Thickness = 2
		ai.Enabled = false
		ai.Parent = ah

const aj = Instance.new"TextLabel"
aj.Name = "Title"
		aj.BackgroundTransparency = 1
		aj.Font = Enum.Font.GothamMedium
		aj.TextColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextSize = 15
		aj.TextTruncate = Enum.TextTruncate.AtEnd
		aj.TextXAlignment = Enum.TextXAlignment.Left
		aj.Position = UDim2.fromOffset(10, 5)
		aj.Size = UDim2.new(1, -190, 0, 18)
		aj.Parent = ah

const ak = Instance.new"TextLabel"
ak.Name = "Path"
		ak.BackgroundTransparency = 1
		ak.Font = Enum.Font.Gotham
		ak.TextColor3 = Color3.fromRGB(165, 165, 165)
		ak.TextTransparency = 0.1
		ak.TextSize = 13
		ak.TextTruncate = Enum.TextTruncate.AtEnd
		ak.TextXAlignment = Enum.TextXAlignment.Left
		ak.Position = UDim2.fromOffset(10, 25)
		ak.Size = UDim2.new(1, -190, 0, 16)
		ak.Parent = ah

const al = Instance.new"TextLabel"
al.Name = "Value"
		al.BackgroundColor3 = ab.ObjectLightColor
		al.BorderSizePixel = 0
		al.Font = Enum.Font.GothamMedium
		al.TextColor3 = Color3.fromRGB(200, 200, 200)
		al.TextSize = 14
		al.TextTruncate = Enum.TextTruncate.AtEnd
		al.Position = UDim2.new(1, -182, 0.25, 0)
		al.Size = UDim2.new(0, 146, 0.5, 0)
		ac(al, 4)
		al.Parent = ah

const am = Instance.new"TextButton"
am.Name = "Back"
		am.AutoButtonColor = false
		am.BackgroundTransparency = 1
		am.Text = ""
		am.Position = UDim2.new(1, -26, 0.5, -8)
		am.Size = UDim2.fromOffset(16, 16)
		am.Parent = ah

for an = 1, 2 do
			const ao = Instance.new"Frame"
ao.Name = "Stroke"
			ao.AnchorPoint = Vector2.new(0.5, 0.5)
			ao.BackgroundColor3 = Color3.fromRGB(165, 170, 178)
			ao.BorderSizePixel = 0
			ao.Rotation = if an == 1 then 231 else 129
			ao.Position = UDim2.fromOffset(8, if an == 1 then 6 else 10)
			ao.Size = UDim2.fromOffset(6, 1)
			ao.Parent = am
		end

ae = ah
	end

return (ae

):Clone()
end

return {
	CreateContents = af,
	CloneResult = ag,
}
end a.bl=function()local ab=a.cache.bl if not ab then ab={c=aa()}a.cache.bl=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()

const ad = a.i()
const ae = a.au()
const af = ad.Values

const ag= {
	Button = "按钮",
	Switch = "开关",
	Dropdown = "下拉菜单",
	Slider = "滑块",
	TextBox = "输入框",
	ColorPicker = "颜色选择器",
}

const ah = a.a()
.UserInputService
const ai = a.e()

const aj = a.bk()
const ak = a.aB()

const al = a.ab()
const am = a.bl()

const an = 50

const function ao()
const b = ac.SelectedTab
	return b ~= nil and b.Name == "搜索"
end

return function(b)
const c = aj(b, "搜索")
	c.Button:Destroy()

const d = c.Left
	const e = ak(c, "搜索结果", d.Frame, nil, { Enabled = true })

const f = e.Box
	const g = am.CreateContents(f)
	const h = g.TextLabel
	const i = g.TextBox

const j= {}
	const k= {}
	local l= {}

local m
local n, o = "", 0
	local p = 0

const function q(r)
		const s = o
		o = r

if s ~= 0 then
			j[s].SelectionOutline.Enabled = false
		end

if r ~= 0 then
			const t = j[r]
			t.SelectionOutline.Color = al.MainColor()
			t.SelectionOutline.Enabled = true

const u = d.AbsoluteWindowSize.Y
			const v = t.AbsolutePosition.Y - d.AbsolutePosition.Y
			const w = v + t.AbsoluteSize.Y

if v < 0 or w > u then
				const x = if v < 0 or t.AbsoluteSize.Y >= u then v else w - u
				const y = math.max(0, d.AbsoluteCanvasSize.Y - u)

const z = d.CanvasPosition
				d.CanvasPosition = Vector2.new(z.X, math.clamp(z.Y + x, 0, y))
			end
		end
	end

const function r(s)
		const t = k[s]
		if t and t.IsAvailable() then
			i:ReleaseFocus()
			t.NavigateTo()
		end
	end

const function s()
		q(0)
		d.CanvasPosition = Vector2.new()

const t = p
		p = 0

if n == "" then
			h.Text = "按名称或分组搜索设置"
		else
			local u = 0
			for v, w in l do
				if not w.IsAvailable() or not w.SearchText:find(n, 1, true) then
					continue
				end

u += 1
				if u > an then
					continue
				end

p = u
				const x = p
				local y = j[x]

if not y then
					const z = am.CloneResult()
					y = z

z.LayoutOrder = x + 2
					z.Parent = f
					j[x] = z

const function A()
						r(x)
					end

z.Activated:Connect(A)
					z.Back.Activated:Connect(A)

z.MouseEnter:Connect(function()
						z.BackgroundTransparency = 0.4
					end)
					z.MouseLeave:Connect(function()
						z.BackgroundTransparency = 0
					end)
				end

if k[x] ~= w then
					k[x] = w
					y.Visible = true
					y.Path.Text = w.Path
					y.Title.Text = w.Title
				end

const z = w.ID
				const A = if z then af[z] else nil

if z and ad.IsPrivate(z) then
					y.Value.Text = "已隐藏"
				elseif A == nil then
					y.Value.Text = ag[w.Kind] or w.Kind
				elseif type(A) == "boolean" then
					y.Value.Text = if A then "开" else "关"
				elseif type(A) == "table" then
					const B = {}
					for C, D in A do
						if D then
							table.insert(B, C)
						end
					end

table.sort(B)
					const C = {}
					for D, E in B do
						C[D] = ae.Option(E)
					end
					const D = table.concat(C, ", ")

if w.Blacklist then
						y.Value.Text = if D == "" then "全部" else `除{D}外全部`
					else
						y.Value.Text = if D == "" then "无" else D
					end
				else
					const B = tostring(A)
					y.Value.Text = if w.Kind == "Dropdown" then ae.Option(B) else B
				end
			end

h.Text = if p == 0
				then "没有匹配的页面或设置"
				elseif u > p then `显示 {p} / {u} 条结果`
				else `菜单中共 {u} 条结果`
		end

for u = p + 1, t do
			j[u].Visible = false
			k[u] = nil
		end
	end

const function t()
		i:ReleaseFocus()
		if ao() and m then
			const u = m
			m = nil
			u.Select()
		end
	end

i.FocusLost:Connect(function(u)
		const v = if o == 0 then 1 else o
		q(0)

if u and ao() then
			r(v)
		end
	end)

ai.Add("search_navigation", ah.InputBegan:Connect(function(u)
		if u.KeyCode == Enum.KeyCode.Tab and ao() and i:IsFocused() then
			const v = p

if v > 0 then
				const w = ah:IsKeyDown(Enum.KeyCode.LeftShift)
					or ah:IsKeyDown(Enum.KeyCode.RightShift)

if w then
					q(if o <= 1 then v else o - 1)
				else
					q(o % v + 1)
				end
			end
		end
	end))

i:GetPropertyChangedSignal"Text":Connect(function()
		const u = i.Text
		const v, w = u:gsub("\t", "")

if w > 0 then
			const x = i.CursorPosition
			i.Text = v

if x > 0 then
local y, z =u:sub(1, x - 1):gsub("\t", "")
				i.CursorPosition = x - z
			end
		end

const x = string.lower(v:match"^%s*(.-)%s*$"or "")
		if x ~= n then
			n = x
			s()
		end
	end)

const function u()
		if ao() then
			t()
		else
			const v = ac.SelectedTab
			m = if v then b.Tabs[v.Index] else nil
			c.Select()

i.Text = ""
			i:CaptureFocus()
		end
	end

const function v(w)
		l = w
		s()
	end

return {
		TextBox = i,
		IsOpen = ao,
		Close = t,

Toggle = u,
		SetItems = v,
	}
end
end a.bm=function()local ab=a.cache.bm if not ab then ab={c=aa()}a.cache.bm=ab end return ab.c end end do local function aa()
const ab = a.ab()

return function(ac, ad)
const ae = Instance.new"ImageButton"
ae.BackgroundTransparency = 1
	ae.Image = "rbxasset://textures/ui/TopBar/iconBase.png"
	ae.Position = UDim2.new(0.5, -22, 0, 12)
	ae.Size = UDim2.fromOffset(44, 44)
	ae.Visible = false
	ab.AddCorner(ae, 6)

const af = Instance.new"ImageLabel"
af.BackgroundTransparency = 1
	af.Image = "rbxassetid://120901539385431"
	af.Position = UDim2.fromOffset(8, 8)
	af.Size = UDim2.fromOffset(28, 28)
	af.Parent = ae

const ag = Instance.new"UIDragDetector"
ag.Parent = ae

local ah
const ai= {}

const function aj()
		for ak, al in ai do
			al.Visible = true
		end

table.clear(ai)
		ad.Visible = true
	end

const function ak()
		for al, am in ac:GetChildren() do
			if am:IsA"GuiObject"and am ~= ae and am.Visible then
				am.Visible = false
				table.insert(ai, am)
			end
		end
	end

ag.DragStart:Connect(function(al)
		ah = al
	end)

ag.DragEnd:Connect(function(al)
		if ah and (al - ah).Magnitude < 4 then
			if ad.Visible then
				ak()
			else
				aj()
			end
		end

ah = nil
	end)

ae.Parent = ac

return function(al)

if ae.Visible and not al then
			aj()
		end

ae.Visible = al
	end
end
end a.bn=function()local ab=a.cache.bn if not ab then ab={c=aa()}a.cache.bn=ab end return ab.c end end do local function aa()
const ab = a.a()
.TweenService
const ac = a.ab()

return function(ad)
	const ae = Instance.new"UIStroke"	ae.Name = "SearchHighlight"
	ae.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ae.Color = ac.MainColor()
	ae.Thickness = 3
	ae.Parent = ad

task.delay(0.9, function()
		if not ae.Parent then
			return
		end

const af = ab:Create(ae, ac.Tween16, {
			Transparency = 1,
		})

af.Completed:Once(function() ae:Destroy() end)
		af:Play()
	end)
end
end a.bo=function()local ab=a.cache.bo if not ab then ab={c=aa()}a.cache.bo=ab end return ab.c end end do local function aa()
local ab

return function(ac, ad)
	if not ab then
		const ae = Instance.new"Frame"
ab = ae

ae.BackgroundTransparency = 1
		ae.Size = UDim2.new(1, 0, 0, 20)
	end

const ae = ab:Clone()
	if ad then
		ae.Size = UDim2.new(1, 0, 0, ad)
	end

ae.Parent = ac
	return ae
end
end a.bp=function()local ab=a.cache.bp if not ab then ab={c=aa()}a.cache.bp=ab end return ab.c end end do local function aa()a.b()

const ac = a.i()

const ad = a.an()
const ae = a.ab()
const af = ae.AddCorner
local ag

const function ah()
	if not ag then
		const ai = Instance.new"Frame"
ag = ai

ai.BackgroundColor3 = ae.ObjectColor
		ai.BorderSizePixel = 0
		ai.Size = UDim2.new(1, -15, 0, 20)
		af(ai, 4)

const aj = Instance.new"TextBox"
aj.BackgroundTransparency = 1
		aj.ClearTextOnFocus = false
		aj.Font = Enum.Font.GothamBold
		aj.MultiLine = false
		aj.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextSize = 13
		aj.TextXAlignment = Enum.TextXAlignment.Left
		aj.Text = ""
		aj.Position = UDim2.fromOffset(10, 0)
		aj.Size = UDim2.new(1, -10, 1, 0)
		aj.Parent = ai
	end

return (ag

):Clone()
end

return function(
	ai,
	aj,
	ak,
	al,
	am,
	an
)
	const ao = ah()
	const b = ao.TextBox

const c = if an then an.Width else nil
	const d = if an then an.Number else nil
	const e = if an then an.Clear else nil

if c then
		ao.Size = UDim2.fromOffset(c, 20)
	end

local f = if al == nil then "" else tostring(al)

const function g(h)
		b.Text = if h
			then f
			elseif f == "" then aj
			elseif ac.IsPrivate(ak) then `{aj}: [hidden]`
			else `{aj}: {f}`
	end

g(false)
	b.Focused:Connect(function() g(true) end)

b.FocusLost:Connect(function()
		const h = if d then tonumber(b.Text) else b.Text
		if h then
			f = tostring(h)
			if am then
				am(ak, h)
			end
		end

if e then f = "" end
		g(false)
	end)

ac.BindUpdate(ao, ak, function(h)
		if e then
			return
		end

if h == nil then
			f = ""
		elseif d then
			const i = tonumber(h)
			f = if i then tostring(i) else ""
		else
			f = tostring(h)
		end

g(b:IsFocused())
	end)

local h = ao
	if an and an.Indent then
		h = Instance.new"Frame"
h.BackgroundTransparency = 1
		h.Size = if c then UDim2.fromOffset(c + 22, 20) else ao.Size

const i = Instance.new"ImageLabel"
i.BackgroundTransparency = 1
		i.Image = ae.IndentIcon
		i.Position = UDim2.fromOffset(5, 4)
		i.Size = UDim2.fromOffset(12, 12)
		i.Parent = h

ao.Position = UDim2.fromOffset(22, 0)
		ao.Size = UDim2.new(1, -22, 1, 0)
		ao.Parent = h
	end

ad.Bind(h, an and an.ShowIf)
	h.Parent = ai
	return h
end
end a.bq=function()local ab=a.cache.bq if not ab then ab={c=aa()}a.cache.bq=ab end return ab.c end end do local function aa()a.b()

const ac = a.i()

const ad = a.a()
const ae = ad.GuiService

const af = a.al()
const ag = a.aA()
const ah = a.am()
const ai = a.ao()
const aj = a.bp()
const ak = a.bq()

const al = a.an()
const am = a.ab()
const an = am.OriginalColor
local ao

const function b(c)
return string.format("%d, %d, %d", math.round(c.R * 255), math.round(c.G * 255), math.round(c.B * 255))
end

const function c()
	if not ao then
		const d = Instance.new"Frame"
ao = d

d.BackgroundTransparency = 1
		d.BorderSizePixel = 0
		d.Size = UDim2.fromOffset(180, 180)

const e = Instance.new"UIDragDetector"
e.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		e.Parent = d

const f = Instance.new"ImageLabel"
f.BackgroundTransparency = 1
		f.Image = "rbxassetid://102199950536953"
		f.Size = UDim2.fromScale(1, 1)
		f.Parent = d

const g = Instance.new"ImageLabel"
g.AnchorPoint = Vector2.new(0.5, 0.5)
		g.BackgroundTransparency = 1
		g.Image = "rbxassetid://93079291196574"
		g.Size = UDim2.fromOffset(20, 20)
		g.Parent = f
	end

return (ao

):Clone()
end

return function(
	d,
	e,
	f,
	g,
	h,
	i,
	j
)
	const k, l = pcall(Color3.fromHex, h)
	const m = if k then l else am.MainColor()

const n = ag(e, f)
	al.Bind(n, j and j.ShowIf)

local o
local p

local q = m
	local r, s, t = m:ToHSV()

const u = `colorpicker:{g}:brightness`
	const v = `colorpicker:{g}:hex`
	const w = `colorpicker:{g}:rgb`

n.Activated:Connect(function()
		if p then
			p:Destroy()
			p = nil

o = nil
			return
		end

const x = ah(d.Screen, d.Main, "颜色选择器")
		p = x.Instance

x.Box.TextBox:Destroy()
		aj(x.Box, 10)

x.Instance.Destroying:Once(function()
			p = nil
			o = nil
		end)

const y = ae:GetGuiInset()
		local z
local A

const B = c()
		const C = B.ImageLabel.ImageLabel
		B.Parent = x.Box

const D = ai(x.Box, "", u, 0, 1, t, function(D, E)
			if o then
				o(r, s, E, true)
			end
		end, { Step = 0.01, NoTextBox = true })

const E = ac.GetUpdateEvent(u)
		D.BackgroundColor3 = Color3.new(1, 1, 1)

for F, G in D:GetChildren() do
			if G:IsA"GuiObject"and G.Name ~= "Drag" then
				G.Visible = false
			end
		end

ak(x.Box, "Hex", v, "", function(F, G)
			if o and type(G) == "string" then
				const H, I = pcall(Color3.fromHex, G)

if H then
					const J, K, L = I:ToHSV()
					o(J, K, L, true)
				else
					z(`#{q:ToHex()}`)
				end
			end
		end)

ak(x.Box, "RGB", w, "", function(F, G)
			if o and type(G) == "string" then
				local H, I, J = G:match"^(%d+),%s*(%d+),%s*(%d+)$"
H, I, J = tonumber(H), tonumber(I), tonumber(J)

if H and I and J and H <= 255 and I <= 255 and J <= 255 then
					const K = Color3.fromRGB(H, I, J)
					const L, M, N = K:ToHSV()
					o(L, M, N, true)
				else
					A(b(q))
				end
			end
		end)

z = ac.GetUpdateEvent(v)
A = ac.GetUpdateEvent(w)

ac.Events[u] = nil
		ac.Events[v] = nil
		ac.Events[w] = nil

const F = Instance.new"ImageLabel"
F.AnchorPoint = Vector2.new(0.5, 0.5)
		F.BackgroundTransparency = 1
		F.Image = "rbxassetid://15702060640"
		F.Size = UDim2.fromOffset(20, 20)
		F.Parent = D

const G = Instance.new"UIGradient"
G.Parent = D

local H
local I
o = function(J, K, L, M)
			r, s, t = J, K, L
			const N = Color3.fromHSV(J, K, L)
			q = N

if J ~= H or K ~= I then
				H, I = J, K
				G.Color = ColorSequence.new(Color3.new(), Color3.fromHSV(J, K, 1))

const O = K / 2
				const P = J * 2 * math.pi - math.pi
				C.Position = UDim2.fromScale(0.5 + math.cos(P) * O, 0.5 - math.sin(P) * O)
			end
			F.Position = UDim2.fromScale(L, 0.5)

if E then
				E(L)
			end

const O = `#{N:ToHex()}`
			z(O)
			A(b(N))

if M and i then
				i(g, O)
			end
		end

B.UIDragDetector.DragContinue:Connect(function(J)
			if o then
				const K = (J - y - B.AbsolutePosition) / B.AbsoluteSize - Vector2.new(0.5, 0.5)
				const L = K * Vector2.new(1, -1)

const M = (math.atan2(L.Y, L.X) + math.pi) / (2 * math.pi)
				const N = math.min(L.Magnitude * 2, 1)
				o(M, N, t, true)
			end
		end)

o(r, s, t)
		const J = af(x.Bar, "重置", UDim2.new(1, -155, 0, 3.5))

J.Activated:Connect(function()
			if o then
				const K, L, M = an:ToHSV()
				o(K, L, M, true)
			end
		end)
	end)

ac.GetEvents(g).Update = function(x)
		if type(x) == "string" then
			const y, z = pcall(Color3.fromHex, x)

if y and z:ToHex() ~= q:ToHex() then
				q = z
				r, s, t = z:ToHSV()

if o then
					o(r, s, t)
				end
			end
		end
	end

return n
end
end a.br=function()local ab=a.cache.br if not ab then ab={c=aa()}a.cache.br=ab end return ab.c end end do local function aa()a.b()

const ac = a.i()
const ad = a.ab()

const ae = a.bo()
const af = a.bk()
const ag = a.aB()
const ah = a.bp()
const ai = a.ar()
const aj = a.aq()
const ak = a.aK()
const al = a.ao()
const am = a.bq()
const an = a.aA()
const ao = a.br()

const function b(c, d, e)
	ac.Set(c, d, e)
end

const function c(
	d,
	e,
	f,
	g,
	h,
	i,
	j,
	k
)
const function l()
return i.Visible and not k.IsHidden()
	end

const function m()
		j.Select()
		j.SelectGroup(k)
		k.SetOpen(true)

task.delay(0.12, function()
			local n = i.Parent
			while n and not n:IsA"ScrollingFrame"do
				n = n.Parent
			end

if not n or not n:IsA"ScrollingFrame"then
				return
			end

const o = i.AbsolutePosition.Y - n.AbsolutePosition.Y + n.CanvasPosition.Y - 12
			const p = math.max(0, n.AbsoluteCanvasSize.Y - n.AbsoluteWindowSize.Y)
			n.CanvasPosition = Vector2.new(0, math.clamp(o, 0, p))
			ae(i)
		end)
	end

return {
		Title = d,
		Path = e,
		Kind = f,
		ID = g,
		Blacklist = h,
		SearchText = string.lower(`{d}{g or ""}`),
		IsAvailable = l,
		NavigateTo = m,
	}
end

return function(d, e)
const f = {}

for g, h in e do
		local i = false
		local j = false

const k= {}
		const l= {}

for m, n in h.Children do
			if n.Kind == "navbar" then
				i = true
				l[n] = {}

for o, p in n.Children do
					table.insert(k, {
						Data = p,
						Group = n,
					})
				end
			else
				table.insert(k, {
					Data = n,
				})
			end
		end

for m, n in k do
			const o = n.Data.Options
			if o and o.Right then
				j = true
				break
			end
		end

const m = af(d, h.Title, h.Icon, j, i)

for n, o in k do
			const p = o.Data
			const q = o.Group

const r = ag(
				m,
				p.Title,
				m.Left.Frame,
				if m.Right then m.Right.Frame else nil,
				p.Options
			)

if q then
				table.insert(l[q], r)
			end

if not p.Children then
				continue
			end

const s = if q and q.Title ~= p.Title
				then `{h.Title} / {q.Title} / {p.Title}`
				else `{h.Title} / {p.Title}`

for t, u in p.Children do
				local v
local w
local x = false

if u.Kind == "label" then
					ai(r.Box, u.Text, u.ID, u.Options)
					continue
				elseif u.Kind == "space" then
					ah(r.Box, u.Height)
					continue
				elseif u.Kind == "button" then
					v = an(r.Box, u.Title, u.ID, u.Options)
					w = "Button"
				elseif u.Kind == "switch" then
					const y = ac.Values[u.ID]
					const z = if type(y) == "boolean" then y else u.Default

v = aj(r.Box, u.Title, u.ID, z, b, u.Options)
					w = "Switch"
				elseif u.Kind == "dropdown" then
					const y = ac.Values[u.ID]
					const z = if y ~= nil then y else u.Default

const A = u.Options
					const B = if A and A.Clear then ac.RunAction else b
					x = A ~= nil and A.Blacklist == true

local C
C = ak(
						r.Box,
						u.Title,
						u.ID,
						u.Values,
						z,
						B,
						A,
						function(D)
							r.SetChildHeight(C, D)
						end
					)

v = C
					w = "Dropdown"
				elseif u.Kind == "slider" then
					w = "Slider"
					const y = ac.Values[u.ID]

const z = if type(y) == "number"
							and y <= u.Max
							and y >= u.Min
						then y
						else (u.Default or u.Min)

v = al(
						r.Box,
						u.Title,
						u.ID,
						u.Min,
						u.Max,
						z,
						b,
						u.Options
					)
				elseif u.Kind == "textbox" then
					const y = ac.Values[u.ID]
					const z = if y ~= nil then y else u.Default
					const A = u.Options

const B= if A and A.Clear
						then ac.RunAction
						else b

v = am(r.Box, u.Title, u.ID, z, B, A)
					w = "TextBox"
				elseif u.Kind == "colorpicker" then
					const y = ac.Values[u.ID]

const z = if type(y) ~= "string"
						then (u.Default or `#{ad.OriginalColor:ToHex()}`)
						else y

v = ao(d, r.Box, u.Title, u.ID, z, b, u.Options)
					w = "ColorPicker"
				else
					warn(`Unknown item kind: {u.Kind}`)
					continue
				end

table.insert(
					f,
					c(u.Title, s, w, u.ID, x, v, m, r)
				)
			end
		end

for n, o in h.Children do
			if o.Kind == "navbar" then
				m.AddNavGroup(o.Title, l[o])
			end
		end
	end

return f
end
end a.bs=function()local ab=a.cache.bs if not ab then ab={c=aa()}a.cache.bs=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.e()
const ae = a.i()

const af = a.a()
const ag = af.CoreGui
const ah = af.UserInputService
const ai = af.WaitWhile

const aj = a.ab()
const ak = aj.AddCorner
const al = aj.AddPadding
const am = aj.AddListLayout

const an = a.al()
const ao = a.be()
const b = a.bj()
const c = a.bm()
const d = a.bn()

const e = a.ak()
const f = a.bs()

return function(g)
if _G.atlas then
		_G.atlas:Destroy()

ai(function()
			return _G.atlas ~= nil
		end, 3)
	end

const h = Instance.new"ScreenGui"
h.DisplayOrder = -1
h.ScreenInsets = Enum.ScreenInsets.None
	h.Parent = if gethui then gethui() else ag
	_G.atlas = h

const i = h.AbsoluteSize.X >= 850 and h.AbsoluteSize.Y >= 500
	ac.Desktop = i

const j = if i then Vector2.new(750, 407) else Vector2.new(450, 280)
	const k= {}

const l = (Instance.new"Frame")
l.Active = true
	l.BackgroundColor3 = aj.BackgroundColor
	l.BorderSizePixel = 0
	l.ClipsDescendants = true
	ak(l, 5)
	l.Parent = h

const m = Instance.new"UIScale"
m.Parent = l

const n = Instance.new"Frame"
n.BackgroundColor3 = aj.TabsBackColor
	n.BorderSizePixel = 0
	n.Position = UDim2.fromOffset(0, 25)
	n.Size = UDim2.new(0, 90, 1, -25)
	ak(n, 5)
	n.Parent = l

const o = Instance.new"ScrollingFrame"
o.AutomaticCanvasSize = Enum.AutomaticSize.Y
	o.BackgroundTransparency = 1
	o.BorderSizePixel = 0
	o.CanvasSize = UDim2.new()
	o.ScrollBarThickness = 0
	o.ScrollingDirection = Enum.ScrollingDirection.Y
	o.Position = UDim2.fromOffset(5, 5)
	o.Size = UDim2.new(1, -5, 1, -10)
	al(o, { Right = 10, Bottom = 10 })
	am(o, 4)
	o.Parent = n

const function p(q)
		const r = q.X >= 700 and q.Y >= 350

if r ~= ac.Desktop then
			ac.Desktop = r

const s = ac.SelectedTab
			const t = if s then k[s.Index] else nil

if t then
				t.SetLayout(r)
			end
		end
	end

const q = e(l, g, h, j, Vector2.new(450, 280), {
		OnSizeChanged = p,
	})

const r = q.Bar
	const s = r.TextLabel

const function t(u)

const v = if u and u:match"%S"then u else nil
		s.Text = v or g
	end

l.Position = aj.CenteredPosition(h.AbsoluteSize, q.GetExpandedSize())
	const u = d(h, l)

l.BackgroundColor3 = aj.ParseColor(ae.Values.window_background, aj.OriginalBackgroundColor)

const function v(w)
		const x = aj.ParseWindowScale(w)
		m.Scale = x

const y = q.GetExpandedSize()
		const z = q.SetSize(y.X, y.Y)
		l.Position = aj.CenteredPosition(h.AbsoluteSize, z * x)
	end

const function w(x)
		l.BackgroundColor3 = aj.ParseColor(x, aj.OriginalBackgroundColor)
	end

v(ae.Values.window_scale)
	w(ae.Values.window_background)
	h.Destroying:Once(ae.Subscribe("window_scale", v))
	h.Destroying:Once(ae.Subscribe("window_background", w))

ac.Notify = ao(h)
	local x

const y = b(h, l)
	const z = an(r, "控制台", UDim2.new(1, -90, 0.1, 0))
	z.Activated:Connect(y.Toggle)
	ac.Console = y

ad.Add("keybinds", ah.InputBegan:Connect(function(A)
		if A.KeyCode == Enum.KeyCode.Semicolon then
			if ah:GetFocusedTextBox() then
				return
			end

l.Visible = not l.Visible
			return
		end

if x then
			if A.KeyCode == Enum.KeyCode.Escape and x.IsOpen() then
				x.Close()
				return
			end

if A.KeyCode == Enum.KeyCode.F and (
				ah:IsKeyDown(Enum.KeyCode.LeftControl)
				or ah:IsKeyDown(Enum.KeyCode.RightControl)
			) then
				const B = ah:GetFocusedTextBox()
				if not B or B == x.TextBox then
					l.Visible = true
					q.SetCollapsed(false)
					x.Toggle()
				end
			end
		end
	end))

const A= function(A, B)
		x = c(A)
		const C = an(r, "搜索", UDim2.new(1, -155, 0.1, 0))
		C.Activated:Connect(x.Toggle)

const D = f(A, B)
		x.SetItems(D)
	end

return {
		Screen = h,
		Main = l,
		TabButtons = o,
		Tabs = k,

SetTitle = t,
		SetMobileToggle = u,
		Load = A,
	}
end
end a.bt=function()local ab=a.cache.bt if not ab then ab={c=aa()}a.cache.bt=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.F().List

const ad = a.e()
const ae = a.m()

const af = a.a()
.WaitWhile
const ag = a.ad()
.Close

return function(ah)
	ab.Active = false
	ab.Context.Cancelled = true
	ag()

ad.DisconnectAll()
	ae.CancelAll()

const ai = ab.Gyro
	const aj = ab.Root

if ai then
		ai:Destroy()
		ab.Gyro = nil
	end

af(function()
		return aj.AssemblyLinearVelocity.Magnitude > 0.1
	end, 2)

for ak in ac do
		restorefunction(ak)
	end

if _G.atlas == ah then
		_G.atlas = nil
	end
end
end a.bu=function()local ab=a.cache.bu if not ab then ab={c=aa()}a.cache.bu=ab end return ab.c end end do local function aa()a.b()

const ac = a.am()

const ad = 1798991999

const function ae(af, ag, ah)
	const ai = Instance.new"TextLabel"
ai.AutomaticSize = Enum.AutomaticSize.Y
	ai.BackgroundTransparency = 1
	ai.Font = if ah then Enum.Font.GothamBold else Enum.Font.GothamMedium
	ai.TextColor3 = Color3.new(1, 1, 1)
	ai.TextSize = if ah then 22 else 14
	ai.TextXAlignment = Enum.TextXAlignment.Center
	ai.TextWrapped = true
	ai.Text = ag
	ai.Size = UDim2.new(1, 0, 0, if ah then 30 else 20)
	ai.Parent = af
end

return function(af)

if os.time() >= ad then
		return
	end

const ag = ac(af.Screen, af.Main, "元旦快乐 🎊", Vector2.new(360, 260))
	const ah = ag.Box
	ah.TextBox:Destroy()

ae(ah, "🎉 元旦快乐！🎉", true)
	ae(ah, "", false)
	ae(ah, "🐝🐝新岁启封，蜂群相伴！愿你在蜂群模拟器里，每一次采蜜都有高额加成，总能拿到想要的蜜蜂，贴纸、道具全都轻松到手。新的一年，蜂运长存，万事顺心，元旦快乐！🐝🐝", false)
	ae(ah, "", false)
	ae(ah, "—— Atlas BSS 简体中文版", false)
end
end a.bv=function()local ab=a.cache.bv if not ab then ab={c=aa()}a.cache.bv=ab end return ab.c end end do local function aa()
return {
	BlueHQ = Vector3.new(282, 5, 83),
	RedHQ = Vector3.new(-325, 21, 197),
	GummyBearShop = Vector3.new(273, 25270, -785),
	DiamondMaskShop = Vector3.new(-337, 132, -390),
	LavaShop = Vector3.new(298, 26, 272),

["Petal Shop"] = Vector3.new(-500, 50, 450),
	EventShop = Vector3.new(-230, 16, 400),
	BasicShop = Vector3.new(77, 5, 293),
	ProShop = Vector3.new(165, 69, -155),
	Mountaintop = Vector3.new(-19, 177, -160),
	CoconutShop = Vector3.new(-140, 72, 500),
	DapperBeequipShop = Vector3.new(504, 139, -366),
	DapperPlanterShop = Vector3.new(540, 139, -325),
	BadgeBearersGuild = Vector3.new(-390, 69, -25),
	MasterRoomShop = Vector3.new(-487, 70, 1),

DigitalBeeShop = Vector3.new(-473, 61, 111),
	RoyalJellyShop = Vector3.new(-298, 52, 68),
	BasicEggShop = Vector3.new(-140, 2, 240),
	TreatShop = Vector3.new(-230, 5, 89),
}
end a.bw=function()local ab=a.cache.bw if not ab then ab={c=aa()}a.cache.bw=ab end return ab.c end end do local function aa()
const function ab(ac, ad, ae)
local af
if ac == "BluePortal" or ac == "RedPortal" then
		af = 1.5
	elseif ac == "BlueCannon" or ac == "YellowCannon" or ac == "Slingshot" then
		af = 2 + ad / 90
	else
		af = 0.6 + ad / 110
	end

return af * ae
end

return ab
end a.bx=function()local ab=a.cache.bx if not ab then ab={c=aa()}a.cache.bx=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.bx()

const function ae(af, ag)
return af.Priority < ag.Priority or (af.Priority == ag.Priority and af.Serial < ag.Serial)
end

const function af(ag, ah)
	local ai = ah.Index

while ai > 1 do
		const aj = ai // 2
		const ak = ag[aj]

if not ae(ah, ak) then
			break
		end

ag[ai] = ak
		ak.Index = ai
		ai = aj
	end

ag[ai] = ah
	ah.Index = ai
end

const function ag(ah)
const ai = ah[1]
	const aj = table.remove(ah)
	const ak = #ah

if ak > 0 and aj then
		local al = 1

while al * 2 <= ak do
			local am = al * 2
			if am < ak and ae(ah[am + 1], ah[am]) then
				am += 1
			end

const an = ah[am]
			if not ae(an, aj) then break end

ah[al] = an
			an.Index = al
			al = am
		end

ah[al] = aj
		aj.Index = al
	end

return ai
end

const function ah(
	ai,
	aj,
	ak,
	al,
	am,
	an
)
const ao= {}
	local b = al
	local c = ai[b]

while c do

const d = c.Parent
		if not d then break end

const e = {
			Position = aj[b],
			Label = c.Label,
		}

b = d
		c = ai[b]
		ao[#ao + 1] = e
	end

const d = #ao
	for e = 1, d // 2 do
		const f = d - e + 1
		ao[e], ao[f] = ao[f], ao[e]
	end

const e = {
		Position = am,
		Label = "",
	}

ao[d + 1] = e

const f = ao[1]
	if f and (f.Label ~= "" or (an and an(f.Position))) then
		const g = {
			Position = aj[ak],
			Label = "",
		}

table.insert(ao, 1, g)
	end

return ao
end

return function(
	ai,
	aj,
	ak,
	al,
	am,
	an,
	ao,
	b,
	c
)
const d = if b then b.Edges else nil
	const e = if b then b.Nodes else nil

if e and (e[ak] or e[al]) then
		return nil
	end

const f = ai[al]
	const g = if ao and ac.Humanoid then math.max(ac.Humanoid.WalkSpeed, 16) else 16

const h= {
		Serial = ak,
		Cost = 0,
		Heuristic = 0,
		Priority = 0,
		Index = 1,
		Label = "",
	}

const i = { h }
	const j= { [ak] = h }

while #i > 0 do
		const k = ag(i)
		const l = k.Serial

if l == al then
			return ah(j, ai, ak, l, an, c)
		end

k.Index = 0
		const m = aj[l]
		const n = if d then d[l] else nil

if not m then
			continue
		end

const o = ai[l]
		const p = if ao then ao[l] else nil

for q, r in m do
			if (n and n[q]) or (e and e[q]) then
				continue
			end

const s = j[q]
			const t = ai[q]

if (s and s.Index == 0) or not t then
				continue
			end

local u = (t - o).Magnitude
			if p and p[q] == r then
				u = ad(r, u, g)
			end

const v = k.Cost + u

if s then
				if v >= s.Cost then
					continue
				end

s.Cost = v
				s.Priority = v + s.Heuristic
				s.Parent = l
				s.Label = r
				af(i, s)
			else
				const w = if ao then 0 else (t - f).Magnitude

const x= {
					Serial = q,
					Cost = v,
					Heuristic = w,
					Priority = v + w,
					Index = #i + 1,
					Parent = l,
					Label = r,
				}

j[q] = x
				af(i, x)
			end
		end
	end

return nil
end
end a.by=function()local ab=a.cache.by if not ab then ab={c=aa()}a.cache.by=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.i()

local ad = ac.State.hide_decorations == true
ac.Subscribe("hide_decorations", function(ae)
	if ae == true then
		ad = true
	end
end)

const ae= {
	Requires35Bees = function()
		return not (ab.Bees >= 35)
	end,
	RequiresDecorationsDestroyed = function()
		return not (ad or ac.State.hide_decorations)
	end,
}

const function af(ag, ah, ai)
	local aj = ag[ah]

if not aj then
		aj = {}
		ag[ah] = aj
	end

aj[ai] = true
end

return function(ag, ah)
const ai= {}
	const aj= {}
	const ak= {}

const function al(am)
const an = ak[am]
		if an ~= nil then
			return an
		end

const ao = ae[am]
		local b = true

if ao then
			b = ao()
		end

ak[am] = b
		return b
	end

for am, an in ag do
		if #an == 0 or not al(am) then
			continue
		end

for ao, b in an do
			af(ai, b.From, b.To)

if b.BothWays then
				af(ai, b.To, b.From)
			end
		end
	end

for am, an in ah do
		if #an > 0 and al(am) then
			for ao, b in an do
				aj[b] = true
			end
		end
	end

const am = if next(ai) then ai else nil
	const an = if next(aj) then aj else nil
	return if am or an then { Edges = am, Nodes = an } else nil
end
end a.bz=function()local ab=a.cache.bz if not ab then ab={c=aa()}a.cache.bz=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.LocalPlayer

const ad = a.d()
.Button
const ae = a.n().WalkTo

return function(af)	const ag = ab.Humanoid
	const ah = ab.Root

const ai = workspace.Toys:FindFirstChild(af)
	const aj = if ai then ai:FindFirstChild"Platform"else nil

if not ai or not aj or not aj:IsA"BasePart"then
		return false
	end

const ak = aj.Position
	const al = ah.Position - ak

if al:Dot(al) > 144 and not ae(ag, ah, ak, 8, true) then
		return false
	end
local am, an =ad("Toys", true, ac, ai)
	if an == "Red" then
		return false
	end

ad("Toys", nil, ac, ai)
	task.wait(if af == "Red Cannon" then 0.1 else 1)
	return true
end
end a.bA=function()local ab=a.cache.bA if not ab then ab={c=aa()}a.cache.bA=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.WaitWhile
const ad = a.bA()

const ae = a.n()const af = ae.HorizontalDistanceSquared
const ag = ae.Stopped
const ah = ae.MoveTowardFor
const ai = ae.WaitUntilLanded

return function(aj, ak, al)
if not ad"Red Cannon"then
		return false
	end

const am = ab.Character
	const an = ab.Humanoid
	const ao = ab.Root

if al == 0 then

ac(function()
			return af(ao.Position, aj) > 16
				and not ag(an)
		end, ak)
	else
		task.wait(ak)

if ag(an) then
			return false
		end

an.Jump = true
		an.Jump = false
		an.Jump = true
		an.Jump = false

if not ah(an, ao, aj, al) then
			return false
		end

an.Jump = true
	end

return ai(am, an)
end
end a.bB=function()local ab=a.cache.bB if not ab then ab={c=aa()}a.cache.bB=ab end return ab.c end end do local function aa()
const ab = a.f()

const ac = a.n()
const ad = ac.Stopped
const ae = ac.WalkTo
const af = ac.Jump

const ag = Vector3.new(219, 4, 125)
const ah = Vector3.new(227, 4, 120)
const ai = Vector3.new(219, 18, 132)

return function(aj)
const ak, al = ab.Humanoid, ab.Root
	const am = workspace.Decorations.Misc:FindFirstChild"Blue Flower 5"

if not ae(ak, al, if am then ah else ag, 2) then
		return false
	end

task.wait(0.35)
	if ad(ak) then return false end
	af()

if am and not ae(ak, al, ai, 2) then
		return false
	end

return ae(ak, al, aj, 2)
end
end a.bC=function()local ab=a.cache.bC if not ab then ab={c=aa()}a.cache.bC=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.d()

const ae = a.a()
.RunService.PreRender
const af = a.o().ShiftLock

const ag = a.n()const ah = ag.HorizontalDistanceSquared
const ai = ag.Stopped

const aj = 70
const ak = 24

const al = 0.24

const am = 0.11

const an = 145

const ao = 3

const b = RaycastParams.new()
b.RespectCanCollide = true

local c = 0

const function d(e, f)
return math.sqrt(ah(e, f))
end

const function e()
if ad.Cache().EquippedParachute ~= "Glider" then
		return nil
	end

const f = ac.Humanoid
	const g = workspace.Gravity

return {
		WalkSpeed = f.WalkSpeed,
		JumpSpeed = if f.UseJumpPower then f.JumpPower else math.sqrt(2 * g * f.JumpHeight),
		Gravity = g,
		RootHeight = f.HipHeight + ac.Root.Size.Y / 2,
	}
end

const function f()
	b.ExcludeInstances = { ac.Character }
	b.CollisionGroup = ac.Root.CollisionGroup
end

const function g(h, i)
const j = math.min(i, math.max(aj - h.WalkSpeed, 0) / an)
	return aj * j - an / 2 * j * j + h.WalkSpeed * (i - j)
end

const function h(i, j)
const k, l = ak, i.Gravity
	return (math.sqrt(k * k + 2 * l * math.max(j, 0)) - k) / l
end

const function i(j, k, l)
const m, n, o = j.WalkSpeed, j.JumpSpeed, j.Gravity

const p = n / o
	const q = ak / aj
	const r = (aj - m) / an

local s = al
	while true do
		const t = k - m * s
		if t <= 0 then
			return nil
		end

const u = n * s - o / 2 * s * s - l
		const v = u - t * q - 3

if v >= 0 then
			local w = math.sqrt(v / (o / 2 + q * an / 2))

if w > r then
				const x = ak - q * m
				const y = g(j, r) - m * r

const z = v + q * y
				w = (math.sqrt(x * x + 2 * o * z) - x) / o
			end

const x = g(j, w)
			if x < t then
				const y = t - x

return {
					Time = s + am + y / aj + w,
					OpenTime = s,
					CoastDistance = x,
					CloseHeight = u - y * q,
				}
			end

return nil
		end

if s >= p then
			return nil
		end

s = math.min(s + 0.04, p)
	end
end

const function j(k, l, m)
const n = workspace:Raycast(k + Vector3.new(0, 3, 0), Vector3.new(0, -l - m - 3, 0), b)
	return if n then Vector3.new(k.X, n.Position.Y + m, k.Z) else nil
end

const function k(l, m, n, o)
const p = Vector3.new(m.X - l.X, 0, m.Z - l.Z).Unit

if not j(m + p * 6, ao, o.RootHeight) then
		return false
	end

const function q(r)
const s = o.JumpSpeed * r - o.Gravity / 2 * r * r
		return l + p * o.WalkSpeed * r + Vector3.new(0, s, 0)
	end

const r = {
		q(n.OpenTime / 2),
		q(n.OpenTime),
		m - p * n.CoastDistance + Vector3.new(0, n.CloseHeight, 0),
		m + Vector3.yAxis,
	}

const s = CFrame.lookAlong(Vector3.zero, p)
	local t = l

for u, v in r do
		if workspace:Blockcast(s + t, Vector3.new(3, 4, 3), v - t, b) then
			return false
		end

t = v
	end

return true
end

const function l(m, n, o)
const p = m.Y - n.Y + ao
	const q = Vector3.new(n.X, m.Y, n.Z)
	local r, s = 0, 1

for t = 1, 4 do
		const u = (r + s) / 2
		const v = j(m:Lerp(q, u), p, o.RootHeight)

if v and m.Y - v.Y < ao then
			r = u
		else
			s = u
		end
	end

return m:Lerp(q, r)
end

const function m(
	n,
	o,
	p,
	q,
	r
)
	const s = n[#n]
	if s then
		const t = s.Position
		const u = t.Y - o.Y > ao
		const v = if u then d(t, o) else (o - t).Magnitude
		s.WalkTime = v / r.WalkSpeed
	end

table.insert(n, {
		Position = o,
		Usable = p,
		PathIndex = q,
		WalkTime = 0,
	})
end

const function n(o, p, q, r)
	const s = math.max(p.Y, q.Y)
	const t = math.abs(p.Y - q.Y) + ao

const u = math.ceil(d(p, q) / 5)
	local v = p

for w = 1, u do
		const x = p:Lerp(q, w / u)
		const y = Vector3.new(x.X, s, x.Z)
		const z = if w == u then q else j(y, t, r.RootHeight)

if z and v.Y - z.Y > ao then
			const A = l(v, z, r)

if d(v, A) > 1 then
				m(o, A, true, nil, r)
			end
		end

if w < u then
			m(o, z or x, z ~= nil, nil, r)
			v = z or v
		end
	end
end

const function o(p, q)
const r = #p
	const s= {}

const t= {
		[r] = 0,
	}

const u= {}
	for v = r - 1, 1, -1 do
		const w = p[v]
		const x = w.Position
		local y = w.WalkTime + t[v + 1]

if w.Usable then
			table.clear(u)
			local z = 0

for A = v + 1, r do
				z += p[A - 1].WalkTime * q.WalkSpeed
				if z > 400 then
					break
				end

if not p[A].Usable then
					continue
				end

const B = p[A].Position
				const C = d(x, B)
				const D = t[A] + 0.15

if C / aj + al + am + D >= y then
					continue
				end

const E = i(q, C, B.Y - x.Y)
				if E and E.Time + D < y then
					table.insert(u, { Landing = A, TotalTime = E.Time + D, Flight = E })
				end
			end

table.sort(u, function(A, B)
return A.TotalTime < B.TotalTime
			end)

for A = 1, math.min(#u, 12) do
				const B = u[A]

if k(x, p[B.Landing].Position, B.Flight, q) then
					y = B.TotalTime
					s[v] = B.Landing
					break
				end
			end
		end

t[v] = y
	end

return s
end

const function p(
	q,
	r,
	s,
	t
)
	const u = o(s, t)
	local v = 1

while v <= #s do
		const w = u[v]

if w then
			table.insert(q, { Position = s[v].Position, Label = "" })
			table.insert(q, { Position = s[w].Position, Label = "Glide" })
			v = w
		else
			v += 1
			const x = s[v]

if x and x.PathIndex then
				table.insert(q, r[x.PathIndex])
			end
		end
	end
end

const function q(r, s)
const t = e()
	if not t or t.WalkSpeed <= 0 or aj <= t.WalkSpeed or os.clock() < c then
		return s
	end

f()
	const u= {}
	local v= {}

const function w(x, y, z)
const A = j(x, ao, t.RootHeight)
		const B = A or x

if z then
			n(v, z, B, t)
		end

m(v, B, A ~= nil, y, t)
		return B
	end

local x = w(r)

for y, z in s do
		const A = z.Label

if A == "" then
			x = w(z.Position, y, x)
		elseif A == "Jump" or A == "Jump1" then
			x = w(z.Position, y)
		else
			p(u, s, v, t)
			table.insert(u, z)

v = {}
			x = w(z.Position)
		end
	end

p(u, s, v, t)
	return u
end

const function r(s, t)
const u = os.clock() + t

while not ai(s) and os.clock() < u do
		if s:GetState() == Enum.HumanoidStateType.Running then
			return true
		end
		ae:Wait()
	end

return false
end

const function s(t, u, v)
if (u:FindFirstChild"SteeringVelocity"~= nil) == v then
		t.Jump = false
		return true
	end

t.Jump = not t.Jump
	return false
end

const function t(u, v, w, x)
const y = v.Position
	const z = os.clock() + 1

while not ai(u) and os.clock() < z and ah(y, v.Position) < 36 do
		const A = v.Position
		const B = i(x, d(A, w), w.Y - A.Y)

if B and k(A, w, B, x) then
			return B
		end

const C = Vector3.new(w.X - A.X, 0, w.Z - A.Z)
		if C.Magnitude < 4 then
			break
		end

u:Move(C.Unit, false)
		ae:Wait()
	end

return nil
end

const function u(
	v,
	w,
	x,
	y,
	z
)
const A = os.clock()
	const B = A + z.Time + 2

const C = w.Position
	const D = Vector3.new(x.X - C.X, 0, x.Z - C.Z).Unit

const E = z.OpenTime
	local F, G, H, I = false, false, false, false
	ag.Jump()

while os.clock() < B do
		if ai(v) then
			v.Jump = false
			return false
		end

const J = w.Position
		const K = Vector3.new(x.X - J.X, 0, x.Z - J.Z)

const L = os.clock() - A

if L > al and v.FloorMaterial ~= Enum.Material.Air then
			break
		end

const M = K.Magnitude
		const N = if M > 0 then K.Unit else Vector3.zero
		v:Move(if M > 1 then N else Vector3.zero, false)

if not G then
			if not F and L >= E then
				F = w.CFrame.LookVector:Dot(N) > 0.97
			end

if F then
				G = s(v, w, true)
			end
		elseif not I then
			if not H then
				const O = h(y, J.Y - x.Y)
				H = K:Dot(D) <= g(y, O)
			end

if H then
				I = s(v, w, false)
			end
		end

ae:Wait()
	end

v.Jump = false

if not G and os.clock() - A > E + 0.5 then
		c = os.clock() + 30
	end

return r(v, 2) and ag.WalkTo(v, w, x, 4, false)
end

const function v(w)
const x, y = ac.Humanoid, ac.Root
	const z = e()

if not r(x, 2) then
		return false
	end

f()
	const A = if z then t(x, y, w, z) else nil

if not z or not A then
		return ag.WalkTo(x, y, w, 4, false)
	end

return u(x, y, w, z, A)
end

const function w(x)
const y, z = ac.Humanoid, ac.Root
	const A = e()

if not A or not af(false) or not r(y, 2) then
		return false
	end

f()
	const B = j(x, ao, A.RootHeight)
	const C = if B then t(y, z, B, A) else nil

if not B or not C then
		return false
	end

return u(y, z, B, A, C) and math.abs(z.Position.Y - B.Y) < ao
end

return {
	GetRoute = q,
	Glide = v,
	GlideOnly = w,
}
end a.bD=function()local ab=a.cache.bD if not ab then ab={c=aa()}a.cache.bD=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.n().WalkTo
const ad = a.bD().GlideOnly

const ae = Vector3.new(-340, 132, -378)

return {
	DiamondGlider = ad,
	Diamond1 = ad,
	Diamond2 = function(af)
return ac(ab.Humanoid, ab.Root, ae, 5) and ad(af)
	end,
	Diamond3 = ad,
}
end a.bE=function()local ab=a.cache.bE if not ab then ab={c=aa()}a.cache.bE=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.RunService.PreRender

const ad = a.n()const ae = ad.Stopped
const af = ad.MoveTowardFor
const ag = ad.Jump
const ah = ad.WaitUntilLanded
const ai = ad.HorizontalDistanceSquared

const aj = RaycastParams.new()
aj.RespectCanCollide = true

const function ak(al)
task.wait(0.5)
	return ah(ab.Character, ab.Humanoid)
end

const function al(am)
task.wait(0.2)
	const an, ao = ab.Humanoid, ab.Root

return af(an, ao, am, 0.2)
		and af(an, ao, am + Vector3.new(0, 0, 2), 0.2)
end

const function am(an)
const ao, b, c = ab.Character, ab.Humanoid, ab.Root
	aj.ExcludeInstances = { ao }

const d = os.clock() + 1
	local e = 1.6666666666666665E-2

while not ae(b) and os.clock() < d do
		const f = c.Position
		const g = Vector3.new(an.X - f.X, 0, an.Z - f.Z)

if g.Magnitude < 4 then
			return true
		end

const h = g.Unit
		b:Move(h, false)

if b.FloorMaterial == Enum.Material.Air then
			break
		end

const i = math.max(0.1, b.WalkSpeed * math.min(e, 0.05))
		const j = f + h * i

if not workspace:Raycast(j, Vector3.new(0, -6, 0), aj) then
			break
		end

e = ac:Wait()
	end

if ae(b) then
		return false
	end

const f = math.sqrt(ai(c.Position, an))
	const g = math.max(1, f / math.max(b.WalkSpeed, 1) + 0.5)

ag()
	return af(b, c, an, g)
		and ah(ao, b)
		and ai(c.Position, an) <= 144
and c.Position.Y >= an.Y - 6
end

return {
	DropWait = ak,
	TunnelBearDrop = al,
	Night = am,
}
end a.bF=function()local ab=a.cache.bF if not ab then ab={c=aa()}a.cache.bF=ab end return ab.c end end do local function aa()
const ab = a.f()

const ac = a.a()
const ad = ac.RunService
const ae = ac.LocalPlayer

const af = a.n()
const ag = af.Stopped
const ah = af.Jump

const function ai(aj)
ab.Humanoid.Health = 0
	ae.CharacterAdded:Wait()

task.wait(1)
	return not ag(ab.Humanoid)
end

const function aj(ak, al)
const am, an = ab.Humanoid, ab.Root
	const ao, b, c = ak.X, ak.Y, ak.Z + (if al then 10 else 0)
	const d = os.clock() + 2

while not ag(am) and os.clock() < d do
		const e = an.Position
		const f = math.abs(e.Y - b)

const g = ao - e.X
		const h = c - e.Z
		const i = g * g + h * h

if
			al and f < 2 and am:GetState() == Enum.HumanoidStateType.Landed
			or not al and i < 16
		then
			return true
		end

if al or f > 2 then
			ah()
		end

am:Move(Vector3.new(g, 0, h).Unit, false)
		ad.PreRender:Wait()
	end

return false
end

const function ak(al)
return aj(al, false)
end

const function al(am)
return aj(am, true)
end

return {
	Reset = ai,
	MultiJump = ak,
	CoconutJump = al,
}
end a.bG=function()local ab=a.cache.bG if not ab then ab={c=aa()}a.cache.bG=ab end return ab.c end end do local function aa()
const ab = a.bB()
const ac = a.bA()

const ad= {
	KingBeetle = a.bC(),
	Glide = a.bD().Glide,
}

const ae = {
a.bE(),
a.bF(),
a.bG(),
}

for af, ag in ae do
	for ah, ai in ag do
		ad[ah] = ai
	end
end

const af= {
	BluePortal = "Blue Portal",
	RedPortal = "Red Portal",
	BlueCannon = "Blue Cannon",
	YellowCannon = "Yellow Cannon",
	Slingshot = "Slingshot",
}

const ag= {
	["20BeeGate"] = { Delay = 0.6, Duration = 5 },
	["Badge Guild"] = { Delay = 0.95, Duration = 4.7 },
	["Bamboo Field"] = { Delay = 1.25, Duration = 2 },
	["Blue Flower Field"] = { Delay = 0.7, Duration = 3.3 },
	["Blue HQ"] = { Delay = 0.4, Duration = 4.4 },
	["Brown Bear"] = { Delay = 1.4, Duration = 6 },
	["Cactus Field"] = { Delay = 0.95, Duration = 2.7 },
	["Clover Field"] = { Delay = 0.5, Duration = 4 },
	["Honey Bee"] = { Delay = 1.15, Duration = 6 },
	["Mountain Top Field"] = { Delay = 2.25, Duration = 0 },
	["Mythic Meteor Shower"] = { Delay = 0.95, Duration = 6 },
	["Pine Tree Forest"] = { Delay = 0.925, Duration = 5 },
	["Pineapple Patch"] = { Delay = 1.85, Duration = 3 },
	["Polar Bear"] = { Delay = 1.2, Duration = 1.4 },
	["Pumpkin Patch"] = { Delay = 0.95, Duration = 3.5 },
	["Rose Field"] = { Delay = 0.55, Duration = 3 },
	["Spider Field"] = { Delay = 0.9, Duration = 0.3 },
	["Star Hall"] = { Delay = 0.75, Duration = 4.15 },
	["Strawberry Field"] = { Delay = 0.7, Duration = 1.8 },
	["Stump Field"] = { Delay = 1.85, Duration = 5.4 },
	["Treat Dispenser"] = { Delay = 1.6, Duration = 2.3 },
}

return function(ah, ai)
const aj = ad[ah]
	if aj then
		return aj(ai)
	end

const ak = ag[ah]
	if ak then
		return ab(ai, ak.Delay, ak.Duration)
	end

const al = af[ah]
	if al then
		return ac(al)
	end

return nil
end
end a.bH=function()local ab=a.cache.bH if not ab then ab={c=aa()}a.cache.bH=ab end return ab.c end end do local function aa()a.b()

const function ac(ad)

const ae = #ad
	if ae == 0 then return nil end

if ae == 1 then
		return { Entry = ad[1], Axis = "X" }
	end

const af = ad[1].Position
	local ag, ah = af, af

for ai = 2, ae do
		const aj = ad[ai].Position
		ag = ag:Min(aj)
		ah = ah:Max(aj)
	end

const ai = ah - ag
	const aj= if ai.X >= ai.Y and ai.X >= ai.Z then "X" elseif ai.Y >= ai.Z then "Y" else "Z"

table.sort(ad, function(ak, al)
		return ak.Position[aj] < al.Position[aj]
	end)

const ak = (ae + 1) // 2
	const al= {}
	const am= {}

table.move(ad, 1, ak - 1, 1, al)
	table.move(ad, ak + 1, ae, 1, am)

return {
		Entry = ad[ak],
		Axis = aj,
		Left = ac(al),
		Right = ac(am),
	}
end

const function ad(
	ae,
	af,
	ag,
	ah,
	ai,
	aj
)
const ak, al = ae.Entry, ae.Axis
	local am, an = ae.Left, ae.Right

const ao= (af )[al] - (ak ).Position[al]
	const b = ao * ao

if ao > 0 then
		am, an = an, am
	end

if am then
		ag, ah = ad(am, af, ag, ah, ai, aj)
	end

if not (b <= ah) then
		return ag, ah
	end

const c = ak.Position - af
	const d = c:Dot(c)
	if
		d < ah
		and not (aj and aj[ak.Id])
		and not (ai and workspace:Raycast(af, c, ai))
	then
		ag, ah = ak.Id, d
	end

if an and b <= ah then
		return ad(an, af, ag, ah, ai, aj)
	end

return ag, ah
end

return function(ae)
	const af= {}
	for ag, ah in ae do
		af[#af + 1] = { Id = ag, Position = ah }
	end

const ag = ac(af)
	return function(ah, ai, aj, ak)
if not ag then
			return nil
		end

const al = ai or math.huge
		return (ad(ag, ah, nil, al * al, aj, ak))
	end
end
end a.bI=function()local ab=a.cache.bI if not ab then ab={c=aa()}a.cache.bI=ab end return ab.c end end do local function aa()
return {
	[1] = Vector3.new(47, 30, 479),
	[2] = Vector3.new(47, 30, 492),
	[3] = Vector3.new(47, 30, 505),
	[4] = Vector3.new(47, 30, 518),
	[5] = Vector3.new(47, 30, 531),
	[6] = Vector3.new(47, 30, 544),
	[7] = Vector3.new(47, 30, 557),
	[8] = Vector3.new(60, 30, 479),
	[9] = Vector3.new(60, 30, 492),
	[10] = Vector3.new(60, 30, 505),
	[11] = Vector3.new(60, 30, 518),
	[12] = Vector3.new(60, 30, 531),
	[13] = Vector3.new(60, 30, 544),
	[14] = Vector3.new(60, 30, 557),
	[15] = Vector3.new(73, 30, 479),
	[16] = Vector3.new(73, 30, 492),
	[17] = Vector3.new(73, 30, 505),
	[18] = Vector3.new(73, 30, 518),
	[19] = Vector3.new(73, 30, 531),
	[20] = Vector3.new(73, 30, 544),
	[21] = Vector3.new(73, 30, 557),
	[22] = Vector3.new(86, 30, 479),
	[23] = Vector3.new(86, 30, 492),
	[24] = Vector3.new(86, 30, 505),
	[25] = Vector3.new(86, 30, 518),
	[26] = Vector3.new(86, 30, 531),
	[27] = Vector3.new(86, 30, 544),
	[28] = Vector3.new(86, 30, 557),
	[31] = Vector3.new(99, 30, 505),
	[32] = Vector3.new(99, 30, 518),
	[33] = Vector3.new(99, 30, 531),
	[34] = Vector3.new(99, 30, 544),
	[35] = Vector3.new(99, 30, 557),
	[38] = Vector3.new(112, 30, 505),
	[39] = Vector3.new(112, 30, 518),
	[40] = Vector3.new(112, 30, 531),
	[41] = Vector3.new(112, 30, 544),
	[42] = Vector3.new(112, 30, 557),
	[43] = Vector3.new(89, 18, -61),
	[44] = Vector3.new(89, 18, -48),
	[45] = Vector3.new(89, 18, -35),
	[46] = Vector3.new(89, 18, -22),
	[47] = Vector3.new(89, 18, -9),
	[48] = Vector3.new(89, 18, 4),
	[49] = Vector3.new(102, 18, -61),
	[50] = Vector3.new(102, 18, -48),
	[51] = Vector3.new(102, 18, -35),
	[52] = Vector3.new(102, 18, -22),
	[53] = Vector3.new(102, 18, -9),
	[54] = Vector3.new(102, 18, 4),
	[55] = Vector3.new(115, 18, -61),
	[56] = Vector3.new(115, 18, -48),
	[57] = Vector3.new(115, 18, -35),
	[58] = Vector3.new(115, 18, -22),
	[59] = Vector3.new(115, 18, -9),
	[60] = Vector3.new(115, 18, 4),
	[61] = Vector3.new(128, 18, -61),
	[62] = Vector3.new(128, 18, -48),
	[63] = Vector3.new(128, 18, -35),
	[64] = Vector3.new(128, 18, -22),
	[65] = Vector3.new(128, 18, -9),
	[66] = Vector3.new(128, 18, 4),
	[67] = Vector3.new(141, 18, -61),
	[68] = Vector3.new(141, 18, -48),
	[69] = Vector3.new(141, 18, -35),
	[70] = Vector3.new(141, 18, -22),
	[71] = Vector3.new(141, 18, -9),
	[72] = Vector3.new(141, 18, 4),
	[73] = Vector3.new(154, 18, -61),
	[74] = Vector3.new(154, 18, -48),
	[75] = Vector3.new(154, 18, -35),
	[76] = Vector3.new(154, 18, -22),
	[77] = Vector3.new(154, 18, -9),
	[78] = Vector3.new(154, 18, 4),
	[79] = Vector3.new(167, 18, -61),
	[80] = Vector3.new(167, 18, -48),
	[81] = Vector3.new(167, 18, -35),
	[82] = Vector3.new(167, 18, -22),
	[83] = Vector3.new(167, 18, -9),
	[84] = Vector3.new(167, 18, 4),
	[85] = Vector3.new(180, 18, -61),
	[86] = Vector3.new(180, 18, -48),
	[87] = Vector3.new(180, 18, -35),
	[88] = Vector3.new(180, 18, -22),
	[89] = Vector3.new(180, 18, -9),
	[90] = Vector3.new(180, 18, 4),
	[91] = Vector3.new(193, 18, -61),
	[92] = Vector3.new(193, 18, -48),
	[93] = Vector3.new(193, 18, -35),
	[94] = Vector3.new(193, 18, -22),
	[95] = Vector3.new(193, 18, -9),
	[96] = Vector3.new(193, 18, 4),
	[97] = Vector3.new(206, 18, -61),
	[98] = Vector3.new(206, 18, -48),
	[99] = Vector3.new(206, 18, -35),
	[100] = Vector3.new(206, 18, -22),
	[101] = Vector3.new(206, 18, -9),
	[102] = Vector3.new(206, 18, 4),
	[103] = Vector3.new(29, 18, -48),
	[104] = Vector3.new(29, 18, -35),
	[105] = Vector3.new(29, 18, -22),
	[106] = Vector3.new(29, 18, -9),
	[107] = Vector3.new(29, 18, 4),
	[108] = Vector3.new(29, 18, 17),
	[109] = Vector3.new(29, 18, 30),
	[110] = Vector3.new(29, 18, 43),
	[112] = Vector3.new(42, 18, -48),
	[113] = Vector3.new(42, 18, -35),
	[114] = Vector3.new(42, 18, -22),
	[115] = Vector3.new(42, 18, -9),
	[116] = Vector3.new(42, 18, 4),
	[117] = Vector3.new(42, 18, 17),
	[118] = Vector3.new(42, 18, 30),
	[119] = Vector3.new(42, 18, 43),
	[121] = Vector3.new(55, 18, -48),
	[122] = Vector3.new(55, 18, -35),
	[123] = Vector3.new(55, 18, -22),
	[124] = Vector3.new(55, 18, -9),
	[125] = Vector3.new(55, 18, 4),
	[126] = Vector3.new(55, 18, 17),
	[127] = Vector3.new(55, 18, 30),
	[128] = Vector3.new(55, 18, 43),
	[130] = Vector3.new(68, 18, -48),
	[131] = Vector3.new(68, 18, -35),
	[132] = Vector3.new(68, 18, -22),
	[133] = Vector3.new(68, 18, -9),
	[134] = Vector3.new(68, 18, 4),
	[135] = Vector3.new(68, 18, 17),
	[136] = Vector3.new(68, 18, 30),
	[137] = Vector3.new(68, 18, 43),
	[139] = Vector3.new(81, 18, -48),
	[140] = Vector3.new(81, 18, -35),
	[141] = Vector3.new(81, 18, -22),
	[142] = Vector3.new(81, 18, -9),
	[143] = Vector3.new(81, 18, 4),
	[144] = Vector3.new(82, 18, 8),
	[146] = Vector3.new(81, 18, 43),
	[147] = Vector3.new(81, 18, 56),
	[148] = Vector3.new(-132, 18, 4),
	[149] = Vector3.new(-132, 18, 17),
	[151] = Vector3.new(-132, 18, 43),
	[152] = Vector3.new(-132, 18, 56),
	[153] = Vector3.new(-119, 18, 4),
	[154] = Vector3.new(-119, 18, 17),
	[155] = Vector3.new(-119, 18, 30),
	[156] = Vector3.new(-119, 18, 43),
	[157] = Vector3.new(-119, 18, 56),
	[158] = Vector3.new(-106, 18, 4),
	[159] = Vector3.new(-106, 18, 17),
	[160] = Vector3.new(-106, 18, 30),
	[161] = Vector3.new(-106, 18, 43),
	[162] = Vector3.new(-106, 18, 56),
	[163] = Vector3.new(169, 18, 20),
	[164] = Vector3.new(169, 18, 33),
	[165] = Vector3.new(169, 18, 46),
	[166] = Vector3.new(169, 18, 59),
	[167] = Vector3.new(182, 18, 20),
	[168] = Vector3.new(182, 18, 33),
	[169] = Vector3.new(182, 18, 46),
	[171] = Vector3.new(195, 18, 20),
	[172] = Vector3.new(195, 18, 33),
	[173] = Vector3.new(195, 18, 46),
	[174] = Vector3.new(195, 18, 59),
	[176] = Vector3.new(92, 34, 36),
	[177] = Vector3.new(92, 34, 49),
	[178] = Vector3.new(92, 34, 62),
	[179] = Vector3.new(105, 34, 23),
	[180] = Vector3.new(105, 34, 36),
	[181] = Vector3.new(105, 34, 49),
	[182] = Vector3.new(105, 34, 62),
	[183] = Vector3.new(118, 34, 23),
	[184] = Vector3.new(118, 34, 36),
	[185] = Vector3.new(118, 34, 49),
	[186] = Vector3.new(118, 34, 62),
	[188] = Vector3.new(131, 34, 36),
	[189] = Vector3.new(131, 34, 49),
	[190] = Vector3.new(131, 34, 62),
	[192] = Vector3.new(144, 34, 36),
	[193] = Vector3.new(144, 34, 49),
	[194] = Vector3.new(144, 34, 62),
	[195] = Vector3.new(157, 34, 23),
	[196] = Vector3.new(157, 34, 36),
	[197] = Vector3.new(157, 34, 49),
	[198] = Vector3.new(157, 34, 62),
	[199] = Vector3.new(121, 2, 149),
	[200] = Vector3.new(121, 2, 162),
	[201] = Vector3.new(121, 2, 175),
	[202] = Vector3.new(121, 2, 188),
	[203] = Vector3.new(121, 2, 201),
	[204] = Vector3.new(121, 2, 214),
	[205] = Vector3.new(121, 2, 227),
	[206] = Vector3.new(121, 2, 240),
	[207] = Vector3.new(134, 2, 149),
	[208] = Vector3.new(134, 2, 162),
	[209] = Vector3.new(134, 2, 175),
	[210] = Vector3.new(134, 2, 188),
	[211] = Vector3.new(134, 2, 201),
	[212] = Vector3.new(134, 2, 214),
	[213] = Vector3.new(134, 2, 227),
	[214] = Vector3.new(134, 2, 240),
	[215] = Vector3.new(147, 2, 149),
	[216] = Vector3.new(147, 2, 162),
	[217] = Vector3.new(147, 2, 175),
	[218] = Vector3.new(147, 2, 188),
	[219] = Vector3.new(147, 2, 201),
	[220] = Vector3.new(147, 2, 214),
	[221] = Vector3.new(147, 2, 227),
	[222] = Vector3.new(147, 2, 240),
	[223] = Vector3.new(160, 2, 149),
	[224] = Vector3.new(160, 2, 162),
	[225] = Vector3.new(160, 2, 175),
	[226] = Vector3.new(160, 2, 188),
	[227] = Vector3.new(160, 2, 201),
	[228] = Vector3.new(160, 2, 214),
	[229] = Vector3.new(160, 2, 227),
	[230] = Vector3.new(160, 2, 240),
	[231] = Vector3.new(173, 2, 149),
	[232] = Vector3.new(173, 2, 162),
	[233] = Vector3.new(173, 2, 175),
	[234] = Vector3.new(173, 2, 188),
	[235] = Vector3.new(173, 2, 201),
	[236] = Vector3.new(173, 2, 214),
	[237] = Vector3.new(173, 2, 227),
	[238] = Vector3.new(173, 2, 240),
	[239] = Vector3.new(186, 2, 149),
	[240] = Vector3.new(186, 2, 162),
	[241] = Vector3.new(186, 2, 175),
	[242] = Vector3.new(186, 2, 188),
	[243] = Vector3.new(186, 2, 201),
	[244] = Vector3.new(186, 2, 214),
	[245] = Vector3.new(186, 2, 227),
	[246] = Vector3.new(186, 2, 240),
	[247] = Vector3.new(199, 2, 149),
	[248] = Vector3.new(199, 2, 162),
	[249] = Vector3.new(199, 2, 175),
	[250] = Vector3.new(199, 2, 188),
	[251] = Vector3.new(199, 2, 201),
	[252] = Vector3.new(199, 2, 214),
	[253] = Vector3.new(199, 2, 227),
	[254] = Vector3.new(199, 2, 240),
	[255] = Vector3.new(212, 2, 149),
	[256] = Vector3.new(212, 2, 162),
	[257] = Vector3.new(212, 2, 175),
	[258] = Vector3.new(212, 2, 188),
	[259] = Vector3.new(212, 2, 201),
	[260] = Vector3.new(212, 2, 214),
	[261] = Vector3.new(212, 2, 227),
	[262] = Vector3.new(212, 2, 240),
	[263] = Vector3.new(225, 2, 149),
	[264] = Vector3.new(225, 2, 162),
	[265] = Vector3.new(225, 2, 175),
	[266] = Vector3.new(225, 2, 188),
	[267] = Vector3.new(225, 2, 201),
	[268] = Vector3.new(225, 2, 214),
	[269] = Vector3.new(225, 2, 227),
	[270] = Vector3.new(225, 2, 240),
	[271] = Vector3.new(238, 2, 149),
	[272] = Vector3.new(238, 2, 162),
	[273] = Vector3.new(238, 2, 175),
	[274] = Vector3.new(238, 2, 188),
	[275] = Vector3.new(238, 2, 201),
	[276] = Vector3.new(238, 2, 214),
	[277] = Vector3.new(238, 2, 227),
	[278] = Vector3.new(238, 2, 240),
	[279] = Vector3.new(29, 2, 68),
	[280] = Vector3.new(29, 2, 81),
	[281] = Vector3.new(29, 2, 94),
	[282] = Vector3.new(29, 2, 107),
	[283] = Vector3.new(29, 2, 120),
	[284] = Vector3.new(42, 2, 68),
	[285] = Vector3.new(42, 2, 81),
	[286] = Vector3.new(42, 2, 94),
	[287] = Vector3.new(42, 2, 107),
	[288] = Vector3.new(42, 2, 120),
	[289] = Vector3.new(55, 2, 68),
	[290] = Vector3.new(55, 2, 81),
	[291] = Vector3.new(55, 2, 94),
	[292] = Vector3.new(55, 2, 107),
	[293] = Vector3.new(55, 2, 120),
	[294] = Vector3.new(68, 2, 68),
	[295] = Vector3.new(68, 2, 81),
	[296] = Vector3.new(68, 2, 94),
	[297] = Vector3.new(68, 2, 107),
	[298] = Vector3.new(68, 2, 120),
	[299] = Vector3.new(81, 2, 68),
	[300] = Vector3.new(81, 2, 81),
	[301] = Vector3.new(81, 2, 94),
	[302] = Vector3.new(81, 2, 107),
	[303] = Vector3.new(81, 2, 120),
	[304] = Vector3.new(94, 2, 68),
	[305] = Vector3.new(94, 2, 81),
	[306] = Vector3.new(94, 2, 94),
	[307] = Vector3.new(94, 2, 107),
	[308] = Vector3.new(94, 2, 120),
	[309] = Vector3.new(107, 2, 68),
	[310] = Vector3.new(107, 2, 81),
	[311] = Vector3.new(107, 2, 94),
	[312] = Vector3.new(107, 2, 107),
	[313] = Vector3.new(107, 2, 120),
	[314] = Vector3.new(120, 2, 68),
	[315] = Vector3.new(120, 2, 81),
	[316] = Vector3.new(120, 2, 94),
	[317] = Vector3.new(120, 2, 107),
	[318] = Vector3.new(120, 2, 120),
	[319] = Vector3.new(133, 2, 68),
	[320] = Vector3.new(133, 2, 81),
	[321] = Vector3.new(133, 2, 94),
	[322] = Vector3.new(133, 2, 107),
	[323] = Vector3.new(133, 2, 120),
	[324] = Vector3.new(146, 2, 68),
	[325] = Vector3.new(146, 2, 81),
	[326] = Vector3.new(146, 2, 94),
	[327] = Vector3.new(146, 2, 107),
	[328] = Vector3.new(146, 2, 120),
	[329] = Vector3.new(159, 2, 68),
	[330] = Vector3.new(159, 2, 81),
	[331] = Vector3.new(159, 2, 94),
	[332] = Vector3.new(159, 2, 107),
	[333] = Vector3.new(159, 2, 120),
	[334] = Vector3.new(172, 2, 68),
	[335] = Vector3.new(172, 2, 81),
	[336] = Vector3.new(172, 2, 94),
	[337] = Vector3.new(172, 2, 107),
	[338] = Vector3.new(172, 2, 120),
	[339] = Vector3.new(185, 2, 68),
	[340] = Vector3.new(185, 2, 81),
	[341] = Vector3.new(185, 2, 94),
	[342] = Vector3.new(185, 2, 107),
	[343] = Vector3.new(185, 2, 120),
	[344] = Vector3.new(198, 2, 68),
	[345] = Vector3.new(198, 2, 81),
	[346] = Vector3.new(198, 2, 94),
	[347] = Vector3.new(198, 2, 107),
	[348] = Vector3.new(198, 2, 120),
	[349] = Vector3.new(211, 2, 68),
	[350] = Vector3.new(211, 2, 81),
	[351] = Vector3.new(211, 2, 94),
	[352] = Vector3.new(211, 2, 107),
	[353] = Vector3.new(211, 2, 120),
	[354] = Vector3.new(224, 2, 68),
	[355] = Vector3.new(224, 2, 81),
	[356] = Vector3.new(224, 2, 94),
	[357] = Vector3.new(224, 2, 107),
	[358] = Vector3.new(224, 2, 120),
	[359] = Vector3.new(237, 2, 68),
	[360] = Vector3.new(237, 2, 81),
	[361] = Vector3.new(237, 2, 94),
	[362] = Vector3.new(237, 2, 107),
	[363] = Vector3.new(237, 2, 120),
	[364] = Vector3.new(272, 2, 82),
	[365] = Vector3.new(272, 2, 95),
	[366] = Vector3.new(272, 2, 108),
	[367] = Vector3.new(272, 2, 121),
	[368] = Vector3.new(285, 2, 82),
	[369] = Vector3.new(285, 2, 95),
	[370] = Vector3.new(285, 2, 108),
	[371] = Vector3.new(285, 2, 121),
	[372] = Vector3.new(298, 2, 82),
	[373] = Vector3.new(298, 2, 95),
	[374] = Vector3.new(298, 2, 108),
	[375] = Vector3.new(298, 2, 121),
	[376] = Vector3.new(311, 2, 82),
	[377] = Vector3.new(311, 2, 95),
	[378] = Vector3.new(311, 2, 108),
	[379] = Vector3.new(311, 2, 121),
	[380] = Vector3.new(324, 2, 82),
	[381] = Vector3.new(324, 2, 95),
	[382] = Vector3.new(324, 2, 108),
	[383] = Vector3.new(324, 2, 121),
	[384] = Vector3.new(337, 2, 82),
	[385] = Vector3.new(337, 2, 95),
	[386] = Vector3.new(337, 2, 108),
	[387] = Vector3.new(337, 2, 121),
	[388] = Vector3.new(287, 56, 63),
	[389] = Vector3.new(287, 56, 76),
	[390] = Vector3.new(287, 56, 89),
	[391] = Vector3.new(300, 56, 63),
	[392] = Vector3.new(300, 56, 76),
	[393] = Vector3.new(300, 56, 89),
	[394] = Vector3.new(313, 56, 63),
	[395] = Vector3.new(313, 56, 76),
	[396] = Vector3.new(313, 56, 89),
	[397] = Vector3.new(326, 56, 63),
	[398] = Vector3.new(326, 56, 76),
	[399] = Vector3.new(326, 56, 89),
	[400] = Vector3.new(-372, 66, -214),
	[401] = Vector3.new(-372, 66, -201),
	[402] = Vector3.new(-372, 66, -188),
	[403] = Vector3.new(-372, 66, -175),
	[404] = Vector3.new(-372, 66, -162),
	[405] = Vector3.new(-372, 66, -149),
	[406] = Vector3.new(-372, 66, -136),
	[407] = Vector3.new(-372, 66, -123),
	[408] = Vector3.new(-372, 66, -110),
	[409] = Vector3.new(-372, 66, -97),
	[410] = Vector3.new(-372, 66, -84),
	[411] = Vector3.new(-372, 66, -71),
	[412] = Vector3.new(-359, 66, -214),
	[413] = Vector3.new(-359, 66, -201),
	[414] = Vector3.new(-359, 66, -188),
	[415] = Vector3.new(-359, 66, -175),
	[416] = Vector3.new(-359, 66, -162),
	[417] = Vector3.new(-359, 66, -149),
	[418] = Vector3.new(-359, 66, -136),
	[419] = Vector3.new(-359, 66, -123),
	[420] = Vector3.new(-359, 66, -110),
	[421] = Vector3.new(-359, 66, -97),
	[422] = Vector3.new(-359, 66, -84),
	[423] = Vector3.new(-359, 66, -71),
	[424] = Vector3.new(-346, 66, -214),
	[425] = Vector3.new(-346, 66, -201),
	[426] = Vector3.new(-346, 66, -188),
	[427] = Vector3.new(-346, 66, -175),
	[428] = Vector3.new(-346, 66, -162),
	[429] = Vector3.new(-346, 66, -149),
	[430] = Vector3.new(-346, 66, -136),
	[431] = Vector3.new(-346, 66, -123),
	[432] = Vector3.new(-346, 66, -110),
	[433] = Vector3.new(-346, 66, -97),
	[434] = Vector3.new(-346, 66, -84),
	[435] = Vector3.new(-346, 66, -71),
	[436] = Vector3.new(-333, 66, -214),
	[437] = Vector3.new(-333, 66, -201),
	[438] = Vector3.new(-333, 66, -188),
	[439] = Vector3.new(-333, 66, -175),
	[440] = Vector3.new(-333, 66, -162),
	[441] = Vector3.new(-333, 66, -149),
	[442] = Vector3.new(-333, 66, -136),
	[443] = Vector3.new(-333, 66, -123),
	[444] = Vector3.new(-333, 66, -110),
	[445] = Vector3.new(-333, 66, -97),
	[446] = Vector3.new(-333, 66, -84),
	[447] = Vector3.new(-333, 66, -71),
	[448] = Vector3.new(-320, 66, -214),
	[449] = Vector3.new(-320, 66, -201),
	[450] = Vector3.new(-320, 66, -188),
	[451] = Vector3.new(-320, 66, -175),
	[452] = Vector3.new(-320, 66, -162),
	[453] = Vector3.new(-320, 66, -149),
	[454] = Vector3.new(-320, 66, -136),
	[455] = Vector3.new(-320, 66, -123),
	[456] = Vector3.new(-320, 66, -110),
	[457] = Vector3.new(-320, 66, -97),
	[458] = Vector3.new(-320, 66, -84),
	[459] = Vector3.new(-320, 66, -71),
	[460] = Vector3.new(-307, 66, -214),
	[461] = Vector3.new(-307, 66, -201),
	[462] = Vector3.new(-307, 66, -188),
	[463] = Vector3.new(-307, 66, -175),
	[464] = Vector3.new(-307, 66, -162),
	[465] = Vector3.new(-307, 66, -149),
	[466] = Vector3.new(-307, 66, -136),
	[467] = Vector3.new(-307, 66, -123),
	[468] = Vector3.new(-307, 66, -110),
	[469] = Vector3.new(-307, 66, -97),
	[470] = Vector3.new(-307, 66, -84),
	[471] = Vector3.new(-307, 66, -71),
	[472] = Vector3.new(-294, 66, -214),
	[473] = Vector3.new(-294, 66, -201),
	[474] = Vector3.new(-294, 66, -188),
	[475] = Vector3.new(-294, 66, -175),
	[476] = Vector3.new(-294, 66, -162),
	[477] = Vector3.new(-294, 66, -149),
	[478] = Vector3.new(-294, 66, -136),
	[479] = Vector3.new(-294, 66, -123),
	[480] = Vector3.new(-294, 66, -110),
	[481] = Vector3.new(-294, 66, -97),
	[482] = Vector3.new(-294, 66, -84),
	[483] = Vector3.new(-294, 66, -71),
	[484] = Vector3.new(-281, 66, -214),
	[485] = Vector3.new(-281, 66, -201),
	[486] = Vector3.new(-281, 66, -188),
	[487] = Vector3.new(-281, 66, -175),
	[488] = Vector3.new(-281, 66, -162),
	[489] = Vector3.new(-281, 66, -149),
	[490] = Vector3.new(-281, 66, -136),
	[491] = Vector3.new(-281, 66, -123),
	[492] = Vector3.new(-281, 66, -110),
	[493] = Vector3.new(-281, 66, -97),
	[494] = Vector3.new(-281, 66, -84),
	[495] = Vector3.new(-281, 66, -71),
	[496] = Vector3.new(-268, 66, -214),
	[497] = Vector3.new(-268, 66, -201),
	[498] = Vector3.new(-268, 66, -188),
	[499] = Vector3.new(-268, 66, -175),
	[500] = Vector3.new(-268, 66, -162),
	[501] = Vector3.new(-268, 66, -149),
	[502] = Vector3.new(-268, 66, -136),
	[503] = Vector3.new(-268, 66, -123),
	[504] = Vector3.new(-268, 66, -110),
	[505] = Vector3.new(-268, 66, -97),
	[506] = Vector3.new(-268, 66, -84),
	[507] = Vector3.new(-268, 66, -71),
	[509] = Vector3.new(-255, 66, -201),
	[510] = Vector3.new(-255, 66, -188),
	[511] = Vector3.new(-255, 66, -175),
	[512] = Vector3.new(-255, 66, -162),
	[514] = Vector3.new(-255, 66, -136),
	[515] = Vector3.new(-255, 66, -123),
	[516] = Vector3.new(-255, 66, -110),
	[517] = Vector3.new(-255, 66, -97),
	[518] = Vector3.new(-255, 66, -84),
	[519] = Vector3.new(-255, 66, -71),
	[520] = Vector3.new(-242, 66, -214),
	[521] = Vector3.new(-242, 66, -201),
	[522] = Vector3.new(-242, 66, -188),
	[523] = Vector3.new(-242, 66, -175),
	[524] = Vector3.new(-242, 66, -162),
	[525] = Vector3.new(-242, 66, -149),
	[526] = Vector3.new(-242, 66, -136),
	[527] = Vector3.new(-242, 66, -123),
	[528] = Vector3.new(-242, 66, -110),
	[529] = Vector3.new(-242, 66, -97),
	[530] = Vector3.new(-242, 66, -84),
	[531] = Vector3.new(-242, 66, -71),
	[532] = Vector3.new(-229, 66, -214),
	[533] = Vector3.new(-229, 66, -201),
	[534] = Vector3.new(-229, 66, -188),
	[535] = Vector3.new(-229, 66, -175),
	[536] = Vector3.new(-229, 66, -162),
	[537] = Vector3.new(-229, 66, -149),
	[538] = Vector3.new(-229, 66, -136),
	[539] = Vector3.new(-229, 66, -123),
	[540] = Vector3.new(-229, 66, -110),
	[541] = Vector3.new(-229, 66, -97),
	[542] = Vector3.new(-229, 66, -84),
	[543] = Vector3.new(-227, 66, -68),
	[544] = Vector3.new(-216, 66, -214),
	[545] = Vector3.new(-216, 66, -201),
	[546] = Vector3.new(-216, 66, -188),
	[547] = Vector3.new(-216, 66, -175),
	[548] = Vector3.new(-216, 66, -162),
	[549] = Vector3.new(-216, 66, -149),
	[550] = Vector3.new(-216, 66, -136),
	[551] = Vector3.new(-216, 66, -123),
	[552] = Vector3.new(-216, 66, -110),
	[553] = Vector3.new(-216, 66, -97),
	[554] = Vector3.new(-223, 66, -82),
	[556] = Vector3.new(-203, 66, -214),
	[557] = Vector3.new(-203, 66, -201),
	[558] = Vector3.new(-203, 66, -188),
	[559] = Vector3.new(-203, 66, -175),
	[560] = Vector3.new(-203, 66, -162),
	[561] = Vector3.new(-203, 66, -149),
	[562] = Vector3.new(-203, 66, -136),
	[563] = Vector3.new(-203, 66, -123),
	[564] = Vector3.new(-203, 66, -110),
	[565] = Vector3.new(-203, 66, -97),
	[566] = Vector3.new(-203, 66, -84),
	[568] = Vector3.new(-190, 66, -214),
	[569] = Vector3.new(-190, 66, -201),
	[570] = Vector3.new(-190, 66, -188),
	[571] = Vector3.new(-190, 66, -175),
	[572] = Vector3.new(-190, 66, -162),
	[573] = Vector3.new(-190, 66, -149),
	[574] = Vector3.new(-190, 66, -136),
	[575] = Vector3.new(-190, 66, -123),
	[576] = Vector3.new(-190, 66, -110),
	[577] = Vector3.new(-190, 66, -97),
	[578] = Vector3.new(-190, 66, -84),
	[579] = Vector3.new(-190, 66, -71),
	[580] = Vector3.new(-177, 66, -214),
	[581] = Vector3.new(-177, 66, -201),
	[582] = Vector3.new(-177, 66, -188),
	[583] = Vector3.new(-177, 66, -175),
	[584] = Vector3.new(-177, 66, -162),
	[585] = Vector3.new(-177, 66, -149),
	[586] = Vector3.new(-177, 66, -136),
	[587] = Vector3.new(-177, 66, -123),
	[588] = Vector3.new(-177, 66, -110),
	[589] = Vector3.new(-177, 66, -97),
	[590] = Vector3.new(-177, 66, -84),
	[591] = Vector3.new(-177, 66, -71),
	[592] = Vector3.new(-164, 66, -214),
	[593] = Vector3.new(-164, 66, -201),
	[594] = Vector3.new(-164, 66, -188),
	[595] = Vector3.new(-164, 66, -175),
	[596] = Vector3.new(-164, 66, -162),
	[597] = Vector3.new(-164, 66, -149),
	[598] = Vector3.new(-164, 66, -136),
	[599] = Vector3.new(-164, 66, -123),
	[600] = Vector3.new(-164, 66, -110),
	[601] = Vector3.new(-164, 66, -97),
	[602] = Vector3.new(-164, 66, -84),
	[603] = Vector3.new(-164, 66, -71),
	[604] = Vector3.new(-151, 66, -214),
	[605] = Vector3.new(-151, 66, -201),
	[606] = Vector3.new(-151, 66, -188),
	[607] = Vector3.new(-151, 66, -175),
	[608] = Vector3.new(-151, 66, -162),
	[609] = Vector3.new(-151, 66, -149),
	[610] = Vector3.new(-151, 66, -136),
	[611] = Vector3.new(-151, 66, -123),
	[612] = Vector3.new(-151, 66, -110),
	[613] = Vector3.new(-151, 66, -97),
	[614] = Vector3.new(-151, 66, -84),
	[615] = Vector3.new(-151, 66, -71),
	[616] = Vector3.new(-138, 66, -214),
	[617] = Vector3.new(-138, 66, -201),
	[618] = Vector3.new(-138, 66, -188),
	[619] = Vector3.new(-138, 66, -175),
	[620] = Vector3.new(-138, 66, -162),
	[621] = Vector3.new(-138, 66, -149),
	[622] = Vector3.new(-138, 66, -136),
	[623] = Vector3.new(-138, 66, -123),
	[624] = Vector3.new(-138, 66, -110),
	[625] = Vector3.new(-138, 66, -97),
	[626] = Vector3.new(-138, 66, -84),
	[627] = Vector3.new(-138, 66, -71),
	[628] = Vector3.new(-125, 66, -214),
	[629] = Vector3.new(-125, 66, -201),
	[630] = Vector3.new(-125, 66, -188),
	[631] = Vector3.new(-125, 66, -175),
	[632] = Vector3.new(-125, 66, -162),
	[633] = Vector3.new(-125, 66, -149),
	[634] = Vector3.new(-125, 66, -136),
	[635] = Vector3.new(-125, 66, -123),
	[637] = Vector3.new(-125, 66, -97),
	[638] = Vector3.new(-125, 66, -84),
	[640] = Vector3.new(108, 31, 137),
	[641] = Vector3.new(108, 31, 150),
	[642] = Vector3.new(108, 31, 163),
	[643] = Vector3.new(108, 31, 176),
	[644] = Vector3.new(108, 31, 189),
	[645] = Vector3.new(108, 31, 202),
	[646] = Vector3.new(108, 31, 215),
	[647] = Vector3.new(108, 31, 228),
	[648] = Vector3.new(108, 31, 241),
	[649] = Vector3.new(108, 31, 254),
	[650] = Vector3.new(121, 31, 137),
	[651] = Vector3.new(121, 31, 150),
	[652] = Vector3.new(121, 31, 163),
	[653] = Vector3.new(121, 31, 176),
	[654] = Vector3.new(121, 31, 189),
	[655] = Vector3.new(121, 31, 202),
	[656] = Vector3.new(121, 31, 215),
	[657] = Vector3.new(121, 31, 228),
	[658] = Vector3.new(121, 31, 241),
	[659] = Vector3.new(121, 31, 254),
	[660] = Vector3.new(134, 31, 137),
	[661] = Vector3.new(134, 31, 150),
	[662] = Vector3.new(134, 31, 163),
	[663] = Vector3.new(134, 31, 176),
	[664] = Vector3.new(134, 31, 189),
	[665] = Vector3.new(134, 31, 202),
	[666] = Vector3.new(134, 31, 215),
	[667] = Vector3.new(134, 31, 228),
	[668] = Vector3.new(134, 31, 241),
	[669] = Vector3.new(134, 31, 254),
	[670] = Vector3.new(147, 31, 137),
	[671] = Vector3.new(147, 31, 150),
	[672] = Vector3.new(147, 31, 163),
	[673] = Vector3.new(147, 31, 176),
	[674] = Vector3.new(147, 31, 189),
	[675] = Vector3.new(147, 31, 202),
	[676] = Vector3.new(147, 31, 215),
	[677] = Vector3.new(147, 31, 228),
	[678] = Vector3.new(147, 31, 241),
	[679] = Vector3.new(147, 31, 254),
	[680] = Vector3.new(160, 31, 137),
	[681] = Vector3.new(160, 31, 150),
	[682] = Vector3.new(160, 31, 163),
	[683] = Vector3.new(160, 31, 176),
	[684] = Vector3.new(160, 31, 189),
	[685] = Vector3.new(160, 31, 202),
	[686] = Vector3.new(160, 31, 215),
	[687] = Vector3.new(160, 31, 228),
	[688] = Vector3.new(160, 31, 241),
	[689] = Vector3.new(160, 31, 254),
	[690] = Vector3.new(173, 31, 137),
	[691] = Vector3.new(173, 31, 150),
	[692] = Vector3.new(173, 31, 163),
	[693] = Vector3.new(173, 31, 176),
	[694] = Vector3.new(173, 31, 189),
	[695] = Vector3.new(173, 31, 202),
	[696] = Vector3.new(173, 31, 215),
	[697] = Vector3.new(173, 31, 228),
	[698] = Vector3.new(173, 31, 241),
	[699] = Vector3.new(173, 31, 254),
	[700] = Vector3.new(186, 31, 137),
	[701] = Vector3.new(186, 31, 150),
	[702] = Vector3.new(186, 31, 163),
	[703] = Vector3.new(186, 31, 176),
	[704] = Vector3.new(186, 31, 189),
	[705] = Vector3.new(186, 31, 202),
	[706] = Vector3.new(186, 31, 215),
	[707] = Vector3.new(186, 31, 228),
	[708] = Vector3.new(186, 31, 241),
	[709] = Vector3.new(186, 31, 254),
	[710] = Vector3.new(199, 31, 137),
	[711] = Vector3.new(199, 31, 150),
	[712] = Vector3.new(199, 31, 163),
	[713] = Vector3.new(199, 31, 176),
	[714] = Vector3.new(199, 31, 189),
	[715] = Vector3.new(199, 31, 202),
	[716] = Vector3.new(199, 31, 215),
	[717] = Vector3.new(199, 31, 228),
	[718] = Vector3.new(199, 31, 241),
	[719] = Vector3.new(199, 31, 254),
	[720] = Vector3.new(212, 31, 137),
	[721] = Vector3.new(212, 31, 150),
	[722] = Vector3.new(212, 31, 163),
	[723] = Vector3.new(212, 31, 176),
	[724] = Vector3.new(212, 31, 189),
	[725] = Vector3.new(212, 31, 202),
	[726] = Vector3.new(212, 31, 215),
	[727] = Vector3.new(212, 31, 228),
	[728] = Vector3.new(212, 31, 241),
	[729] = Vector3.new(212, 31, 254),
	[730] = Vector3.new(225, 31, 137),
	[731] = Vector3.new(225, 31, 150),
	[732] = Vector3.new(225, 31, 163),
	[733] = Vector3.new(225, 31, 176),
	[734] = Vector3.new(225, 31, 189),
	[735] = Vector3.new(225, 31, 202),
	[736] = Vector3.new(225, 31, 215),
	[737] = Vector3.new(225, 31, 228),
	[738] = Vector3.new(225, 31, 241),
	[740] = Vector3.new(238, 31, 137),
	[741] = Vector3.new(238, 31, 150),
	[742] = Vector3.new(238, 31, 163),
	[743] = Vector3.new(238, 31, 176),
	[744] = Vector3.new(238, 31, 189),
	[745] = Vector3.new(238, 31, 202),
	[746] = Vector3.new(238, 31, 215),
	[747] = Vector3.new(238, 31, 228),
	[748] = Vector3.new(238, 31, 241),
	[750] = Vector3.new(251, 31, 137),
	[751] = Vector3.new(251, 31, 150),
	[752] = Vector3.new(251, 31, 163),
	[753] = Vector3.new(251, 31, 176),
	[754] = Vector3.new(251, 31, 189),
	[755] = Vector3.new(251, 31, 202),
	[756] = Vector3.new(251, 31, 215),
	[757] = Vector3.new(251, 31, 228),
	[758] = Vector3.new(251, 31, 241),
	[760] = Vector3.new(272, 31, 159),
	[761] = Vector3.new(272, 31, 172),
	[762] = Vector3.new(285, 31, 159),
	[763] = Vector3.new(285, 31, 172),
	[764] = Vector3.new(298, 31, 159),
	[765] = Vector3.new(298, 31, 172),
	[766] = Vector3.new(311, 31, 159),
	[767] = Vector3.new(311, 31, 172),
	[768] = Vector3.new(324, 31, 159),
	[769] = Vector3.new(324, 31, 172),
	[770] = Vector3.new(337, 31, 159),
	[771] = Vector3.new(337, 31, 172),
	[772] = Vector3.new(350, 31, 159),
	[773] = Vector3.new(350, 31, 172),
	[774] = Vector3.new(363, 31, 159),
	[775] = Vector3.new(363, 31, 172),
	[776] = Vector3.new(291, 49, 185),
	[777] = Vector3.new(291, 49, 198),
	[778] = Vector3.new(304, 49, 185),
	[779] = Vector3.new(304, 49, 198),
	[780] = Vector3.new(317, 49, 185),
	[781] = Vector3.new(317, 49, 198),
	[782] = Vector3.new(330, 49, 185),
	[783] = Vector3.new(330, 49, 198),
	[786] = Vector3.new(300, 59, 209),
	[787] = Vector3.new(300, 59, 222),
	[788] = Vector3.new(313, 59, 209),
	[789] = Vector3.new(313, 59, 222),
	[790] = Vector3.new(326, 59, 209),
	[791] = Vector3.new(326, 59, 222),
	[792] = Vector3.new(339, 59, 209),
	[793] = Vector3.new(339, 59, 222),
	[794] = Vector3.new(308, 71, 228),
	[795] = Vector3.new(308, 71, 241),
	[796] = Vector3.new(308, 71, 254),
	[797] = Vector3.new(321, 71, 228),
	[798] = Vector3.new(321, 71, 241),
	[799] = Vector3.new(321, 71, 254),
	[800] = Vector3.new(334, 71, 228),
	[802] = Vector3.new(334, 71, 254),
	[803] = Vector3.new(347, 71, 228),
	[804] = Vector3.new(347, 71, 241),
	[805] = Vector3.new(347, 71, 254),
	[806] = Vector3.new(-310, 69, 430),
	[807] = Vector3.new(-310, 69, 443),
	[808] = Vector3.new(-310, 69, 456),
	[809] = Vector3.new(-310, 69, 469),
	[810] = Vector3.new(-310, 69, 482),
	[811] = Vector3.new(-310, 69, 495),
	[812] = Vector3.new(-310, 69, 508),
	[813] = Vector3.new(-297, 69, 430),
	[814] = Vector3.new(-297, 69, 443),
	[815] = Vector3.new(-297, 69, 456),
	[816] = Vector3.new(-297, 69, 469),
	[817] = Vector3.new(-297, 69, 482),
	[818] = Vector3.new(-297, 69, 495),
	[819] = Vector3.new(-297, 69, 508),
	[820] = Vector3.new(-284, 69, 430),
	[821] = Vector3.new(-284, 69, 443),
	[822] = Vector3.new(-284, 69, 456),
	[823] = Vector3.new(-284, 69, 469),
	[824] = Vector3.new(-284, 69, 482),
	[825] = Vector3.new(-284, 69, 495),
	[826] = Vector3.new(-284, 69, 508),
	[827] = Vector3.new(-271, 69, 430),
	[828] = Vector3.new(-271, 69, 443),
	[829] = Vector3.new(-271, 69, 456),
	[830] = Vector3.new(-271, 69, 469),
	[831] = Vector3.new(-271, 69, 482),
	[832] = Vector3.new(-271, 69, 495),
	[833] = Vector3.new(-271, 69, 508),
	[834] = Vector3.new(-258, 69, 430),
	[835] = Vector3.new(-258, 69, 443),
	[836] = Vector3.new(-258, 69, 456),
	[837] = Vector3.new(-258, 69, 469),
	[838] = Vector3.new(-258, 69, 482),
	[839] = Vector3.new(-258, 69, 495),
	[840] = Vector3.new(-258, 69, 508),
	[841] = Vector3.new(-245, 69, 430),
	[842] = Vector3.new(-245, 69, 443),
	[843] = Vector3.new(-245, 69, 456),
	[844] = Vector3.new(-245, 69, 469),
	[845] = Vector3.new(-245, 69, 482),
	[846] = Vector3.new(-245, 69, 495),
	[847] = Vector3.new(-245, 69, 508),
	[848] = Vector3.new(-232, 69, 430),
	[849] = Vector3.new(-232, 69, 443),
	[850] = Vector3.new(-232, 69, 456),
	[851] = Vector3.new(-232, 69, 469),
	[852] = Vector3.new(-232, 69, 482),
	[853] = Vector3.new(-232, 69, 495),
	[854] = Vector3.new(-232, 69, 508),
	[855] = Vector3.new(-219, 69, 430),
	[856] = Vector3.new(-219, 69, 443),
	[857] = Vector3.new(-219, 69, 456),
	[858] = Vector3.new(-219, 69, 469),
	[859] = Vector3.new(-219, 69, 482),
	[860] = Vector3.new(-219, 69, 495),
	[861] = Vector3.new(-219, 69, 508),
	[862] = Vector3.new(-206, 69, 430),
	[863] = Vector3.new(-206, 69, 443),
	[864] = Vector3.new(-206, 69, 456),
	[865] = Vector3.new(-206, 69, 469),
	[866] = Vector3.new(-206, 69, 482),
	[867] = Vector3.new(-206, 69, 495),
	[868] = Vector3.new(-206, 69, 508),
	[869] = Vector3.new(-118, 2, 214),
	[870] = Vector3.new(-118, 2, 227),
	[871] = Vector3.new(-118, 2, 240),
	[872] = Vector3.new(-118, 2, 253),
	[873] = Vector3.new(-105, 2, 214),
	[874] = Vector3.new(-105, 2, 227),
	[875] = Vector3.new(-105, 2, 240),
	[876] = Vector3.new(-105, 2, 253),
	[877] = Vector3.new(-92, 2, 214),
	[878] = Vector3.new(-92, 2, 227),
	[879] = Vector3.new(-92, 2, 240),
	[880] = Vector3.new(-92, 2, 253),
	[881] = Vector3.new(-79, 2, 214),
	[882] = Vector3.new(-79, 2, 227),
	[883] = Vector3.new(-79, 2, 240),
	[884] = Vector3.new(-79, 2, 253),
	[885] = Vector3.new(-66, 2, 214),
	[886] = Vector3.new(-66, 2, 227),
	[887] = Vector3.new(-66, 2, 240),
	[888] = Vector3.new(-66, 2, 253),
	[889] = Vector3.new(-53, 2, 214),
	[890] = Vector3.new(-53, 2, 227),
	[891] = Vector3.new(-53, 2, 240),
	[892] = Vector3.new(-53, 2, 253),
	[893] = Vector3.new(-40, 2, 214),
	[894] = Vector3.new(-40, 2, 227),
	[895] = Vector3.new(-40, 2, 240),
	[896] = Vector3.new(-40, 2, 253),
	[897] = Vector3.new(-27, 2, 214),
	[898] = Vector3.new(-27, 2, 227),
	[899] = Vector3.new(-27, 2, 240),
	[900] = Vector3.new(-27, 2, 253),
	[901] = Vector3.new(-14, 2, 214),
	[902] = Vector3.new(-14, 2, 227),
	[903] = Vector3.new(-14, 2, 240),
	[904] = Vector3.new(-14, 2, 253),
	[905] = Vector3.new(-1, 2, 214),
	[906] = Vector3.new(-1, 2, 227),
	[907] = Vector3.new(-1, 2, 240),
	[908] = Vector3.new(-1, 2, 253),
	[909] = Vector3.new(12, 2, 214),
	[910] = Vector3.new(12, 2, 227),
	[911] = Vector3.new(12, 2, 240),
	[912] = Vector3.new(12, 2, 253),
	[913] = Vector3.new(25, 2, 214),
	[914] = Vector3.new(25, 2, 227),
	[915] = Vector3.new(25, 2, 240),
	[916] = Vector3.new(25, 2, 253),
	[917] = Vector3.new(38, 2, 214),
	[918] = Vector3.new(38, 2, 227),
	[919] = Vector3.new(38, 2, 240),
	[920] = Vector3.new(38, 2, 253),
	[921] = Vector3.new(51, 2, 214),
	[922] = Vector3.new(51, 2, 227),
	[923] = Vector3.new(51, 2, 240),
	[924] = Vector3.new(51, 2, 253),
	[925] = Vector3.new(20, 174, -241),
	[929] = Vector3.new(20, 174, -189),
	[930] = Vector3.new(20, 174, -176),
	[931] = Vector3.new(20, 174, -163),
	[932] = Vector3.new(20, 174, -150),
	[933] = Vector3.new(20, 174, -137),
	[934] = Vector3.new(20, 174, -124),
	[935] = Vector3.new(20, 174, -111),
	[936] = Vector3.new(33, 174, -241),
	[937] = Vector3.new(33, 174, -228),
	[938] = Vector3.new(33, 174, -215),
	[939] = Vector3.new(33, 174, -202),
	[940] = Vector3.new(33, 174, -189),
	[941] = Vector3.new(33, 174, -176),
	[942] = Vector3.new(33, 174, -163),
	[943] = Vector3.new(33, 174, -150),
	[944] = Vector3.new(33, 174, -137),
	[945] = Vector3.new(33, 174, -124),
	[946] = Vector3.new(33, 174, -111),
	[947] = Vector3.new(46, 174, -241),
	[948] = Vector3.new(46, 174, -228),
	[949] = Vector3.new(46, 174, -215),
	[950] = Vector3.new(46, 174, -202),
	[951] = Vector3.new(46, 174, -189),
	[952] = Vector3.new(46, 174, -176),
	[953] = Vector3.new(46, 174, -163),
	[954] = Vector3.new(46, 174, -150),
	[955] = Vector3.new(46, 174, -137),
	[956] = Vector3.new(46, 174, -124),
	[957] = Vector3.new(46, 174, -111),
	[958] = Vector3.new(59, 174, -241),
	[959] = Vector3.new(59, 174, -228),
	[960] = Vector3.new(59, 174, -215),
	[961] = Vector3.new(59, 174, -202),
	[962] = Vector3.new(59, 174, -189),
	[963] = Vector3.new(59, 174, -176),
	[964] = Vector3.new(59, 174, -163),
	[965] = Vector3.new(59, 174, -150),
	[966] = Vector3.new(59, 174, -137),
	[967] = Vector3.new(59, 174, -124),
	[968] = Vector3.new(59, 174, -111),
	[969] = Vector3.new(72, 174, -241),
	[970] = Vector3.new(72, 174, -228),
	[971] = Vector3.new(72, 174, -215),
	[972] = Vector3.new(72, 174, -202),
	[973] = Vector3.new(72, 174, -189),
	[974] = Vector3.new(72, 174, -176),
	[975] = Vector3.new(72, 174, -163),
	[976] = Vector3.new(72, 174, -150),
	[977] = Vector3.new(72, 174, -137),
	[978] = Vector3.new(72, 174, -124),
	[979] = Vector3.new(72, 174, -111),
	[980] = Vector3.new(85, 174, -241),
	[981] = Vector3.new(85, 174, -228),
	[982] = Vector3.new(85, 174, -215),
	[983] = Vector3.new(85, 174, -202),
	[984] = Vector3.new(85, 174, -189),
	[985] = Vector3.new(85, 174, -176),
	[986] = Vector3.new(85, 174, -163),
	[987] = Vector3.new(85, 174, -150),
	[988] = Vector3.new(85, 174, -137),
	[989] = Vector3.new(85, 174, -124),
	[990] = Vector3.new(85, 174, -111),
	[991] = Vector3.new(98, 174, -241),
	[992] = Vector3.new(98, 174, -228),
	[993] = Vector3.new(98, 174, -215),
	[994] = Vector3.new(98, 174, -202),
	[995] = Vector3.new(98, 174, -189),
	[996] = Vector3.new(98, 174, -176),
	[997] = Vector3.new(98, 174, -163),
	[998] = Vector3.new(98, 174, -150),
	[999] = Vector3.new(98, 174, -137),
	[1000] = Vector3.new(98, 174, -124),
	[1001] = Vector3.new(98, 174, -111),
	[1003] = Vector3.new(111, 174, -228),
	[1004] = Vector3.new(111, 174, -215),
	[1005] = Vector3.new(111, 174, -202),
	[1006] = Vector3.new(111, 174, -189),
	[1007] = Vector3.new(111, 174, -176),
	[1008] = Vector3.new(111, 174, -163),
	[1009] = Vector3.new(111, 174, -150),
	[1010] = Vector3.new(111, 174, -137),
	[1011] = Vector3.new(111, 174, -124),
	[1012] = Vector3.new(111, 174, -111),
	[1015] = Vector3.new(124, 174, -215),
	[1016] = Vector3.new(124, 174, -202),
	[1017] = Vector3.new(124, 174, -189),
	[1018] = Vector3.new(124, 174, -176),
	[1019] = Vector3.new(124, 174, -163),
	[1020] = Vector3.new(124, 174, -150),
	[1021] = Vector3.new(124, 174, -137),
	[1022] = Vector3.new(124, 174, -124),
	[1023] = Vector3.new(124, 174, -111),
	[1027] = Vector3.new(-44, 174, -129),
	[1028] = Vector3.new(-44, 174, -116),
	[1029] = Vector3.new(-44, 174, -103),
	[1030] = Vector3.new(-31, 174, -168),
	[1031] = Vector3.new(-31, 174, -155),
	[1032] = Vector3.new(-31, 174, -142),
	[1033] = Vector3.new(-31, 174, -129),
	[1034] = Vector3.new(-31, 174, -116),
	[1035] = Vector3.new(-31, 174, -103),
	[1036] = Vector3.new(-18, 174, -168),
	[1037] = Vector3.new(-18, 174, -155),
	[1038] = Vector3.new(-18, 174, -142),
	[1039] = Vector3.new(-18, 174, -129),
	[1040] = Vector3.new(-18, 174, -116),
	[1041] = Vector3.new(-18, 174, -103),
	[1048] = Vector3.new(-50, 230, -591),
	[1049] = Vector3.new(-50, 230, -578),
	[1050] = Vector3.new(-50, 230, -565),
	[1051] = Vector3.new(-50, 230, -552),
	[1052] = Vector3.new(-50, 230, -539),
	[1053] = Vector3.new(-50, 230, -526),
	[1054] = Vector3.new(-50, 230, -513),
	[1055] = Vector3.new(-50, 230, -500),
	[1056] = Vector3.new(-50, 230, -487),
	[1057] = Vector3.new(-50, 230, -474),
	[1058] = Vector3.new(-50, 230, -461),
	[1059] = Vector3.new(-37, 230, -591),
	[1060] = Vector3.new(-37, 230, -578),
	[1061] = Vector3.new(-37, 230, -565),
	[1062] = Vector3.new(-37, 230, -552),
	[1063] = Vector3.new(-37, 230, -539),
	[1064] = Vector3.new(-37, 230, -526),
	[1065] = Vector3.new(-37, 230, -513),
	[1066] = Vector3.new(-37, 230, -500),
	[1067] = Vector3.new(-37, 230, -487),
	[1068] = Vector3.new(-37, 230, -474),
	[1069] = Vector3.new(-37, 230, -461),
	[1070] = Vector3.new(-24, 230, -591),
	[1071] = Vector3.new(-24, 230, -578),
	[1072] = Vector3.new(-24, 230, -565),
	[1073] = Vector3.new(-24, 230, -552),
	[1074] = Vector3.new(-24, 230, -539),
	[1075] = Vector3.new(-24, 230, -526),
	[1076] = Vector3.new(-24, 230, -513),
	[1077] = Vector3.new(-24, 230, -500),
	[1078] = Vector3.new(-24, 230, -487),
	[1079] = Vector3.new(-24, 230, -474),
	[1080] = Vector3.new(-24, 230, -461),
	[1081] = Vector3.new(-11, 230, -591),
	[1082] = Vector3.new(-11, 230, -578),
	[1083] = Vector3.new(-11, 230, -565),
	[1084] = Vector3.new(-11, 230, -552),
	[1085] = Vector3.new(-11, 230, -539),
	[1086] = Vector3.new(-11, 230, -526),
	[1087] = Vector3.new(-11, 230, -513),
	[1088] = Vector3.new(-11, 230, -500),
	[1089] = Vector3.new(-11, 230, -487),
	[1090] = Vector3.new(-11, 230, -474),
	[1091] = Vector3.new(-11, 230, -461),
	[1092] = Vector3.new(2, 230, -591),
	[1093] = Vector3.new(2, 230, -578),
	[1094] = Vector3.new(2, 230, -565),
	[1095] = Vector3.new(2, 230, -552),
	[1096] = Vector3.new(2, 230, -539),
	[1097] = Vector3.new(2, 230, -526),
	[1098] = Vector3.new(2, 230, -513),
	[1099] = Vector3.new(2, 230, -500),
	[1100] = Vector3.new(2, 230, -487),
	[1101] = Vector3.new(2, 230, -474),
	[1102] = Vector3.new(2, 230, -461),
	[1110] = Vector3.new(15, 230, -500),
	[1111] = Vector3.new(15, 230, -487),
	[1112] = Vector3.new(15, 230, -474),
	[1113] = Vector3.new(15, 230, -461),
	[1121] = Vector3.new(28, 230, -500),
	[1122] = Vector3.new(28, 230, -487),
	[1123] = Vector3.new(28, 230, -474),
	[1124] = Vector3.new(28, 230, -461),
	[1132] = Vector3.new(41, 230, -500),
	[1133] = Vector3.new(41, 230, -487),
	[1134] = Vector3.new(41, 230, -474),
	[1135] = Vector3.new(41, 230, -461),
	[1143] = Vector3.new(54, 230, -500),
	[1144] = Vector3.new(54, 230, -487),
	[1145] = Vector3.new(54, 230, -474),
	[1146] = Vector3.new(54, 230, -461),
	[1147] = Vector3.new(67, 230, -591),
	[1148] = Vector3.new(67, 230, -578),
	[1149] = Vector3.new(67, 230, -565),
	[1150] = Vector3.new(67, 230, -552),
	[1151] = Vector3.new(67, 230, -539),
	[1152] = Vector3.new(67, 230, -526),
	[1153] = Vector3.new(67, 230, -513),
	[1154] = Vector3.new(67, 230, -500),
	[1155] = Vector3.new(67, 230, -487),
	[1156] = Vector3.new(67, 230, -474),
	[1157] = Vector3.new(67, 230, -461),
	[1158] = Vector3.new(80, 230, -591),
	[1159] = Vector3.new(80, 230, -578),
	[1160] = Vector3.new(80, 230, -565),
	[1161] = Vector3.new(80, 230, -552),
	[1162] = Vector3.new(80, 230, -539),
	[1163] = Vector3.new(80, 230, -526),
	[1164] = Vector3.new(80, 230, -513),
	[1165] = Vector3.new(80, 230, -500),
	[1166] = Vector3.new(80, 230, -487),
	[1167] = Vector3.new(80, 230, -474),
	[1168] = Vector3.new(80, 230, -461),
	[1169] = Vector3.new(93, 230, -591),
	[1170] = Vector3.new(93, 230, -578),
	[1171] = Vector3.new(93, 230, -565),
	[1172] = Vector3.new(93, 230, -552),
	[1173] = Vector3.new(93, 230, -539),
	[1174] = Vector3.new(93, 230, -526),
	[1175] = Vector3.new(93, 230, -513),
	[1176] = Vector3.new(93, 230, -500),
	[1177] = Vector3.new(93, 230, -487),
	[1178] = Vector3.new(93, 230, -474),
	[1179] = Vector3.new(93, 230, -461),
	[1180] = Vector3.new(106, 230, -591),
	[1181] = Vector3.new(106, 230, -578),
	[1182] = Vector3.new(106, 230, -565),
	[1183] = Vector3.new(106, 230, -552),
	[1184] = Vector3.new(106, 230, -539),
	[1185] = Vector3.new(106, 230, -526),
	[1186] = Vector3.new(106, 230, -513),
	[1187] = Vector3.new(106, 230, -500),
	[1188] = Vector3.new(106, 230, -487),
	[1189] = Vector3.new(106, 230, -474),
	[1190] = Vector3.new(106, 230, -461),
	[1191] = Vector3.new(119, 230, -591),
	[1192] = Vector3.new(119, 230, -578),
	[1193] = Vector3.new(119, 230, -565),
	[1194] = Vector3.new(119, 230, -552),
	[1195] = Vector3.new(119, 230, -539),
	[1196] = Vector3.new(119, 230, -526),
	[1197] = Vector3.new(119, 230, -513),
	[1198] = Vector3.new(119, 230, -500),
	[1199] = Vector3.new(119, 230, -487),
	[1200] = Vector3.new(119, 230, -474),
	[1201] = Vector3.new(119, 230, -461),
	[1202] = Vector3.new(-157, 1, 71),
	[1203] = Vector3.new(-157, 1, 84),
	[1204] = Vector3.new(-157, 1, 97),
	[1205] = Vector3.new(-157, 1, 110),
	[1206] = Vector3.new(-157, 1, 123),
	[1207] = Vector3.new(-157, 1, 136),
	[1208] = Vector3.new(-157, 1, 149),
	[1209] = Vector3.new(-157, 1, 162),
	[1210] = Vector3.new(-157, 1, 175),
	[1211] = Vector3.new(-157, 1, 188),
	[1213] = Vector3.new(-144, 1, 71),
	[1214] = Vector3.new(-144, 1, 84),
	[1215] = Vector3.new(-144, 1, 97),
	[1216] = Vector3.new(-144, 1, 110),
	[1217] = Vector3.new(-144, 1, 123),
	[1218] = Vector3.new(-144, 1, 136),
	[1219] = Vector3.new(-144, 1, 149),
	[1220] = Vector3.new(-144, 1, 162),
	[1221] = Vector3.new(-144, 1, 175),
	[1222] = Vector3.new(-144, 1, 188),
	[1223] = Vector3.new(-144, 1, 201),
	[1224] = Vector3.new(-131, 1, 71),
	[1225] = Vector3.new(-131, 1, 84),
	[1226] = Vector3.new(-131, 1, 97),
	[1227] = Vector3.new(-131, 1, 110),
	[1228] = Vector3.new(-131, 1, 123),
	[1231] = Vector3.new(-131, 1, 162),
	[1232] = Vector3.new(-131, 1, 175),
	[1233] = Vector3.new(-131, 1, 188),
	[1234] = Vector3.new(-131, 1, 201),
	[1235] = Vector3.new(-118, 1, 71),
	[1236] = Vector3.new(-118, 1, 84),
	[1237] = Vector3.new(-118, 1, 97),
	[1238] = Vector3.new(-118, 1, 110),
	[1239] = Vector3.new(-118, 1, 123),
	[1240] = Vector3.new(-118, 1, 136),
	[1241] = Vector3.new(-118, 1, 149),
	[1242] = Vector3.new(-118, 1, 162),
	[1243] = Vector3.new(-118, 1, 175),
	[1244] = Vector3.new(-118, 1, 188),
	[1245] = Vector3.new(-118, 1, 201),
	[1246] = Vector3.new(-105, 1, 71),
	[1247] = Vector3.new(-105, 1, 84),
	[1248] = Vector3.new(-105, 1, 97),
	[1249] = Vector3.new(-105, 1, 110),
	[1250] = Vector3.new(-105, 1, 123),
	[1251] = Vector3.new(-105, 1, 136),
	[1252] = Vector3.new(-105, 1, 149),
	[1253] = Vector3.new(-105, 1, 162),
	[1254] = Vector3.new(-105, 1, 175),
	[1255] = Vector3.new(-105, 1, 188),
	[1256] = Vector3.new(-105, 1, 201),
	[1257] = Vector3.new(-92, 1, 71),
	[1258] = Vector3.new(-92, 1, 84),
	[1259] = Vector3.new(-92, 1, 97),
	[1260] = Vector3.new(-92, 1, 110),
	[1261] = Vector3.new(-92, 1, 123),
	[1262] = Vector3.new(-92, 1, 136),
	[1263] = Vector3.new(-92, 1, 149),
	[1264] = Vector3.new(-92, 1, 162),
	[1265] = Vector3.new(-92, 1, 175),
	[1266] = Vector3.new(-92, 1, 188),
	[1267] = Vector3.new(-92, 1, 201),
	[1268] = Vector3.new(-79, 1, 71),
	[1269] = Vector3.new(-79, 1, 84),
	[1270] = Vector3.new(-79, 1, 97),
	[1271] = Vector3.new(-79, 1, 110),
	[1272] = Vector3.new(-79, 1, 123),
	[1273] = Vector3.new(-79, 1, 136),
	[1274] = Vector3.new(-79, 1, 149),
	[1275] = Vector3.new(-79, 1, 162),
	[1276] = Vector3.new(-79, 1, 175),
	[1277] = Vector3.new(-79, 1, 188),
	[1278] = Vector3.new(-79, 1, 201),
	[1279] = Vector3.new(-66, 1, 71),
	[1280] = Vector3.new(-66, 1, 84),
	[1281] = Vector3.new(-66, 1, 97),
	[1282] = Vector3.new(-66, 1, 110),
	[1283] = Vector3.new(-66, 1, 123),
	[1284] = Vector3.new(-66, 1, 136),
	[1285] = Vector3.new(-66, 1, 149),
	[1286] = Vector3.new(-66, 1, 162),
	[1287] = Vector3.new(-66, 1, 175),
	[1288] = Vector3.new(-66, 1, 188),
	[1289] = Vector3.new(-66, 1, 201),
	[1290] = Vector3.new(-53, 1, 71),
	[1291] = Vector3.new(-53, 1, 84),
	[1292] = Vector3.new(-53, 1, 97),
	[1294] = Vector3.new(-53, 1, 123),
	[1295] = Vector3.new(-53, 1, 136),
	[1296] = Vector3.new(-53, 1, 149),
	[1297] = Vector3.new(-53, 1, 162),
	[1298] = Vector3.new(-53, 1, 175),
	[1299] = Vector3.new(-53, 1, 188),
	[1300] = Vector3.new(-53, 1, 201),
	[1301] = Vector3.new(-40, 1, 71),
	[1302] = Vector3.new(-40, 1, 84),
	[1303] = Vector3.new(-40, 1, 97),
	[1304] = Vector3.new(-40, 1, 110),
	[1305] = Vector3.new(-40, 1, 123),
	[1306] = Vector3.new(-40, 1, 136),
	[1307] = Vector3.new(-40, 1, 149),
	[1308] = Vector3.new(-40, 1, 162),
	[1309] = Vector3.new(-40, 1, 175),
	[1310] = Vector3.new(-40, 1, 188),
	[1311] = Vector3.new(-40, 1, 201),
	[1312] = Vector3.new(-27, 1, 71),
	[1313] = Vector3.new(-27, 1, 84),
	[1314] = Vector3.new(-27, 1, 97),
	[1315] = Vector3.new(-27, 1, 110),
	[1316] = Vector3.new(-27, 1, 123),
	[1317] = Vector3.new(-27, 1, 136),
	[1318] = Vector3.new(-27, 1, 149),
	[1319] = Vector3.new(-27, 1, 162),
	[1320] = Vector3.new(-27, 1, 175),
	[1321] = Vector3.new(-27, 1, 188),
	[1322] = Vector3.new(-27, 1, 201),
	[1323] = Vector3.new(-535, 121, 470),
	[1324] = Vector3.new(-535, 121, 483),
	[1325] = Vector3.new(-535, 121, 496),
	[1326] = Vector3.new(-535, 121, 509),
	[1327] = Vector3.new(-535, 121, 522),
	[1328] = Vector3.new(-535, 121, 535),
	[1329] = Vector3.new(-535, 121, 548),
	[1330] = Vector3.new(-535, 121, 561),
	[1331] = Vector3.new(-535, 121, 574),
	[1332] = Vector3.new(-535, 121, 587),
	[1333] = Vector3.new(-535, 121, 600),
	[1334] = Vector3.new(-522, 121, 470),
	[1335] = Vector3.new(-522, 121, 483),
	[1336] = Vector3.new(-522, 121, 496),
	[1337] = Vector3.new(-522, 121, 509),
	[1338] = Vector3.new(-522, 121, 522),
	[1339] = Vector3.new(-522, 121, 535),
	[1340] = Vector3.new(-522, 121, 548),
	[1341] = Vector3.new(-522, 121, 561),
	[1342] = Vector3.new(-522, 121, 574),
	[1343] = Vector3.new(-522, 121, 587),
	[1344] = Vector3.new(-522, 121, 600),
	[1345] = Vector3.new(-509, 121, 470),
	[1346] = Vector3.new(-509, 121, 483),
	[1347] = Vector3.new(-509, 121, 496),
	[1348] = Vector3.new(-509, 121, 509),
	[1349] = Vector3.new(-509, 121, 522),
	[1350] = Vector3.new(-509, 121, 535),
	[1351] = Vector3.new(-509, 121, 548),
	[1352] = Vector3.new(-509, 121, 561),
	[1353] = Vector3.new(-509, 121, 574),
	[1354] = Vector3.new(-509, 121, 587),
	[1355] = Vector3.new(-509, 121, 600),
	[1356] = Vector3.new(-496, 121, 470),
	[1357] = Vector3.new(-496, 121, 483),
	[1358] = Vector3.new(-496, 121, 496),
	[1359] = Vector3.new(-496, 121, 509),
	[1360] = Vector3.new(-496, 121, 522),
	[1361] = Vector3.new(-496, 121, 535),
	[1362] = Vector3.new(-496, 121, 548),
	[1363] = Vector3.new(-496, 121, 561),
	[1364] = Vector3.new(-496, 121, 574),
	[1365] = Vector3.new(-496, 121, 587),
	[1366] = Vector3.new(-496, 121, 600),
	[1367] = Vector3.new(-483, 121, 470),
	[1368] = Vector3.new(-483, 121, 483),
	[1369] = Vector3.new(-483, 121, 496),
	[1370] = Vector3.new(-483, 121, 509),
	[1371] = Vector3.new(-483, 121, 522),
	[1372] = Vector3.new(-483, 121, 535),
	[1373] = Vector3.new(-483, 121, 548),
	[1374] = Vector3.new(-483, 121, 561),
	[1375] = Vector3.new(-483, 121, 574),
	[1376] = Vector3.new(-483, 121, 587),
	[1377] = Vector3.new(-483, 121, 600),
	[1378] = Vector3.new(-470, 121, 470),
	[1379] = Vector3.new(-470, 121, 483),
	[1380] = Vector3.new(-470, 121, 496),
	[1381] = Vector3.new(-470, 121, 509),
	[1382] = Vector3.new(-470, 121, 522),
	[1383] = Vector3.new(-470, 121, 535),
	[1384] = Vector3.new(-470, 121, 548),
	[1385] = Vector3.new(-470, 121, 561),
	[1386] = Vector3.new(-470, 121, 574),
	[1387] = Vector3.new(-470, 121, 587),
	[1388] = Vector3.new(-470, 121, 600),
	[1389] = Vector3.new(-457, 121, 470),
	[1390] = Vector3.new(-457, 121, 483),
	[1391] = Vector3.new(-457, 121, 496),
	[1392] = Vector3.new(-457, 121, 509),
	[1393] = Vector3.new(-457, 121, 522),
	[1394] = Vector3.new(-457, 121, 535),
	[1395] = Vector3.new(-457, 121, 548),
	[1396] = Vector3.new(-457, 121, 561),
	[1397] = Vector3.new(-457, 121, 574),
	[1398] = Vector3.new(-457, 121, 587),
	[1399] = Vector3.new(-457, 121, 600),
	[1400] = Vector3.new(-444, 121, 470),
	[1401] = Vector3.new(-444, 121, 483),
	[1402] = Vector3.new(-444, 121, 496),
	[1403] = Vector3.new(-444, 121, 509),
	[1404] = Vector3.new(-444, 121, 522),
	[1405] = Vector3.new(-444, 121, 535),
	[1406] = Vector3.new(-444, 121, 548),
	[1407] = Vector3.new(-444, 121, 561),
	[1408] = Vector3.new(-444, 121, 574),
	[1409] = Vector3.new(-444, 121, 587),
	[1410] = Vector3.new(-444, 121, 600),
	[1411] = Vector3.new(-544, 136, 369),
	[1412] = Vector3.new(-544, 136, 382),
	[1413] = Vector3.new(-544, 136, 395),
	[1414] = Vector3.new(-544, 136, 408),
	[1415] = Vector3.new(-544, 136, 421),
	[1416] = Vector3.new(-544, 136, 434),
	[1417] = Vector3.new(-544, 136, 447),
	[1418] = Vector3.new(-544, 136, 460),
	[1419] = Vector3.new(-531, 136, 369),
	[1420] = Vector3.new(-531, 136, 382),
	[1421] = Vector3.new(-531, 136, 395),
	[1422] = Vector3.new(-531, 136, 408),
	[1423] = Vector3.new(-531, 136, 421),
	[1424] = Vector3.new(-531, 136, 434),
	[1425] = Vector3.new(-531, 136, 447),
	[1426] = Vector3.new(-531, 136, 460),
	[1427] = Vector3.new(-518, 136, 369),
	[1428] = Vector3.new(-518, 136, 382),
	[1429] = Vector3.new(-518, 136, 395),
	[1430] = Vector3.new(-518, 136, 408),
	[1431] = Vector3.new(-518, 136, 421),
	[1432] = Vector3.new(-518, 136, 434),
	[1433] = Vector3.new(-518, 136, 447),
	[1434] = Vector3.new(-518, 136, 460),
	[1435] = Vector3.new(-505, 136, 369),
	[1437] = Vector3.new(-505, 136, 395),
	[1438] = Vector3.new(-505, 136, 408),
	[1439] = Vector3.new(-505, 136, 421),
	[1442] = Vector3.new(-505, 136, 460),
	[1443] = Vector3.new(-492, 136, 369),
	[1444] = Vector3.new(-492, 136, 382),
	[1445] = Vector3.new(-492, 136, 395),
	[1448] = Vector3.new(-492, 136, 434),
	[1449] = Vector3.new(-492, 136, 447),
	[1450] = Vector3.new(-492, 136, 460),
	[1451] = Vector3.new(-479, 136, 369),
	[1452] = Vector3.new(-479, 136, 382),
	[1453] = Vector3.new(-479, 136, 395),
	[1456] = Vector3.new(-479, 136, 434),
	[1457] = Vector3.new(-479, 136, 447),
	[1458] = Vector3.new(-479, 136, 460),
	[1459] = Vector3.new(-466, 136, 369),
	[1460] = Vector3.new(-466, 136, 382),
	[1461] = Vector3.new(-466, 136, 395),
	[1462] = Vector3.new(-466, 136, 408),
	[1463] = Vector3.new(-466, 136, 421),
	[1464] = Vector3.new(-466, 136, 434),
	[1465] = Vector3.new(-466, 136, 447),
	[1466] = Vector3.new(-466, 136, 460),
	[1467] = Vector3.new(-453, 136, 369),
	[1468] = Vector3.new(-453, 136, 382),
	[1469] = Vector3.new(-453, 136, 395),
	[1470] = Vector3.new(-453, 136, 408),
	[1471] = Vector3.new(-453, 136, 421),
	[1472] = Vector3.new(-453, 136, 434),
	[1473] = Vector3.new(-453, 136, 447),
	[1474] = Vector3.new(-453, 136, 460),
	[1475] = Vector3.new(-440, 136, 369),
	[1476] = Vector3.new(-440, 136, 382),
	[1477] = Vector3.new(-440, 136, 395),
	[1478] = Vector3.new(-440, 136, 408),
	[1479] = Vector3.new(-440, 136, 421),
	[1480] = Vector3.new(-440, 136, 434),
	[1481] = Vector3.new(-440, 136, 447),
	[1482] = Vector3.new(-440, 136, 460),
	[1483] = Vector3.new(-372, 66, -252),
	[1484] = Vector3.new(-372, 66, -239),
	[1485] = Vector3.new(-372, 66, -226),
	[1486] = Vector3.new(-359, 66, -252),
	[1487] = Vector3.new(-359, 66, -239),
	[1488] = Vector3.new(-359, 66, -226),
	[1489] = Vector3.new(-346, 66, -252),
	[1490] = Vector3.new(-346, 66, -239),
	[1491] = Vector3.new(-346, 66, -226),
	[1492] = Vector3.new(-333, 66, -252),
	[1493] = Vector3.new(-333, 66, -239),
	[1494] = Vector3.new(-333, 66, -226),
	[1495] = Vector3.new(-320, 66, -252),
	[1496] = Vector3.new(-320, 66, -239),
	[1497] = Vector3.new(-320, 66, -226),
	[1498] = Vector3.new(-307, 66, -252),
	[1499] = Vector3.new(-307, 66, -239),
	[1500] = Vector3.new(-307, 66, -226),
	[1501] = Vector3.new(-294, 66, -252),
	[1502] = Vector3.new(-294, 66, -239),
	[1503] = Vector3.new(-294, 66, -226),
	[1504] = Vector3.new(-281, 66, -252),
	[1505] = Vector3.new(-281, 66, -239),
	[1506] = Vector3.new(-281, 66, -226),
	[1507] = Vector3.new(-268, 66, -252),
	[1508] = Vector3.new(-268, 66, -239),
	[1509] = Vector3.new(-268, 66, -226),
	[1510] = Vector3.new(-255, 66, -252),
	[1511] = Vector3.new(-255, 66, -239),
	[1512] = Vector3.new(-255, 66, -226),
	[1513] = Vector3.new(-242, 66, -252),
	[1514] = Vector3.new(-242, 66, -239),
	[1515] = Vector3.new(-242, 66, -226),
	[1517] = Vector3.new(-435, 66, -48),
	[1518] = Vector3.new(-435, 66, -35),
	[1519] = Vector3.new(-435, 66, -22),
	[1520] = Vector3.new(-435, 66, -9),
	[1521] = Vector3.new(-435, 66, 4),
	[1522] = Vector3.new(-435, 66, 17),
	[1523] = Vector3.new(-435, 66, 30),
	[1526] = Vector3.new(-422, 66, -61),
	[1527] = Vector3.new(-422, 66, -48),
	[1528] = Vector3.new(-422, 66, -35),
	[1529] = Vector3.new(-422, 66, -22),
	[1530] = Vector3.new(-422, 66, -9),
	[1531] = Vector3.new(-422, 66, 4),
	[1532] = Vector3.new(-422, 66, 17),
	[1533] = Vector3.new(-422, 66, 30),
	[1534] = Vector3.new(-422, 66, 43),
	[1536] = Vector3.new(-409, 66, -61),
	[1537] = Vector3.new(-409, 66, -48),
	[1538] = Vector3.new(-409, 66, -35),
	[1539] = Vector3.new(-409, 66, -22),
	[1540] = Vector3.new(-409, 66, -9),
	[1541] = Vector3.new(-409, 66, 4),
	[1542] = Vector3.new(-409, 66, 17),
	[1543] = Vector3.new(-409, 66, 30),
	[1544] = Vector3.new(-409, 66, 43),
	[1545] = Vector3.new(-409, 66, 56),
	[1546] = Vector3.new(-396, 66, -61),
	[1547] = Vector3.new(-396, 66, -48),
	[1548] = Vector3.new(-396, 66, -35),
	[1549] = Vector3.new(-396, 66, -22),
	[1550] = Vector3.new(-396, 66, -9),
	[1551] = Vector3.new(-396, 66, 4),
	[1552] = Vector3.new(-396, 66, 17),
	[1553] = Vector3.new(-396, 66, 30),
	[1554] = Vector3.new(-396, 66, 43),
	[1555] = Vector3.new(-396, 66, 56),
	[1556] = Vector3.new(-383, 66, -61),
	[1557] = Vector3.new(-383, 66, -48),
	[1558] = Vector3.new(-383, 66, -35),
	[1559] = Vector3.new(-383, 66, -22),
	[1560] = Vector3.new(-383, 66, -9),
	[1561] = Vector3.new(-383, 66, 4),
	[1562] = Vector3.new(-383, 66, 17),
	[1563] = Vector3.new(-383, 66, 30),
	[1564] = Vector3.new(-383, 66, 43),
	[1565] = Vector3.new(-383, 66, 56),
	[1566] = Vector3.new(-474, 66, -110),
	[1567] = Vector3.new(-474, 66, -97),
	[1568] = Vector3.new(-474, 66, -84),
	[1569] = Vector3.new(-461, 66, -110),
	[1570] = Vector3.new(-461, 66, -97),
	[1571] = Vector3.new(-461, 66, -84),
	[1573] = Vector3.new(-448, 66, -97),
	[1574] = Vector3.new(-448, 66, -84),
	[1576] = Vector3.new(-435, 66, -97),
	[1577] = Vector3.new(-435, 66, -84),
	[1580] = Vector3.new(-422, 66, -84),
	[1583] = Vector3.new(-409, 66, -84),
	[1585] = Vector3.new(-396, 66, -97),
	[1586] = Vector3.new(-396, 66, -84),
	[1587] = Vector3.new(-383, 66, -110),
	[1588] = Vector3.new(-383, 66, -97),
	[1589] = Vector3.new(-383, 66, -84),
	[1590] = Vector3.new(-474, 88, -129),
	[1591] = Vector3.new(-474, 88, -116),
	[1592] = Vector3.new(-461, 88, -129),
	[1593] = Vector3.new(-461, 88, -116),
	[1594] = Vector3.new(-448, 88, -129),
	[1595] = Vector3.new(-448, 88, -116),
	[1596] = Vector3.new(-435, 88, -129),
	[1597] = Vector3.new(-435, 88, -116),
	[1598] = Vector3.new(-422, 88, -129),
	[1599] = Vector3.new(-422, 88, -116),
	[1600] = Vector3.new(-409, 88, -129),
	[1601] = Vector3.new(-409, 88, -116),
	[1602] = Vector3.new(-396, 88, -129),
	[1603] = Vector3.new(-396, 88, -116),
	[1604] = Vector3.new(-383, 88, -129),
	[1605] = Vector3.new(-383, 88, -116),
	[1606] = Vector3.new(-396, 88, -245),
	[1607] = Vector3.new(-396, 88, -232),
	[1608] = Vector3.new(-396, 88, -219),
	[1609] = Vector3.new(-396, 88, -206),
	[1610] = Vector3.new(-396, 88, -193),
	[1611] = Vector3.new(-396, 88, -180),
	[1612] = Vector3.new(-396, 88, -167),
	[1613] = Vector3.new(-396, 88, -154),
	[1614] = Vector3.new(-396, 88, -141),
	[1615] = Vector3.new(-383, 88, -245),
	[1616] = Vector3.new(-383, 88, -232),
	[1617] = Vector3.new(-383, 88, -219),
	[1618] = Vector3.new(-383, 88, -206),
	[1619] = Vector3.new(-383, 88, -193),
	[1620] = Vector3.new(-383, 88, -180),
	[1621] = Vector3.new(-383, 88, -167),
	[1622] = Vector3.new(-383, 88, -154),
	[1623] = Vector3.new(-383, 88, -141),
	[1624] = Vector3.new(-472, 102, -247),
	[1625] = Vector3.new(-472, 102, -234),
	[1626] = Vector3.new(-472, 102, -221),
	[1627] = Vector3.new(-472, 102, -208),
	[1628] = Vector3.new(-459, 102, -247),
	[1629] = Vector3.new(-459, 102, -234),
	[1630] = Vector3.new(-459, 102, -221),
	[1631] = Vector3.new(-459, 102, -208),
	[1632] = Vector3.new(-446, 102, -247),
	[1633] = Vector3.new(-446, 102, -234),
	[1634] = Vector3.new(-446, 102, -221),
	[1635] = Vector3.new(-446, 102, -208),
	[1636] = Vector3.new(-470, 109, -188),
	[1637] = Vector3.new(-470, 109, -175),
	[1638] = Vector3.new(-470, 109, -162),
	[1639] = Vector3.new(-470, 109, -149),
	[1640] = Vector3.new(-470, 109, -136),
	[1641] = Vector3.new(-457, 109, -188),
	[1644] = Vector3.new(-457, 109, -149),
	[1645] = Vector3.new(-457, 109, -136),
	[1646] = Vector3.new(-444, 109, -188),
	[1649] = Vector3.new(-444, 109, -149),
	[1650] = Vector3.new(-444, 109, -136),
	[1651] = Vector3.new(-431, 109, -188),
	[1652] = Vector3.new(-431, 109, -175),
	[1655] = Vector3.new(-431, 109, -136),
	[1656] = Vector3.new(-418, 109, -188),
	[1657] = Vector3.new(-418, 109, -175),
	[1658] = Vector3.new(-418, 109, -162),
	[1659] = Vector3.new(-418, 109, -149),
	[1660] = Vector3.new(-418, 109, -136),
	[1661] = Vector3.new(-405, 109, -188),
	[1662] = Vector3.new(-405, 109, -175),
	[1663] = Vector3.new(-405, 109, -162),
	[1664] = Vector3.new(-405, 109, -149),
	[1665] = Vector3.new(-405, 109, -136),
	[1667] = Vector3.new(-531, 66, -10),
	[1668] = Vector3.new(-531, 66, 3),
	[1669] = Vector3.new(-531, 66, 16),
	[1671] = Vector3.new(-518, 66, -23),
	[1675] = Vector3.new(-518, 66, 29),
	[1676] = Vector3.new(-505, 66, -23),
	[1680] = Vector3.new(-505, 66, 29),
	[1681] = Vector3.new(-492, 66, -23),
	[1682] = Vector3.new(-492, 66, -10),
	[1683] = Vector3.new(-492, 66, 3),
	[1684] = Vector3.new(-492, 66, 16),
	[1685] = Vector3.new(-492, 66, 29),
	[1686] = Vector3.new(-479, 66, -23),
	[1687] = Vector3.new(-479, 66, -10),
	[1688] = Vector3.new(-479, 66, 3),
	[1689] = Vector3.new(-479, 66, 16),
	[1690] = Vector3.new(-479, 66, 29),
	[1691] = Vector3.new(-466, 66, -23),
	[1692] = Vector3.new(-466, 66, -10),
	[1693] = Vector3.new(-466, 66, 3),
	[1694] = Vector3.new(-466, 66, 16),
	[1695] = Vector3.new(-466, 66, 29),
	[1696] = Vector3.new(197, 66, -247),
	[1697] = Vector3.new(197, 66, -234),
	[1698] = Vector3.new(197, 66, -221),
	[1699] = Vector3.new(197, 66, -208),
	[1700] = Vector3.new(197, 66, -195),
	[1701] = Vector3.new(197, 66, -182),
	[1702] = Vector3.new(197, 66, -169),
	[1703] = Vector3.new(210, 66, -247),
	[1704] = Vector3.new(210, 66, -234),
	[1705] = Vector3.new(210, 66, -221),
	[1706] = Vector3.new(210, 66, -208),
	[1707] = Vector3.new(210, 66, -195),
	[1708] = Vector3.new(210, 66, -182),
	[1709] = Vector3.new(210, 66, -169),
	[1710] = Vector3.new(223, 66, -247),
	[1711] = Vector3.new(223, 66, -234),
	[1712] = Vector3.new(223, 66, -221),
	[1713] = Vector3.new(223, 66, -208),
	[1714] = Vector3.new(223, 66, -195),
	[1715] = Vector3.new(223, 66, -182),
	[1716] = Vector3.new(223, 66, -169),
	[1717] = Vector3.new(236, 66, -247),
	[1718] = Vector3.new(236, 66, -234),
	[1719] = Vector3.new(236, 66, -221),
	[1720] = Vector3.new(236, 66, -208),
	[1721] = Vector3.new(236, 66, -195),
	[1722] = Vector3.new(236, 66, -182),
	[1723] = Vector3.new(236, 66, -169),
	[1724] = Vector3.new(249, 66, -247),
	[1725] = Vector3.new(249, 66, -234),
	[1726] = Vector3.new(249, 66, -221),
	[1727] = Vector3.new(249, 66, -208),
	[1728] = Vector3.new(249, 66, -195),
	[1729] = Vector3.new(249, 66, -182),
	[1730] = Vector3.new(249, 66, -169),
	[1731] = Vector3.new(262, 66, -247),
	[1732] = Vector3.new(262, 66, -234),
	[1733] = Vector3.new(262, 66, -221),
	[1734] = Vector3.new(262, 66, -208),
	[1735] = Vector3.new(262, 66, -195),
	[1736] = Vector3.new(262, 66, -182),
	[1737] = Vector3.new(262, 66, -169),
	[1738] = Vector3.new(275, 66, -247),
	[1739] = Vector3.new(275, 66, -234),
	[1740] = Vector3.new(275, 66, -221),
	[1741] = Vector3.new(275, 66, -208),
	[1742] = Vector3.new(275, 66, -195),
	[1743] = Vector3.new(275, 66, -182),
	[1744] = Vector3.new(275, 66, -169),
	[1745] = Vector3.new(288, 66, -247),
	[1746] = Vector3.new(288, 66, -234),
	[1747] = Vector3.new(288, 66, -221),
	[1748] = Vector3.new(288, 66, -208),
	[1749] = Vector3.new(288, 66, -195),
	[1750] = Vector3.new(288, 66, -182),
	[1751] = Vector3.new(288, 66, -169),
	[1752] = Vector3.new(301, 66, -247),
	[1753] = Vector3.new(301, 66, -234),
	[1754] = Vector3.new(301, 66, -221),
	[1755] = Vector3.new(301, 66, -208),
	[1756] = Vector3.new(301, 66, -195),
	[1757] = Vector3.new(301, 66, -182),
	[1758] = Vector3.new(301, 66, -169),
	[1759] = Vector3.new(314, 66, -247),
	[1760] = Vector3.new(314, 66, -234),
	[1761] = Vector3.new(314, 66, -221),
	[1762] = Vector3.new(314, 66, -208),
	[1763] = Vector3.new(314, 66, -195),
	[1764] = Vector3.new(314, 66, -182),
	[1765] = Vector3.new(314, 66, -169),
	[1766] = Vector3.new(130, 66, -139),
	[1767] = Vector3.new(130, 66, -126),
	[1768] = Vector3.new(130, 66, -113),
	[1769] = Vector3.new(130, 66, -100),
	[1770] = Vector3.new(130, 66, -87),
	[1771] = Vector3.new(143, 66, -139),
	[1772] = Vector3.new(143, 66, -126),
	[1773] = Vector3.new(143, 66, -113),
	[1774] = Vector3.new(143, 66, -100),
	[1775] = Vector3.new(143, 66, -87),
	[1776] = Vector3.new(156, 66, -139),
	[1777] = Vector3.new(156, 66, -126),
	[1778] = Vector3.new(156, 66, -113),
	[1779] = Vector3.new(156, 66, -100),
	[1780] = Vector3.new(156, 66, -87),
	[1781] = Vector3.new(169, 66, -139),
	[1782] = Vector3.new(169, 66, -126),
	[1783] = Vector3.new(169, 66, -113),
	[1784] = Vector3.new(169, 66, -100),
	[1785] = Vector3.new(169, 66, -87),
	[1786] = Vector3.new(182, 66, -139),
	[1787] = Vector3.new(182, 66, -126),
	[1788] = Vector3.new(182, 66, -113),
	[1789] = Vector3.new(182, 66, -100),
	[1790] = Vector3.new(182, 66, -87),
	[1792] = Vector3.new(195, 66, -126),
	[1793] = Vector3.new(195, 66, -113),
	[1794] = Vector3.new(195, 66, -100),
	[1795] = Vector3.new(195, 66, -87),
	[1797] = Vector3.new(208, 66, -126),
	[1798] = Vector3.new(208, 66, -113),
	[1799] = Vector3.new(208, 66, -100),
	[1800] = Vector3.new(208, 66, -87),
	[1801] = Vector3.new(221, 66, -139),
	[1802] = Vector3.new(221, 66, -126),
	[1803] = Vector3.new(221, 66, -113),
	[1804] = Vector3.new(221, 66, -100),
	[1805] = Vector3.new(221, 66, -87),
	[1806] = Vector3.new(234, 66, -139),
	[1807] = Vector3.new(234, 66, -126),
	[1808] = Vector3.new(234, 66, -113),
	[1809] = Vector3.new(234, 66, -100),
	[1810] = Vector3.new(234, 66, -87),
	[1811] = Vector3.new(247, 66, -139),
	[1812] = Vector3.new(247, 66, -126),
	[1813] = Vector3.new(247, 66, -113),
	[1814] = Vector3.new(247, 66, -100),
	[1815] = Vector3.new(247, 66, -87),
	[1816] = Vector3.new(260, 66, -139),
	[1817] = Vector3.new(260, 66, -126),
	[1818] = Vector3.new(260, 66, -113),
	[1819] = Vector3.new(260, 66, -100),
	[1820] = Vector3.new(260, 66, -87),
	[1821] = Vector3.new(273, 66, -139),
	[1822] = Vector3.new(273, 66, -126),
	[1823] = Vector3.new(273, 66, -113),
	[1824] = Vector3.new(273, 66, -100),
	[1825] = Vector3.new(273, 66, -87),
	[1826] = Vector3.new(286, 66, -139),
	[1827] = Vector3.new(286, 66, -126),
	[1828] = Vector3.new(286, 66, -113),
	[1829] = Vector3.new(286, 66, -100),
	[1830] = Vector3.new(286, 66, -87),
	[1831] = Vector3.new(-389, 18, 90),
	[1832] = Vector3.new(-389, 18, 103),
	[1833] = Vector3.new(-389, 18, 116),
	[1838] = Vector3.new(-376, 18, 90),
	[1839] = Vector3.new(-376, 18, 103),
	[1840] = Vector3.new(-376, 18, 116),
	[1841] = Vector3.new(-376, 18, 129),
	[1842] = Vector3.new(-376, 18, 142),
	[1843] = Vector3.new(-376, 18, 155),
	[1844] = Vector3.new(-376, 18, 168),
	[1845] = Vector3.new(-363, 18, 90),
	[1846] = Vector3.new(-363, 18, 103),
	[1847] = Vector3.new(-363, 18, 116),
	[1848] = Vector3.new(-363, 18, 129),
	[1849] = Vector3.new(-363, 18, 142),
	[1850] = Vector3.new(-363, 18, 155),
	[1851] = Vector3.new(-363, 18, 168),
	[1852] = Vector3.new(-350, 18, 90),
	[1853] = Vector3.new(-350, 18, 103),
	[1854] = Vector3.new(-350, 18, 116),
	[1855] = Vector3.new(-350, 18, 129),
	[1856] = Vector3.new(-350, 18, 142),
	[1857] = Vector3.new(-350, 18, 155),
	[1858] = Vector3.new(-350, 18, 168),
	[1859] = Vector3.new(-337, 18, 90),
	[1860] = Vector3.new(-337, 18, 103),
	[1861] = Vector3.new(-337, 18, 116),
	[1862] = Vector3.new(-337, 18, 129),
	[1863] = Vector3.new(-337, 18, 142),
	[1864] = Vector3.new(-337, 18, 155),
	[1865] = Vector3.new(-337, 18, 168),
	[1866] = Vector3.new(-324, 18, 90),
	[1867] = Vector3.new(-324, 18, 103),
	[1868] = Vector3.new(-324, 18, 116),
	[1869] = Vector3.new(-324, 18, 129),
	[1870] = Vector3.new(-324, 18, 142),
	[1871] = Vector3.new(-324, 18, 155),
	[1872] = Vector3.new(-324, 18, 168),
	[1873] = Vector3.new(-311, 18, 90),
	[1874] = Vector3.new(-311, 18, 103),
	[1875] = Vector3.new(-311, 18, 116),
	[1876] = Vector3.new(-311, 18, 129),
	[1877] = Vector3.new(-311, 18, 142),
	[1878] = Vector3.new(-311, 18, 155),
	[1879] = Vector3.new(-311, 18, 168),
	[1880] = Vector3.new(-298, 18, 90),
	[1881] = Vector3.new(-298, 18, 103),
	[1882] = Vector3.new(-298, 18, 116),
	[1883] = Vector3.new(-298, 18, 129),
	[1884] = Vector3.new(-298, 18, 142),
	[1885] = Vector3.new(-298, 18, 155),
	[1886] = Vector3.new(-298, 18, 168),
	[1887] = Vector3.new(-285, 18, 90),
	[1888] = Vector3.new(-285, 18, 103),
	[1889] = Vector3.new(-285, 18, 116),
	[1890] = Vector3.new(-285, 18, 129),
	[1891] = Vector3.new(-285, 18, 142),
	[1892] = Vector3.new(-285, 18, 155),
	[1893] = Vector3.new(-285, 18, 168),
	[1894] = Vector3.new(-272, 18, 90),
	[1895] = Vector3.new(-272, 18, 103),
	[1896] = Vector3.new(-272, 18, 116),
	[1897] = Vector3.new(-272, 18, 129),
	[1898] = Vector3.new(-272, 18, 142),
	[1899] = Vector3.new(-272, 18, 155),
	[1900] = Vector3.new(-272, 18, 168),
	[1906] = Vector3.new(-379, 18, 188),
	[1907] = Vector3.new(-379, 18, 201),
	[1908] = Vector3.new(-379, 18, 214),
	[1909] = Vector3.new(-379, 18, 227),
	[1910] = Vector3.new(-379, 18, 240),
	[1911] = Vector3.new(-366, 18, 188),
	[1912] = Vector3.new(-366, 18, 201),
	[1913] = Vector3.new(-366, 18, 214),
	[1914] = Vector3.new(-366, 18, 227),
	[1915] = Vector3.new(-366, 18, 240),
	[1916] = Vector3.new(-353, 18, 188),
	[1917] = Vector3.new(-353, 18, 201),
	[1918] = Vector3.new(-353, 18, 214),
	[1919] = Vector3.new(-353, 18, 227),
	[1920] = Vector3.new(-353, 18, 240),
	[1921] = Vector3.new(-340, 18, 188),
	[1922] = Vector3.new(-340, 18, 201),
	[1923] = Vector3.new(-340, 18, 214),
	[1924] = Vector3.new(-340, 18, 227),
	[1925] = Vector3.new(-340, 18, 240),
	[1926] = Vector3.new(-327, 18, 188),
	[1927] = Vector3.new(-327, 18, 201),
	[1928] = Vector3.new(-327, 18, 214),
	[1929] = Vector3.new(-327, 18, 227),
	[1930] = Vector3.new(-327, 18, 240),
	[1931] = Vector3.new(-314, 18, 188),
	[1932] = Vector3.new(-314, 18, 201),
	[1933] = Vector3.new(-314, 18, 214),
	[1934] = Vector3.new(-314, 18, 227),
	[1935] = Vector3.new(-314, 18, 240),
	[1936] = Vector3.new(-423, 44, 264),
	[1937] = Vector3.new(-423, 44, 277),
	[1938] = Vector3.new(-423, 44, 290),
	[1939] = Vector3.new(-423, 44, 303),
	[1940] = Vector3.new(-410, 44, 264),
	[1943] = Vector3.new(-410, 44, 303),
	[1944] = Vector3.new(-397, 44, 264),
	[1945] = Vector3.new(-397, 44, 277),
	[1946] = Vector3.new(-397, 44, 290),
	[1947] = Vector3.new(-397, 44, 303),
	[1948] = Vector3.new(-384, 44, 264),
	[1949] = Vector3.new(-384, 44, 277),
	[1950] = Vector3.new(-384, 44, 290),
	[1951] = Vector3.new(-384, 44, 303),
	[1952] = Vector3.new(-371, 44, 264),
	[1953] = Vector3.new(-371, 44, 277),
	[1954] = Vector3.new(-371, 44, 290),
	[1955] = Vector3.new(-371, 44, 303),
	[1956] = Vector3.new(-358, 44, 264),
	[1957] = Vector3.new(-358, 44, 277),
	[1958] = Vector3.new(-358, 44, 290),
	[1959] = Vector3.new(-358, 44, 303),
	[1961] = Vector3.new(-345, 44, 277),
	[1962] = Vector3.new(-345, 44, 290),
	[1963] = Vector3.new(-345, 44, 303),
	[1965] = Vector3.new(-332, 44, 277),
	[1966] = Vector3.new(-332, 44, 290),
	[1967] = Vector3.new(-332, 44, 303),
	[1969] = Vector3.new(-319, 44, 277),
	[1970] = Vector3.new(-319, 44, 290),
	[1971] = Vector3.new(-319, 44, 303),
	[1973] = Vector3.new(-306, 44, 277),
	[1974] = Vector3.new(-306, 44, 290),
	[1975] = Vector3.new(-306, 44, 303),
	[1977] = Vector3.new(-293, 44, 277),
	[1978] = Vector3.new(-293, 44, 290),
	[1979] = Vector3.new(-293, 44, 303),
	[1980] = Vector3.new(-385, 18, 317),
	[1981] = Vector3.new(-385, 18, 330),
	[1982] = Vector3.new(-372, 18, 317),
	[1984] = Vector3.new(-359, 18, 317),
	[1985] = Vector3.new(-359, 18, 330),
	[1986] = Vector3.new(-346, 18, 317),
	[1987] = Vector3.new(-346, 18, 330),
	[1988] = Vector3.new(-333, 18, 317),
	[1989] = Vector3.new(-333, 18, 330),
	[1990] = Vector3.new(-320, 18, 317),
	[1991] = Vector3.new(-320, 18, 330),
	[1992] = Vector3.new(-307, 18, 317),
	[1993] = Vector3.new(-307, 18, 330),
	[1994] = Vector3.new(-294, 18, 317),
	[1995] = Vector3.new(-294, 18, 330),
	[1996] = Vector3.new(-281, 18, 317),
	[1997] = Vector3.new(-281, 18, 330),
	[1998] = Vector3.new(-382, 66, 175),
	[1999] = Vector3.new(-382, 66, 188),
	[2005] = Vector3.new(-369, 66, 175),
	[2006] = Vector3.new(-369, 66, 188),
	[2010] = Vector3.new(-369, 66, 240),
	[2011] = Vector3.new(-369, 66, 253),
	[2012] = Vector3.new(-356, 66, 175),
	[2013] = Vector3.new(-356, 66, 188),
	[2017] = Vector3.new(-356, 66, 240),
	[2018] = Vector3.new(-356, 66, 253),
	[2019] = Vector3.new(-343, 66, 175),
	[2020] = Vector3.new(-343, 66, 188),
	[2021] = Vector3.new(-343, 66, 201),
	[2022] = Vector3.new(-343, 66, 214),
	[2023] = Vector3.new(-343, 66, 227),
	[2024] = Vector3.new(-343, 66, 240),
	[2026] = Vector3.new(-330, 66, 175),
	[2027] = Vector3.new(-330, 66, 188),
	[2028] = Vector3.new(-330, 66, 201),
	[2029] = Vector3.new(-330, 66, 214),
	[2030] = Vector3.new(-330, 66, 227),
	[2031] = Vector3.new(-330, 66, 240),
	[2033] = Vector3.new(-317, 66, 175),
	[2034] = Vector3.new(-317, 66, 188),
	[2035] = Vector3.new(-317, 66, 201),
	[2036] = Vector3.new(-317, 66, 214),
	[2037] = Vector3.new(-317, 66, 227),
	[2038] = Vector3.new(-316, 66, 237),
	[2039] = Vector3.new(-317, 66, 253),
	[2040] = Vector3.new(-304, 66, 175),
	[2041] = Vector3.new(-304, 66, 188),
	[2042] = Vector3.new(-304, 66, 201),
	[2043] = Vector3.new(-304, 66, 214),
	[2044] = Vector3.new(-304, 66, 227),
	[2045] = Vector3.new(-304, 66, 240),
	[2046] = Vector3.new(-304, 66, 253),
	[2047] = Vector3.new(-379, 48, 359),
	[2048] = Vector3.new(-379, 48, 372),
	[2049] = Vector3.new(-379, 48, 385),
	[2050] = Vector3.new(-379, 48, 398),
	[2051] = Vector3.new(-366, 48, 359),
	[2052] = Vector3.new(-366, 48, 372),
	[2053] = Vector3.new(-366, 48, 385),
	[2054] = Vector3.new(-366, 48, 398),
	[2055] = Vector3.new(-353, 48, 359),
	[2056] = Vector3.new(-353, 48, 372),
	[2057] = Vector3.new(-353, 48, 385),
	[2059] = Vector3.new(-340, 48, 359),
	[2060] = Vector3.new(-340, 48, 372),
	[2061] = Vector3.new(-340, 48, 385),
	[2062] = Vector3.new(-340, 48, 398),
	[2063] = Vector3.new(-327, 48, 359),
	[2064] = Vector3.new(-327, 48, 372),
	[2065] = Vector3.new(-327, 48, 385),
	[2066] = Vector3.new(-327, 48, 398),
	[2067] = Vector3.new(-314, 48, 359),
	[2068] = Vector3.new(-314, 48, 372),
	[2069] = Vector3.new(-314, 48, 385),
	[2070] = Vector3.new(-314, 48, 398),
	[2071] = Vector3.new(-301, 48, 359),
	[2072] = Vector3.new(-301, 48, 372),
	[2073] = Vector3.new(-301, 48, 385),
	[2074] = Vector3.new(-301, 48, 398),
	[2075] = Vector3.new(-523, 48, 384),
	[2076] = Vector3.new(-523, 48, 397),
	[2077] = Vector3.new(-523, 48, 410),
	[2078] = Vector3.new(-510, 48, 384),
	[2079] = Vector3.new(-510, 48, 397),
	[2080] = Vector3.new(-510, 48, 410),
	[2081] = Vector3.new(-497, 48, 384),
	[2082] = Vector3.new(-497, 48, 397),
	[2084] = Vector3.new(-484, 48, 384),
	[2085] = Vector3.new(-484, 48, 397),
	[2087] = Vector3.new(-471, 48, 384),
	[2088] = Vector3.new(-471, 48, 397),
	[2090] = Vector3.new(-458, 48, 384),
	[2091] = Vector3.new(-458, 48, 397),
	[2093] = Vector3.new(-445, 48, 384),
	[2094] = Vector3.new(-445, 48, 397),
	[2096] = Vector3.new(-432, 48, 384),
	[2097] = Vector3.new(-432, 48, 397),
	[2099] = Vector3.new(-419, 48, 384),
	[2100] = Vector3.new(-419, 48, 397),
	[2103] = Vector3.new(-406, 48, 397),
	[2105] = Vector3.new(-393, 48, 384),
	[2106] = Vector3.new(-393, 48, 397),
	[2107] = Vector3.new(-393, 48, 410),
	[2120] = Vector3.new(-496, 48, 427),
	[2121] = Vector3.new(-496, 48, 440),
	[2122] = Vector3.new(-496, 48, 453),
	[2123] = Vector3.new(-496, 48, 466),
	[2124] = Vector3.new(-496, 48, 479),
	[2125] = Vector3.new(-496, 48, 492),
	[2126] = Vector3.new(-496, 48, 505),
	[2127] = Vector3.new(-496, 48, 518),
	[2128] = Vector3.new(-496, 48, 531),
	[2129] = Vector3.new(-496, 48, 544),
	[2130] = Vector3.new(-496, 48, 557),
	[2131] = Vector3.new(-496, 48, 570),
	[2144] = Vector3.new(-432, 70, 426),
	[2145] = Vector3.new(-432, 70, 439),
	[2146] = Vector3.new(-432, 70, 452),
	[2147] = Vector3.new(-432, 70, 465),
	[2148] = Vector3.new(-419, 70, 426),
	[2149] = Vector3.new(-419, 70, 439),
	[2150] = Vector3.new(-419, 70, 452),
	[2151] = Vector3.new(-419, 70, 465),
	[2152] = Vector3.new(-406, 70, 426),
	[2153] = Vector3.new(-406, 70, 439),
	[2154] = Vector3.new(-406, 70, 452),
	[2155] = Vector3.new(-406, 70, 465),
	[2156] = Vector3.new(-393, 70, 426),
	[2157] = Vector3.new(-393, 70, 439),
	[2158] = Vector3.new(-393, 70, 452),
	[2159] = Vector3.new(-393, 70, 465),
	[2168] = Vector3.new(-358, 80, 449),
	[2169] = Vector3.new(-358, 80, 462),
	[2170] = Vector3.new(-345, 80, 436),
	[2171] = Vector3.new(-345, 80, 449),
	[2172] = Vector3.new(-345, 80, 462),
	[2173] = Vector3.new(-332, 80, 436),
	[2174] = Vector3.new(-332, 80, 449),
	[2175] = Vector3.new(-332, 80, 462),
	[2176] = Vector3.new(-319, 80, 436),
	[2177] = Vector3.new(-319, 80, 449),
	[2178] = Vector3.new(-319, 80, 462),
	[2179] = Vector3.new(-14, 2, 162),
	[2180] = Vector3.new(-14, 2, 175),
	[2181] = Vector3.new(-14, 2, 188),
	[2182] = Vector3.new(-14, 2, 201),
	[2183] = Vector3.new(-1, 2, 162),
	[2184] = Vector3.new(-1, 2, 175),
	[2185] = Vector3.new(-1, 2, 188),
	[2186] = Vector3.new(-1, 2, 201),
	[2187] = Vector3.new(12, 2, 162),
	[2188] = Vector3.new(12, 2, 175),
	[2189] = Vector3.new(12, 2, 188),
	[2190] = Vector3.new(12, 2, 201),
	[2191] = Vector3.new(25, 2, 162),
	[2192] = Vector3.new(25, 2, 175),
	[2193] = Vector3.new(25, 2, 188),
	[2194] = Vector3.new(25, 2, 201),
	[2195] = Vector3.new(38, 2, 162),
	[2196] = Vector3.new(38, 2, 175),
	[2197] = Vector3.new(38, 2, 188),
	[2198] = Vector3.new(38, 2, 201),
	[2199] = Vector3.new(51, 2, 162),
	[2200] = Vector3.new(51, 2, 175),
	[2201] = Vector3.new(51, 2, 188),
	[2202] = Vector3.new(51, 2, 201),
	[2203] = Vector3.new(-196, 2, 267),
	[2204] = Vector3.new(-196, 2, 280),
	[2205] = Vector3.new(-196, 2, 293),
	[2206] = Vector3.new(-196, 2, 306),
	[2207] = Vector3.new(-196, 2, 319),
	[2208] = Vector3.new(-196, 2, 332),
	[2210] = Vector3.new(-183, 2, 267),
	[2211] = Vector3.new(-183, 2, 280),
	[2212] = Vector3.new(-183, 2, 293),
	[2213] = Vector3.new(-183, 2, 306),
	[2214] = Vector3.new(-183, 2, 319),
	[2215] = Vector3.new(-183, 2, 332),
	[2217] = Vector3.new(-170, 2, 267),
	[2218] = Vector3.new(-170, 2, 280),
	[2219] = Vector3.new(-170, 2, 293),
	[2220] = Vector3.new(-170, 2, 306),
	[2221] = Vector3.new(-170, 2, 319),
	[2222] = Vector3.new(-170, 2, 332),
	[2224] = Vector3.new(-157, 2, 267),
	[2225] = Vector3.new(-157, 2, 280),
	[2226] = Vector3.new(-157, 2, 293),
	[2227] = Vector3.new(-157, 2, 306),
	[2228] = Vector3.new(-157, 2, 319),
	[2229] = Vector3.new(-157, 2, 332),
	[2231] = Vector3.new(-144, 2, 267),
	[2232] = Vector3.new(-144, 2, 280),
	[2233] = Vector3.new(-144, 2, 293),
	[2234] = Vector3.new(-144, 2, 306),
	[2235] = Vector3.new(-144, 2, 319),
	[2236] = Vector3.new(-144, 2, 332),
	[2238] = Vector3.new(-131, 2, 267),
	[2239] = Vector3.new(-131, 2, 280),
	[2240] = Vector3.new(-131, 2, 293),
	[2241] = Vector3.new(-131, 2, 306),
	[2242] = Vector3.new(-131, 2, 319),
	[2243] = Vector3.new(-131, 2, 332),
	[2245] = Vector3.new(-118, 2, 267),
	[2246] = Vector3.new(-118, 2, 280),
	[2247] = Vector3.new(-118, 2, 293),
	[2248] = Vector3.new(-118, 2, 306),
	[2249] = Vector3.new(-118, 2, 319),
	[2250] = Vector3.new(-118, 2, 332),
	[2252] = Vector3.new(-105, 2, 267),
	[2253] = Vector3.new(-105, 2, 280),
	[2254] = Vector3.new(-105, 2, 293),
	[2255] = Vector3.new(-105, 2, 306),
	[2256] = Vector3.new(-105, 2, 319),
	[2257] = Vector3.new(-105, 2, 332),
	[2259] = Vector3.new(-92, 2, 267),
	[2260] = Vector3.new(-92, 2, 280),
	[2261] = Vector3.new(-92, 2, 293),
	[2262] = Vector3.new(-92, 2, 306),
	[2263] = Vector3.new(-92, 2, 319),
	[2264] = Vector3.new(-92, 2, 332),
	[2267] = Vector3.new(-79, 2, 280),
	[2268] = Vector3.new(-79, 2, 293),
	[2269] = Vector3.new(-79, 2, 306),
	[2270] = Vector3.new(-79, 2, 319),
	[2271] = Vector3.new(-79, 2, 332),
	[2273] = Vector3.new(-66, 2, 267),
	[2274] = Vector3.new(-66, 2, 280),
	[2275] = Vector3.new(-66, 2, 293),
	[2276] = Vector3.new(-66, 2, 306),
	[2277] = Vector3.new(-66, 2, 319),
	[2278] = Vector3.new(-66, 2, 332),
	[2280] = Vector3.new(-53, 2, 267),
	[2282] = Vector3.new(-53, 2, 293),
	[2283] = Vector3.new(-53, 2, 306),
	[2284] = Vector3.new(-53, 2, 319),
	[2285] = Vector3.new(-53, 2, 332),
	[2287] = Vector3.new(-40, 2, 267),
	[2289] = Vector3.new(-40, 2, 293),
	[2290] = Vector3.new(-40, 2, 306),
	[2291] = Vector3.new(-40, 2, 319),
	[2292] = Vector3.new(-40, 2, 332),
	[2294] = Vector3.new(-27, 2, 267),
	[2295] = Vector3.new(-27, 2, 280),
	[2296] = Vector3.new(-27, 2, 293),
	[2297] = Vector3.new(-27, 2, 306),
	[2298] = Vector3.new(-27, 2, 319),
	[2299] = Vector3.new(-27, 2, 332),
	[2302] = Vector3.new(-14, 2, 280),
	[2303] = Vector3.new(-14, 2, 293),
	[2304] = Vector3.new(-14, 2, 306),
	[2305] = Vector3.new(-14, 2, 319),
	[2306] = Vector3.new(-14, 2, 332),
	[2309] = Vector3.new(-1, 2, 280),
	[2310] = Vector3.new(-1, 2, 293),
	[2311] = Vector3.new(-1, 2, 306),
	[2312] = Vector3.new(-1, 2, 319),
	[2313] = Vector3.new(-1, 2, 332),
	[2315] = Vector3.new(12, 2, 267),
	[2316] = Vector3.new(12, 2, 280),
	[2317] = Vector3.new(12, 2, 293),
	[2318] = Vector3.new(12, 2, 306),
	[2319] = Vector3.new(12, 2, 319),
	[2320] = Vector3.new(12, 2, 332),
	[2321] = Vector3.new(12, 2, 345),
	[2322] = Vector3.new(25, 2, 267),
	[2323] = Vector3.new(25, 2, 280),
	[2324] = Vector3.new(25, 2, 293),
	[2325] = Vector3.new(25, 2, 306),
	[2326] = Vector3.new(25, 2, 319),
	[2329] = Vector3.new(38, 2, 267),
	[2330] = Vector3.new(38, 2, 280),
	[2331] = Vector3.new(38, 2, 293),
	[2332] = Vector3.new(38, 2, 306),
	[2333] = Vector3.new(38, 2, 319),
	[2336] = Vector3.new(51, 2, 267),
	[2337] = Vector3.new(51, 2, 280),
	[2338] = Vector3.new(51, 2, 293),
	[2339] = Vector3.new(51, 2, 306),
	[2340] = Vector3.new(51, 2, 319),
	[2343] = Vector3.new(-273, 2, 288),
	[2344] = Vector3.new(-273, 2, 301),
	[2346] = Vector3.new(-260, 2, 288),
	[2347] = Vector3.new(-260, 2, 301),
	[2348] = Vector3.new(-260, 2, 314),
	[2349] = Vector3.new(-247, 2, 288),
	[2350] = Vector3.new(-247, 2, 301),
	[2351] = Vector3.new(-247, 2, 314),
	[2352] = Vector3.new(-234, 2, 288),
	[2353] = Vector3.new(-234, 2, 301),
	[2354] = Vector3.new(-234, 2, 314),
	[2355] = Vector3.new(-221, 2, 288),
	[2356] = Vector3.new(-221, 2, 301),
	[2357] = Vector3.new(-221, 2, 314),
	[2358] = Vector3.new(-208, 2, 288),
	[2359] = Vector3.new(-208, 2, 301),
	[2360] = Vector3.new(-208, 2, 314),
	[2361] = Vector3.new(25, 2, 133),
	[2362] = Vector3.new(25, 2, 146),
	[2363] = Vector3.new(38, 2, 133),
	[2364] = Vector3.new(38, 2, 146),
	[2366] = Vector3.new(51, 2, 146),
	[2367] = Vector3.new(67, 17, 167),
	[2368] = Vector3.new(67, 17, 180),
	[2369] = Vector3.new(67, 17, 193),
	[2370] = Vector3.new(67, 17, 206),
	[2371] = Vector3.new(67, 17, 219),
	[2372] = Vector3.new(67, 17, 232),
	[2373] = Vector3.new(67, 17, 245),
	[2374] = Vector3.new(80, 17, 167),
	[2375] = Vector3.new(80, 17, 180),
	[2376] = Vector3.new(80, 17, 193),
	[2377] = Vector3.new(80, 17, 206),
	[2378] = Vector3.new(80, 17, 219),
	[2379] = Vector3.new(80, 17, 232),
	[2380] = Vector3.new(80, 17, 245),
	[2381] = Vector3.new(93, 17, 167),
	[2382] = Vector3.new(93, 17, 180),
	[2383] = Vector3.new(93, 17, 193),
	[2384] = Vector3.new(93, 17, 206),
	[2385] = Vector3.new(93, 17, 219),
	[2386] = Vector3.new(93, 17, 232),
	[2388] = Vector3.new(-94, 18, -61),
	[2389] = Vector3.new(-94, 18, -48),
	[2390] = Vector3.new(-94, 18, -35),
	[2391] = Vector3.new(-94, 18, -22),
	[2392] = Vector3.new(-94, 18, -9),
	[2393] = Vector3.new(-94, 18, 4),
	[2394] = Vector3.new(-94, 18, 17),
	[2395] = Vector3.new(-94, 18, 30),
	[2396] = Vector3.new(-94, 18, 43),
	[2397] = Vector3.new(-81, 18, -61),
	[2398] = Vector3.new(-81, 18, -48),
	[2399] = Vector3.new(-81, 18, -35),
	[2400] = Vector3.new(-81, 18, -22),
	[2401] = Vector3.new(-81, 18, -9),
	[2402] = Vector3.new(-81, 18, 4),
	[2403] = Vector3.new(-81, 18, 17),
	[2404] = Vector3.new(-81, 18, 30),
	[2405] = Vector3.new(-81, 18, 43),
	[2406] = Vector3.new(-68, 18, -61),
	[2407] = Vector3.new(-68, 18, -48),
	[2408] = Vector3.new(-68, 18, -35),
	[2409] = Vector3.new(-68, 18, -22),
	[2410] = Vector3.new(-68, 18, -9),
	[2411] = Vector3.new(-68, 18, 4),
	[2412] = Vector3.new(-68, 18, 17),
	[2413] = Vector3.new(-68, 18, 30),
	[2414] = Vector3.new(-68, 18, 43),
	[2415] = Vector3.new(-55, 18, -61),
	[2416] = Vector3.new(-55, 18, -48),
	[2417] = Vector3.new(-55, 18, -35),
	[2418] = Vector3.new(-55, 18, -22),
	[2419] = Vector3.new(-55, 18, -9),
	[2420] = Vector3.new(-55, 18, 4),
	[2421] = Vector3.new(-55, 18, 17),
	[2422] = Vector3.new(-55, 18, 30),
	[2423] = Vector3.new(-55, 18, 43),
	[2424] = Vector3.new(-42, 18, -61),
	[2425] = Vector3.new(-42, 18, -48),
	[2426] = Vector3.new(-42, 18, -35),
	[2427] = Vector3.new(-42, 18, -22),
	[2428] = Vector3.new(-42, 18, -9),
	[2429] = Vector3.new(-42, 18, 4),
	[2430] = Vector3.new(-42, 18, 17),
	[2431] = Vector3.new(-42, 18, 30),
	[2432] = Vector3.new(-42, 18, 43),
	[2433] = Vector3.new(-29, 18, -61),
	[2434] = Vector3.new(-29, 18, -48),
	[2435] = Vector3.new(-29, 18, -35),
	[2436] = Vector3.new(-29, 18, -22),
	[2437] = Vector3.new(-29, 18, -9),
	[2438] = Vector3.new(-29, 18, 4),
	[2439] = Vector3.new(-29, 18, 17),
	[2440] = Vector3.new(-29, 18, 30),
	[2441] = Vector3.new(-29, 18, 43),
	[2442] = Vector3.new(-16, 18, -61),
	[2443] = Vector3.new(-16, 18, -48),
	[2444] = Vector3.new(-16, 18, -35),
	[2445] = Vector3.new(-16, 18, -22),
	[2446] = Vector3.new(-16, 18, -9),
	[2447] = Vector3.new(-16, 18, 4),
	[2448] = Vector3.new(-16, 18, 17),
	[2449] = Vector3.new(-16, 18, 30),
	[2450] = Vector3.new(-16, 18, 43),
	[2451] = Vector3.new(-3, 18, -61),
	[2452] = Vector3.new(-3, 18, -48),
	[2453] = Vector3.new(-3, 18, -35),
	[2454] = Vector3.new(-3, 18, -22),
	[2455] = Vector3.new(-3, 18, -9),
	[2456] = Vector3.new(-3, 18, 4),
	[2457] = Vector3.new(-3, 18, 17),
	[2458] = Vector3.new(-3, 18, 30),
	[2459] = Vector3.new(-3, 18, 43),
	[2460] = Vector3.new(10, 18, -61),
	[2461] = Vector3.new(10, 18, -48),
	[2462] = Vector3.new(10, 18, -35),
	[2463] = Vector3.new(10, 18, -22),
	[2464] = Vector3.new(10, 18, -9),
	[2465] = Vector3.new(10, 18, 4),
	[2466] = Vector3.new(10, 18, 17),
	[2467] = Vector3.new(10, 18, 30),
	[2468] = Vector3.new(10, 18, 43),
	[2470] = Vector3.new(64, 63, 272),
	[2471] = Vector3.new(64, 63, 285),
	[2473] = Vector3.new(64, 63, 311),
	[2474] = Vector3.new(64, 63, 324),
	[2475] = Vector3.new(77, 63, 259),
	[2476] = Vector3.new(77, 63, 272),
	[2477] = Vector3.new(77, 63, 285),
	[2478] = Vector3.new(77, 63, 298),
	[2479] = Vector3.new(77, 63, 311),
	[2480] = Vector3.new(77, 63, 324),
	[2481] = Vector3.new(90, 63, 259),
	[2482] = Vector3.new(90, 63, 272),
	[2483] = Vector3.new(90, 63, 285),
	[2484] = Vector3.new(90, 63, 298),
	[2485] = Vector3.new(90, 63, 311),
	[2486] = Vector3.new(90, 63, 324),
	[2487] = Vector3.new(103, 63, 259),
	[2488] = Vector3.new(103, 63, 272),
	[2489] = Vector3.new(103, 63, 285),
	[2490] = Vector3.new(103, 63, 298),
	[2491] = Vector3.new(103, 63, 311),
	[2493] = Vector3.new(-218, 18, -61),
	[2494] = Vector3.new(-218, 18, -48),
	[2495] = Vector3.new(-218, 18, -35),
	[2496] = Vector3.new(-218, 18, -22),
	[2497] = Vector3.new(-218, 18, -9),
	[2498] = Vector3.new(-218, 18, 4),
	[2499] = Vector3.new(-218, 18, 17),
	[2500] = Vector3.new(-218, 18, 30),
	[2501] = Vector3.new(-218, 18, 43),
	[2502] = Vector3.new(-205, 18, -61),
	[2503] = Vector3.new(-205, 18, -48),
	[2504] = Vector3.new(-205, 18, -35),
	[2505] = Vector3.new(-205, 18, -22),
	[2506] = Vector3.new(-205, 18, -9),
	[2507] = Vector3.new(-205, 18, 4),
	[2508] = Vector3.new(-205, 18, 17),
	[2509] = Vector3.new(-205, 18, 30),
	[2510] = Vector3.new(-205, 18, 43),
	[2511] = Vector3.new(-192, 18, -61),
	[2512] = Vector3.new(-192, 18, -48),
	[2513] = Vector3.new(-192, 18, -35),
	[2514] = Vector3.new(-192, 18, -22),
	[2515] = Vector3.new(-192, 18, -9),
	[2516] = Vector3.new(-192, 18, 4),
	[2517] = Vector3.new(-192, 18, 17),
	[2518] = Vector3.new(-192, 18, 30),
	[2519] = Vector3.new(-192, 18, 43),
	[2520] = Vector3.new(-179, 18, -61),
	[2521] = Vector3.new(-179, 18, -48),
	[2522] = Vector3.new(-179, 18, -35),
	[2523] = Vector3.new(-179, 18, -22),
	[2524] = Vector3.new(-179, 18, -9),
	[2525] = Vector3.new(-179, 18, 4),
	[2526] = Vector3.new(-179, 18, 17),
	[2527] = Vector3.new(-179, 18, 30),
	[2528] = Vector3.new(-179, 18, 43),
	[2529] = Vector3.new(-166, 18, -61),
	[2530] = Vector3.new(-166, 18, -48),
	[2531] = Vector3.new(-166, 18, -35),
	[2532] = Vector3.new(-166, 18, -22),
	[2533] = Vector3.new(-166, 18, -9),
	[2534] = Vector3.new(-166, 18, 4),
	[2535] = Vector3.new(-166, 18, 17),
	[2536] = Vector3.new(-166, 18, 30),
	[2537] = Vector3.new(-166, 18, 43),
	[2538] = Vector3.new(-153, 18, -61),
	[2539] = Vector3.new(-153, 18, -48),
	[2540] = Vector3.new(-153, 18, -35),
	[2541] = Vector3.new(-153, 18, -22),
	[2542] = Vector3.new(-153, 18, -9),
	[2543] = Vector3.new(-153, 18, 4),
	[2544] = Vector3.new(-153, 18, 17),
	[2545] = Vector3.new(-153, 18, 30),
	[2546] = Vector3.new(-153, 18, 43),
	[2547] = Vector3.new(-140, 18, -61),
	[2548] = Vector3.new(-140, 18, -48),
	[2549] = Vector3.new(-140, 18, -35),
	[2550] = Vector3.new(-140, 18, -22),
	[2551] = Vector3.new(-140, 18, -9),
	[2552] = Vector3.new(-140, 18, 4),
	[2553] = Vector3.new(-140, 18, 17),
	[2554] = Vector3.new(-140, 18, 30),
	[2555] = Vector3.new(-140, 18, 43),
	[2556] = Vector3.new(378, 94, -221),
	[2557] = Vector3.new(378, 94, -208),
	[2558] = Vector3.new(378, 94, -195),
	[2559] = Vector3.new(378, 94, -182),
	[2560] = Vector3.new(378, 94, -169),
	[2561] = Vector3.new(378, 94, -156),
	[2562] = Vector3.new(378, 94, -143),
	[2563] = Vector3.new(378, 94, -130),
	[2564] = Vector3.new(391, 94, -221),
	[2565] = Vector3.new(391, 94, -208),
	[2566] = Vector3.new(391, 94, -195),
	[2567] = Vector3.new(391, 94, -182),
	[2568] = Vector3.new(391, 94, -169),
	[2569] = Vector3.new(391, 94, -156),
	[2570] = Vector3.new(391, 94, -143),
	[2571] = Vector3.new(391, 94, -130),
	[2572] = Vector3.new(404, 94, -221),
	[2573] = Vector3.new(404, 94, -208),
	[2574] = Vector3.new(404, 94, -195),
	[2575] = Vector3.new(404, 94, -182),
	[2576] = Vector3.new(404, 94, -169),
	[2577] = Vector3.new(404, 94, -156),
	[2578] = Vector3.new(404, 94, -143),
	[2579] = Vector3.new(404, 94, -130),
	[2580] = Vector3.new(417, 94, -221),
	[2581] = Vector3.new(417, 94, -208),
	[2582] = Vector3.new(417, 94, -195),
	[2583] = Vector3.new(417, 94, -182),
	[2584] = Vector3.new(417, 94, -169),
	[2585] = Vector3.new(417, 94, -156),
	[2586] = Vector3.new(417, 94, -143),
	[2587] = Vector3.new(417, 94, -130),
	[2588] = Vector3.new(430, 94, -221),
	[2589] = Vector3.new(430, 94, -208),
	[2590] = Vector3.new(430, 94, -195),
	[2591] = Vector3.new(430, 94, -182),
	[2592] = Vector3.new(430, 94, -169),
	[2593] = Vector3.new(430, 94, -156),
	[2594] = Vector3.new(430, 94, -143),
	[2595] = Vector3.new(430, 94, -130),
	[2596] = Vector3.new(443, 94, -221),
	[2597] = Vector3.new(443, 94, -208),
	[2598] = Vector3.new(443, 94, -195),
	[2599] = Vector3.new(443, 94, -182),
	[2600] = Vector3.new(443, 94, -169),
	[2601] = Vector3.new(443, 94, -156),
	[2602] = Vector3.new(443, 94, -143),
	[2603] = Vector3.new(443, 94, -130),
	[2604] = Vector3.new(456, 94, -221),
	[2605] = Vector3.new(456, 94, -208),
	[2606] = Vector3.new(456, 94, -195),
	[2607] = Vector3.new(456, 94, -182),
	[2608] = Vector3.new(456, 94, -169),
	[2609] = Vector3.new(456, 94, -156),
	[2610] = Vector3.new(456, 94, -143),
	[2611] = Vector3.new(456, 94, -130),
	[2612] = Vector3.new(469, 94, -221),
	[2613] = Vector3.new(469, 94, -208),
	[2614] = Vector3.new(469, 94, -195),
	[2615] = Vector3.new(469, 94, -182),
	[2616] = Vector3.new(469, 94, -169),
	[2617] = Vector3.new(469, 94, -156),
	[2618] = Vector3.new(469, 94, -143),
	[2619] = Vector3.new(469, 94, -130),
	[2620] = Vector3.new(-246, 2, 71),
	[2621] = Vector3.new(-246, 2, 84),
	[2622] = Vector3.new(-246, 2, 97),
	[2623] = Vector3.new(-246, 2, 110),
	[2624] = Vector3.new(-246, 2, 123),
	[2625] = Vector3.new(-246, 2, 136),
	[2626] = Vector3.new(-246, 2, 149),
	[2627] = Vector3.new(-246, 2, 162),
	[2628] = Vector3.new(-246, 2, 175),
	[2629] = Vector3.new(-246, 2, 188),
	[2630] = Vector3.new(-246, 2, 201),
	[2631] = Vector3.new(-246, 2, 214),
	[2632] = Vector3.new(-246, 2, 227),
	[2633] = Vector3.new(-246, 2, 240),
	[2635] = Vector3.new(-233, 2, 71),
	[2636] = Vector3.new(-233, 2, 84),
	[2637] = Vector3.new(-233, 2, 97),
	[2638] = Vector3.new(-233, 2, 110),
	[2639] = Vector3.new(-233, 2, 123),
	[2640] = Vector3.new(-233, 2, 136),
	[2641] = Vector3.new(-233, 2, 149),
	[2642] = Vector3.new(-233, 2, 162),
	[2643] = Vector3.new(-233, 2, 175),
	[2644] = Vector3.new(-233, 2, 188),
	[2645] = Vector3.new(-233, 2, 201),
	[2646] = Vector3.new(-233, 2, 214),
	[2647] = Vector3.new(-233, 2, 227),
	[2648] = Vector3.new(-233, 2, 240),
	[2649] = Vector3.new(-232, 2, 247),
	[2650] = Vector3.new(-220, 2, 71),
	[2651] = Vector3.new(-220, 2, 84),
	[2652] = Vector3.new(-220, 2, 97),
	[2653] = Vector3.new(-220, 2, 110),
	[2654] = Vector3.new(-220, 2, 123),
	[2655] = Vector3.new(-220, 2, 136),
	[2656] = Vector3.new(-220, 2, 149),
	[2657] = Vector3.new(-220, 2, 162),
	[2658] = Vector3.new(-220, 2, 175),
	[2659] = Vector3.new(-220, 2, 188),
	[2660] = Vector3.new(-220, 2, 201),
	[2661] = Vector3.new(-220, 2, 214),
	[2662] = Vector3.new(-220, 2, 227),
	[2663] = Vector3.new(-220, 2, 240),
	[2664] = Vector3.new(-220, 2, 253),
	[2665] = Vector3.new(-207, 2, 71),
	[2666] = Vector3.new(-207, 2, 84),
	[2667] = Vector3.new(-207, 2, 97),
	[2668] = Vector3.new(-207, 2, 110),
	[2669] = Vector3.new(-207, 2, 123),
	[2670] = Vector3.new(-207, 2, 136),
	[2671] = Vector3.new(-207, 2, 149),
	[2672] = Vector3.new(-207, 2, 162),
	[2673] = Vector3.new(-207, 2, 175),
	[2674] = Vector3.new(-207, 2, 188),
	[2675] = Vector3.new(-207, 2, 201),
	[2676] = Vector3.new(-207, 2, 214),
	[2677] = Vector3.new(-207, 2, 227),
	[2678] = Vector3.new(-207, 2, 240),
	[2679] = Vector3.new(-207, 2, 253),
	[2680] = Vector3.new(-194, 2, 71),
	[2681] = Vector3.new(-194, 2, 84),
	[2682] = Vector3.new(-194, 2, 97),
	[2683] = Vector3.new(-194, 2, 110),
	[2684] = Vector3.new(-194, 2, 123),
	[2685] = Vector3.new(-194, 2, 136),
	[2686] = Vector3.new(-194, 2, 149),
	[2687] = Vector3.new(-194, 2, 162),
	[2688] = Vector3.new(-194, 2, 175),
	[2689] = Vector3.new(-194, 2, 188),
	[2690] = Vector3.new(-194, 2, 201),
	[2691] = Vector3.new(-194, 2, 214),
	[2692] = Vector3.new(-194, 2, 227),
	[2693] = Vector3.new(-194, 2, 240),
	[2694] = Vector3.new(-194, 2, 253),
	[2695] = Vector3.new(-181, 2, 71),
	[2696] = Vector3.new(-181, 2, 84),
	[2697] = Vector3.new(-181, 2, 97),
	[2698] = Vector3.new(-181, 2, 110),
	[2699] = Vector3.new(-181, 2, 123),
	[2700] = Vector3.new(-181, 2, 136),
	[2701] = Vector3.new(-181, 2, 149),
	[2702] = Vector3.new(-181, 2, 162),
	[2703] = Vector3.new(-181, 2, 175),
	[2704] = Vector3.new(-181, 2, 188),
	[2705] = Vector3.new(-181, 2, 201),
	[2706] = Vector3.new(-181, 2, 214),
	[2707] = Vector3.new(-181, 2, 227),
	[2708] = Vector3.new(-181, 2, 240),
	[2709] = Vector3.new(-181, 2, 253),
	[2710] = Vector3.new(-168, 2, 71),
	[2711] = Vector3.new(-168, 2, 84),
	[2712] = Vector3.new(-168, 2, 97),
	[2713] = Vector3.new(-168, 2, 110),
	[2714] = Vector3.new(-168, 2, 123),
	[2715] = Vector3.new(-168, 2, 136),
	[2716] = Vector3.new(-168, 2, 149),
	[2717] = Vector3.new(-168, 2, 162),
	[2718] = Vector3.new(-168, 2, 175),
	[2719] = Vector3.new(-168, 2, 188),
	[2720] = Vector3.new(-168, 2, 201),
	[2721] = Vector3.new(-168, 2, 214),
	[2722] = Vector3.new(-168, 2, 227),
	[2723] = Vector3.new(-168, 2, 240),
	[2724] = Vector3.new(-168, 2, 253),
	[2725] = Vector3.new(-283, 17, 380),
	[2726] = Vector3.new(314, 134, 20),
	[2727] = Vector3.new(219, 2, 150),
	[2728] = Vector3.new(123, 2, 140),
	[2729] = Vector3.new(34, 6, 336),
	[2730] = Vector3.new(31, 14, 350),
	[2731] = Vector3.new(18, 14, 360),
	[2732] = Vector3.new(87, 12, 332),
	[2733] = Vector3.new(69, 12, 335),
	[2734] = Vector3.new(59, 14, 343),
	[2735] = Vector3.new(61, 14, 357),
	[2736] = Vector3.new(50, 14, 373),
	[2737] = Vector3.new(27, 14, 397),
	[2738] = Vector3.new(5, 14, 406),
	[2739] = Vector3.new(29, 14, 374),
	[2740] = Vector3.new(82, 25, 348),
	[2741] = Vector3.new(74, 26, 367),
	[2742] = Vector3.new(63, 25, 384),
	[2743] = Vector3.new(40, 33, 426),
	[2744] = Vector3.new(3, 32, 418),
	[2745] = Vector3.new(52, 32, 458),
	[2746] = Vector3.new(68, 32, 452),
	[2747] = Vector3.new(226, 45, 481),
	[2748] = Vector3.new(206, 45, 464),
	[2749] = Vector3.new(186, 45, 445),
	[2750] = Vector3.new(152, 45, 443),
	[2751] = Vector3.new(169, 45, 461),
	[2752] = Vector3.new(190, 45, 484),
	[2753] = Vector3.new(169, 45, 503),
	[2754] = Vector3.new(148, 45, 480),
	[2755] = Vector3.new(131, 45, 462),
	[2756] = Vector3.new(140, 32, 405),
	[2757] = Vector3.new(151, 32, 417),
	[2758] = Vector3.new(129, 33, 437),
	[2759] = Vector3.new(114, 33, 426),
	[2760] = Vector3.new(96, 32, 440),
	[2761] = Vector3.new(107, 32, 457),
	[2762] = Vector3.new(95, 32, 468),
	[2763] = Vector3.new(96, 32, 488),
	[2764] = Vector3.new(121, 33, 495),
	[2765] = Vector3.new(137, 33, 512),
	[2766] = Vector3.new(119, 43, 468),
	[2767] = Vector3.new(81, 32, 447),
	[2768] = Vector3.new(76, 32, 466),
	[2769] = Vector3.new(165, 32, 521),
	[2770] = Vector3.new(176, 32, 545),
	[2771] = Vector3.new(170, 32, 573),
	[2772] = Vector3.new(166, 32, 706),
	[2773] = Vector3.new(107, 32, 701),
	[2774] = Vector3.new(19, 32, 692),
	[2775] = Vector3.new(16, 50, 627),
	[2776] = Vector3.new(14, 66, 554),
	[2777] = Vector3.new(14, 66, 535),
	[2778] = Vector3.new(14, 72, 515),
	[2779] = Vector3.new(14, 73, 484),
	[2780] = Vector3.new(8, 72, 461),
	[2781] = Vector3.new(-7, 63, 460),
	[2782] = Vector3.new(32, 72, 492),
	[2783] = Vector3.new(146, 32, 527),
	[2784] = Vector3.new(150, 32, 557),
	[2785] = Vector3.new(166, 32, 558),
	[2786] = Vector3.new(135, 32, 557),
	[2787] = Vector3.new(123, 32, 556),
	[2788] = Vector3.new(122, 32, 544),
	[2789] = Vector3.new(133, 32, 544),
	[2790] = Vector3.new(122, 33, 530),
	[2791] = Vector3.new(132, 32, 530),
	[2792] = Vector3.new(33, 22, 414),
	[2793] = Vector3.new(27, 11, 348),
	[2794] = Vector3.new(16, 11, 353),
	[2795] = Vector3.new(75, 5, 293),
	[2796] = Vector3.new(-213, 13, 341),
	[2797] = Vector3.new(-222, 17, 351),
	[2798] = Vector3.new(-233, 18, 349),
	[2799] = Vector3.new(-237, 18, 339),
	[2800] = Vector3.new(-247, 18, 341),
	[2801] = Vector3.new(-245, 18, 351),
	[2802] = Vector3.new(-233, 17, 365),
	[2803] = Vector3.new(-233, 18, 387),
	[2804] = Vector3.new(-261, 17, 326),
	[2805] = Vector3.new(-232, 4, 278),
	[2807] = Vector3.new(-222, 4, 270),
	[2808] = Vector3.new(-207, 2, 261),
	[2809] = Vector3.new(-131, 5, 254),
	[2810] = Vector3.new(-131, 5, 239),
	[2811] = Vector3.new(-131, 5, 227),
	[2812] = Vector3.new(-144, 5, 253),
	[2813] = Vector3.new(-144, 5, 238),
	[2814] = Vector3.new(-157, 4, 253),
	[2815] = Vector3.new(-155, 5, 238),
	[2816] = Vector3.new(-152, 4, 219),
	[2817] = Vector3.new(-141, 5, 223),
	[2818] = Vector3.new(11, 8, 146),
	[2819] = Vector3.new(-1, 8, 146),
	[2820] = Vector3.new(-14, 8, 146),
	[2821] = Vector3.new(11, 11, 132),
	[2822] = Vector3.new(-1, 11, 132),
	[2823] = Vector3.new(-14, 11, 132),
	[2824] = Vector3.new(11, 14, 117),
	[2825] = Vector3.new(-1, 14, 117),
	[2826] = Vector3.new(-14, 14, 117),
	[2827] = Vector3.new(11, 17, 102),
	[2828] = Vector3.new(-1, 17, 102),
	[2829] = Vector3.new(-14, 17, 102),
	[2830] = Vector3.new(11, 20, 87),
	[2831] = Vector3.new(-1, 20, 87),
	[2832] = Vector3.new(-14, 20, 87),
	[2833] = Vector3.new(11, 20, 72),
	[2834] = Vector3.new(-1, 20, 72),
	[2835] = Vector3.new(-11, 20, 75),
	[2836] = Vector3.new(10, 20, 58),
	[2837] = Vector3.new(-2, 20, 57),
	[2838] = Vector3.new(-21, 20, 70),
	[2839] = Vector3.new(-15, 20, 57),
	[2840] = Vector3.new(-281, 17, 362),
	[2841] = Vector3.new(-290, 19, 351),
	[2842] = Vector3.new(-281, 19, 343),
	[2843] = Vector3.new(-261, 17, 364),
	[2844] = Vector3.new(-259, 17, 342),
	[2845] = Vector3.new(-238, 17, 356),
	[2846] = Vector3.new(-200, 6, 337),
	[2847] = Vector3.new(-47, 5, 287),
	[2848] = Vector3.new(-52, 5, 278),
	[2849] = Vector3.new(-42, 5, 278),
	[2850] = Vector3.new(-221, 14, 343),
	[2851] = Vector3.new(-225, 4, 319),
	[2852] = Vector3.new(-256, 17, 337),
	[2853] = Vector3.new(-265, 17, 343),
	[2854] = Vector3.new(55, 2, 128),
	[2855] = Vector3.new(-206, 5, 323),
	[2856] = Vector3.new(-202, 3, 328),
	[2857] = Vector3.new(-221, 15, 348),
	[2858] = Vector3.new(-216, 4, 319),
	[2859] = Vector3.new(56, 5, 218),
	[2860] = Vector3.new(104, 34, 180),
	[2861] = Vector3.new(78, 23, 149),
	[2862] = Vector3.new(256, 34, 156),
	[2863] = Vector3.new(259, 33, 184),
	[2864] = Vector3.new(282, 33, 183),
	[2865] = Vector3.new(261, 45, 252),
	[2866] = Vector3.new(261, 45, 240),
	[2867] = Vector3.new(261, 45, 227),
	[2868] = Vector3.new(261, 45, 215),
	[2869] = Vector3.new(261, 40, 202),
	[2870] = Vector3.new(278, 45, 252),
	[2871] = Vector3.new(278, 46, 240),
	[2872] = Vector3.new(278, 46, 227),
	[2873] = Vector3.new(282, 40, 204),
	[2874] = Vector3.new(292, 48, 219),
	[2875] = Vector3.new(102, 19, 173),
	[2876] = Vector3.new(102, 19, 186),
	[2877] = Vector3.new(60, 4, 218),
	[2878] = Vector3.new(288, 47, 202),
	[2879] = Vector3.new(247, 4, 107),
	[2880] = Vector3.new(247, 4, 94),
	[2881] = Vector3.new(262, 4, 94),
	[2882] = Vector3.new(262, 4, 107),
	[2883] = Vector3.new(279, 4, 133),
	[2884] = Vector3.new(291, 4, 133),
	[2885] = Vector3.new(304, 4, 133),
	[2886] = Vector3.new(345, 4, 77),
	[2887] = Vector3.new(331, 4, 66),
	[2888] = Vector3.new(345, 13, 101),
	[2889] = Vector3.new(344, 24, 131),
	[2890] = Vector3.new(289, 48, 132),
	[2891] = Vector3.new(266, 58, 131),
	[2892] = Vector3.new(268, 58, 118),
	[2893] = Vector3.new(319, 58, 133),
	[2894] = Vector3.new(286, 58, 112),
	[2895] = Vector3.new(304, 62, 105),
	[2896] = Vector3.new(273, 58, 85),
	[2897] = Vector3.new(256, 58, 77),
	[2898] = Vector3.new(256, 58, 91),
	[2899] = Vector3.new(256, 58, 115),
	[2900] = Vector3.new(256, 58, 131),
	[2901] = Vector3.new(247, 49, 103),
	[2902] = Vector3.new(-76, 20, 56),
	[2903] = Vector3.new(-95, 20, 56),
	[2904] = Vector3.new(167, 20, 51),
	[2905] = Vector3.new(205, 28, 6),
	[2906] = Vector3.new(206, 36, 32),
	[2907] = Vector3.new(209, 41, 51),
	[2908] = Vector3.new(217, 41, 49),
	[2909] = Vector3.new(216, 41, 55),
	[2910] = Vector3.new(234, 41, 55),
	[2911] = Vector3.new(217, 48, 27),
	[2912] = Vector3.new(217, 54, 9),
	[2913] = Vector3.new(217, 61, -14),
	[2914] = Vector3.new(217, 68, -37),
	[2915] = Vector3.new(217, 68, -60),
	[2916] = Vector3.new(236, 49, 27),
	[2917] = Vector3.new(237, 54, 8),
	[2918] = Vector3.new(238, 62, -16),
	[2919] = Vector3.new(239, 68, -38),
	[2920] = Vector3.new(241, 68, -63),
	[2921] = Vector3.new(217, 68, -81),
	[2922] = Vector3.new(250, 68, -36),
	[2923] = Vector3.new(251, 68, -15),
	[2924] = Vector3.new(251, 68, 14),
	[2925] = Vector3.new(251, 75, 24),
	[2926] = Vector3.new(251, 71, 35),
	[2927] = Vector3.new(256, 67, 52),
	[2928] = Vector3.new(250, 64, 62),
	[2929] = Vector3.new(262, 70, 66),
	[2930] = Vector3.new(275, 70, 66),
	[2931] = Vector3.new(289, 70, 66),
	[2932] = Vector3.new(303, 70, 66),
	[2933] = Vector3.new(317, 70, 66),
	[2934] = Vector3.new(317, 84, 80),
	[2935] = Vector3.new(303, 83, 80),
	[2936] = Vector3.new(289, 83, 80),
	[2937] = Vector3.new(275, 83, 80),
	[2938] = Vector3.new(262, 83, 80),
	[2939] = Vector3.new(275, 92, 93),
	[2940] = Vector3.new(289, 92, 93),
	[2941] = Vector3.new(303, 92, 93),
	[2942] = Vector3.new(317, 92, 93),
	[2943] = Vector3.new(317, 92, 116),
	[2944] = Vector3.new(303, 92, 116),
	[2945] = Vector3.new(289, 92, 116),
	[2946] = Vector3.new(275, 92, 116),
	[2947] = Vector3.new(262, 83, 128),
	[2948] = Vector3.new(275, 83, 128),
	[2949] = Vector3.new(289, 83, 128),
	[2950] = Vector3.new(303, 83, 128),
	[2951] = Vector3.new(317, 83, 128),
	[2952] = Vector3.new(317, 70, 142),
	[2953] = Vector3.new(303, 70, 142),
	[2954] = Vector3.new(289, 70, 142),
	[2955] = Vector3.new(275, 70, 142),
	[2956] = Vector3.new(251, 20, 61),
	[2957] = Vector3.new(252, 20, 49),
	[2958] = Vector3.new(254, 20, 37),
	[2959] = Vector3.new(258, 29, 36),
	[2960] = Vector3.new(266, 29, 37),
	[2961] = Vector3.new(266, 29, 49),
	[2962] = Vector3.new(279, 29, 49),
	[2963] = Vector3.new(279, 29, 37),
	[2964] = Vector3.new(294, 37, 49),
	[2965] = Vector3.new(294, 37, 37),
	[2966] = Vector3.new(314, 37, 49),
	[2967] = Vector3.new(314, 37, 37),
	[2968] = Vector3.new(-124, 20, 20),
	[2969] = Vector3.new(-106, 33, -23),
	[2970] = Vector3.new(-115, 33, -23),
	[2971] = Vector3.new(-122, 33, -23),
	[2972] = Vector3.new(-130, 33, -23),
	[2973] = Vector3.new(-129, 33, -34),
	[2974] = Vector3.new(-122, 33, -34),
	[2975] = Vector3.new(-115, 33, -34),
	[2976] = Vector3.new(-106, 33, -34),
	[2977] = Vector3.new(-129, 28, -13),
	[2978] = Vector3.new(-118, 26, -14),
	[2979] = Vector3.new(-112, 25, -13),
	[2980] = Vector3.new(-113, 20, -4),
	[2981] = Vector3.new(163, 20, 50),
	[2982] = Vector3.new(107, 22, -64),
	[2983] = Vector3.new(69, 19, 48),
	[2984] = Vector3.new(62, 19, 52),
	[2985] = Vector3.new(66, 19, 62),
	[2986] = Vector3.new(52, 19, 56),
	[2987] = Vector3.new(72, 19, 61),
	[2988] = Vector3.new(37, 19, 59),
	[2989] = Vector3.new(31, 19, 53),
	[2990] = Vector3.new(284, 66, -72),
	[2991] = Vector3.new(284, 88, -51),
	[2992] = Vector3.new(284, 88, -46),
	[2993] = Vector3.new(284, 6, -46),
	[2994] = Vector3.new(403, 6, -37),
	[2995] = Vector3.new(166, 67, -158),
	[2996] = Vector3.new(166, 66, -68),
	[2997] = Vector3.new(148, 66, -68),
	[2998] = Vector3.new(223, 66, -154),
	[2999] = Vector3.new(234, 66, -154),
	[3000] = Vector3.new(247, 66, -154),
	[3001] = Vector3.new(260, 66, -154),
	[3002] = Vector3.new(273, 66, -154),
	[3003] = Vector3.new(286, 66, -154),
	[3004] = Vector3.new(299, 66, -154),
	[3005] = Vector3.new(312, 66, -154),
	[3006] = Vector3.new(325, 66, -154),
	[3007] = Vector3.new(338, 66, -154),
	[3008] = Vector3.new(310, 66, -142),
	[3009] = Vector3.new(326, 66, -142),
	[3010] = Vector3.new(342, 66, -142),
	[3011] = Vector3.new(296, 66, -133),
	[3012] = Vector3.new(296, 66, -120),
	[3013] = Vector3.new(296, 66, -107),
	[3014] = Vector3.new(296, 66, -94),
	[3015] = Vector3.new(296, 66, -81),
	[3016] = Vector3.new(296, 66, -72),
	[3017] = Vector3.new(272, 66, -72),
	[3018] = Vector3.new(272, 66, -62),
	[3019] = Vector3.new(279, 66, -62),
	[3020] = Vector3.new(302, 66, -35),
	[3021] = Vector3.new(283, 66, -35),
	[3022] = Vector3.new(261, 66, -36),
	[3023] = Vector3.new(261, 66, -53),
	[3024] = Vector3.new(302, 66, -62),
	[3025] = Vector3.new(293, 82, -45),
	[3026] = Vector3.new(270, 82, -45),
	[3027] = Vector3.new(342, 66, -126),
	[3028] = Vector3.new(342, 66, -112),
	[3029] = Vector3.new(359, 66, -126),
	[3030] = Vector3.new(359, 66, -112),
	[3031] = Vector3.new(374, 66, -106),
	[3032] = Vector3.new(374, 66, -84),
	[3033] = Vector3.new(395, 66, -71),
	[3034] = Vector3.new(418, 66, -74),
	[3035] = Vector3.new(431, 70, -81),
	[3036] = Vector3.new(310, 74, -120),
	[3037] = Vector3.new(326, 74, -120),
	[3038] = Vector3.new(326, 79, -104),
	[3039] = Vector3.new(310, 79, -104),
	[3040] = Vector3.new(310, 84, -90),
	[3041] = Vector3.new(326, 84, -90),
	[3042] = Vector3.new(326, 89, -75),
	[3043] = Vector3.new(310, 89, -75),
	[3044] = Vector3.new(310, 94, -60),
	[3045] = Vector3.new(326, 94, -60),
	[3046] = Vector3.new(326, 99, -45),
	[3047] = Vector3.new(310, 99, -45),
	[3048] = Vector3.new(310, 103, -28),
	[3049] = Vector3.new(326, 103, -28),
	[3050] = Vector3.new(336, 91, -76),
	[3051] = Vector3.new(336, 91, -90),
	[3052] = Vector3.new(349, 92, -84),
	[3053] = Vector3.new(364, 91, -76),
	[3054] = Vector3.new(363, 92, -90),
	[3055] = Vector3.new(349, 91, -98),
	[3056] = Vector3.new(326, 103, -18),
	[3057] = Vector3.new(310, 103, -18),
	[3058] = Vector3.new(310, 103, -5),
	[3059] = Vector3.new(326, 103, -5),
	[3060] = Vector3.new(287, 103, -25),
	[3061] = Vector3.new(287, 103, -14),
	[3062] = Vector3.new(287, 103, -2),
	[3063] = Vector3.new(275, 103, 0),
	[3064] = Vector3.new(263, 103, 0),
	[3065] = Vector3.new(285, 103, 12),
	[3066] = Vector3.new(275, 103, 12),
	[3067] = Vector3.new(263, 103, 12),
	[3068] = Vector3.new(284, 103, 26),
	[3069] = Vector3.new(275, 103, 26),
	[3070] = Vector3.new(263, 103, 26),
	[3071] = Vector3.new(275, 109, -10),
	[3072] = Vector3.new(275, 110, -30),
	[3073] = Vector3.new(264, 110, -30),
	[3074] = Vector3.new(265, 109, -11),
	[3075] = Vector3.new(264, 110, -21),
	[3076] = Vector3.new(314, 133, 4),
	[3077] = Vector3.new(314, 135, 31),
	[3078] = Vector3.new(296, 122, 12),
	[3079] = Vector3.new(296, 122, 39),
	[3080] = Vector3.new(329, 69, -184),
	[3081] = Vector3.new(329, 72, -199),
	[3082] = Vector3.new(365, 93, -215),
	[3083] = Vector3.new(370, 85, -240),
	[3084] = Vector3.new(372, 88, -250),
	[3085] = Vector3.new(374, 88, -269),
	[3086] = Vector3.new(392, 88, -271),
	[3087] = Vector3.new(411, 88, -273),
	[3088] = Vector3.new(430, 88, -275),
	[3089] = Vector3.new(447, 88, -276),
	[3090] = Vector3.new(394, 88, -259),
	[3091] = Vector3.new(413, 88, -259),
	[3092] = Vector3.new(436, 88, -259),
	[3093] = Vector3.new(478, 88, -253),
	[3094] = Vector3.new(487, 88, -240),
	[3095] = Vector3.new(443, 101, -288),
	[3096] = Vector3.new(421, 101, -286),
	[3097] = Vector3.new(400, 101, -284),
	[3098] = Vector3.new(387, 101, -283),
	[3099] = Vector3.new(402, 101, -302),
	[3100] = Vector3.new(384, 101, -323),
	[3101] = Vector3.new(404, 117, -316),
	[3102] = Vector3.new(389, 116, -331),
	[3103] = Vector3.new(384, 115, -340),
	[3104] = Vector3.new(401, 116, -358),
	[3105] = Vector3.new(417, 117, -374),
	[3106] = Vector3.new(432, 117, -389),
	[3107] = Vector3.new(448, 117, -405),
	[3108] = Vector3.new(455, 123, -413),
	[3109] = Vector3.new(461, 130, -408),
	[3110] = Vector3.new(462, 130, -381),
	[3111] = Vector3.new(402, 130, -334),
	[3112] = Vector3.new(417, 130, -353),
	[3113] = Vector3.new(432, 130, -372),
	[3114] = Vector3.new(447, 130, -391),
	[3115] = Vector3.new(417, 130, -323),
	[3116] = Vector3.new(423, 131, -333),
	[3117] = Vector3.new(431, 130, -314),
	[3118] = Vector3.new(485, 130, -406),
	[3119] = Vector3.new(457, 130, -356),
	[3120] = Vector3.new(445, 133, -303),
	[3121] = Vector3.new(444, 130, -338),
	[3122] = Vector3.new(447, 130, -332),
	[3123] = Vector3.new(460, 137, -320),
	[3124] = Vector3.new(461, 137, -313),
	[3125] = Vector3.new(494, 138, -345),
	[3126] = Vector3.new(504, 138, -324),
	[3127] = Vector3.new(496, 138, -365),
	[3128] = Vector3.new(523, 138, -316),
	[3129] = Vector3.new(554, 142, -363),
	[3130] = Vector3.new(535, 138, -384),
	[3131] = Vector3.new(464, 130, -295),
	[3132] = Vector3.new(475, 130, -289),
	[3133] = Vector3.new(514, 130, -276),
	[3134] = Vector3.new(562, 130, -300),
	[3135] = Vector3.new(609, 130, -324),
	[3136] = Vector3.new(613, 123, -332),
	[3137] = Vector3.new(609, 112, -340),
	[3138] = Vector3.new(600, 104, -352),
	[3139] = Vector3.new(599, 104, -362),
	[3140] = Vector3.new(617, 104, -372),
	[3141] = Vector3.new(603, 104, -382),
	[3142] = Vector3.new(-304, 66, -65),
	[3143] = Vector3.new(-396, 66, -107),
	[3144] = Vector3.new(-402, 66, -96),
	[3145] = Vector3.new(-447, 68, -103),
	[3146] = Vector3.new(-422, 68, -91),
	[3147] = Vector3.new(-405, 79, -110),
	[3148] = Vector3.new(-411, 79, -110),
	[3149] = Vector3.new(-424, 79, -110),
	[3150] = Vector3.new(-437, 79, -110),
	[3151] = Vector3.new(-416, 79, -102),
	[3152] = Vector3.new(-407, 88, -206),
	[3153] = Vector3.new(-418, 88, -206),
	[3154] = Vector3.new(-407, 88, -219),
	[3155] = Vector3.new(-418, 88, -219),
	[3156] = Vector3.new(-428, 89, -225),
	[3157] = Vector3.new(-417, 89, -233),
	[3158] = Vector3.new(-415, 89, -246),
	[3159] = Vector3.new(-423, 96, -247),
	[3160] = Vector3.new(-424, 96, -235),
	[3161] = Vector3.new(-431, 96, -236),
	[3162] = Vector3.new(-433, 96, -245),
	[3163] = Vector3.new(-441, 103, -233),
	[3164] = Vector3.new(-436, 103, -206),
	[3165] = Vector3.new(-432, 110, -196),
	[3166] = Vector3.new(-406, 110, -196),
	[3167] = Vector3.new(-194, 87, -224),
	[3168] = Vector3.new(-141, 110, -224),
	[3169] = Vector3.new(-116, 118, -224),
	[3170] = Vector3.new(-117, 118, -186),
	[3171] = Vector3.new(-117, 118, -169),
	[3172] = Vector3.new(-95, 118, -166),
	[3173] = Vector3.new(-87, 118, -147),
	[3174] = Vector3.new(-87, 118, -95),
	[3175] = Vector3.new(-79, 118, -86),
	[3176] = Vector3.new(-103, 119, -81),
	[3177] = Vector3.new(17, 148, -83),
	[3178] = Vector3.new(84, 176, -81),
	[3179] = Vector3.new(99, 177, -71),
	[3180] = Vector3.new(45, 161, -71),
	[3181] = Vector3.new(17, 148, -71),
	[3182] = Vector3.new(-34, 125, -71),
	[3183] = Vector3.new(17, 148, -60),
	[3184] = Vector3.new(17, 88, -60),
	[3185] = Vector3.new(-88, 118, -125),
	[3186] = Vector3.new(-97, 127, -103),
	[3187] = Vector3.new(-97, 127, -122),
	[3188] = Vector3.new(-105, 128, -114),
	[3189] = Vector3.new(-118, 127, -114),
	[3190] = Vector3.new(-113, 119, -81),
	[3191] = Vector3.new(-113, 119, -71),
	[3192] = Vector3.new(-103, 119, -71),
	[3193] = Vector3.new(-454, 66, -8),
	[3194] = Vector3.new(-454, 66, 6),
	[3195] = Vector3.new(-365, 68, -66),
	[3196] = Vector3.new(-360, 68, -55),
	[3197] = Vector3.new(-358, 68, 55),
	[3198] = Vector3.new(-358, 68, 73),
	[3199] = Vector3.new(-378, 68, 70),
	[3200] = Vector3.new(-414, 63, 81),
	[3201] = Vector3.new(-327, 68, -70),
	[3202] = Vector3.new(-351, 68, -69),
	[3203] = Vector3.new(-317, 68, -65),
	[3204] = Vector3.new(-328, 54, -26),
	[3205] = Vector3.new(-328, 36, 21),
	[3206] = Vector3.new(-328, 20, 77),
	[3207] = Vector3.new(-350, 54, -26),
	[3208] = Vector3.new(-350, 36, 21),
	[3209] = Vector3.new(-350, 20, 77),
	[3210] = Vector3.new(-445, 42, 111),
	[3211] = Vector3.new(-392, 20, 111),
	[3212] = Vector3.new(-392, 20, 97),
	[3213] = Vector3.new(-419, 25, 103),
	[3214] = Vector3.new(-420, 23, 154),
	[3215] = Vector3.new(-420, 25, 140),
	[3216] = Vector3.new(-435, 41, 131),
	[3217] = Vector3.new(-436, 37, 157),
	[3218] = Vector3.new(-460, 41, 132),
	[3219] = Vector3.new(-472, 47, 130),
	[3220] = Vector3.new(-474, 60, 112),
	[3221] = Vector3.new(-449, 41, 143),
	[3222] = Vector3.new(-477, 48, 143),
	[3223] = Vector3.new(-446, 37, 160),
	[3224] = Vector3.new(-462, 37, 158),
	[3225] = Vector3.new(-483, 37, 162),
	[3226] = Vector3.new(-446, 30, 172),
	[3227] = Vector3.new(-464, 30, 168),
	[3228] = Vector3.new(-491, 30, 172),
	[3229] = Vector3.new(-456, 30, 165),
	[3230] = Vector3.new(-429, 30, 95),
	[3231] = Vector3.new(-439, 37, 91),
	[3232] = Vector3.new(-450, 37, 86),
	[3233] = Vector3.new(-464, 37, 86),
	[3234] = Vector3.new(-483, 37, 83),
	[3235] = Vector3.new(-426, 30, 85),
	[3236] = Vector3.new(-414, 26, 90),
	[3237] = Vector3.new(-407, 26, 126),
	[3238] = Vector3.new(-438, 30, 79),
	[3239] = Vector3.new(-458, 30, 81),
	[3240] = Vector3.new(-468, 30, 81),
	[3241] = Vector3.new(-263, 18, 159),
	[3242] = Vector3.new(-263, 18, 174),
	[3243] = Vector3.new(-278, 18, 174),
	[3244] = Vector3.new(-263, 18, 189),
	[3245] = Vector3.new(-278, 18, 189),
	[3246] = Vector3.new(-263, 18, 204),
	[3247] = Vector3.new(-278, 18, 204),
	[3248] = Vector3.new(-263, 18, 219),
	[3249] = Vector3.new(-278, 18, 219),
	[3250] = Vector3.new(-263, 18, 234),
	[3251] = Vector3.new(-278, 18, 234),
	[3252] = Vector3.new(-285, 18, 189),
	[3253] = Vector3.new(-285, 18, 204),
	[3254] = Vector3.new(-285, 18, 221),
	[3255] = Vector3.new(-268, 18, 247),
	[3256] = Vector3.new(-262, 18, 245),
	[3257] = Vector3.new(-268, 27, 262),
	[3258] = Vector3.new(-249, 27, 270),
	[3259] = Vector3.new(-251, 27, 253),
	[3260] = Vector3.new(-282, 20, 245),
	[3261] = Vector3.new(-263, 30, 134),
	[3262] = Vector3.new(-263, 50, 88),
	[3263] = Vector3.new(-238, 34, 77),
	[3264] = Vector3.new(-206, 34, 77),
	[3265] = Vector3.new(-194, 29, 63),
	[3266] = Vector3.new(-269, 51, 70),
	[3267] = Vector3.new(-275, 51, 58),
	[3268] = Vector3.new(-293, 51, 52),
	[3269] = Vector3.new(-312, 51, 52),
	[3270] = Vector3.new(-312, 69, 36),
	[3271] = Vector3.new(-315, 68, 5),
	[3272] = Vector3.new(-308, 68, 5),
	[3273] = Vector3.new(-280, 74, 0),
	[3274] = Vector3.new(-268, 74, 0),
	[3275] = Vector3.new(-251, 55, -1),
	[3276] = Vector3.new(-228, 55, -1),
	[3277] = Vector3.new(-260, 45, -52),
	[3278] = Vector3.new(-260, 45, -23),
	[3279] = Vector3.new(-260, 45, 3),
	[3280] = Vector3.new(-259, 45, 23),
	[3281] = Vector3.new(-267, 51, 81),
	[3282] = Vector3.new(-276, 51, 74),
	[3283] = Vector3.new(-287, 51, 73),
	[3284] = Vector3.new(-298, 51, 80),
	[3285] = Vector3.new(-311, 51, 80),
	[3286] = Vector3.new(-306, 68, -13),
	[3287] = Vector3.new(-298, 74, 4),
	[3288] = Vector3.new(-285, 74, 22),
	[3289] = Vector3.new(-317, 68, -26),
	[3290] = Vector3.new(-339, 44, 271),
	[3291] = Vector3.new(-321, 44, 271),
	[3292] = Vector3.new(-339, 66, 253),
	[3293] = Vector3.new(-397, 28, 128),
	[3294] = Vector3.new(-353, 73, 222),
	[3295] = Vector3.new(-353, 73, 213),
	[3296] = Vector3.new(-353, 73, 204),
	[3297] = Vector3.new(-184, 28, 53),
	[3298] = Vector3.new(-229, 35, 50),
	[3299] = Vector3.new(-227, 68, -54),
	[3300] = Vector3.new(-318, 51, 45),
	[3301] = Vector3.new(-307, 51, 44),
	[3302] = Vector3.new(-304, 52, 52),
	[3303] = Vector3.new(-340, 46, 256),
	[3304] = Vector3.new(-331, 46, 259),
	[3305] = Vector3.new(-350, 46, 259),
	[3306] = Vector3.new(-467, 47, 125),
	[3307] = Vector3.new(-471, 47, 125),
	[3308] = Vector3.new(-483, 47, 125),
	[3309] = Vector3.new(-483, 47, 130),
	[3310] = Vector3.new(-477, 47, 133),
	[3311] = Vector3.new(-468, 47, 134),
	[3312] = Vector3.new(-471, 116, -71),
	[3313] = Vector3.new(-456, 116, -71),
	[3314] = Vector3.new(-441, 116, -71),
	[3315] = Vector3.new(-426, 116, -71),
	[3316] = Vector3.new(-411, 116, -71),
	[3317] = Vector3.new(-396, 116, -71),
	[3320] = Vector3.new(-471, 116, -56),
	[3321] = Vector3.new(-456, 116, -56),
	[3322] = Vector3.new(-441, 116, -56),
	[3323] = Vector3.new(-426, 116, -56),
	[3324] = Vector3.new(-411, 116, -56),
	[3325] = Vector3.new(-396, 116, -56),
	[3326] = Vector3.new(-381, 116, -56),
	[3328] = Vector3.new(-471, 116, -41),
	[3329] = Vector3.new(-456, 116, -41),
	[3330] = Vector3.new(-441, 116, -41),
	[3331] = Vector3.new(-426, 116, -41),
	[3332] = Vector3.new(-411, 116, -41),
	[3333] = Vector3.new(-396, 116, -41),
	[3334] = Vector3.new(-381, 116, -41),
	[3335] = Vector3.new(-366, 116, -41),
	[3336] = Vector3.new(-471, 116, -26),
	[3337] = Vector3.new(-456, 116, -26),
	[3338] = Vector3.new(-441, 116, -26),
	[3339] = Vector3.new(-426, 116, -26),
	[3340] = Vector3.new(-411, 116, -26),
	[3341] = Vector3.new(-396, 116, -26),
	[3342] = Vector3.new(-381, 116, -26),
	[3343] = Vector3.new(-366, 116, -26),
	[3344] = Vector3.new(-471, 116, -11),
	[3345] = Vector3.new(-456, 116, -11),
	[3346] = Vector3.new(-441, 116, -11),
	[3347] = Vector3.new(-426, 116, -11),
	[3348] = Vector3.new(-411, 116, -11),
	[3349] = Vector3.new(-396, 116, -11),
	[3350] = Vector3.new(-381, 116, -11),
	[3351] = Vector3.new(-366, 116, -11),
	[3352] = Vector3.new(-471, 116, 4),
	[3353] = Vector3.new(-456, 116, 4),
	[3354] = Vector3.new(-441, 116, 4),
	[3355] = Vector3.new(-426, 116, 4),
	[3356] = Vector3.new(-411, 116, 4),
	[3357] = Vector3.new(-396, 116, 4),
	[3358] = Vector3.new(-381, 116, 4),
	[3359] = Vector3.new(-366, 116, 4),
	[3360] = Vector3.new(-471, 116, 19),
	[3361] = Vector3.new(-456, 116, 19),
	[3362] = Vector3.new(-441, 116, 19),
	[3363] = Vector3.new(-426, 116, 19),
	[3364] = Vector3.new(-411, 116, 19),
	[3365] = Vector3.new(-396, 116, 19),
	[3366] = Vector3.new(-381, 116, 19),
	[3367] = Vector3.new(-366, 116, 19),
	[3368] = Vector3.new(-471, 116, 34),
	[3370] = Vector3.new(-441, 116, 34),
	[3371] = Vector3.new(-426, 116, 34),
	[3372] = Vector3.new(-411, 116, 34),
	[3373] = Vector3.new(-396, 116, 34),
	[3374] = Vector3.new(-381, 116, 34),
	[3375] = Vector3.new(-366, 116, 34),
	[3376] = Vector3.new(-471, 116, 49),
	[3377] = Vector3.new(-456, 116, 49),
	[3378] = Vector3.new(-441, 116, 49),
	[3379] = Vector3.new(-426, 116, 49),
	[3380] = Vector3.new(-411, 116, 49),
	[3381] = Vector3.new(-396, 116, 49),
	[3382] = Vector3.new(-381, 116, 49),
	[3383] = Vector3.new(-366, 116, 49),
	[3384] = Vector3.new(-471, 116, 64),
	[3385] = Vector3.new(-456, 116, 64),
	[3386] = Vector3.new(-441, 116, 64),
	[3387] = Vector3.new(-426, 116, 64),
	[3388] = Vector3.new(-411, 116, 64),
	[3389] = Vector3.new(-396, 116, 64),
	[3390] = Vector3.new(-381, 116, 64),
	[3392] = Vector3.new(-463, 116, 40),
	[3393] = Vector3.new(-451, 116, 28),
	[3394] = Vector3.new(-457, 116, 33),
	[3395] = Vector3.new(16, 176, -88),
	[3396] = Vector3.new(-17, 176, -179),
	[3397] = Vector3.new(-39, 177, -189),
	[3398] = Vector3.new(-4, 176, -189),
	[3399] = Vector3.new(-51, 184, -210),
	[3400] = Vector3.new(-29, 184, -210),
	[3401] = Vector3.new(-2, 184, -210),
	[3402] = Vector3.new(-2, 184, -224),
	[3403] = Vector3.new(-34, 184, -227),
	[3404] = Vector3.new(-11, 184, -238),
	[3405] = Vector3.new(-39, 194, -241),
	[3406] = Vector3.new(-38, 206, -250),
	[3407] = Vector3.new(-130, 232, -250),
	[3408] = Vector3.new(-340, 134, -250),
	[3409] = Vector3.new(-340, 132, -265),
	[3410] = Vector3.new(-340, 132, -292),
	[3411] = Vector3.new(-340, 132, -301),
	[3412] = Vector3.new(-340, 132, -338),
	[3413] = Vector3.new(-340, 132, -349),
	[3414] = Vector3.new(-340, 132, -380),
	[3415] = Vector3.new(-20, 176, -188),
	[3416] = Vector3.new(-25, 176, -198),
	[3417] = Vector3.new(10, 179, -232),
	[3418] = Vector3.new(10, 179, -208),
	[3419] = Vector3.new(142, 182, -219),
	[3420] = Vector3.new(125, 182, -232),
	[3421] = Vector3.new(201, 162, -199),
	[3422] = Vector3.new(132, 170, -179),
	[3423] = Vector3.new(132, 170, -187),
	[3424] = Vector3.new(144, 169, -182),
	[3425] = Vector3.new(153, 160, -185),
	[3426] = Vector3.new(163, 160, -154),
	[3427] = Vector3.new(200, 160, -162),
	[3428] = Vector3.new(225, 160, -196),
	[3429] = Vector3.new(147, 160, -162),
	[3430] = Vector3.new(49, 229, -408),
	[3431] = Vector3.new(44, 232, -418),
	[3432] = Vector3.new(23, 229, -409),
	[3433] = Vector3.new(21, 232, -418),
	[3434] = Vector3.new(94, 229, -424),
	[3435] = Vector3.new(140, 229, -455),
	[3436] = Vector3.new(152, 231, -450),
	[3437] = Vector3.new(163, 231, -444),
	[3438] = Vector3.new(173, 241, -429),
	[3439] = Vector3.new(182, 241, -422),
	[3440] = Vector3.new(187, 248, -398),
	[3441] = Vector3.new(187, 248, -387),
	[3442] = Vector3.new(186, 256, -368),
	[3443] = Vector3.new(185, 256, -354),
	[3444] = Vector3.new(184, 263, -340),
	[3445] = Vector3.new(179, 263, -329),
	[3446] = Vector3.new(172, 273, -318),
	[3447] = Vector3.new(163, 273, -309),
	[3448] = Vector3.new(154, 279, -295),
	[3449] = Vector3.new(144, 279, -289),
	[3450] = Vector3.new(131, 285, -277),
	[3451] = Vector3.new(119, 285, -278),
	[3452] = Vector3.new(90, 310, -284),
	[3453] = Vector3.new(34, 304, -298),
	[3454] = Vector3.new(-18, 310, -283),
	[3455] = Vector3.new(-17, 313, -270),
	[3456] = Vector3.new(34, 304, -325),
	[3457] = Vector3.new(35, 199, -330),
	[3458] = Vector3.new(21, 192, -300),
	[3459] = Vector3.new(11, 195, -301),
	[3460] = Vector3.new(-46, 195, -303),
	[3461] = Vector3.new(-86, 183, -323),
	[3462] = Vector3.new(-92, 183, -296),
	[3463] = Vector3.new(-60, 183, -305),
	[3464] = Vector3.new(33, 236, -512),
	[3465] = Vector3.new(-494, 52, 410),
	[3466] = Vector3.new(-300, 17, 343),
	[3467] = Vector3.new(-324, 33, 349),
	[3468] = Vector3.new(-413, 50, 412),
	[3469] = Vector3.new(-434, 50, 407),
	[3470] = Vector3.new(-380, 72, 458),
	[3471] = Vector3.new(-381, 72, 446),
	[3472] = Vector3.new(-406, 50, 387),
	[3473] = Vector3.new(-320, 95, 471),
	[3474] = Vector3.new(-320, 95, 481),
	[3475] = Vector3.new(-320, 95, 491),
	[3476] = Vector3.new(-320, 95, 501),
	[3477] = Vector3.new(-320, 95, 511),
	[3478] = Vector3.new(-328, 95, 471),
	[3479] = Vector3.new(-328, 95, 481),
	[3480] = Vector3.new(-328, 95, 491),
	[3481] = Vector3.new(-328, 95, 501),
	[3482] = Vector3.new(-328, 95, 511),
	[3483] = Vector3.new(-328, 95, 521),
	[3484] = Vector3.new(-336, 95, 471),
	[3485] = Vector3.new(-336, 95, 481),
	[3486] = Vector3.new(-336, 95, 491),
	[3487] = Vector3.new(-336, 95, 501),
	[3488] = Vector3.new(-336, 95, 511),
	[3489] = Vector3.new(-336, 95, 521),
	[3490] = Vector3.new(-344, 95, 471),
	[3491] = Vector3.new(-344, 95, 481),
	[3492] = Vector3.new(-344, 95, 491),
	[3493] = Vector3.new(-344, 95, 501),
	[3494] = Vector3.new(-344, 95, 511),
	[3495] = Vector3.new(-344, 95, 521),
	[3496] = Vector3.new(-352, 95, 471),
	[3497] = Vector3.new(-352, 95, 481),
	[3498] = Vector3.new(-352, 95, 491),
	[3499] = Vector3.new(-352, 95, 501),
	[3500] = Vector3.new(-352, 95, 511),
	[3501] = Vector3.new(-352, 95, 521),
	[3502] = Vector3.new(-360, 95, 471),
	[3503] = Vector3.new(-360, 95, 481),
	[3504] = Vector3.new(-360, 95, 491),
	[3505] = Vector3.new(-360, 95, 501),
	[3506] = Vector3.new(-360, 95, 511),
	[3507] = Vector3.new(-360, 95, 521),
	[3508] = Vector3.new(-368, 95, 471),
	[3509] = Vector3.new(-368, 95, 481),
	[3510] = Vector3.new(-368, 95, 491),
	[3511] = Vector3.new(-368, 95, 501),
	[3512] = Vector3.new(-368, 95, 511),
	[3513] = Vector3.new(-376, 95, 471),
	[3514] = Vector3.new(-376, 95, 481),
	[3515] = Vector3.new(-376, 95, 491),
	[3516] = Vector3.new(-376, 95, 501),
	[3517] = Vector3.new(-376, 95, 511),
	[3518] = Vector3.new(-384, 95, 471),
	[3519] = Vector3.new(-384, 95, 481),
	[3520] = Vector3.new(-384, 95, 491),
	[3521] = Vector3.new(-384, 95, 501),
	[3522] = Vector3.new(-392, 95, 471),
	[3523] = Vector3.new(-392, 95, 481),
	[3524] = Vector3.new(-392, 95, 491),
	[3525] = Vector3.new(-392, 95, 501),
	[3526] = Vector3.new(-400, 95, 471),
	[3527] = Vector3.new(-400, 95, 481),
	[3528] = Vector3.new(-400, 95, 491),
	[3529] = Vector3.new(-400, 95, 501),
	[3530] = Vector3.new(-408, 95, 471),
	[3531] = Vector3.new(-408, 95, 481),
	[3532] = Vector3.new(-408, 95, 491),
	[3533] = Vector3.new(-416, 95, 471),
	[3534] = Vector3.new(-416, 95, 481),
	[3535] = Vector3.new(-416, 95, 491),
	[3536] = Vector3.new(-424, 95, 471),
	[3537] = Vector3.new(-424, 95, 481),
	[3538] = Vector3.new(-432, 95, 471),
	[3539] = Vector3.new(-432, 95, 481),
	[3540] = Vector3.new(-344, 95, 528),
	[3541] = Vector3.new(-433, 109, 604),
	[3542] = Vector3.new(-433, 109, 594),
	[3543] = Vector3.new(-433, 109, 584),
	[3544] = Vector3.new(-433, 109, 574),
	[3545] = Vector3.new(-433, 109, 564),
	[3546] = Vector3.new(-433, 109, 554),
	[3547] = Vector3.new(-433, 109, 544),
	[3548] = Vector3.new(-433, 109, 534),
	[3549] = Vector3.new(-433, 109, 524),
	[3550] = Vector3.new(-433, 109, 514),
	[3551] = Vector3.new(-433, 109, 504),
	[3552] = Vector3.new(-433, 109, 494),
	[3553] = Vector3.new(-423, 109, 604),
	[3554] = Vector3.new(-423, 109, 594),
	[3555] = Vector3.new(-423, 109, 584),
	[3556] = Vector3.new(-423, 109, 574),
	[3557] = Vector3.new(-423, 109, 564),
	[3558] = Vector3.new(-423, 109, 554),
	[3559] = Vector3.new(-423, 109, 544),
	[3560] = Vector3.new(-423, 109, 534),
	[3561] = Vector3.new(-423, 109, 524),
	[3562] = Vector3.new(-423, 109, 514),
	[3563] = Vector3.new(-423, 109, 504),
	[3564] = Vector3.new(-413, 109, 594),
	[3565] = Vector3.new(-413, 109, 584),
	[3566] = Vector3.new(-413, 109, 574),
	[3568] = Vector3.new(-413, 109, 554),
	[3569] = Vector3.new(-413, 109, 544),
	[3570] = Vector3.new(-413, 109, 534),
	[3571] = Vector3.new(-413, 109, 524),
	[3572] = Vector3.new(-413, 109, 514),
	[3573] = Vector3.new(-403, 109, 584),
	[3574] = Vector3.new(-403, 109, 574),
	[3576] = Vector3.new(-403, 109, 554),
	[3577] = Vector3.new(-403, 109, 544),
	[3578] = Vector3.new(-403, 109, 534),
	[3579] = Vector3.new(-403, 109, 524),
	[3580] = Vector3.new(-403, 109, 514),
	[3581] = Vector3.new(-393, 109, 574),
	[3583] = Vector3.new(-393, 109, 554),
	[3584] = Vector3.new(-393, 109, 544),
	[3585] = Vector3.new(-393, 109, 534),
	[3586] = Vector3.new(-393, 109, 524),
	[3587] = Vector3.new(-393, 109, 514),
	[3588] = Vector3.new(-383, 109, 564),
	[3589] = Vector3.new(-383, 109, 554),
	[3590] = Vector3.new(-383, 109, 544),
	[3591] = Vector3.new(-383, 109, 534),
	[3592] = Vector3.new(-383, 109, 524),
	[3593] = Vector3.new(-373, 109, 554),
	[3594] = Vector3.new(-373, 109, 544),
	[3595] = Vector3.new(-373, 109, 534),
	[3596] = Vector3.new(-373, 109, 524),
	[3597] = Vector3.new(-363, 109, 544),
	[3598] = Vector3.new(-363, 109, 534),
	[3599] = Vector3.new(-353, 109, 534),
	[3600] = Vector3.new(-413, 109, 504),
	[3601] = Vector3.new(-184, 72, 509),
	[3602] = Vector3.new(-138, 72, 499),
	[3603] = Vector3.new(-178, 73, 533),
	[3604] = Vector3.new(-368, 81, 459),
	[3605] = Vector3.new(-368, 81, 449),
	[3606] = Vector3.new(-483, 142, 411),
	[3607] = Vector3.new(-543, 123, 462),
	[3608] = Vector3.new(-534, 123, 462),
	[3609] = Vector3.new(-525, 123, 462),
	[3610] = Vector3.new(-516, 123, 462),
	[3611] = Vector3.new(-507, 123, 462),
	[3612] = Vector3.new(-498, 123, 462),
	[3613] = Vector3.new(-489, 123, 462),
	[3614] = Vector3.new(-480, 123, 462),
	[3615] = Vector3.new(-471, 123, 462),
	[3616] = Vector3.new(-462, 123, 462),
	[3617] = Vector3.new(-453, 123, 462),
	[3618] = Vector3.new(-444, 123, 462),
	[3619] = Vector3.new(-204, 17, 370),
	[3620] = Vector3.new(-315, 82, 415),
	[3621] = Vector3.new(-285, 79, 416),
	[3622] = Vector3.new(-370, 88, 436),
	[3623] = Vector3.new(-352, 89, 431),
	[3624] = Vector3.new(-334, 89, 423),
	[3625] = Vector3.new(-335, 88, 406),
	[3626] = Vector3.new(-350, 88, 411),
	[3627] = Vector3.new(-371, 87, 420),
	[3628] = Vector3.new(-378, 81, 410),
	[3629] = Vector3.new(-387, 81, 395),
	[3630] = Vector3.new(-393, 81, 374),
	[3631] = Vector3.new(-398, 92, 361),
	[3632] = Vector3.new(-410, 101, 349),
	[3633] = Vector3.new(-394, 91, 348),
	[3634] = Vector3.new(-394, 90, 308),
	[3635] = Vector3.new(-353, 46, 350),
	[3636] = Vector3.new(-458, 122, 347),
	[3637] = Vector3.new(131, 65, 281),
	[3638] = Vector3.new(142, 65, 270),
	[3639] = Vector3.new(114, 65, 296),
	[3640] = Vector3.new(152, 65, 259),
	[3641] = Vector3.new(121, 65, 259),
	[3642] = Vector3.new(127, 65, 311),
	[3643] = Vector3.new(146, 65, 297),
	[3644] = Vector3.new(129, 65, 335),
	[3645] = Vector3.new(173, 66, 309),
	[3646] = Vector3.new(175, 65, 329),
	[3647] = Vector3.new(157, 65, 345),
	[3648] = Vector3.new(165, 71, 353),
	[3649] = Vector3.new(182, 71, 338),
	[3650] = Vector3.new(192, 71, 351),
	[3651] = Vector3.new(177, 71, 364),
	[3652] = Vector3.new(197, 77, 357),
	[3653] = Vector3.new(183, 77, 370),
	[3654] = Vector3.new(204, 77, 391),
	[3655] = Vector3.new(216, 77, 381),
	[3656] = Vector3.new(221, 84, 387),
	[3657] = Vector3.new(209, 84, 397),
	[3658] = Vector3.new(236, 84, 407),
	[3659] = Vector3.new(228, 84, 414),
	[3660] = Vector3.new(242, 89, 414),
	[3661] = Vector3.new(234, 89, 420),
	[3662] = Vector3.new(252, 91, 435),
	[3663] = Vector3.new(158, 65, 327),
	[3664] = Vector3.new(276, 25251, -715),
	[3665] = Vector3.new(284, 25253, -723),
	[3666] = Vector3.new(277, 25255, -730),
	[3667] = Vector3.new(271, 25257, -725),
	[3668] = Vector3.new(263, 25255, -730),
	[3669] = Vector3.new(256, 25253, -723),
	[3670] = Vector3.new(264, 25251, -714),
	[3671] = Vector3.new(271, 25283, -837),
	[3672] = Vector3.new(271, 25292, -844),
	[3673] = Vector3.new(258, 25285, -846),
	[3674] = Vector3.new(263, 25292, -848),
	[3675] = Vector3.new(285, 25285, -846),
	[3676] = Vector3.new(280, 25292, -848),
	[3677] = Vector3.new(286, 25290, -866),
	[3678] = Vector3.new(258, 25290, -866),
	[3679] = Vector3.new(271, 25292, -866),
	[3681] = Vector3.new(172, 66, -83),
	[3682] = Vector3.new(74, 19, 38),
	[3686] = Vector3.new(-326, 66, 253),
	[3689] = Vector3.new(-228, 2, 266),
}
end a.bJ=function()local ab=a.cache.bJ if not ab then ab={c=aa()}a.cache.bJ=ab end return ab.c end end do local function aa()a.b()

const ac = a.bI()

const ad= a.bJ()
local ae

const af= {
	workspace.Map,
	workspace.Gates,
	workspace:FindFirstChild"Leaderboards",
}

for ag, ah in workspace.Decorations:QueryDescendants"Model"do
	table.insert(af, ah)
end

const ag = RaycastParams.new()
ag.IncludeInstances = af
ag.RespectCanCollide = true

const ah = 100
const ai = ah * ah

const function aj(
	ak,
	al,
	am,
	an
)
if am == ad then
		const ao = ae or ac(ad)
		ae = ao

const b = ao(ak, ah, ag, an)
		return b, if b and al then ao(al, nil, nil, an) else nil
	end

local ao
local b = ai

local c
local d = math.huge

for e, f in am do
		if an and an[e] then
			continue
		end

const g = f - ak
		const h = g:Dot(g)

if h < b and not workspace:Raycast(ak, g, ag) then
			ao = e
			b = h
		end

if al then
			const i = al - f
			const j = i:Dot(i)

if j < d then
				c = e
				d = j
			end
		end
	end

return ao, c
end

const function ak(al, am)
return workspace:Raycast(al, am - al, ag) ~= nil
end

return {
	Find = aj,
	HasObstacle = ak,
}
end a.bK=function()local ab=a.cache.bK if not ab then ab={c=aa()}a.cache.bK=ab end return ab.c end end do local function aa()
return {
	[1] = {
		[2] = "",
		[8] = "",
		[9] = "",
		[2745] = "",
	},
	[2] = {
		[1] = "",
		[3] = "",
		[8] = "",
		[9] = "",
		[10] = "",
	},
	[3] = {
		[2] = "",
		[4] = "",
		[9] = "",
		[10] = "",
		[11] = "",
	},
	[4] = {
		[3] = "",
		[5] = "",
		[10] = "",
		[11] = "",
		[12] = "",
	},
	[5] = {
		[4] = "",
		[6] = "",
		[11] = "",
		[12] = "",
		[13] = "",
	},
	[6] = {
		[5] = "",
		[7] = "",
		[12] = "",
		[13] = "",
		[14] = "",
	},
	[7] = {
		[6] = "",
		[13] = "",
		[14] = "",
	},
	[8] = {
		[1] = "",
		[2] = "",
		[9] = "",
		[15] = "",
		[16] = "",
		[2745] = "",
		[2768] = "",
	},
	[9] = {
		[1] = "",
		[2] = "",
		[3] = "",
		[8] = "",
		[10] = "",
		[15] = "",
		[16] = "",
		[17] = "",
	},
	[10] = {
		[2] = "",
		[3] = "",
		[4] = "",
		[9] = "",
		[11] = "",
		[16] = "",
		[17] = "",
		[18] = "",
	},
	[11] = {
		[3] = "",
		[4] = "",
		[5] = "",
		[10] = "",
		[12] = "",
		[17] = "",
		[18] = "",
		[19] = "",
	},
	[12] = {
		[4] = "",
		[5] = "",
		[6] = "",
		[11] = "",
		[13] = "",
		[18] = "",
		[19] = "",
		[20] = "",
	},
	[13] = {
		[5] = "",
		[6] = "",
		[7] = "",
		[12] = "",
		[14] = "",
		[19] = "",
		[20] = "",
		[21] = "",
	},
	[14] = {
		[6] = "",
		[7] = "",
		[13] = "",
		[20] = "",
		[21] = "",
	},
	[15] = {
		[8] = "",
		[9] = "",
		[16] = "",
		[22] = "",
		[23] = "",
		[2745] = "",
		[2768] = "",
	},
	[16] = {
		[8] = "",
		[9] = "",
		[10] = "",
		[15] = "",
		[17] = "",
		[22] = "",
		[23] = "",
		[24] = "",
	},
	[17] = {
		[9] = "",
		[10] = "",
		[11] = "",
		[16] = "",
		[18] = "",
		[23] = "",
		[24] = "",
		[25] = "",
	},
	[18] = {
		[10] = "",
		[11] = "",
		[12] = "",
		[17] = "",
		[19] = "",
		[24] = "",
		[25] = "",
		[26] = "",
	},
	[19] = {
		[11] = "",
		[12] = "",
		[13] = "",
		[18] = "",
		[20] = "",
		[25] = "",
		[26] = "",
		[27] = "",
	},
	[20] = {
		[12] = "",
		[13] = "",
		[14] = "",
		[19] = "",
		[21] = "",
		[26] = "",
		[27] = "",
		[28] = "",
	},
	[21] = {
		[13] = "",
		[14] = "",
		[20] = "",
		[27] = "",
		[28] = "",
	},
	[22] = {
		[15] = "",
		[16] = "",
		[23] = "",
		[2762] = "",
		[2763] = "",
		[2768] = "",
	},
	[23] = {
		[15] = "",
		[16] = "",
		[17] = "",
		[22] = "",
		[24] = "",
		[31] = "",
		[2763] = "",
	},
	[24] = {
		[16] = "",
		[17] = "",
		[18] = "",
		[23] = "",
		[25] = "",
		[31] = "",
		[32] = "",
	},
	[25] = {
		[17] = "",
		[18] = "",
		[19] = "",
		[24] = "",
		[26] = "",
		[31] = "",
		[32] = "",
		[33] = "",
	},
	[26] = {
		[18] = "",
		[19] = "",
		[20] = "",
		[25] = "",
		[27] = "",
		[32] = "",
		[33] = "",
		[34] = "",
	},
	[27] = {
		[19] = "",
		[20] = "",
		[21] = "",
		[26] = "",
		[28] = "",
		[33] = "",
		[34] = "",
		[35] = "",
	},
	[28] = {
		[20] = "",
		[21] = "",
		[27] = "",
		[34] = "",
		[35] = "",
	},
	[31] = {
		[23] = "",
		[24] = "",
		[25] = "",
		[32] = "",
		[38] = "",
		[39] = "",
		[2763] = "",
	},
	[32] = {
		[24] = "",
		[25] = "",
		[26] = "",
		[31] = "",
		[33] = "",
		[38] = "",
		[39] = "",
		[40] = "",
	},
	[33] = {
		[25] = "",
		[26] = "",
		[27] = "",
		[32] = "",
		[34] = "",
		[39] = "",
		[40] = "",
		[41] = "",
	},
	[34] = {
		[26] = "",
		[27] = "",
		[28] = "",
		[33] = "",
		[35] = "",
		[40] = "",
		[41] = "",
		[42] = "",
	},
	[35] = {
		[27] = "",
		[28] = "",
		[34] = "",
		[41] = "",
		[42] = "",
	},
	[38] = {
		[31] = "",
		[32] = "",
		[39] = "",
		[2763] = "",
		[2764] = "",
		[2765] = "",
		[2790] = "",
		[2791] = "",
	},
	[39] = {
		[31] = "",
		[32] = "",
		[33] = "",
		[38] = "",
		[40] = "",
		[2765] = "",
		[2790] = "",
		[2791] = "",
	},
	[40] = {
		[32] = "",
		[33] = "",
		[34] = "",
		[39] = "",
		[41] = "",
		[2765] = "",
		[2788] = "",
		[2790] = "",
	},
	[41] = {
		[33] = "",
		[34] = "",
		[35] = "",
		[40] = "",
		[42] = "",
		[2787] = "",
		[2788] = "",
		[2790] = "",
	},
	[42] = {
		[34] = "",
		[35] = "",
		[41] = "",
		[2787] = "",
		[2788] = "",
	},
	[43] = {
		[44] = "",
		[49] = "",
		[50] = "",
	},
	[44] = {
		[43] = "",
		[45] = "",
		[50] = "",
		[51] = "",
		[130] = "",
		[139] = "",
		[140] = "",
	},
	[45] = {
		[44] = "",
		[46] = "",
		[50] = "",
		[51] = "",
		[52] = "",
		[130] = "",
		[139] = "",
		[140] = "",
		[141] = "",
	},
	[46] = {
		[45] = "",
		[47] = "",
		[51] = "",
		[52] = "",
		[53] = "",
		[140] = "",
		[141] = "",
		[142] = "",
	},
	[47] = {
		[46] = "",
		[48] = "",
		[52] = "",
		[53] = "",
		[54] = "",
		[141] = "",
		[142] = "",
		[143] = "",
	},
	[48] = {
		[47] = "",
		[53] = "",
		[54] = "",
		[142] = "",
		[143] = "",
		[144] = "",
	},
	[49] = {
		[43] = "",
		[50] = "",
		[56] = "",
		[2982] = "",
	},
	[50] = {
		[43] = "",
		[44] = "",
		[45] = "",
		[49] = "",
		[51] = "",
		[56] = "",
		[57] = "",
	},
	[51] = {
		[44] = "",
		[45] = "",
		[46] = "",
		[50] = "",
		[52] = "",
		[56] = "",
		[57] = "",
		[58] = "",
	},
	[52] = {
		[45] = "",
		[46] = "",
		[47] = "",
		[51] = "",
		[53] = "",
		[57] = "",
		[58] = "",
		[59] = "",
	},
	[53] = {
		[46] = "",
		[47] = "",
		[48] = "",
		[52] = "",
		[54] = "",
		[58] = "",
		[59] = "",
		[60] = "",
	},
	[54] = {
		[47] = "",
		[48] = "",
		[53] = "",
		[59] = "",
		[60] = "",
		[142] = "",
		[143] = "",
		[144] = "",
	},
	[55] = {
		[56] = "",
		[61] = "",
		[62] = "",
	},
	[56] = {
		[49] = "",
		[50] = "",
		[51] = "",
		[55] = "",
		[57] = "",
		[61] = "",
		[62] = "",
		[63] = "",
	},
	[57] = {
		[50] = "",
		[51] = "",
		[52] = "",
		[56] = "",
		[58] = "",
		[62] = "",
		[63] = "",
		[64] = "",
	},
	[58] = {
		[51] = "",
		[52] = "",
		[53] = "",
		[57] = "",
		[59] = "",
		[63] = "",
		[64] = "",
		[65] = "",
	},
	[59] = {
		[52] = "",
		[53] = "",
		[54] = "",
		[58] = "",
		[60] = "",
		[64] = "",
		[65] = "",
		[66] = "",
	},
	[60] = {
		[53] = "",
		[54] = "",
		[59] = "",
		[65] = "",
		[66] = "",
	},
	[61] = {
		[55] = "",
		[56] = "",
		[62] = "",
		[67] = "",
		[68] = "",
	},
	[62] = {
		[55] = "",
		[56] = "",
		[57] = "",
		[61] = "",
		[63] = "",
		[67] = "",
		[68] = "",
		[69] = "",
	},
	[63] = {
		[56] = "",
		[57] = "",
		[58] = "",
		[62] = "",
		[64] = "",
		[68] = "",
		[69] = "",
		[70] = "",
	},
	[64] = {
		[57] = "",
		[58] = "",
		[59] = "",
		[63] = "",
		[65] = "",
		[69] = "",
		[70] = "",
		[71] = "",
	},
	[65] = {
		[58] = "",
		[59] = "",
		[60] = "",
		[64] = "",
		[66] = "",
		[70] = "",
		[71] = "",
		[72] = "",
	},
	[66] = {
		[59] = "",
		[60] = "",
		[65] = "",
		[71] = "",
		[72] = "",
	},
	[67] = {
		[61] = "",
		[62] = "",
		[68] = "",
		[73] = "",
		[74] = "",
	},
	[68] = {
		[61] = "",
		[62] = "",
		[63] = "",
		[67] = "",
		[69] = "",
		[73] = "",
		[74] = "",
		[75] = "",
	},
	[69] = {
		[62] = "",
		[63] = "",
		[64] = "",
		[68] = "",
		[70] = "",
		[74] = "",
		[75] = "",
		[76] = "",
	},
	[70] = {
		[63] = "",
		[64] = "",
		[65] = "",
		[69] = "",
		[71] = "",
		[75] = "",
		[76] = "",
		[77] = "",
	},
	[71] = {
		[64] = "",
		[65] = "",
		[66] = "",
		[70] = "",
		[72] = "",
		[76] = "",
		[77] = "",
		[78] = "",
	},
	[72] = {
		[65] = "",
		[66] = "",
		[71] = "",
		[77] = "",
		[78] = "",
	},
	[73] = {
		[67] = "",
		[68] = "",
		[74] = "",
		[79] = "",
		[80] = "",
	},
	[74] = {
		[67] = "",
		[68] = "",
		[69] = "",
		[73] = "",
		[75] = "",
		[79] = "",
		[80] = "",
		[81] = "",
	},
	[75] = {
		[68] = "",
		[69] = "",
		[70] = "",
		[74] = "",
		[76] = "",
		[80] = "",
		[81] = "",
		[82] = "",
	},
	[76] = {
		[69] = "",
		[70] = "",
		[71] = "",
		[75] = "",
		[77] = "",
		[81] = "",
		[82] = "",
		[83] = "",
	},
	[77] = {
		[70] = "",
		[71] = "",
		[72] = "",
		[76] = "",
		[78] = "",
		[82] = "",
		[83] = "",
		[84] = "",
	},
	[78] = {
		[71] = "",
		[72] = "",
		[77] = "",
		[83] = "",
		[84] = "",
		[163] = "",
	},
	[79] = {
		[73] = "",
		[74] = "",
		[80] = "",
		[85] = "",
		[86] = "",
	},
	[80] = {
		[73] = "",
		[74] = "",
		[75] = "",
		[79] = "",
		[81] = "",
		[85] = "",
		[86] = "",
		[87] = "",
	},
	[81] = {
		[74] = "",
		[75] = "",
		[76] = "",
		[80] = "",
		[82] = "",
		[86] = "",
		[87] = "",
		[88] = "",
	},
	[82] = {
		[75] = "",
		[76] = "",
		[77] = "",
		[81] = "",
		[83] = "",
		[87] = "",
		[88] = "",
		[89] = "",
	},
	[83] = {
		[76] = "",
		[77] = "",
		[78] = "",
		[82] = "",
		[84] = "",
		[88] = "",
		[89] = "",
		[90] = "",
	},
	[84] = {
		[77] = "",
		[78] = "",
		[83] = "",
		[89] = "",
		[90] = "",
		[163] = "",
		[167] = "",
	},
	[85] = {
		[79] = "",
		[80] = "",
		[86] = "",
		[91] = "",
	},
	[86] = {
		[79] = "",
		[80] = "",
		[81] = "",
		[85] = "",
		[87] = "",
		[92] = "",
		[93] = "",
	},
	[87] = {
		[80] = "",
		[81] = "",
		[82] = "",
		[86] = "",
		[88] = "",
		[92] = "",
		[93] = "",
		[94] = "",
	},
	[88] = {
		[81] = "",
		[82] = "",
		[83] = "",
		[87] = "",
		[89] = "",
		[93] = "",
		[94] = "",
		[95] = "",
	},
	[89] = {
		[82] = "",
		[83] = "",
		[84] = "",
		[88] = "",
		[90] = "",
		[94] = "",
		[95] = "",
		[96] = "",
	},
	[90] = {
		[83] = "",
		[84] = "",
		[89] = "",
		[95] = "",
		[96] = "",
		[163] = "",
		[167] = "",
		[171] = "",
	},
	[91] = {
		[85] = "",
		[92] = "",
		[97] = "",
	},
	[92] = {
		[86] = "",
		[87] = "",
		[91] = "",
		[93] = "",
		[98] = "",
		[99] = "",
	},
	[93] = {
		[86] = "",
		[87] = "",
		[88] = "",
		[92] = "",
		[94] = "",
		[98] = "",
		[99] = "",
		[100] = "",
	},
	[94] = {
		[87] = "",
		[88] = "",
		[89] = "",
		[93] = "",
		[95] = "",
		[99] = "",
		[100] = "",
		[101] = "",
	},
	[95] = {
		[88] = "",
		[89] = "",
		[90] = "",
		[94] = "",
		[96] = "",
		[100] = "",
		[101] = "",
		[102] = "",
	},
	[96] = {
		[89] = "",
		[90] = "",
		[95] = "",
		[101] = "",
		[102] = "",
		[167] = "",
		[171] = "",
	},
	[97] = {
		[91] = "",
		[98] = "",
	},
	[98] = {
		[92] = "",
		[93] = "",
		[97] = "",
		[99] = "",
	},
	[99] = {
		[92] = "",
		[93] = "",
		[94] = "",
		[98] = "",
		[100] = "",
	},
	[100] = {
		[93] = "",
		[94] = "",
		[95] = "",
		[99] = "",
		[101] = "",
		[2905] = "",
	},
	[101] = {
		[94] = "",
		[95] = "",
		[96] = "",
		[100] = "",
		[102] = "",
	},
	[102] = {
		[95] = "",
		[96] = "",
		[101] = "",
		[171] = "",
	},
	[103] = {
		[104] = "",
		[112] = "",
		[113] = "",
		[2460] = "",
		[2461] = "",
		[2462] = "",
	},
	[104] = {
		[103] = "",
		[105] = "",
		[112] = "",
		[113] = "",
		[114] = "",
		[2461] = "",
		[2462] = "",
		[2463] = "",
	},
	[105] = {
		[104] = "",
		[106] = "",
		[113] = "",
		[114] = "",
		[115] = "",
		[2462] = "",
		[2463] = "",
		[2464] = "",
	},
	[106] = {
		[105] = "",
		[107] = "",
		[114] = "",
		[115] = "",
		[116] = "",
		[2463] = "",
		[2464] = "",
		[2465] = "",
	},
	[107] = {
		[106] = "",
		[108] = "",
		[115] = "",
		[116] = "",
		[117] = "",
		[2464] = "",
		[2465] = "",
		[2466] = "",
	},
	[108] = {
		[107] = "",
		[109] = "",
		[116] = "",
		[117] = "",
		[118] = "",
		[2465] = "",
		[2466] = "",
		[2467] = "",
	},
	[109] = {
		[108] = "",
		[110] = "",
		[117] = "",
		[118] = "",
		[119] = "",
		[2466] = "",
		[2467] = "",
		[2468] = "",
	},
	[110] = {
		[109] = "",
		[118] = "",
		[119] = "",
		[2467] = "",
		[2468] = "",
		[2989] = "",
	},
	[112] = {
		[103] = "",
		[104] = "",
		[113] = "",
		[121] = "",
		[122] = "",
	},
	[113] = {
		[103] = "",
		[104] = "",
		[105] = "",
		[112] = "",
		[114] = "",
		[121] = "",
		[122] = "",
		[123] = "",
	},
	[114] = {
		[104] = "",
		[105] = "",
		[106] = "",
		[113] = "",
		[115] = "",
		[122] = "",
		[123] = "",
		[124] = "",
	},
	[115] = {
		[105] = "",
		[106] = "",
		[107] = "",
		[114] = "",
		[116] = "",
		[123] = "",
		[124] = "",
		[125] = "",
	},
	[116] = {
		[106] = "",
		[107] = "",
		[108] = "",
		[115] = "",
		[117] = "",
		[124] = "",
		[125] = "",
		[126] = "",
	},
	[117] = {
		[107] = "",
		[108] = "",
		[109] = "",
		[116] = "",
		[118] = "",
		[125] = "",
		[126] = "",
		[127] = "",
	},
	[118] = {
		[108] = "",
		[109] = "",
		[110] = "",
		[117] = "",
		[119] = "",
		[126] = "",
		[127] = "",
		[128] = "",
	},
	[119] = {
		[109] = "",
		[110] = "",
		[118] = "",
		[127] = "",
		[128] = "",
	},
	[121] = {
		[112] = "",
		[113] = "",
		[122] = "",
		[130] = "",
		[131] = "",
	},
	[122] = {
		[112] = "",
		[113] = "",
		[114] = "",
		[121] = "",
		[123] = "",
		[130] = "",
		[131] = "",
		[132] = "",
	},
	[123] = {
		[113] = "",
		[114] = "",
		[115] = "",
		[122] = "",
		[124] = "",
		[131] = "",
		[132] = "",
		[133] = "",
	},
	[124] = {
		[114] = "",
		[115] = "",
		[116] = "",
		[123] = "",
		[125] = "",
		[132] = "",
		[133] = "",
		[134] = "",
	},
	[125] = {
		[115] = "",
		[116] = "",
		[117] = "",
		[124] = "",
		[126] = "",
		[133] = "",
		[134] = "",
		[135] = "",
	},
	[126] = {
		[116] = "",
		[117] = "",
		[118] = "",
		[125] = "",
		[127] = "",
		[134] = "",
		[135] = "",
		[136] = "",
	},
	[127] = {
		[117] = "",
		[118] = "",
		[119] = "",
		[126] = "",
		[128] = "",
		[135] = "",
		[136] = "",
		[137] = "",
		[3682] = "",
	},
	[128] = {
		[118] = "",
		[119] = "",
		[127] = "",
		[136] = "",
		[137] = "",
	},
	[130] = {
		[44] = "",
		[45] = "",
		[121] = "",
		[122] = "",
		[131] = "",
		[139] = "",
		[140] = "",
	},
	[131] = {
		[121] = "",
		[122] = "",
		[123] = "",
		[130] = "",
		[132] = "",
		[139] = "",
		[140] = "",
		[141] = "",
	},
	[132] = {
		[122] = "",
		[123] = "",
		[124] = "",
		[131] = "",
		[133] = "",
		[140] = "",
		[141] = "",
		[142] = "",
	},
	[133] = {
		[123] = "",
		[124] = "",
		[125] = "",
		[132] = "",
		[134] = "",
		[141] = "",
		[142] = "",
		[143] = "",
	},
	[134] = {
		[124] = "",
		[125] = "",
		[126] = "",
		[133] = "",
		[135] = "",
		[142] = "",
		[143] = "",
		[144] = "",
	},
	[135] = {
		[125] = "",
		[126] = "",
		[127] = "",
		[134] = "",
		[136] = "",
		[143] = "",
		[144] = "",
	},
	[136] = {
		[126] = "",
		[127] = "",
		[128] = "",
		[135] = "",
		[137] = "",
		[144] = "",
		[3682] = "",
	},
	[137] = {
		[127] = "",
		[128] = "",
		[136] = "",
		[3682] = "",
	},
	[139] = {
		[44] = "",
		[45] = "",
		[130] = "",
		[131] = "",
		[140] = "",
	},
	[140] = {
		[44] = "",
		[45] = "",
		[46] = "",
		[130] = "",
		[131] = "",
		[132] = "",
		[139] = "",
		[141] = "",
	},
	[141] = {
		[45] = "",
		[46] = "",
		[47] = "",
		[131] = "",
		[132] = "",
		[133] = "",
		[140] = "",
		[142] = "",
	},
	[142] = {
		[46] = "",
		[47] = "",
		[48] = "",
		[54] = "",
		[132] = "",
		[133] = "",
		[134] = "",
		[141] = "",
		[143] = "",
	},
	[143] = {
		[47] = "",
		[48] = "",
		[54] = "",
		[133] = "",
		[134] = "",
		[135] = "",
		[142] = "",
		[144] = "",
	},
	[144] = {
		[48] = "",
		[54] = "",
		[134] = "",
		[135] = "",
		[136] = "",
		[143] = "",
	},
	[146] = {
		[147] = "",
		[2983] = "",
		[2987] = "",
	},
	[147] = {
		[146] = "",
		[290] = "",
		[295] = "",
		[300] = "",
		[2983] = "",
		[2987] = "",
	},
	[148] = {
		[149] = "",
		[153] = "",
		[154] = "",
		[2551] = "",
		[2552] = "",
		[2553] = "",
		[2980] = "",
	},
	[149] = {
		[148] = "",
		[153] = "",
		[154] = "",
		[2552] = "",
		[2553] = "",
		[2554] = "",
		[2968] = "",
	},
	[151] = {
		[152] = "",
		[156] = "",
		[157] = "",
		[2546] = "",
		[2555] = "",
	},
	[152] = {
		[151] = "",
		[156] = "",
		[157] = "",
		[1213] = "",
		[1224] = "",
		[2546] = "",
		[2555] = "",
		[3297] = "",
	},
	[153] = {
		[148] = "",
		[149] = "",
		[154] = "",
		[158] = "",
		[159] = "",
		[2393] = "",
		[2551] = "",
		[2552] = "",
		[2553] = "",
		[2980] = "",
	},
	[154] = {
		[148] = "",
		[149] = "",
		[153] = "",
		[155] = "",
		[158] = "",
		[159] = "",
		[160] = "",
		[2968] = "",
	},
	[155] = {
		[154] = "",
		[156] = "",
		[159] = "",
		[160] = "",
		[161] = "",
		[2968] = "",
	},
	[156] = {
		[151] = "",
		[152] = "",
		[155] = "",
		[157] = "",
		[160] = "",
		[161] = "",
		[162] = "",
	},
	[157] = {
		[151] = "",
		[152] = "",
		[156] = "",
		[161] = "",
		[162] = "",
		[1224] = "",
		[1235] = "",
		[1246] = "",
		[2555] = "",
	},
	[158] = {
		[153] = "",
		[154] = "",
		[159] = "",
		[2392] = "",
		[2393] = "",
		[2394] = "",
		[2980] = "",
	},
	[159] = {
		[153] = "",
		[154] = "",
		[155] = "",
		[158] = "",
		[160] = "",
		[2393] = "",
		[2394] = "",
		[2395] = "",
	},
	[160] = {
		[154] = "",
		[155] = "",
		[156] = "",
		[159] = "",
		[161] = "",
		[2394] = "",
		[2395] = "",
		[2396] = "",
	},
	[161] = {
		[155] = "",
		[156] = "",
		[157] = "",
		[160] = "",
		[162] = "",
		[2395] = "",
		[2396] = "",
		[2405] = "",
		[2903] = "",
	},
	[162] = {
		[156] = "",
		[157] = "",
		[161] = "",
		[1235] = "",
		[1246] = "",
		[1257] = "",
		[2396] = "",
		[2903] = "",
	},
	[163] = {
		[78] = "",
		[84] = "",
		[90] = "",
		[164] = "",
		[167] = "",
		[168] = "",
	},
	[164] = {
		[163] = "",
		[165] = "",
		[167] = "",
		[168] = "",
		[169] = "",
	},
	[165] = {
		[164] = "",
		[166] = "",
		[168] = "",
		[169] = "",
		[2904] = "",
	},
	[166] = {
		[165] = "",
		[169] = "",
		[329] = "",
		[330] = "",
		[334] = "",
		[335] = "",
		[339] = "",
		[340] = "",
		[345] = "",
		[2904] = "",
	},
	[167] = {
		[84] = "",
		[90] = "",
		[96] = "",
		[163] = "",
		[164] = "",
		[168] = "",
		[171] = "",
		[172] = "",
	},
	[168] = {
		[163] = "",
		[164] = "",
		[165] = "",
		[167] = "",
		[169] = "",
		[171] = "",
		[172] = "",
		[173] = "",
	},
	[169] = {
		[164] = "",
		[165] = "",
		[166] = "",
		[168] = "",
		[172] = "",
		[173] = "",
		[174] = "",
		[2904] = "",
	},
	[171] = {
		[90] = "",
		[96] = "",
		[102] = "",
		[167] = "",
		[168] = "",
		[172] = "",
	},
	[172] = {
		[167] = "",
		[168] = "",
		[169] = "",
		[171] = "",
		[173] = "",
	},
	[173] = {
		[168] = "",
		[169] = "",
		[172] = "",
		[174] = "",
	},
	[174] = {
		[169] = "",
		[173] = "",
		[335] = "",
		[339] = "",
		[340] = "",
		[344] = "",
		[345] = "",
		[349] = "",
		[350] = "",
	},
	[176] = {
		[135] = "",
		[146] = "",
		[177] = "",
		[180] = "",
		[181] = "",
	},
	[177] = {
		[146] = "",
		[147] = "",
		[176] = "",
		[178] = "",
		[180] = "",
		[181] = "",
		[182] = "",
		[290] = "",
		[3682] = "",
	},
	[178] = {
		[147] = "",
		[177] = "",
		[181] = "",
		[182] = "",
		[295] = "",
		[300] = "",
		[305] = "",
		[310] = "",
	},
	[179] = {
		[48] = "",
		[54] = "",
		[180] = "",
		[183] = "",
		[184] = "",
	},
	[180] = {
		[176] = "",
		[177] = "",
		[179] = "",
		[181] = "",
		[183] = "",
		[184] = "",
		[185] = "",
	},
	[181] = {
		[176] = "",
		[177] = "",
		[178] = "",
		[180] = "",
		[182] = "",
		[184] = "",
		[185] = "",
		[186] = "",
	},
	[182] = {
		[177] = "",
		[178] = "",
		[181] = "",
		[185] = "",
		[186] = "",
		[305] = "",
		[310] = "",
		[315] = "",
	},
	[183] = {
		[54] = "",
		[60] = "",
		[66] = "",
		[179] = "",
		[180] = "",
		[184] = "",
		[188] = "",
	},
	[184] = {
		[179] = "",
		[180] = "",
		[181] = "",
		[183] = "",
		[185] = "",
		[188] = "",
		[189] = "",
	},
	[185] = {
		[180] = "",
		[181] = "",
		[182] = "",
		[184] = "",
		[186] = "",
		[188] = "",
		[189] = "",
		[190] = "",
	},
	[186] = {
		[181] = "",
		[182] = "",
		[185] = "",
		[189] = "",
		[190] = "",
		[310] = "",
		[315] = "",
		[320] = "",
	},
	[188] = {
		[183] = "",
		[184] = "",
		[185] = "",
		[189] = "",
		[192] = "",
		[193] = "",
	},
	[189] = {
		[184] = "",
		[185] = "",
		[186] = "",
		[188] = "",
		[190] = "",
		[192] = "",
		[193] = "",
		[194] = "",
	},
	[190] = {
		[185] = "",
		[186] = "",
		[189] = "",
		[193] = "",
		[194] = "",
		[315] = "",
		[320] = "",
		[325] = "",
	},
	[192] = {
		[188] = "",
		[189] = "",
		[193] = "",
		[196] = "",
		[197] = "",
	},
	[193] = {
		[188] = "",
		[189] = "",
		[190] = "",
		[192] = "",
		[194] = "",
		[196] = "",
		[197] = "",
		[198] = "",
	},
	[194] = {
		[189] = "",
		[190] = "",
		[193] = "",
		[197] = "",
		[198] = "",
		[320] = "",
		[325] = "",
		[330] = "",
	},
	[195] = {
		[72] = "",
		[78] = "",
		[90] = "",
		[163] = "",
		[164] = "",
		[165] = "",
		[167] = "",
		[168] = "",
		[196] = "",
	},
	[196] = {
		[90] = "",
		[163] = "",
		[164] = "",
		[165] = "",
		[167] = "",
		[168] = "",
		[169] = "",
		[192] = "",
		[193] = "",
		[195] = "",
		[197] = "",
	},
	[197] = {
		[164] = "",
		[165] = "",
		[166] = "",
		[168] = "",
		[192] = "",
		[193] = "",
		[194] = "",
		[196] = "",
		[198] = "",
		[2904] = "",
	},
	[198] = {
		[165] = "",
		[166] = "",
		[169] = "",
		[193] = "",
		[194] = "",
		[197] = "",
		[325] = "",
		[330] = "",
		[335] = "",
	},
	[199] = {
		[200] = "",
		[207] = "",
		[208] = "",
		[2728] = "",
	},
	[200] = {
		[199] = "",
		[201] = "",
		[207] = "",
		[208] = "",
		[209] = "",
	},
	[201] = {
		[200] = "",
		[202] = "",
		[208] = "",
		[209] = "",
		[210] = "",
	},
	[202] = {
		[201] = "",
		[203] = "",
		[209] = "",
		[210] = "",
		[211] = "",
	},
	[203] = {
		[202] = "",
		[204] = "",
		[210] = "",
		[211] = "",
		[212] = "",
	},
	[204] = {
		[203] = "",
		[205] = "",
		[211] = "",
		[212] = "",
		[213] = "",
	},
	[205] = {
		[204] = "",
		[206] = "",
		[212] = "",
		[213] = "",
		[214] = "",
	},
	[206] = {
		[205] = "",
		[213] = "",
		[214] = "",
	},
	[207] = {
		[199] = "",
		[200] = "",
		[208] = "",
		[215] = "",
		[216] = "",
		[2728] = "",
	},
	[208] = {
		[199] = "",
		[200] = "",
		[201] = "",
		[207] = "",
		[209] = "",
		[215] = "",
		[216] = "",
		[217] = "",
	},
	[209] = {
		[200] = "",
		[201] = "",
		[202] = "",
		[208] = "",
		[210] = "",
		[216] = "",
		[217] = "",
		[218] = "",
	},
	[210] = {
		[201] = "",
		[202] = "",
		[203] = "",
		[209] = "",
		[211] = "",
		[217] = "",
		[218] = "",
		[219] = "",
	},
	[211] = {
		[202] = "",
		[203] = "",
		[204] = "",
		[210] = "",
		[212] = "",
		[218] = "",
		[219] = "",
		[220] = "",
	},
	[212] = {
		[203] = "",
		[204] = "",
		[205] = "",
		[211] = "",
		[213] = "",
		[219] = "",
		[220] = "",
		[221] = "",
	},
	[213] = {
		[204] = "",
		[205] = "",
		[206] = "",
		[212] = "",
		[214] = "",
		[220] = "",
		[221] = "",
		[222] = "",
	},
	[214] = {
		[205] = "",
		[206] = "",
		[213] = "",
		[221] = "",
		[222] = "",
	},
	[215] = {
		[207] = "",
		[208] = "",
		[216] = "",
		[223] = "",
		[224] = "",
	},
	[216] = {
		[207] = "",
		[208] = "",
		[209] = "",
		[215] = "",
		[217] = "",
		[223] = "",
		[224] = "",
		[225] = "",
	},
	[217] = {
		[208] = "",
		[209] = "",
		[210] = "",
		[216] = "",
		[218] = "",
		[224] = "",
		[225] = "",
		[226] = "",
	},
	[218] = {
		[209] = "",
		[210] = "",
		[211] = "",
		[217] = "",
		[219] = "",
		[225] = "",
		[226] = "",
		[227] = "",
	},
	[219] = {
		[210] = "",
		[211] = "",
		[212] = "",
		[218] = "",
		[220] = "",
		[226] = "",
		[227] = "",
		[228] = "",
	},
	[220] = {
		[211] = "",
		[212] = "",
		[213] = "",
		[219] = "",
		[221] = "",
		[227] = "",
		[228] = "",
		[229] = "",
	},
	[221] = {
		[212] = "",
		[213] = "",
		[214] = "",
		[220] = "",
		[222] = "",
		[228] = "",
		[229] = "",
		[230] = "",
	},
	[222] = {
		[213] = "",
		[214] = "",
		[221] = "",
		[229] = "",
		[230] = "",
	},
	[223] = {
		[215] = "",
		[216] = "",
		[224] = "",
		[231] = "",
		[232] = "",
	},
	[224] = {
		[215] = "",
		[216] = "",
		[217] = "",
		[223] = "",
		[225] = "",
		[231] = "",
		[232] = "",
		[233] = "",
	},
	[225] = {
		[216] = "",
		[217] = "",
		[218] = "",
		[224] = "",
		[226] = "",
		[232] = "",
		[233] = "",
		[234] = "",
	},
	[226] = {
		[217] = "",
		[218] = "",
		[219] = "",
		[225] = "",
		[227] = "",
		[233] = "",
		[234] = "",
		[235] = "",
	},
	[227] = {
		[218] = "",
		[219] = "",
		[220] = "",
		[226] = "",
		[228] = "",
		[234] = "",
		[235] = "",
		[236] = "",
	},
	[228] = {
		[219] = "",
		[220] = "",
		[221] = "",
		[227] = "",
		[229] = "",
		[235] = "",
		[236] = "",
		[237] = "",
	},
	[229] = {
		[220] = "",
		[221] = "",
		[222] = "",
		[228] = "",
		[230] = "",
		[236] = "",
		[237] = "",
		[238] = "",
	},
	[230] = {
		[221] = "",
		[222] = "",
		[229] = "",
		[237] = "",
		[238] = "",
	},
	[231] = {
		[223] = "",
		[224] = "",
		[232] = "",
		[239] = "",
		[240] = "",
	},
	[232] = {
		[223] = "",
		[224] = "",
		[225] = "",
		[231] = "",
		[233] = "",
		[239] = "",
		[240] = "",
		[241] = "",
	},
	[233] = {
		[224] = "",
		[225] = "",
		[226] = "",
		[232] = "",
		[234] = "",
		[240] = "",
		[241] = "",
		[242] = "",
	},
	[234] = {
		[225] = "",
		[226] = "",
		[227] = "",
		[233] = "",
		[235] = "",
		[241] = "",
		[242] = "",
		[243] = "",
	},
	[235] = {
		[226] = "",
		[227] = "",
		[228] = "",
		[234] = "",
		[236] = "",
		[242] = "",
		[243] = "",
		[244] = "",
	},
	[236] = {
		[227] = "",
		[228] = "",
		[229] = "",
		[235] = "",
		[237] = "",
		[243] = "",
		[244] = "",
		[245] = "",
	},
	[237] = {
		[228] = "",
		[229] = "",
		[230] = "",
		[236] = "",
		[238] = "",
		[244] = "",
		[245] = "",
		[246] = "",
	},
	[238] = {
		[229] = "",
		[230] = "",
		[237] = "",
		[245] = "",
		[246] = "",
	},
	[239] = {
		[231] = "",
		[232] = "",
		[240] = "",
		[247] = "",
		[248] = "",
	},
	[240] = {
		[231] = "",
		[232] = "",
		[233] = "",
		[239] = "",
		[241] = "",
		[247] = "",
		[248] = "",
		[249] = "",
	},
	[241] = {
		[232] = "",
		[233] = "",
		[234] = "",
		[240] = "",
		[242] = "",
		[248] = "",
		[249] = "",
		[250] = "",
	},
	[242] = {
		[233] = "",
		[234] = "",
		[235] = "",
		[241] = "",
		[243] = "",
		[249] = "",
		[250] = "",
		[251] = "",
	},
	[243] = {
		[234] = "",
		[235] = "",
		[236] = "",
		[242] = "",
		[244] = "",
		[250] = "",
		[251] = "",
		[252] = "",
	},
	[244] = {
		[235] = "",
		[236] = "",
		[237] = "",
		[243] = "",
		[245] = "",
		[251] = "",
		[252] = "",
		[253] = "",
	},
	[245] = {
		[236] = "",
		[237] = "",
		[238] = "",
		[244] = "",
		[246] = "",
		[252] = "",
		[253] = "",
		[254] = "",
	},
	[246] = {
		[237] = "",
		[238] = "",
		[245] = "",
		[253] = "",
		[254] = "",
	},
	[247] = {
		[239] = "",
		[240] = "",
		[248] = "",
		[255] = "",
		[256] = "",
	},
	[248] = {
		[239] = "",
		[240] = "",
		[241] = "",
		[247] = "",
		[249] = "",
		[255] = "",
		[256] = "",
		[257] = "",
	},
	[249] = {
		[240] = "",
		[241] = "",
		[242] = "",
		[248] = "",
		[250] = "",
		[256] = "",
		[257] = "",
		[258] = "",
	},
	[250] = {
		[241] = "",
		[242] = "",
		[243] = "",
		[249] = "",
		[251] = "",
		[257] = "",
		[258] = "",
		[259] = "",
	},
	[251] = {
		[242] = "",
		[243] = "",
		[244] = "",
		[250] = "",
		[252] = "",
		[258] = "",
		[259] = "",
		[260] = "",
	},
	[252] = {
		[243] = "",
		[244] = "",
		[245] = "",
		[251] = "",
		[253] = "",
		[259] = "",
		[260] = "",
		[261] = "",
	},
	[253] = {
		[244] = "",
		[245] = "",
		[246] = "",
		[252] = "",
		[254] = "",
		[260] = "",
		[261] = "",
		[262] = "",
	},
	[254] = {
		[245] = "",
		[246] = "",
		[253] = "",
		[261] = "",
		[262] = "",
	},
	[255] = {
		[247] = "",
		[248] = "",
		[256] = "",
		[263] = "",
		[264] = "",
		[2727] = "",
	},
	[256] = {
		[247] = "",
		[248] = "",
		[249] = "",
		[255] = "",
		[257] = "",
		[263] = "",
		[264] = "",
		[265] = "",
		[2727] = "",
	},
	[257] = {
		[248] = "",
		[249] = "",
		[250] = "",
		[256] = "",
		[258] = "",
		[264] = "",
		[265] = "",
		[266] = "",
	},
	[258] = {
		[249] = "",
		[250] = "",
		[251] = "",
		[257] = "",
		[259] = "",
		[265] = "",
		[266] = "",
		[267] = "",
	},
	[259] = {
		[250] = "",
		[251] = "",
		[252] = "",
		[258] = "",
		[260] = "",
		[266] = "",
		[267] = "",
		[268] = "",
	},
	[260] = {
		[251] = "",
		[252] = "",
		[253] = "",
		[259] = "",
		[261] = "",
		[267] = "",
		[268] = "",
		[269] = "",
	},
	[261] = {
		[252] = "",
		[253] = "",
		[254] = "",
		[260] = "",
		[262] = "",
		[268] = "",
		[269] = "",
		[270] = "",
	},
	[262] = {
		[253] = "",
		[254] = "",
		[261] = "",
		[269] = "",
		[270] = "",
	},
	[263] = {
		[255] = "",
		[256] = "",
		[264] = "",
		[271] = "",
		[272] = "",
		[2727] = "",
	},
	[264] = {
		[255] = "",
		[256] = "",
		[257] = "",
		[263] = "",
		[265] = "",
		[271] = "",
		[272] = "",
		[273] = "",
		[2727] = "",
	},
	[265] = {
		[256] = "",
		[257] = "",
		[258] = "",
		[264] = "",
		[266] = "",
		[272] = "",
		[273] = "",
		[274] = "",
	},
	[266] = {
		[257] = "",
		[258] = "",
		[259] = "",
		[265] = "",
		[267] = "",
		[273] = "",
		[274] = "",
		[275] = "",
	},
	[267] = {
		[258] = "",
		[259] = "",
		[260] = "",
		[266] = "",
		[268] = "",
		[274] = "",
		[275] = "",
		[276] = "",
	},
	[268] = {
		[259] = "",
		[260] = "",
		[261] = "",
		[267] = "",
		[269] = "",
		[275] = "",
		[276] = "",
		[277] = "",
	},
	[269] = {
		[260] = "",
		[261] = "",
		[262] = "",
		[268] = "",
		[270] = "",
		[276] = "",
		[277] = "",
		[278] = "",
	},
	[270] = {
		[261] = "",
		[262] = "",
		[269] = "",
		[277] = "",
		[278] = "",
	},
	[271] = {
		[263] = "",
		[264] = "",
		[272] = "",
	},
	[272] = {
		[263] = "",
		[264] = "",
		[265] = "",
		[271] = "",
		[273] = "",
	},
	[273] = {
		[264] = "",
		[265] = "",
		[266] = "",
		[272] = "",
		[274] = "",
	},
	[274] = {
		[265] = "",
		[266] = "",
		[267] = "",
		[273] = "",
		[275] = "",
	},
	[275] = {
		[266] = "",
		[267] = "",
		[268] = "",
		[274] = "",
		[276] = "",
	},
	[276] = {
		[267] = "",
		[268] = "",
		[269] = "",
		[275] = "",
		[277] = "",
	},
	[277] = {
		[268] = "",
		[269] = "",
		[270] = "",
		[276] = "",
		[278] = "",
	},
	[278] = {
		[269] = "",
		[270] = "",
		[277] = "",
	},
	[279] = {
		[280] = "",
		[284] = "",
		[285] = "",
	},
	[280] = {
		[279] = "",
		[281] = "",
		[284] = "",
		[285] = "",
		[286] = "",
	},
	[281] = {
		[280] = "",
		[282] = "",
		[285] = "",
		[286] = "",
		[287] = "",
	},
	[282] = {
		[281] = "",
		[283] = "",
		[286] = "",
		[287] = "",
		[288] = "",
	},
	[283] = {
		[282] = "",
		[287] = "",
		[288] = "",
		[2361] = "",
		[2363] = "",
	},
	[284] = {
		[279] = "",
		[280] = "",
		[285] = "",
		[289] = "",
		[290] = "",
	},
	[285] = {
		[279] = "",
		[280] = "",
		[281] = "",
		[284] = "",
		[286] = "",
		[289] = "",
		[290] = "",
		[291] = "",
	},
	[286] = {
		[280] = "",
		[281] = "",
		[282] = "",
		[285] = "",
		[287] = "",
		[290] = "",
		[291] = "",
		[292] = "",
	},
	[287] = {
		[281] = "",
		[282] = "",
		[283] = "",
		[286] = "",
		[288] = "",
		[291] = "",
		[292] = "",
		[293] = "",
	},
	[288] = {
		[282] = "",
		[283] = "",
		[287] = "",
		[292] = "",
		[293] = "",
		[2361] = "",
		[2363] = "",
		[2854] = "",
	},
	[289] = {
		[284] = "",
		[285] = "",
		[290] = "",
		[294] = "",
		[295] = "",
	},
	[290] = {
		[284] = "",
		[285] = "",
		[286] = "",
		[289] = "",
		[291] = "",
		[294] = "",
		[295] = "",
		[296] = "",
	},
	[291] = {
		[285] = "",
		[286] = "",
		[287] = "",
		[290] = "",
		[292] = "",
		[295] = "",
		[296] = "",
		[297] = "",
	},
	[292] = {
		[286] = "",
		[287] = "",
		[288] = "",
		[291] = "",
		[293] = "",
		[296] = "",
		[297] = "",
		[298] = "",
	},
	[293] = {
		[287] = "",
		[288] = "",
		[292] = "",
		[297] = "",
		[298] = "",
		[2363] = "",
		[2854] = "",
	},
	[294] = {
		[289] = "",
		[290] = "",
		[295] = "",
		[299] = "",
		[300] = "",
	},
	[295] = {
		[289] = "",
		[290] = "",
		[291] = "",
		[294] = "",
		[296] = "",
		[299] = "",
		[300] = "",
		[301] = "",
	},
	[296] = {
		[290] = "",
		[291] = "",
		[292] = "",
		[295] = "",
		[297] = "",
		[300] = "",
		[301] = "",
		[302] = "",
	},
	[297] = {
		[291] = "",
		[292] = "",
		[293] = "",
		[296] = "",
		[298] = "",
		[301] = "",
		[302] = "",
		[303] = "",
	},
	[298] = {
		[292] = "",
		[293] = "",
		[297] = "",
		[302] = "",
		[303] = "",
		[2854] = "",
	},
	[299] = {
		[294] = "",
		[295] = "",
		[300] = "",
		[304] = "",
		[305] = "",
	},
	[300] = {
		[294] = "",
		[295] = "",
		[296] = "",
		[299] = "",
		[301] = "",
		[304] = "",
		[305] = "",
		[306] = "",
	},
	[301] = {
		[295] = "",
		[296] = "",
		[297] = "",
		[300] = "",
		[302] = "",
		[305] = "",
		[306] = "",
		[307] = "",
	},
	[302] = {
		[296] = "",
		[297] = "",
		[298] = "",
		[301] = "",
		[303] = "",
		[306] = "",
		[307] = "",
		[308] = "",
	},
	[303] = {
		[297] = "",
		[298] = "",
		[302] = "",
		[307] = "",
		[308] = "",
	},
	[304] = {
		[299] = "",
		[300] = "",
		[305] = "",
		[309] = "",
		[310] = "",
	},
	[305] = {
		[299] = "",
		[300] = "",
		[301] = "",
		[304] = "",
		[306] = "",
		[309] = "",
		[310] = "",
		[311] = "",
	},
	[306] = {
		[300] = "",
		[301] = "",
		[302] = "",
		[305] = "",
		[307] = "",
		[310] = "",
		[311] = "",
		[312] = "",
	},
	[307] = {
		[301] = "",
		[302] = "",
		[303] = "",
		[306] = "",
		[308] = "",
		[311] = "",
		[312] = "",
		[313] = "",
	},
	[308] = {
		[302] = "",
		[303] = "",
		[307] = "",
		[312] = "",
		[313] = "",
	},
	[309] = {
		[304] = "",
		[305] = "",
		[310] = "",
		[314] = "",
		[315] = "",
	},
	[310] = {
		[304] = "",
		[305] = "",
		[306] = "",
		[309] = "",
		[311] = "",
		[314] = "",
		[315] = "",
		[316] = "",
	},
	[311] = {
		[305] = "",
		[306] = "",
		[307] = "",
		[310] = "",
		[312] = "",
		[315] = "",
		[316] = "",
		[317] = "",
	},
	[312] = {
		[306] = "",
		[307] = "",
		[308] = "",
		[311] = "",
		[313] = "",
		[316] = "",
		[317] = "",
		[318] = "",
	},
	[313] = {
		[307] = "",
		[308] = "",
		[312] = "",
		[317] = "",
		[318] = "",
	},
	[314] = {
		[309] = "",
		[310] = "",
		[315] = "",
		[319] = "",
		[320] = "",
	},
	[315] = {
		[309] = "",
		[310] = "",
		[311] = "",
		[314] = "",
		[316] = "",
		[319] = "",
		[320] = "",
		[321] = "",
	},
	[316] = {
		[310] = "",
		[311] = "",
		[312] = "",
		[315] = "",
		[317] = "",
		[320] = "",
		[321] = "",
		[322] = "",
	},
	[317] = {
		[311] = "",
		[312] = "",
		[313] = "",
		[316] = "",
		[318] = "",
		[321] = "",
		[322] = "",
		[323] = "",
	},
	[318] = {
		[312] = "",
		[313] = "",
		[317] = "",
		[322] = "",
		[323] = "",
	},
	[319] = {
		[314] = "",
		[315] = "",
		[320] = "",
		[324] = "",
		[325] = "",
	},
	[320] = {
		[314] = "",
		[315] = "",
		[316] = "",
		[319] = "",
		[321] = "",
		[324] = "",
		[325] = "",
		[326] = "",
	},
	[321] = {
		[315] = "",
		[316] = "",
		[317] = "",
		[320] = "",
		[322] = "",
		[325] = "",
		[326] = "",
		[327] = "",
	},
	[322] = {
		[316] = "",
		[317] = "",
		[318] = "",
		[321] = "",
		[323] = "",
		[326] = "",
		[327] = "",
		[328] = "",
	},
	[323] = {
		[317] = "",
		[318] = "",
		[322] = "",
		[327] = "",
		[328] = "",
	},
	[324] = {
		[319] = "",
		[320] = "",
		[325] = "",
		[329] = "",
		[330] = "",
	},
	[325] = {
		[319] = "",
		[320] = "",
		[321] = "",
		[324] = "",
		[326] = "",
		[329] = "",
		[330] = "",
		[331] = "",
	},
	[326] = {
		[320] = "",
		[321] = "",
		[322] = "",
		[325] = "",
		[327] = "",
		[330] = "",
		[331] = "",
		[332] = "",
	},
	[327] = {
		[321] = "",
		[322] = "",
		[323] = "",
		[326] = "",
		[328] = "",
		[331] = "",
		[332] = "",
		[333] = "",
	},
	[328] = {
		[322] = "",
		[323] = "",
		[327] = "",
		[332] = "",
		[333] = "",
	},
	[329] = {
		[324] = "",
		[325] = "",
		[330] = "",
		[334] = "",
		[335] = "",
	},
	[330] = {
		[324] = "",
		[325] = "",
		[326] = "",
		[329] = "",
		[331] = "",
		[334] = "",
		[335] = "",
		[336] = "",
	},
	[331] = {
		[325] = "",
		[326] = "",
		[327] = "",
		[330] = "",
		[332] = "",
		[335] = "",
		[336] = "",
		[337] = "",
	},
	[332] = {
		[326] = "",
		[327] = "",
		[328] = "",
		[331] = "",
		[333] = "",
		[336] = "",
		[337] = "",
		[338] = "",
	},
	[333] = {
		[327] = "",
		[328] = "",
		[332] = "",
		[337] = "",
		[338] = "",
	},
	[334] = {
		[329] = "",
		[330] = "",
		[335] = "",
		[339] = "",
		[340] = "",
	},
	[335] = {
		[329] = "",
		[330] = "",
		[331] = "",
		[334] = "",
		[336] = "",
		[339] = "",
		[340] = "",
		[341] = "",
	},
	[336] = {
		[330] = "",
		[331] = "",
		[332] = "",
		[335] = "",
		[337] = "",
		[340] = "",
		[341] = "",
		[342] = "",
	},
	[337] = {
		[331] = "",
		[332] = "",
		[333] = "",
		[336] = "",
		[338] = "",
		[341] = "",
		[342] = "",
		[343] = "",
	},
	[338] = {
		[332] = "",
		[333] = "",
		[337] = "",
		[342] = "",
		[343] = "",
	},
	[339] = {
		[334] = "",
		[335] = "",
		[340] = "",
		[344] = "",
		[345] = "",
	},
	[340] = {
		[334] = "",
		[335] = "",
		[336] = "",
		[339] = "",
		[341] = "",
		[344] = "",
		[345] = "",
		[346] = "",
	},
	[341] = {
		[335] = "",
		[336] = "",
		[337] = "",
		[340] = "",
		[342] = "",
		[345] = "",
		[346] = "",
		[347] = "",
	},
	[342] = {
		[336] = "",
		[337] = "",
		[338] = "",
		[341] = "",
		[343] = "",
		[346] = "",
		[347] = "",
		[348] = "",
	},
	[343] = {
		[337] = "",
		[338] = "",
		[342] = "",
		[347] = "",
		[348] = "",
	},
	[344] = {
		[339] = "",
		[340] = "",
		[345] = "",
		[349] = "",
		[350] = "",
	},
	[345] = {
		[339] = "",
		[340] = "",
		[341] = "",
		[344] = "",
		[346] = "",
		[349] = "",
		[350] = "",
		[351] = "",
	},
	[346] = {
		[340] = "",
		[341] = "",
		[342] = "",
		[345] = "",
		[347] = "",
		[350] = "",
		[351] = "",
		[352] = "",
	},
	[347] = {
		[341] = "",
		[342] = "",
		[343] = "",
		[346] = "",
		[348] = "",
		[351] = "",
		[352] = "",
		[353] = "",
	},
	[348] = {
		[342] = "",
		[343] = "",
		[347] = "",
		[352] = "",
		[353] = "",
	},
	[349] = {
		[344] = "",
		[345] = "",
		[350] = "",
		[354] = "",
		[355] = "",
	},
	[350] = {
		[344] = "",
		[345] = "",
		[346] = "",
		[349] = "",
		[351] = "",
		[354] = "",
		[355] = "",
		[356] = "",
	},
	[351] = {
		[345] = "",
		[346] = "",
		[347] = "",
		[350] = "",
		[352] = "",
		[355] = "",
		[356] = "",
		[357] = "",
	},
	[352] = {
		[346] = "",
		[347] = "",
		[348] = "",
		[351] = "",
		[353] = "",
		[356] = "",
		[357] = "",
		[358] = "",
	},
	[353] = {
		[347] = "",
		[348] = "",
		[352] = "",
		[357] = "",
		[358] = "",
	},
	[354] = {
		[349] = "",
		[350] = "",
		[355] = "",
		[359] = "",
		[360] = "",
	},
	[355] = {
		[349] = "",
		[350] = "",
		[351] = "",
		[354] = "",
		[356] = "",
		[359] = "",
		[360] = "",
		[361] = "",
	},
	[356] = {
		[350] = "",
		[351] = "",
		[352] = "",
		[355] = "",
		[357] = "",
		[360] = "",
		[361] = "",
		[362] = "",
	},
	[357] = {
		[351] = "",
		[352] = "",
		[353] = "",
		[356] = "",
		[358] = "",
		[361] = "",
		[362] = "",
		[363] = "",
	},
	[358] = {
		[352] = "",
		[353] = "",
		[357] = "",
		[362] = "",
		[363] = "",
		[2727] = "KingBeetle",
	},
	[359] = {
		[354] = "",
		[355] = "",
		[360] = "",
	},
	[360] = {
		[354] = "",
		[355] = "",
		[356] = "",
		[359] = "",
		[361] = "",
		[2880] = "",
	},
	[361] = {
		[355] = "",
		[356] = "",
		[357] = "",
		[360] = "",
		[362] = "",
		[2879] = "",
		[2880] = "",
	},
	[362] = {
		[356] = "",
		[357] = "",
		[358] = "",
		[361] = "",
		[363] = "",
		[2879] = "",
		[2880] = "",
	},
	[363] = {
		[357] = "",
		[358] = "",
		[362] = "",
		[2879] = "",
	},
	[364] = {
		[365] = "",
		[368] = "",
		[369] = "",
		[2881] = "",
	},
	[365] = {
		[364] = "",
		[366] = "",
		[368] = "",
		[369] = "",
		[370] = "",
		[2881] = "",
		[2882] = "",
	},
	[366] = {
		[365] = "",
		[367] = "",
		[369] = "",
		[370] = "",
		[371] = "",
		[2881] = "",
		[2882] = "",
	},
	[367] = {
		[366] = "",
		[370] = "",
		[371] = "",
		[2883] = "",
	},
	[368] = {
		[364] = "",
		[365] = "",
		[369] = "",
		[372] = "",
		[373] = "",
	},
	[369] = {
		[364] = "",
		[365] = "",
		[366] = "",
		[368] = "",
		[370] = "",
		[372] = "",
		[373] = "",
		[374] = "",
	},
	[370] = {
		[365] = "",
		[366] = "",
		[367] = "",
		[369] = "",
		[371] = "",
		[373] = "",
		[374] = "",
		[375] = "",
	},
	[371] = {
		[366] = "",
		[367] = "",
		[370] = "",
		[374] = "",
		[375] = "",
		[2883] = "",
		[2884] = "",
	},
	[372] = {
		[368] = "",
		[369] = "",
		[373] = "",
		[376] = "",
		[377] = "",
	},
	[373] = {
		[368] = "",
		[369] = "",
		[370] = "",
		[372] = "",
		[374] = "",
		[376] = "",
		[377] = "",
		[378] = "",
		[2885] = "",
	},
	[374] = {
		[369] = "",
		[370] = "",
		[371] = "",
		[373] = "",
		[375] = "",
		[377] = "",
		[378] = "",
		[379] = "",
	},
	[375] = {
		[370] = "",
		[371] = "",
		[374] = "",
		[378] = "",
		[379] = "",
		[2884] = "",
		[2885] = "",
	},
	[376] = {
		[372] = "",
		[373] = "",
		[377] = "",
		[380] = "",
		[381] = "",
	},
	[377] = {
		[372] = "",
		[373] = "",
		[374] = "",
		[376] = "",
		[378] = "",
		[380] = "",
		[381] = "",
		[382] = "",
	},
	[378] = {
		[373] = "",
		[374] = "",
		[375] = "",
		[377] = "",
		[379] = "",
		[381] = "",
		[382] = "",
		[383] = "",
	},
	[379] = {
		[374] = "",
		[375] = "",
		[378] = "",
		[382] = "",
		[383] = "",
		[2885] = "",
	},
	[380] = {
		[376] = "",
		[377] = "",
		[381] = "",
		[384] = "",
		[385] = "",
		[2887] = "",
	},
	[381] = {
		[376] = "",
		[377] = "",
		[378] = "",
		[380] = "",
		[382] = "",
		[384] = "",
		[385] = "",
		[386] = "",
	},
	[382] = {
		[377] = "",
		[378] = "",
		[379] = "",
		[381] = "",
		[383] = "",
		[385] = "",
		[386] = "",
	},
	[383] = {
		[378] = "",
		[379] = "",
		[382] = "",
	},
	[384] = {
		[380] = "",
		[381] = "",
		[385] = "",
		[2886] = "",
		[2887] = "",
	},
	[385] = {
		[380] = "",
		[381] = "",
		[382] = "",
		[384] = "",
		[386] = "",
	},
	[386] = {
		[381] = "",
		[382] = "",
		[385] = "",
		[387] = "",
	},
	[387] = {
		[386] = "",
	},
	[388] = {
		[389] = "",
		[391] = "",
		[392] = "",
	},
	[389] = {
		[388] = "",
		[390] = "",
		[391] = "",
		[392] = "",
		[393] = "",
	},
	[390] = {
		[389] = "",
		[392] = "",
		[393] = "",
		[2892] = "",
		[2894] = "",
		[2895] = "Jump1",
		[2896] = "",
	},
	[391] = {
		[388] = "",
		[389] = "",
		[392] = "",
		[394] = "",
		[395] = "",
	},
	[392] = {
		[388] = "",
		[389] = "",
		[390] = "",
		[391] = "",
		[393] = "",
		[394] = "",
		[395] = "",
		[396] = "",
	},
	[393] = {
		[389] = "",
		[390] = "",
		[392] = "",
		[395] = "",
		[396] = "",
		[2895] = "Jump1",
	},
	[394] = {
		[391] = "",
		[392] = "",
		[395] = "",
		[397] = "",
		[398] = "",
	},
	[395] = {
		[391] = "",
		[392] = "",
		[393] = "",
		[394] = "",
		[396] = "",
		[397] = "",
		[398] = "",
		[399] = "",
	},
	[396] = {
		[392] = "",
		[393] = "",
		[395] = "",
		[398] = "",
		[399] = "",
		[2895] = "Jump1",
	},
	[397] = {
		[394] = "",
		[395] = "",
		[398] = "",
	},
	[398] = {
		[394] = "",
		[395] = "",
		[396] = "",
		[397] = "",
		[399] = "",
	},
	[399] = {
		[395] = "",
		[396] = "",
		[398] = "",
	},
	[400] = {
		[401] = "",
		[412] = "",
		[413] = "",
		[1484] = "",
		[1485] = "",
		[1488] = "",
	},
	[401] = {
		[400] = "",
		[402] = "",
		[412] = "",
		[413] = "",
		[414] = "",
		[1485] = "",
	},
	[402] = {
		[401] = "",
		[403] = "",
		[413] = "",
		[414] = "",
		[415] = "",
	},
	[403] = {
		[402] = "",
		[404] = "",
		[414] = "",
		[415] = "",
		[416] = "",
	},
	[404] = {
		[403] = "",
		[405] = "",
		[415] = "",
		[416] = "",
		[417] = "",
	},
	[405] = {
		[404] = "",
		[406] = "",
		[416] = "",
		[417] = "",
		[418] = "",
	},
	[406] = {
		[405] = "",
		[407] = "",
		[417] = "",
		[418] = "",
		[419] = "",
	},
	[407] = {
		[406] = "",
		[408] = "",
		[418] = "",
		[419] = "",
		[420] = "",
		[1587] = "",
	},
	[408] = {
		[407] = "",
		[409] = "",
		[419] = "",
		[420] = "",
		[421] = "",
		[1587] = "",
		[1588] = "",
	},
	[409] = {
		[408] = "",
		[410] = "",
		[420] = "",
		[421] = "",
		[422] = "",
		[1587] = "",
		[1588] = "",
		[1589] = "",
	},
	[410] = {
		[409] = "",
		[411] = "",
		[421] = "",
		[422] = "",
		[423] = "",
		[1556] = "",
		[1586] = "",
		[1588] = "",
		[1589] = "",
	},
	[411] = {
		[410] = "",
		[422] = "",
		[423] = "",
		[1556] = "",
		[1557] = "",
		[1589] = "",
		[3195] = "",
	},
	[412] = {
		[400] = "",
		[401] = "",
		[413] = "",
		[424] = "",
		[425] = "",
		[1485] = "",
		[1488] = "",
		[1491] = "",
	},
	[413] = {
		[400] = "",
		[401] = "",
		[402] = "",
		[412] = "",
		[414] = "",
		[424] = "",
		[425] = "",
		[426] = "",
	},
	[414] = {
		[401] = "",
		[402] = "",
		[403] = "",
		[413] = "",
		[415] = "",
		[425] = "",
		[426] = "",
		[427] = "",
	},
	[415] = {
		[402] = "",
		[403] = "",
		[404] = "",
		[414] = "",
		[416] = "",
		[426] = "",
		[427] = "",
		[428] = "",
	},
	[416] = {
		[403] = "",
		[404] = "",
		[405] = "",
		[415] = "",
		[417] = "",
		[427] = "",
		[428] = "",
		[429] = "",
	},
	[417] = {
		[404] = "",
		[405] = "",
		[406] = "",
		[416] = "",
		[418] = "",
		[428] = "",
		[429] = "",
		[430] = "",
	},
	[418] = {
		[405] = "",
		[406] = "",
		[407] = "",
		[417] = "",
		[419] = "",
		[429] = "",
		[430] = "",
		[431] = "",
	},
	[419] = {
		[406] = "",
		[407] = "",
		[408] = "",
		[418] = "",
		[420] = "",
		[430] = "",
		[431] = "",
		[432] = "",
	},
	[420] = {
		[407] = "",
		[408] = "",
		[409] = "",
		[419] = "",
		[421] = "",
		[431] = "",
		[432] = "",
		[433] = "",
	},
	[421] = {
		[408] = "",
		[409] = "",
		[410] = "",
		[420] = "",
		[422] = "",
		[432] = "",
		[433] = "",
		[434] = "",
	},
	[422] = {
		[409] = "",
		[410] = "",
		[411] = "",
		[421] = "",
		[423] = "",
		[433] = "",
		[434] = "",
		[435] = "",
	},
	[423] = {
		[410] = "",
		[411] = "",
		[422] = "",
		[434] = "",
		[435] = "",
		[1556] = "",
		[3195] = "",
		[3196] = "",
		[3202] = "",
	},
	[424] = {
		[412] = "",
		[413] = "",
		[425] = "",
		[436] = "",
		[437] = "",
		[1488] = "",
		[1491] = "",
		[1494] = "",
	},
	[425] = {
		[412] = "",
		[413] = "",
		[414] = "",
		[424] = "",
		[426] = "",
		[436] = "",
		[437] = "",
		[438] = "",
	},
	[426] = {
		[413] = "",
		[414] = "",
		[415] = "",
		[425] = "",
		[427] = "",
		[437] = "",
		[438] = "",
		[439] = "",
	},
	[427] = {
		[414] = "",
		[415] = "",
		[416] = "",
		[426] = "",
		[428] = "",
		[438] = "",
		[439] = "",
		[440] = "",
	},
	[428] = {
		[415] = "",
		[416] = "",
		[417] = "",
		[427] = "",
		[429] = "",
		[439] = "",
		[440] = "",
		[441] = "",
	},
	[429] = {
		[416] = "",
		[417] = "",
		[418] = "",
		[428] = "",
		[430] = "",
		[440] = "",
		[441] = "",
		[442] = "",
	},
	[430] = {
		[417] = "",
		[418] = "",
		[419] = "",
		[429] = "",
		[431] = "",
		[441] = "",
		[442] = "",
		[443] = "",
	},
	[431] = {
		[418] = "",
		[419] = "",
		[420] = "",
		[430] = "",
		[432] = "",
		[442] = "",
		[443] = "",
		[444] = "",
	},
	[432] = {
		[419] = "",
		[420] = "",
		[421] = "",
		[431] = "",
		[433] = "",
		[443] = "",
		[444] = "",
		[445] = "",
	},
	[433] = {
		[420] = "",
		[421] = "",
		[422] = "",
		[432] = "",
		[434] = "",
		[444] = "",
		[445] = "",
		[446] = "",
	},
	[434] = {
		[421] = "",
		[422] = "",
		[423] = "",
		[433] = "",
		[435] = "",
		[445] = "",
		[446] = "",
		[447] = "",
	},
	[435] = {
		[422] = "",
		[423] = "",
		[434] = "",
		[446] = "",
		[447] = "",
		[3202] = "",
	},
	[436] = {
		[424] = "",
		[425] = "",
		[437] = "",
		[448] = "",
		[449] = "",
		[1491] = "",
		[1494] = "",
		[1497] = "",
	},
	[437] = {
		[424] = "",
		[425] = "",
		[426] = "",
		[436] = "",
		[438] = "",
		[448] = "",
		[449] = "",
		[450] = "",
	},
	[438] = {
		[425] = "",
		[426] = "",
		[427] = "",
		[437] = "",
		[439] = "",
		[449] = "",
		[450] = "",
		[451] = "",
	},
	[439] = {
		[426] = "",
		[427] = "",
		[428] = "",
		[438] = "",
		[440] = "",
		[450] = "",
		[451] = "",
		[452] = "",
	},
	[440] = {
		[427] = "",
		[428] = "",
		[429] = "",
		[439] = "",
		[441] = "",
		[451] = "",
		[452] = "",
		[453] = "",
	},
	[441] = {
		[428] = "",
		[429] = "",
		[430] = "",
		[440] = "",
		[442] = "",
		[452] = "",
		[453] = "",
		[454] = "",
	},
	[442] = {
		[429] = "",
		[430] = "",
		[431] = "",
		[441] = "",
		[443] = "",
		[453] = "",
		[454] = "",
		[455] = "",
	},
	[443] = {
		[430] = "",
		[431] = "",
		[432] = "",
		[442] = "",
		[444] = "",
		[454] = "",
		[455] = "",
		[456] = "",
	},
	[444] = {
		[431] = "",
		[432] = "",
		[433] = "",
		[443] = "",
		[445] = "",
		[455] = "",
		[456] = "",
		[457] = "",
	},
	[445] = {
		[432] = "",
		[433] = "",
		[434] = "",
		[444] = "",
		[446] = "",
		[456] = "",
		[457] = "",
		[458] = "",
	},
	[446] = {
		[433] = "",
		[434] = "",
		[435] = "",
		[445] = "",
		[447] = "",
		[457] = "",
		[458] = "",
		[459] = "",
	},
	[447] = {
		[434] = "",
		[435] = "",
		[446] = "",
		[458] = "",
		[459] = "",
		[3201] = "",
	},
	[448] = {
		[436] = "",
		[437] = "",
		[449] = "",
		[460] = "",
		[461] = "",
		[1494] = "",
		[1497] = "",
		[1500] = "",
	},
	[449] = {
		[436] = "",
		[437] = "",
		[438] = "",
		[448] = "",
		[450] = "",
		[460] = "",
		[461] = "",
		[462] = "",
	},
	[450] = {
		[437] = "",
		[438] = "",
		[439] = "",
		[449] = "",
		[451] = "",
		[461] = "",
		[462] = "",
		[463] = "",
	},
	[451] = {
		[438] = "",
		[439] = "",
		[440] = "",
		[450] = "",
		[452] = "",
		[462] = "",
		[463] = "",
		[464] = "",
	},
	[452] = {
		[439] = "",
		[440] = "",
		[441] = "",
		[451] = "",
		[453] = "",
		[463] = "",
		[464] = "",
		[465] = "",
	},
	[453] = {
		[440] = "",
		[441] = "",
		[442] = "",
		[452] = "",
		[454] = "",
		[464] = "",
		[465] = "",
		[466] = "",
	},
	[454] = {
		[441] = "",
		[442] = "",
		[443] = "",
		[453] = "",
		[455] = "",
		[465] = "",
		[466] = "",
		[467] = "",
	},
	[455] = {
		[442] = "",
		[443] = "",
		[444] = "",
		[454] = "",
		[456] = "",
		[466] = "",
		[467] = "",
		[468] = "",
	},
	[456] = {
		[443] = "",
		[444] = "",
		[445] = "",
		[455] = "",
		[457] = "",
		[467] = "",
		[468] = "",
		[469] = "",
	},
	[457] = {
		[444] = "",
		[445] = "",
		[446] = "",
		[456] = "",
		[458] = "",
		[468] = "",
		[469] = "",
		[470] = "",
	},
	[458] = {
		[445] = "",
		[446] = "",
		[447] = "",
		[457] = "",
		[459] = "",
		[469] = "",
		[470] = "",
		[471] = "",
	},
	[459] = {
		[446] = "",
		[447] = "",
		[458] = "",
		[470] = "",
		[471] = "",
		[3201] = "",
		[3203] = "",
	},
	[460] = {
		[448] = "",
		[449] = "",
		[461] = "",
		[472] = "",
		[473] = "",
		[1497] = "",
		[1500] = "",
		[1503] = "",
	},
	[461] = {
		[448] = "",
		[449] = "",
		[450] = "",
		[460] = "",
		[462] = "",
		[472] = "",
		[473] = "",
		[474] = "",
	},
	[462] = {
		[449] = "",
		[450] = "",
		[451] = "",
		[461] = "",
		[463] = "",
		[473] = "",
		[474] = "",
		[475] = "",
	},
	[463] = {
		[450] = "",
		[451] = "",
		[452] = "",
		[462] = "",
		[464] = "",
		[474] = "",
		[475] = "",
		[476] = "",
	},
	[464] = {
		[451] = "",
		[452] = "",
		[453] = "",
		[463] = "",
		[465] = "",
		[475] = "",
		[476] = "",
		[477] = "",
	},
	[465] = {
		[452] = "",
		[453] = "",
		[454] = "",
		[464] = "",
		[466] = "",
		[476] = "",
		[477] = "",
		[478] = "",
	},
	[466] = {
		[453] = "",
		[454] = "",
		[455] = "",
		[465] = "",
		[467] = "",
		[477] = "",
		[478] = "",
		[479] = "",
	},
	[467] = {
		[454] = "",
		[455] = "",
		[456] = "",
		[466] = "",
		[468] = "",
		[478] = "",
		[479] = "",
		[480] = "",
	},
	[468] = {
		[455] = "",
		[456] = "",
		[457] = "",
		[467] = "",
		[469] = "",
		[479] = "",
		[480] = "",
		[481] = "",
	},
	[469] = {
		[456] = "",
		[457] = "",
		[458] = "",
		[468] = "",
		[470] = "",
		[480] = "",
		[481] = "",
		[482] = "",
	},
	[470] = {
		[457] = "",
		[458] = "",
		[459] = "",
		[469] = "",
		[471] = "",
		[481] = "",
		[482] = "",
		[483] = "",
	},
	[471] = {
		[458] = "",
		[459] = "",
		[470] = "",
		[482] = "",
		[483] = "",
		[3142] = "",
		[3203] = "",
	},
	[472] = {
		[460] = "",
		[461] = "",
		[473] = "",
		[484] = "",
		[485] = "",
		[1500] = "",
		[1503] = "",
		[1506] = "",
	},
	[473] = {
		[460] = "",
		[461] = "",
		[462] = "",
		[472] = "",
		[474] = "",
		[484] = "",
		[485] = "",
		[486] = "",
	},
	[474] = {
		[461] = "",
		[462] = "",
		[463] = "",
		[473] = "",
		[475] = "",
		[485] = "",
		[486] = "",
		[487] = "",
	},
	[475] = {
		[462] = "",
		[463] = "",
		[464] = "",
		[474] = "",
		[476] = "",
		[486] = "",
		[487] = "",
		[488] = "",
	},
	[476] = {
		[463] = "",
		[464] = "",
		[465] = "",
		[475] = "",
		[477] = "",
		[487] = "",
		[488] = "",
		[489] = "",
	},
	[477] = {
		[464] = "",
		[465] = "",
		[466] = "",
		[476] = "",
		[478] = "",
		[488] = "",
		[489] = "",
		[490] = "",
	},
	[478] = {
		[465] = "",
		[466] = "",
		[467] = "",
		[477] = "",
		[479] = "",
		[489] = "",
		[490] = "",
		[491] = "",
	},
	[479] = {
		[466] = "",
		[467] = "",
		[468] = "",
		[478] = "",
		[480] = "",
		[490] = "",
		[491] = "",
		[492] = "",
	},
	[480] = {
		[467] = "",
		[468] = "",
		[469] = "",
		[479] = "",
		[481] = "",
		[491] = "",
		[492] = "",
		[493] = "",
	},
	[481] = {
		[468] = "",
		[469] = "",
		[470] = "",
		[480] = "",
		[482] = "",
		[492] = "",
		[493] = "",
		[494] = "",
	},
	[482] = {
		[469] = "",
		[470] = "",
		[471] = "",
		[481] = "",
		[483] = "",
		[493] = "",
		[494] = "",
		[495] = "",
	},
	[483] = {
		[470] = "",
		[471] = "",
		[482] = "",
		[494] = "",
		[495] = "",
		[3142] = "",
	},
	[484] = {
		[472] = "",
		[473] = "",
		[485] = "",
		[496] = "",
		[497] = "",
		[1503] = "",
		[1506] = "",
		[1509] = "",
	},
	[485] = {
		[472] = "",
		[473] = "",
		[474] = "",
		[484] = "",
		[486] = "",
		[496] = "",
		[497] = "",
		[498] = "",
	},
	[486] = {
		[473] = "",
		[474] = "",
		[475] = "",
		[485] = "",
		[487] = "",
		[497] = "",
		[498] = "",
		[499] = "",
	},
	[487] = {
		[474] = "",
		[475] = "",
		[476] = "",
		[486] = "",
		[488] = "",
		[498] = "",
		[499] = "",
		[500] = "",
	},
	[488] = {
		[475] = "",
		[476] = "",
		[477] = "",
		[487] = "",
		[489] = "",
		[499] = "",
		[500] = "",
		[501] = "",
	},
	[489] = {
		[476] = "",
		[477] = "",
		[478] = "",
		[488] = "",
		[490] = "",
		[500] = "",
		[501] = "",
		[502] = "",
	},
	[490] = {
		[477] = "",
		[478] = "",
		[479] = "",
		[489] = "",
		[491] = "",
		[501] = "",
		[502] = "",
		[503] = "",
	},
	[491] = {
		[478] = "",
		[479] = "",
		[480] = "",
		[490] = "",
		[492] = "",
		[502] = "",
		[503] = "",
		[504] = "",
	},
	[492] = {
		[479] = "",
		[480] = "",
		[481] = "",
		[491] = "",
		[493] = "",
		[503] = "",
		[504] = "",
		[505] = "",
	},
	[493] = {
		[480] = "",
		[481] = "",
		[482] = "",
		[492] = "",
		[494] = "",
		[504] = "",
		[505] = "",
		[506] = "",
	},
	[494] = {
		[481] = "",
		[482] = "",
		[483] = "",
		[493] = "",
		[495] = "",
		[505] = "",
		[506] = "",
		[507] = "",
	},
	[495] = {
		[482] = "",
		[483] = "",
		[494] = "",
		[506] = "",
		[507] = "",
		[3142] = "",
	},
	[496] = {
		[484] = "",
		[485] = "",
		[497] = "",
		[509] = "",
		[1506] = "",
		[1509] = "",
		[1512] = "",
	},
	[497] = {
		[484] = "",
		[485] = "",
		[486] = "",
		[496] = "",
		[498] = "",
		[509] = "",
		[510] = "",
	},
	[498] = {
		[485] = "",
		[486] = "",
		[487] = "",
		[497] = "",
		[499] = "",
		[509] = "",
		[510] = "",
		[511] = "",
	},
	[499] = {
		[486] = "",
		[487] = "",
		[488] = "",
		[498] = "",
		[500] = "",
		[510] = "",
		[511] = "",
		[512] = "",
	},
	[500] = {
		[487] = "",
		[488] = "",
		[489] = "",
		[499] = "",
		[501] = "",
		[511] = "",
		[512] = "",
	},
	[501] = {
		[488] = "",
		[489] = "",
		[490] = "",
		[500] = "",
		[502] = "",
		[512] = "",
		[514] = "",
	},
	[502] = {
		[489] = "",
		[490] = "",
		[491] = "",
		[501] = "",
		[503] = "",
		[514] = "",
		[515] = "",
	},
	[503] = {
		[490] = "",
		[491] = "",
		[492] = "",
		[502] = "",
		[504] = "",
		[514] = "",
		[515] = "",
		[516] = "",
	},
	[504] = {
		[491] = "",
		[492] = "",
		[493] = "",
		[503] = "",
		[505] = "",
		[516] = "",
		[517] = "",
	},
	[505] = {
		[492] = "",
		[493] = "",
		[494] = "",
		[504] = "",
		[506] = "",
		[516] = "",
		[517] = "",
		[518] = "",
	},
	[506] = {
		[493] = "",
		[494] = "",
		[495] = "",
		[505] = "",
		[507] = "",
		[517] = "",
		[518] = "",
	},
	[507] = {
		[494] = "",
		[495] = "",
		[506] = "",
	},
	[509] = {
		[496] = "",
		[497] = "",
		[498] = "",
		[510] = "",
		[520] = "",
		[521] = "",
		[522] = "",
	},
	[510] = {
		[497] = "",
		[498] = "",
		[499] = "",
		[509] = "",
		[511] = "",
		[521] = "",
		[522] = "",
		[523] = "",
	},
	[511] = {
		[498] = "",
		[499] = "",
		[500] = "",
		[510] = "",
		[512] = "",
		[522] = "",
		[523] = "",
		[524] = "",
	},
	[512] = {
		[499] = "",
		[500] = "",
		[501] = "",
		[511] = "",
		[523] = "",
		[524] = "",
	},
	[514] = {
		[501] = "",
		[502] = "",
		[503] = "",
		[515] = "",
		[525] = "",
		[526] = "",
		[527] = "",
	},
	[515] = {
		[502] = "",
		[503] = "",
		[514] = "",
		[526] = "",
		[527] = "",
	},
	[516] = {
		[503] = "",
		[504] = "",
		[505] = "",
		[517] = "",
		[527] = "",
		[528] = "",
		[529] = "",
	},
	[517] = {
		[504] = "",
		[505] = "",
		[506] = "",
		[516] = "",
		[518] = "",
		[528] = "",
		[529] = "",
		[530] = "",
	},
	[518] = {
		[505] = "",
		[506] = "",
		[517] = "",
		[519] = "",
		[529] = "",
		[530] = "",
		[531] = "",
	},
	[519] = {
		[518] = "",
		[530] = "",
		[531] = "",
		[3275] = "",
	},
	[520] = {
		[509] = "",
		[521] = "",
		[532] = "",
		[533] = "",
		[1512] = "",
		[1514] = "",
		[1515] = "",
	},
	[521] = {
		[509] = "",
		[510] = "",
		[520] = "",
		[522] = "",
		[532] = "",
		[533] = "",
		[534] = "",
	},
	[522] = {
		[509] = "",
		[510] = "",
		[511] = "",
		[521] = "",
		[523] = "",
		[533] = "",
		[534] = "",
		[535] = "",
	},
	[523] = {
		[510] = "",
		[511] = "",
		[512] = "",
		[522] = "",
		[524] = "",
		[534] = "",
		[535] = "",
		[536] = "",
	},
	[524] = {
		[511] = "",
		[512] = "",
		[523] = "",
		[525] = "",
		[535] = "",
		[536] = "",
		[537] = "",
	},
	[525] = {
		[514] = "",
		[524] = "",
		[526] = "",
		[536] = "",
		[537] = "",
		[538] = "",
	},
	[526] = {
		[514] = "",
		[515] = "",
		[525] = "",
		[527] = "",
		[537] = "",
		[538] = "",
		[539] = "",
	},
	[527] = {
		[514] = "",
		[515] = "",
		[516] = "",
		[526] = "",
		[528] = "",
		[538] = "",
		[539] = "",
		[540] = "",
	},
	[528] = {
		[516] = "",
		[517] = "",
		[527] = "",
		[529] = "",
		[539] = "",
		[540] = "",
		[541] = "",
	},
	[529] = {
		[516] = "",
		[517] = "",
		[518] = "",
		[528] = "",
		[530] = "",
		[540] = "",
		[541] = "",
		[542] = "",
	},
	[530] = {
		[517] = "",
		[518] = "",
		[519] = "",
		[529] = "",
		[531] = "",
		[541] = "",
		[542] = "",
		[543] = "",
	},
	[531] = {
		[518] = "",
		[519] = "",
		[530] = "",
		[542] = "",
		[543] = "",
		[3275] = "",
		[3299] = "",
	},
	[532] = {
		[520] = "",
		[521] = "",
		[533] = "",
		[544] = "",
		[545] = "",
		[1515] = "",
	},
	[533] = {
		[520] = "",
		[521] = "",
		[522] = "",
		[532] = "",
		[534] = "",
		[544] = "",
		[545] = "",
		[546] = "",
	},
	[534] = {
		[521] = "",
		[522] = "",
		[523] = "",
		[533] = "",
		[535] = "",
		[545] = "",
		[546] = "",
		[547] = "",
	},
	[535] = {
		[522] = "",
		[523] = "",
		[524] = "",
		[534] = "",
		[536] = "",
		[546] = "",
		[547] = "",
		[548] = "",
	},
	[536] = {
		[523] = "",
		[524] = "",
		[525] = "",
		[535] = "",
		[537] = "",
		[547] = "",
		[548] = "",
		[549] = "",
	},
	[537] = {
		[524] = "",
		[525] = "",
		[526] = "",
		[536] = "",
		[538] = "",
		[548] = "",
		[549] = "",
		[550] = "",
	},
	[538] = {
		[525] = "",
		[526] = "",
		[527] = "",
		[537] = "",
		[539] = "",
		[549] = "",
		[550] = "",
		[551] = "",
	},
	[539] = {
		[526] = "",
		[527] = "",
		[528] = "",
		[538] = "",
		[540] = "",
		[550] = "",
		[551] = "",
		[552] = "",
	},
	[540] = {
		[527] = "",
		[528] = "",
		[529] = "",
		[539] = "",
		[541] = "",
		[551] = "",
		[552] = "",
		[553] = "",
	},
	[541] = {
		[528] = "",
		[529] = "",
		[530] = "",
		[540] = "",
		[542] = "",
		[552] = "",
		[553] = "",
		[554] = "",
	},
	[542] = {
		[529] = "",
		[530] = "",
		[531] = "",
		[541] = "",
		[543] = "",
		[553] = "",
		[554] = "",
	},
	[543] = {
		[530] = "",
		[531] = "",
		[542] = "",
		[554] = "",
		[3275] = "",
		[3299] = "",
	},
	[544] = {
		[532] = "",
		[533] = "",
		[545] = "",
		[556] = "",
		[557] = "",
	},
	[545] = {
		[532] = "",
		[533] = "",
		[534] = "",
		[544] = "",
		[546] = "",
		[556] = "",
		[557] = "",
		[558] = "",
	},
	[546] = {
		[533] = "",
		[534] = "",
		[535] = "",
		[545] = "",
		[547] = "",
		[557] = "",
		[558] = "",
		[559] = "",
	},
	[547] = {
		[534] = "",
		[535] = "",
		[536] = "",
		[546] = "",
		[548] = "",
		[558] = "",
		[559] = "",
		[560] = "",
	},
	[548] = {
		[535] = "",
		[536] = "",
		[537] = "",
		[547] = "",
		[549] = "",
		[559] = "",
		[560] = "",
		[561] = "",
	},
	[549] = {
		[536] = "",
		[537] = "",
		[538] = "",
		[548] = "",
		[550] = "",
		[560] = "",
		[561] = "",
		[562] = "",
	},
	[550] = {
		[537] = "",
		[538] = "",
		[539] = "",
		[549] = "",
		[551] = "",
		[561] = "",
		[562] = "",
		[563] = "",
	},
	[551] = {
		[538] = "",
		[539] = "",
		[540] = "",
		[550] = "",
		[552] = "",
		[562] = "",
		[563] = "",
		[564] = "",
	},
	[552] = {
		[539] = "",
		[540] = "",
		[541] = "",
		[551] = "",
		[553] = "",
		[563] = "",
		[564] = "",
		[565] = "",
	},
	[553] = {
		[540] = "",
		[541] = "",
		[542] = "",
		[552] = "",
		[554] = "",
		[564] = "",
		[565] = "",
		[566] = "",
	},
	[554] = {
		[541] = "",
		[542] = "",
		[543] = "",
		[553] = "",
		[565] = "",
		[566] = "",
	},
	[556] = {
		[544] = "",
		[545] = "",
		[557] = "",
		[568] = "",
		[569] = "",
	},
	[557] = {
		[544] = "",
		[545] = "",
		[546] = "",
		[556] = "",
		[558] = "",
		[568] = "",
		[569] = "",
		[570] = "",
	},
	[558] = {
		[545] = "",
		[546] = "",
		[547] = "",
		[557] = "",
		[559] = "",
		[569] = "",
		[570] = "",
		[571] = "",
	},
	[559] = {
		[546] = "",
		[547] = "",
		[548] = "",
		[558] = "",
		[560] = "",
		[570] = "",
		[571] = "",
		[572] = "",
	},
	[560] = {
		[547] = "",
		[548] = "",
		[549] = "",
		[559] = "",
		[561] = "",
		[571] = "",
		[572] = "",
		[573] = "",
	},
	[561] = {
		[548] = "",
		[549] = "",
		[550] = "",
		[560] = "",
		[562] = "",
		[572] = "",
		[573] = "",
		[574] = "",
	},
	[562] = {
		[549] = "",
		[550] = "",
		[551] = "",
		[561] = "",
		[563] = "",
		[573] = "",
		[574] = "",
		[575] = "",
	},
	[563] = {
		[550] = "",
		[551] = "",
		[552] = "",
		[562] = "",
		[564] = "",
		[574] = "",
		[575] = "",
		[576] = "",
	},
	[564] = {
		[551] = "",
		[552] = "",
		[553] = "",
		[563] = "",
		[565] = "",
		[575] = "",
		[576] = "",
		[577] = "",
	},
	[565] = {
		[552] = "",
		[553] = "",
		[554] = "",
		[564] = "",
		[566] = "",
		[576] = "",
		[577] = "",
		[578] = "",
	},
	[566] = {
		[553] = "",
		[554] = "",
		[565] = "",
		[577] = "",
		[578] = "",
		[579] = "",
	},
	[568] = {
		[556] = "",
		[557] = "",
		[569] = "",
		[580] = "",
		[581] = "",
	},
	[569] = {
		[556] = "",
		[557] = "",
		[558] = "",
		[568] = "",
		[570] = "",
		[580] = "",
		[581] = "",
		[582] = "",
	},
	[570] = {
		[557] = "",
		[558] = "",
		[559] = "",
		[569] = "",
		[571] = "",
		[581] = "",
		[582] = "",
		[583] = "",
	},
	[571] = {
		[558] = "",
		[559] = "",
		[560] = "",
		[570] = "",
		[572] = "",
		[582] = "",
		[583] = "",
		[584] = "",
	},
	[572] = {
		[559] = "",
		[560] = "",
		[561] = "",
		[571] = "",
		[573] = "",
		[583] = "",
		[584] = "",
		[585] = "",
	},
	[573] = {
		[560] = "",
		[561] = "",
		[562] = "",
		[572] = "",
		[574] = "",
		[584] = "",
		[585] = "",
		[586] = "",
	},
	[574] = {
		[561] = "",
		[562] = "",
		[563] = "",
		[573] = "",
		[575] = "",
		[585] = "",
		[586] = "",
		[587] = "",
	},
	[575] = {
		[562] = "",
		[563] = "",
		[564] = "",
		[574] = "",
		[576] = "",
		[586] = "",
		[587] = "",
		[588] = "",
	},
	[576] = {
		[563] = "",
		[564] = "",
		[565] = "",
		[575] = "",
		[577] = "",
		[587] = "",
		[588] = "",
		[589] = "",
	},
	[577] = {
		[564] = "",
		[565] = "",
		[566] = "",
		[576] = "",
		[578] = "",
		[588] = "",
		[589] = "",
		[590] = "",
	},
	[578] = {
		[565] = "",
		[566] = "",
		[577] = "",
		[579] = "",
		[589] = "",
		[590] = "",
		[591] = "",
	},
	[579] = {
		[566] = "",
		[578] = "",
		[590] = "",
		[591] = "",
	},
	[580] = {
		[568] = "",
		[569] = "",
		[581] = "",
		[592] = "",
		[593] = "",
	},
	[581] = {
		[568] = "",
		[569] = "",
		[570] = "",
		[580] = "",
		[582] = "",
		[592] = "",
		[593] = "",
		[594] = "",
	},
	[582] = {
		[569] = "",
		[570] = "",
		[571] = "",
		[581] = "",
		[583] = "",
		[593] = "",
		[594] = "",
		[595] = "",
	},
	[583] = {
		[570] = "",
		[571] = "",
		[572] = "",
		[582] = "",
		[584] = "",
		[594] = "",
		[595] = "",
		[596] = "",
	},
	[584] = {
		[571] = "",
		[572] = "",
		[573] = "",
		[583] = "",
		[585] = "",
		[595] = "",
		[596] = "",
		[597] = "",
	},
	[585] = {
		[572] = "",
		[573] = "",
		[574] = "",
		[584] = "",
		[586] = "",
		[596] = "",
		[597] = "",
		[598] = "",
	},
	[586] = {
		[573] = "",
		[574] = "",
		[575] = "",
		[585] = "",
		[587] = "",
		[597] = "",
		[598] = "",
		[599] = "",
	},
	[587] = {
		[574] = "",
		[575] = "",
		[576] = "",
		[586] = "",
		[588] = "",
		[598] = "",
		[599] = "",
		[600] = "",
	},
	[588] = {
		[575] = "",
		[576] = "",
		[577] = "",
		[587] = "",
		[589] = "",
		[599] = "",
		[600] = "",
		[601] = "",
	},
	[589] = {
		[576] = "",
		[577] = "",
		[578] = "",
		[588] = "",
		[590] = "",
		[600] = "",
		[601] = "",
		[602] = "",
	},
	[590] = {
		[577] = "",
		[578] = "",
		[579] = "",
		[589] = "",
		[591] = "",
		[601] = "",
		[602] = "",
		[603] = "",
	},
	[591] = {
		[578] = "",
		[579] = "",
		[590] = "",
		[602] = "",
		[603] = "",
	},
	[592] = {
		[580] = "",
		[581] = "",
		[593] = "",
		[604] = "",
		[605] = "",
	},
	[593] = {
		[580] = "",
		[581] = "",
		[582] = "",
		[592] = "",
		[594] = "",
		[604] = "",
		[605] = "",
		[606] = "",
	},
	[594] = {
		[581] = "",
		[582] = "",
		[583] = "",
		[593] = "",
		[595] = "",
		[605] = "",
		[606] = "",
		[607] = "",
	},
	[595] = {
		[582] = "",
		[583] = "",
		[584] = "",
		[594] = "",
		[596] = "",
		[606] = "",
		[607] = "",
		[608] = "",
	},
	[596] = {
		[583] = "",
		[584] = "",
		[585] = "",
		[595] = "",
		[597] = "",
		[607] = "",
		[608] = "",
		[609] = "",
	},
	[597] = {
		[584] = "",
		[585] = "",
		[586] = "",
		[596] = "",
		[598] = "",
		[608] = "",
		[609] = "",
		[610] = "",
	},
	[598] = {
		[585] = "",
		[586] = "",
		[587] = "",
		[597] = "",
		[599] = "",
		[609] = "",
		[610] = "",
		[611] = "",
	},
	[599] = {
		[586] = "",
		[587] = "",
		[588] = "",
		[598] = "",
		[600] = "",
		[610] = "",
		[611] = "",
		[612] = "",
	},
	[600] = {
		[587] = "",
		[588] = "",
		[589] = "",
		[599] = "",
		[601] = "",
		[611] = "",
		[612] = "",
		[613] = "",
	},
	[601] = {
		[588] = "",
		[589] = "",
		[590] = "",
		[600] = "",
		[602] = "",
		[612] = "",
		[613] = "",
		[614] = "",
	},
	[602] = {
		[589] = "",
		[590] = "",
		[591] = "",
		[601] = "",
		[603] = "",
		[613] = "",
		[614] = "",
		[615] = "",
	},
	[603] = {
		[590] = "",
		[591] = "",
		[602] = "",
		[614] = "",
		[615] = "",
		[2522] = "",
		[2531] = "",
		[2540] = "",
		[2541] = "",
		[2551] = "",
	},
	[604] = {
		[592] = "",
		[593] = "",
		[605] = "",
		[616] = "",
		[617] = "",
	},
	[605] = {
		[592] = "",
		[593] = "",
		[594] = "",
		[604] = "",
		[606] = "",
		[616] = "",
		[617] = "",
		[618] = "",
	},
	[606] = {
		[593] = "",
		[594] = "",
		[595] = "",
		[605] = "",
		[607] = "",
		[617] = "",
		[618] = "",
		[619] = "",
	},
	[607] = {
		[594] = "",
		[595] = "",
		[596] = "",
		[606] = "",
		[608] = "",
		[618] = "",
		[619] = "",
		[620] = "",
	},
	[608] = {
		[595] = "",
		[596] = "",
		[597] = "",
		[607] = "",
		[609] = "",
		[619] = "",
		[620] = "",
		[621] = "",
	},
	[609] = {
		[596] = "",
		[597] = "",
		[598] = "",
		[608] = "",
		[610] = "",
		[620] = "",
		[621] = "",
		[622] = "",
	},
	[610] = {
		[597] = "",
		[598] = "",
		[599] = "",
		[609] = "",
		[611] = "",
		[621] = "",
		[622] = "",
		[623] = "",
	},
	[611] = {
		[598] = "",
		[599] = "",
		[600] = "",
		[610] = "",
		[612] = "",
		[622] = "",
		[623] = "",
		[624] = "",
	},
	[612] = {
		[599] = "",
		[600] = "",
		[601] = "",
		[611] = "",
		[613] = "",
		[623] = "",
		[624] = "",
		[625] = "",
	},
	[613] = {
		[600] = "",
		[601] = "",
		[602] = "",
		[612] = "",
		[614] = "",
		[624] = "",
		[625] = "",
		[626] = "",
	},
	[614] = {
		[601] = "",
		[602] = "",
		[603] = "",
		[613] = "",
		[615] = "",
		[625] = "",
		[626] = "",
		[627] = "",
	},
	[615] = {
		[602] = "",
		[603] = "",
		[614] = "",
		[626] = "",
		[627] = "",
		[2531] = "",
		[2540] = "",
		[2549] = "",
	},
	[616] = {
		[604] = "",
		[605] = "",
		[617] = "",
		[628] = "",
		[629] = "",
	},
	[617] = {
		[604] = "",
		[605] = "",
		[606] = "",
		[616] = "",
		[618] = "",
		[628] = "",
		[629] = "",
		[630] = "",
	},
	[618] = {
		[605] = "",
		[606] = "",
		[607] = "",
		[617] = "",
		[619] = "",
		[629] = "",
		[630] = "",
		[631] = "",
	},
	[619] = {
		[606] = "",
		[607] = "",
		[608] = "",
		[618] = "",
		[620] = "",
		[630] = "",
		[631] = "",
		[632] = "",
	},
	[620] = {
		[607] = "",
		[608] = "",
		[609] = "",
		[619] = "",
		[621] = "",
		[631] = "",
		[632] = "",
		[633] = "",
	},
	[621] = {
		[608] = "",
		[609] = "",
		[610] = "",
		[620] = "",
		[622] = "",
		[632] = "",
		[633] = "",
		[634] = "",
	},
	[622] = {
		[609] = "",
		[610] = "",
		[611] = "",
		[621] = "",
		[623] = "",
		[633] = "",
		[634] = "",
		[635] = "",
	},
	[623] = {
		[610] = "",
		[611] = "",
		[612] = "",
		[622] = "",
		[624] = "",
		[634] = "",
		[635] = "",
	},
	[624] = {
		[611] = "",
		[612] = "",
		[613] = "",
		[623] = "",
		[625] = "",
		[635] = "",
		[637] = "",
	},
	[625] = {
		[612] = "",
		[613] = "",
		[614] = "",
		[624] = "",
		[626] = "",
		[637] = "",
		[638] = "",
	},
	[626] = {
		[613] = "",
		[614] = "",
		[615] = "",
		[625] = "",
		[627] = "",
		[637] = "",
		[638] = "",
	},
	[627] = {
		[614] = "",
		[615] = "",
		[626] = "",
		[638] = "",
		[2531] = "",
		[2540] = "",
		[2548] = "",
		[2549] = "",
	},
	[628] = {
		[616] = "",
		[617] = "",
		[629] = "",
	},
	[629] = {
		[616] = "",
		[617] = "",
		[618] = "",
		[628] = "",
		[630] = "",
	},
	[630] = {
		[617] = "",
		[618] = "",
		[619] = "",
		[629] = "",
		[631] = "",
	},
	[631] = {
		[618] = "",
		[619] = "",
		[620] = "",
		[630] = "",
		[632] = "",
	},
	[632] = {
		[619] = "",
		[620] = "",
		[621] = "",
		[631] = "",
		[633] = "",
	},
	[633] = {
		[620] = "",
		[621] = "",
		[622] = "",
		[632] = "",
		[634] = "",
	},
	[634] = {
		[621] = "",
		[622] = "",
		[623] = "",
		[633] = "",
		[635] = "",
	},
	[635] = {
		[622] = "",
		[623] = "",
		[624] = "",
		[634] = "",
	},
	[637] = {
		[624] = "",
		[625] = "",
		[626] = "",
		[638] = "",
	},
	[638] = {
		[625] = "",
		[626] = "",
		[627] = "",
		[637] = "",
	},
	[640] = {
		[308] = "",
		[313] = "",
		[318] = "",
		[641] = "",
		[650] = "",
		[651] = "",
	},
	[641] = {
		[640] = "",
		[642] = "",
		[650] = "",
		[651] = "",
		[652] = "",
	},
	[642] = {
		[641] = "",
		[643] = "",
		[651] = "",
		[652] = "",
		[653] = "",
		[2381] = "",
		[2861] = "",
	},
	[643] = {
		[642] = "",
		[644] = "",
		[652] = "",
		[653] = "",
		[654] = "",
		[2381] = "",
		[2382] = "",
		[2860] = "",
	},
	[644] = {
		[643] = "",
		[645] = "",
		[653] = "",
		[654] = "",
		[655] = "",
		[2382] = "",
		[2383] = "",
		[2860] = "",
	},
	[645] = {
		[644] = "",
		[646] = "",
		[654] = "",
		[655] = "",
		[656] = "",
		[2383] = "",
		[2384] = "",
	},
	[646] = {
		[645] = "",
		[647] = "",
		[655] = "",
		[656] = "",
		[657] = "",
		[2384] = "",
		[2385] = "",
	},
	[647] = {
		[646] = "",
		[648] = "",
		[656] = "",
		[657] = "",
		[658] = "",
		[2385] = "",
		[2386] = "",
	},
	[648] = {
		[647] = "",
		[649] = "",
		[657] = "",
		[658] = "",
		[659] = "",
		[2386] = "",
	},
	[649] = {
		[648] = "",
		[658] = "",
		[659] = "",
	},
	[650] = {
		[313] = "",
		[318] = "",
		[323] = "",
		[640] = "",
		[641] = "",
		[651] = "",
		[660] = "",
		[661] = "",
	},
	[651] = {
		[640] = "",
		[641] = "",
		[642] = "",
		[650] = "",
		[652] = "",
		[660] = "",
		[661] = "",
		[662] = "",
	},
	[652] = {
		[641] = "",
		[642] = "",
		[643] = "",
		[651] = "",
		[653] = "",
		[661] = "",
		[662] = "",
		[663] = "",
	},
	[653] = {
		[642] = "",
		[643] = "",
		[644] = "",
		[652] = "",
		[654] = "",
		[662] = "",
		[663] = "",
		[664] = "",
		[2860] = "",
	},
	[654] = {
		[643] = "",
		[644] = "",
		[645] = "",
		[653] = "",
		[655] = "",
		[663] = "",
		[664] = "",
		[665] = "",
		[2860] = "",
	},
	[655] = {
		[644] = "",
		[645] = "",
		[646] = "",
		[654] = "",
		[656] = "",
		[664] = "",
		[665] = "",
		[666] = "",
	},
	[656] = {
		[645] = "",
		[646] = "",
		[647] = "",
		[655] = "",
		[657] = "",
		[665] = "",
		[666] = "",
		[667] = "",
	},
	[657] = {
		[646] = "",
		[647] = "",
		[648] = "",
		[656] = "",
		[658] = "",
		[666] = "",
		[667] = "",
		[668] = "",
	},
	[658] = {
		[647] = "",
		[648] = "",
		[649] = "",
		[657] = "",
		[659] = "",
		[667] = "",
		[668] = "",
		[669] = "",
	},
	[659] = {
		[648] = "",
		[649] = "",
		[658] = "",
		[668] = "",
		[669] = "",
	},
	[660] = {
		[318] = "",
		[323] = "",
		[328] = "",
		[650] = "",
		[651] = "",
		[661] = "",
		[670] = "",
		[671] = "",
	},
	[661] = {
		[650] = "",
		[651] = "",
		[652] = "",
		[660] = "",
		[662] = "",
		[670] = "",
		[671] = "",
		[672] = "",
	},
	[662] = {
		[651] = "",
		[652] = "",
		[653] = "",
		[661] = "",
		[663] = "",
		[671] = "",
		[672] = "",
		[673] = "",
	},
	[663] = {
		[652] = "",
		[653] = "",
		[654] = "",
		[662] = "",
		[664] = "",
		[672] = "",
		[673] = "",
		[674] = "",
	},
	[664] = {
		[653] = "",
		[654] = "",
		[655] = "",
		[663] = "",
		[665] = "",
		[673] = "",
		[674] = "",
		[675] = "",
	},
	[665] = {
		[654] = "",
		[655] = "",
		[656] = "",
		[664] = "",
		[666] = "",
		[674] = "",
		[675] = "",
		[676] = "",
	},
	[666] = {
		[655] = "",
		[656] = "",
		[657] = "",
		[665] = "",
		[667] = "",
		[675] = "",
		[676] = "",
		[677] = "",
	},
	[667] = {
		[656] = "",
		[657] = "",
		[658] = "",
		[666] = "",
		[668] = "",
		[676] = "",
		[677] = "",
		[678] = "",
	},
	[668] = {
		[657] = "",
		[658] = "",
		[659] = "",
		[667] = "",
		[669] = "",
		[677] = "",
		[678] = "",
		[679] = "",
	},
	[669] = {
		[658] = "",
		[659] = "",
		[668] = "",
		[678] = "",
		[679] = "",
	},
	[670] = {
		[323] = "",
		[328] = "",
		[333] = "",
		[660] = "",
		[661] = "",
		[671] = "",
		[680] = "",
		[681] = "",
	},
	[671] = {
		[660] = "",
		[661] = "",
		[662] = "",
		[670] = "",
		[672] = "",
		[680] = "",
		[681] = "",
		[682] = "",
	},
	[672] = {
		[661] = "",
		[662] = "",
		[663] = "",
		[671] = "",
		[673] = "",
		[681] = "",
		[682] = "",
		[683] = "",
	},
	[673] = {
		[662] = "",
		[663] = "",
		[664] = "",
		[672] = "",
		[674] = "",
		[682] = "",
		[683] = "",
		[684] = "",
	},
	[674] = {
		[663] = "",
		[664] = "",
		[665] = "",
		[673] = "",
		[675] = "",
		[683] = "",
		[684] = "",
		[685] = "",
	},
	[675] = {
		[664] = "",
		[665] = "",
		[666] = "",
		[674] = "",
		[676] = "",
		[684] = "",
		[685] = "",
		[686] = "",
	},
	[676] = {
		[665] = "",
		[666] = "",
		[667] = "",
		[675] = "",
		[677] = "",
		[685] = "",
		[686] = "",
		[687] = "",
	},
	[677] = {
		[666] = "",
		[667] = "",
		[668] = "",
		[676] = "",
		[678] = "",
		[686] = "",
		[687] = "",
		[688] = "",
	},
	[678] = {
		[667] = "",
		[668] = "",
		[669] = "",
		[677] = "",
		[679] = "",
		[687] = "",
		[688] = "",
		[689] = "",
	},
	[679] = {
		[668] = "",
		[669] = "",
		[678] = "",
		[688] = "",
		[689] = "",
	},
	[680] = {
		[328] = "",
		[333] = "",
		[338] = "",
		[670] = "",
		[671] = "",
		[681] = "",
		[690] = "",
		[691] = "",
	},
	[681] = {
		[670] = "",
		[671] = "",
		[672] = "",
		[680] = "",
		[682] = "",
		[690] = "",
		[691] = "",
		[692] = "",
	},
	[682] = {
		[671] = "",
		[672] = "",
		[673] = "",
		[681] = "",
		[683] = "",
		[691] = "",
		[692] = "",
		[693] = "",
	},
	[683] = {
		[672] = "",
		[673] = "",
		[674] = "",
		[682] = "",
		[684] = "",
		[692] = "",
		[693] = "",
		[694] = "",
	},
	[684] = {
		[673] = "",
		[674] = "",
		[675] = "",
		[683] = "",
		[685] = "",
		[693] = "",
		[694] = "",
		[695] = "",
	},
	[685] = {
		[674] = "",
		[675] = "",
		[676] = "",
		[684] = "",
		[686] = "",
		[694] = "",
		[695] = "",
		[696] = "",
	},
	[686] = {
		[675] = "",
		[676] = "",
		[677] = "",
		[685] = "",
		[687] = "",
		[695] = "",
		[696] = "",
		[697] = "",
	},
	[687] = {
		[676] = "",
		[677] = "",
		[678] = "",
		[686] = "",
		[688] = "",
		[696] = "",
		[697] = "",
		[698] = "",
	},
	[688] = {
		[677] = "",
		[678] = "",
		[679] = "",
		[687] = "",
		[689] = "",
		[697] = "",
		[698] = "",
		[699] = "",
	},
	[689] = {
		[678] = "",
		[679] = "",
		[688] = "",
		[698] = "",
		[699] = "",
	},
	[690] = {
		[333] = "",
		[338] = "",
		[343] = "",
		[680] = "",
		[681] = "",
		[691] = "",
		[700] = "",
		[701] = "",
	},
	[691] = {
		[680] = "",
		[681] = "",
		[682] = "",
		[690] = "",
		[692] = "",
		[700] = "",
		[701] = "",
		[702] = "",
	},
	[692] = {
		[681] = "",
		[682] = "",
		[683] = "",
		[691] = "",
		[693] = "",
		[701] = "",
		[702] = "",
		[703] = "",
	},
	[693] = {
		[682] = "",
		[683] = "",
		[684] = "",
		[692] = "",
		[694] = "",
		[702] = "",
		[703] = "",
		[704] = "",
	},
	[694] = {
		[683] = "",
		[684] = "",
		[685] = "",
		[693] = "",
		[695] = "",
		[703] = "",
		[704] = "",
		[705] = "",
	},
	[695] = {
		[684] = "",
		[685] = "",
		[686] = "",
		[694] = "",
		[696] = "",
		[704] = "",
		[705] = "",
		[706] = "",
	},
	[696] = {
		[685] = "",
		[686] = "",
		[687] = "",
		[695] = "",
		[697] = "",
		[705] = "",
		[706] = "",
		[707] = "",
	},
	[697] = {
		[686] = "",
		[687] = "",
		[688] = "",
		[696] = "",
		[698] = "",
		[706] = "",
		[707] = "",
		[708] = "",
	},
	[698] = {
		[687] = "",
		[688] = "",
		[689] = "",
		[697] = "",
		[699] = "",
		[707] = "",
		[708] = "",
		[709] = "",
	},
	[699] = {
		[688] = "",
		[689] = "",
		[698] = "",
		[708] = "",
		[709] = "",
	},
	[700] = {
		[338] = "",
		[343] = "",
		[348] = "",
		[690] = "",
		[691] = "",
		[701] = "",
		[710] = "",
		[711] = "",
	},
	[701] = {
		[690] = "",
		[691] = "",
		[692] = "",
		[700] = "",
		[702] = "",
		[710] = "",
		[711] = "",
		[712] = "",
	},
	[702] = {
		[691] = "",
		[692] = "",
		[693] = "",
		[701] = "",
		[703] = "",
		[711] = "",
		[712] = "",
		[713] = "",
	},
	[703] = {
		[692] = "",
		[693] = "",
		[694] = "",
		[702] = "",
		[704] = "",
		[712] = "",
		[713] = "",
		[714] = "",
	},
	[704] = {
		[693] = "",
		[694] = "",
		[695] = "",
		[703] = "",
		[705] = "",
		[713] = "",
		[714] = "",
		[715] = "",
	},
	[705] = {
		[694] = "",
		[695] = "",
		[696] = "",
		[704] = "",
		[706] = "",
		[714] = "",
		[715] = "",
		[716] = "",
	},
	[706] = {
		[695] = "",
		[696] = "",
		[697] = "",
		[705] = "",
		[707] = "",
		[715] = "",
		[716] = "",
		[717] = "",
	},
	[707] = {
		[696] = "",
		[697] = "",
		[698] = "",
		[706] = "",
		[708] = "",
		[716] = "",
		[717] = "",
		[718] = "",
	},
	[708] = {
		[697] = "",
		[698] = "",
		[699] = "",
		[707] = "",
		[709] = "",
		[717] = "",
		[718] = "",
		[719] = "",
	},
	[709] = {
		[698] = "",
		[699] = "",
		[708] = "",
		[718] = "",
		[719] = "",
	},
	[710] = {
		[700] = "",
		[701] = "",
		[711] = "",
		[720] = "",
		[721] = "",
	},
	[711] = {
		[700] = "",
		[701] = "",
		[702] = "",
		[710] = "",
		[712] = "",
		[720] = "",
		[721] = "",
		[722] = "",
	},
	[712] = {
		[701] = "",
		[702] = "",
		[703] = "",
		[711] = "",
		[713] = "",
		[721] = "",
		[722] = "",
		[723] = "",
	},
	[713] = {
		[702] = "",
		[703] = "",
		[704] = "",
		[712] = "",
		[714] = "",
		[722] = "",
		[723] = "",
		[724] = "",
	},
	[714] = {
		[703] = "",
		[704] = "",
		[705] = "",
		[713] = "",
		[715] = "",
		[723] = "",
		[724] = "",
		[725] = "",
	},
	[715] = {
		[704] = "",
		[705] = "",
		[706] = "",
		[714] = "",
		[716] = "",
		[724] = "",
		[725] = "",
		[726] = "",
	},
	[716] = {
		[705] = "",
		[706] = "",
		[707] = "",
		[715] = "",
		[717] = "",
		[725] = "",
		[726] = "",
		[727] = "",
	},
	[717] = {
		[706] = "",
		[707] = "",
		[708] = "",
		[716] = "",
		[718] = "",
		[726] = "",
		[727] = "",
		[728] = "",
	},
	[718] = {
		[707] = "",
		[708] = "",
		[709] = "",
		[717] = "",
		[719] = "",
		[727] = "",
		[728] = "",
		[729] = "",
	},
	[719] = {
		[708] = "",
		[709] = "",
		[718] = "",
		[728] = "",
		[729] = "",
	},
	[720] = {
		[710] = "",
		[711] = "",
		[721] = "",
		[730] = "",
		[731] = "",
	},
	[721] = {
		[710] = "",
		[711] = "",
		[712] = "",
		[720] = "",
		[722] = "",
		[730] = "",
		[731] = "",
		[732] = "",
	},
	[722] = {
		[711] = "",
		[712] = "",
		[713] = "",
		[721] = "",
		[723] = "",
		[731] = "",
		[732] = "",
		[733] = "",
	},
	[723] = {
		[712] = "",
		[713] = "",
		[714] = "",
		[722] = "",
		[724] = "",
		[732] = "",
		[733] = "",
		[734] = "",
	},
	[724] = {
		[713] = "",
		[714] = "",
		[715] = "",
		[723] = "",
		[725] = "",
		[733] = "",
		[734] = "",
		[735] = "",
	},
	[725] = {
		[714] = "",
		[715] = "",
		[716] = "",
		[724] = "",
		[726] = "",
		[734] = "",
		[735] = "",
		[736] = "",
	},
	[726] = {
		[715] = "",
		[716] = "",
		[717] = "",
		[725] = "",
		[727] = "",
		[735] = "",
		[736] = "",
		[737] = "",
	},
	[727] = {
		[716] = "",
		[717] = "",
		[718] = "",
		[726] = "",
		[728] = "",
		[736] = "",
		[737] = "",
		[738] = "",
	},
	[728] = {
		[717] = "",
		[718] = "",
		[719] = "",
		[727] = "",
		[729] = "",
		[737] = "",
		[738] = "",
	},
	[729] = {
		[718] = "",
		[719] = "",
		[728] = "",
		[738] = "",
	},
	[730] = {
		[720] = "",
		[721] = "",
		[731] = "",
		[740] = "",
		[741] = "",
		[2879] = "",
	},
	[731] = {
		[720] = "",
		[721] = "",
		[722] = "",
		[730] = "",
		[732] = "",
		[740] = "",
		[741] = "",
		[742] = "",
	},
	[732] = {
		[721] = "",
		[722] = "",
		[723] = "",
		[731] = "",
		[733] = "",
		[741] = "",
		[742] = "",
		[743] = "",
	},
	[733] = {
		[722] = "",
		[723] = "",
		[724] = "",
		[732] = "",
		[734] = "",
		[742] = "",
		[743] = "",
		[744] = "",
	},
	[734] = {
		[723] = "",
		[724] = "",
		[725] = "",
		[733] = "",
		[735] = "",
		[743] = "",
		[744] = "",
		[745] = "",
	},
	[735] = {
		[724] = "",
		[725] = "",
		[726] = "",
		[734] = "",
		[736] = "",
		[744] = "",
		[745] = "",
		[746] = "",
	},
	[736] = {
		[725] = "",
		[726] = "",
		[727] = "",
		[735] = "",
		[737] = "",
		[745] = "",
		[746] = "",
		[747] = "",
	},
	[737] = {
		[726] = "",
		[727] = "",
		[728] = "",
		[736] = "",
		[738] = "",
		[746] = "",
		[747] = "",
		[748] = "",
	},
	[738] = {
		[727] = "",
		[728] = "",
		[729] = "",
		[737] = "",
		[747] = "",
		[748] = "",
	},
	[740] = {
		[352] = "",
		[357] = "",
		[363] = "",
		[730] = "",
		[731] = "",
		[741] = "",
		[750] = "",
		[751] = "",
		[2879] = "",
	},
	[741] = {
		[730] = "",
		[731] = "",
		[732] = "",
		[740] = "",
		[742] = "",
		[750] = "",
		[751] = "",
	},
	[742] = {
		[731] = "",
		[732] = "",
		[733] = "",
		[741] = "",
		[743] = "",
		[752] = "",
		[753] = "",
	},
	[743] = {
		[732] = "",
		[733] = "",
		[734] = "",
		[742] = "",
		[744] = "",
		[752] = "",
		[753] = "",
		[754] = "",
	},
	[744] = {
		[733] = "",
		[734] = "",
		[735] = "",
		[743] = "",
		[745] = "",
		[753] = "",
		[754] = "",
		[755] = "",
	},
	[745] = {
		[734] = "",
		[735] = "",
		[736] = "",
		[744] = "",
		[746] = "",
		[754] = "",
		[755] = "",
		[756] = "",
	},
	[746] = {
		[735] = "",
		[736] = "",
		[737] = "",
		[745] = "",
		[747] = "",
		[755] = "",
		[756] = "",
		[757] = "",
	},
	[747] = {
		[736] = "",
		[737] = "",
		[738] = "",
		[746] = "",
		[748] = "",
		[756] = "",
		[757] = "",
		[758] = "",
	},
	[748] = {
		[737] = "",
		[738] = "",
		[747] = "",
		[757] = "",
		[758] = "",
	},
	[750] = {
		[363] = "",
		[740] = "",
		[741] = "",
		[751] = "",
		[2879] = "",
	},
	[751] = {
		[740] = "",
		[741] = "",
		[750] = "",
		[752] = "",
		[760] = "",
		[2862] = "",
	},
	[752] = {
		[742] = "",
		[743] = "",
		[751] = "",
		[753] = "",
		[760] = "",
		[761] = "",
		[2862] = "",
	},
	[753] = {
		[742] = "",
		[743] = "",
		[744] = "",
		[752] = "",
		[754] = "",
		[761] = "",
		[2863] = "",
	},
	[754] = {
		[743] = "",
		[744] = "",
		[745] = "",
		[753] = "",
		[755] = "",
		[2863] = "",
	},
	[755] = {
		[744] = "",
		[745] = "",
		[746] = "",
		[754] = "",
		[756] = "",
	},
	[756] = {
		[745] = "",
		[746] = "",
		[747] = "",
		[755] = "",
		[757] = "",
	},
	[757] = {
		[746] = "",
		[747] = "",
		[748] = "",
		[756] = "",
		[758] = "",
	},
	[758] = {
		[747] = "",
		[748] = "",
		[757] = "",
	},
	[760] = {
		[751] = "",
		[752] = "",
		[761] = "",
		[762] = "",
		[763] = "",
		[2862] = "",
	},
	[761] = {
		[752] = "",
		[753] = "",
		[760] = "",
		[762] = "",
		[763] = "",
		[2862] = "",
		[2863] = "",
		[2864] = "",
	},
	[762] = {
		[760] = "",
		[761] = "",
		[763] = "",
		[764] = "",
		[765] = "",
	},
	[763] = {
		[760] = "",
		[761] = "",
		[762] = "",
		[764] = "",
		[765] = "",
		[2864] = "",
	},
	[764] = {
		[762] = "",
		[763] = "",
		[765] = "",
		[766] = "",
		[767] = "",
	},
	[765] = {
		[762] = "",
		[763] = "",
		[764] = "",
		[766] = "",
		[767] = "",
	},
	[766] = {
		[764] = "",
		[765] = "",
		[767] = "",
		[768] = "",
		[769] = "",
	},
	[767] = {
		[764] = "",
		[765] = "",
		[766] = "",
		[768] = "",
		[769] = "",
	},
	[768] = {
		[766] = "",
		[767] = "",
		[769] = "",
		[770] = "",
		[771] = "",
	},
	[769] = {
		[766] = "",
		[767] = "",
		[768] = "",
		[770] = "",
		[771] = "",
	},
	[770] = {
		[768] = "",
		[769] = "",
		[771] = "",
		[772] = "",
		[773] = "",
	},
	[771] = {
		[768] = "",
		[769] = "",
		[770] = "",
		[772] = "",
		[773] = "",
	},
	[772] = {
		[770] = "",
		[771] = "",
		[773] = "",
		[774] = "",
		[775] = "",
	},
	[773] = {
		[770] = "",
		[771] = "",
		[772] = "",
		[774] = "",
		[775] = "",
	},
	[774] = {
		[772] = "",
		[773] = "",
		[775] = "",
	},
	[775] = {
		[772] = "",
		[773] = "",
		[774] = "",
	},
	[776] = {
		[761] = "",
		[763] = "",
		[765] = "",
		[777] = "",
		[778] = "",
		[779] = "",
		[2863] = "",
	},
	[777] = {
		[776] = "",
		[778] = "",
		[779] = "",
		[2863] = "",
		[2874] = "",
		[2878] = "",
	},
	[778] = {
		[765] = "",
		[767] = "",
		[776] = "",
		[777] = "",
		[779] = "",
		[780] = "",
		[781] = "",
	},
	[779] = {
		[776] = "",
		[777] = "",
		[778] = "",
		[780] = "",
		[781] = "",
		[2878] = "",
	},
	[780] = {
		[767] = "",
		[769] = "",
		[778] = "",
		[779] = "",
		[781] = "",
		[782] = "",
		[783] = "",
	},
	[781] = {
		[778] = "",
		[779] = "",
		[780] = "",
		[782] = "",
		[783] = "",
	},
	[782] = {
		[769] = "",
		[771] = "",
		[780] = "",
		[781] = "",
		[783] = "",
	},
	[783] = {
		[780] = "",
		[781] = "",
		[782] = "",
	},
	[786] = {
		[777] = "",
		[779] = "",
		[781] = "",
		[787] = "",
		[788] = "",
		[789] = "",
	},
	[787] = {
		[786] = "",
		[788] = "",
		[789] = "",
	},
	[788] = {
		[779] = "",
		[781] = "",
		[783] = "",
		[786] = "",
		[787] = "",
		[789] = "",
		[790] = "",
		[791] = "",
	},
	[789] = {
		[786] = "",
		[787] = "",
		[788] = "",
		[790] = "",
		[791] = "",
	},
	[790] = {
		[781] = "",
		[783] = "",
		[788] = "",
		[789] = "",
		[791] = "",
		[792] = "",
		[793] = "",
	},
	[791] = {
		[788] = "",
		[789] = "",
		[790] = "",
		[792] = "",
		[793] = "",
	},
	[792] = {
		[783] = "",
		[790] = "",
		[791] = "",
		[793] = "",
	},
	[793] = {
		[790] = "",
		[791] = "",
		[792] = "",
	},
	[794] = {
		[786] = "",
		[787] = "",
		[788] = "",
		[789] = "",
		[791] = "",
		[795] = "",
		[797] = "",
		[798] = "",
	},
	[795] = {
		[787] = "",
		[789] = "",
		[794] = "",
		[796] = "",
		[797] = "",
		[798] = "",
		[799] = "",
	},
	[796] = {
		[795] = "",
		[798] = "",
		[799] = "",
	},
	[797] = {
		[787] = "",
		[788] = "",
		[789] = "",
		[790] = "",
		[791] = "",
		[793] = "",
		[794] = "",
		[795] = "",
		[798] = "",
		[800] = "",
	},
	[798] = {
		[794] = "",
		[795] = "",
		[796] = "",
		[797] = "",
		[799] = "",
		[800] = "",
		[802] = "",
	},
	[799] = {
		[795] = "",
		[796] = "",
		[798] = "",
		[802] = "",
	},
	[800] = {
		[789] = "",
		[790] = "",
		[791] = "",
		[792] = "",
		[793] = "",
		[797] = "",
		[798] = "",
		[803] = "",
		[804] = "",
	},
	[802] = {
		[798] = "",
		[799] = "",
		[805] = "",
	},
	[803] = {
		[791] = "",
		[792] = "",
		[793] = "",
		[800] = "",
		[804] = "",
	},
	[804] = {
		[793] = "",
		[800] = "",
		[803] = "",
		[805] = "",
	},
	[805] = {
		[802] = "",
		[804] = "",
	},
	[806] = {
		[807] = "",
		[813] = "",
		[814] = "",
		[2176] = "Jump1",
		[3620] = "Jump",
		[3621] = "Jump",
	},
	[807] = {
		[806] = "",
		[808] = "",
		[813] = "",
		[814] = "",
		[815] = "",
		[2176] = "Jump1",
		[2177] = "Jump1",
	},
	[808] = {
		[807] = "",
		[809] = "",
		[814] = "",
		[815] = "",
		[816] = "",
		[2177] = "Jump1",
		[2178] = "Jump1",
	},
	[809] = {
		[808] = "",
		[810] = "",
		[815] = "",
		[816] = "",
		[817] = "",
		[2178] = "Jump1",
	},
	[810] = {
		[809] = "",
		[811] = "",
		[816] = "",
		[817] = "",
		[818] = "",
	},
	[811] = {
		[810] = "",
		[812] = "",
		[817] = "",
		[818] = "",
		[819] = "",
	},
	[812] = {
		[811] = "",
		[818] = "",
		[819] = "",
	},
	[813] = {
		[806] = "",
		[807] = "",
		[814] = "",
		[820] = "",
		[821] = "",
		[3620] = "Jump",
		[3621] = "Jump",
	},
	[814] = {
		[806] = "",
		[807] = "",
		[808] = "",
		[813] = "",
		[815] = "",
		[820] = "",
		[821] = "",
		[822] = "",
	},
	[815] = {
		[807] = "",
		[808] = "",
		[809] = "",
		[814] = "",
		[816] = "",
		[821] = "",
		[822] = "",
		[823] = "",
	},
	[816] = {
		[808] = "",
		[809] = "",
		[810] = "",
		[815] = "",
		[817] = "",
		[822] = "",
		[823] = "",
		[824] = "",
	},
	[817] = {
		[809] = "",
		[810] = "",
		[811] = "",
		[816] = "",
		[818] = "",
		[823] = "",
		[824] = "",
		[825] = "",
	},
	[818] = {
		[810] = "",
		[811] = "",
		[812] = "",
		[817] = "",
		[819] = "",
		[824] = "",
		[825] = "",
		[826] = "",
	},
	[819] = {
		[811] = "",
		[812] = "",
		[818] = "",
		[825] = "",
		[826] = "",
	},
	[820] = {
		[813] = "",
		[814] = "",
		[821] = "",
		[827] = "",
		[828] = "",
		[3621] = "Jump",
	},
	[821] = {
		[813] = "",
		[814] = "",
		[815] = "",
		[820] = "",
		[822] = "",
		[827] = "",
		[828] = "",
		[829] = "",
	},
	[822] = {
		[814] = "",
		[815] = "",
		[816] = "",
		[821] = "",
		[823] = "",
		[828] = "",
		[829] = "",
		[830] = "",
	},
	[823] = {
		[815] = "",
		[816] = "",
		[817] = "",
		[822] = "",
		[824] = "",
		[829] = "",
		[830] = "",
		[831] = "",
	},
	[824] = {
		[816] = "",
		[817] = "",
		[818] = "",
		[823] = "",
		[825] = "",
		[830] = "",
		[831] = "",
		[832] = "",
	},
	[825] = {
		[817] = "",
		[818] = "",
		[819] = "",
		[824] = "",
		[826] = "",
		[831] = "",
		[832] = "",
		[833] = "",
	},
	[826] = {
		[818] = "",
		[819] = "",
		[825] = "",
		[832] = "",
		[833] = "",
	},
	[827] = {
		[820] = "",
		[821] = "",
		[828] = "",
		[834] = "",
		[835] = "",
		[2840] = "",
		[2843] = "",
	},
	[828] = {
		[820] = "",
		[821] = "",
		[822] = "",
		[827] = "",
		[829] = "",
		[834] = "",
		[835] = "",
		[836] = "",
	},
	[829] = {
		[821] = "",
		[822] = "",
		[823] = "",
		[828] = "",
		[830] = "",
		[835] = "",
		[836] = "",
		[837] = "",
	},
	[830] = {
		[822] = "",
		[823] = "",
		[824] = "",
		[829] = "",
		[831] = "",
		[836] = "",
		[837] = "",
		[838] = "",
	},
	[831] = {
		[823] = "",
		[824] = "",
		[825] = "",
		[830] = "",
		[832] = "",
		[837] = "",
		[838] = "",
		[839] = "",
	},
	[832] = {
		[824] = "",
		[825] = "",
		[826] = "",
		[831] = "",
		[833] = "",
		[838] = "",
		[839] = "",
		[840] = "",
	},
	[833] = {
		[825] = "",
		[826] = "",
		[832] = "",
		[839] = "",
		[840] = "",
	},
	[834] = {
		[827] = "",
		[828] = "",
		[835] = "",
		[841] = "",
		[842] = "",
		[2840] = "",
		[2843] = "",
	},
	[835] = {
		[827] = "",
		[828] = "",
		[829] = "",
		[834] = "",
		[836] = "",
		[841] = "",
		[842] = "",
		[843] = "",
	},
	[836] = {
		[828] = "",
		[829] = "",
		[830] = "",
		[835] = "",
		[837] = "",
		[842] = "",
		[843] = "",
		[844] = "",
	},
	[837] = {
		[829] = "",
		[830] = "",
		[831] = "",
		[836] = "",
		[838] = "",
		[843] = "",
		[844] = "",
		[845] = "",
	},
	[838] = {
		[830] = "",
		[831] = "",
		[832] = "",
		[837] = "",
		[839] = "",
		[844] = "",
		[845] = "",
		[846] = "",
	},
	[839] = {
		[831] = "",
		[832] = "",
		[833] = "",
		[838] = "",
		[840] = "",
		[845] = "",
		[846] = "",
		[847] = "",
	},
	[840] = {
		[832] = "",
		[833] = "",
		[839] = "",
		[846] = "",
		[847] = "",
	},
	[841] = {
		[834] = "",
		[835] = "",
		[842] = "",
		[848] = "",
		[849] = "",
		[2840] = "",
		[2843] = "",
		[3619] = "",
	},
	[842] = {
		[834] = "",
		[835] = "",
		[836] = "",
		[841] = "",
		[843] = "",
		[848] = "",
		[849] = "",
		[850] = "",
	},
	[843] = {
		[835] = "",
		[836] = "",
		[837] = "",
		[842] = "",
		[844] = "",
		[849] = "",
		[850] = "",
		[851] = "",
	},
	[844] = {
		[836] = "",
		[837] = "",
		[838] = "",
		[843] = "",
		[845] = "",
		[850] = "",
		[851] = "",
		[852] = "",
	},
	[845] = {
		[837] = "",
		[838] = "",
		[839] = "",
		[844] = "",
		[846] = "",
		[851] = "",
		[852] = "",
		[853] = "",
	},
	[846] = {
		[838] = "",
		[839] = "",
		[840] = "",
		[845] = "",
		[847] = "",
		[852] = "",
		[853] = "",
		[854] = "",
	},
	[847] = {
		[839] = "",
		[840] = "",
		[846] = "",
		[853] = "",
		[854] = "",
	},
	[848] = {
		[841] = "",
		[842] = "",
		[849] = "",
		[855] = "",
		[856] = "",
		[2840] = "",
		[2843] = "",
		[3619] = "",
	},
	[849] = {
		[841] = "",
		[842] = "",
		[843] = "",
		[848] = "",
		[850] = "",
		[855] = "",
		[856] = "",
		[857] = "",
	},
	[850] = {
		[842] = "",
		[843] = "",
		[844] = "",
		[849] = "",
		[851] = "",
		[856] = "",
		[857] = "",
		[858] = "",
	},
	[851] = {
		[843] = "",
		[844] = "",
		[845] = "",
		[850] = "",
		[852] = "",
		[857] = "",
		[858] = "",
		[859] = "",
	},
	[852] = {
		[844] = "",
		[845] = "",
		[846] = "",
		[851] = "",
		[853] = "",
		[858] = "",
		[859] = "",
		[860] = "",
	},
	[853] = {
		[845] = "",
		[846] = "",
		[847] = "",
		[852] = "",
		[854] = "",
		[859] = "",
		[860] = "",
		[861] = "",
	},
	[854] = {
		[846] = "",
		[847] = "",
		[853] = "",
		[860] = "",
		[861] = "",
	},
	[855] = {
		[848] = "",
		[849] = "",
		[856] = "",
		[862] = "",
		[863] = "",
		[3619] = "",
	},
	[856] = {
		[848] = "",
		[849] = "",
		[850] = "",
		[855] = "",
		[857] = "",
		[862] = "",
		[863] = "",
		[864] = "",
	},
	[857] = {
		[849] = "",
		[850] = "",
		[851] = "",
		[856] = "",
		[858] = "",
		[863] = "",
		[864] = "",
		[865] = "",
	},
	[858] = {
		[850] = "",
		[851] = "",
		[852] = "",
		[857] = "",
		[859] = "",
		[864] = "",
		[865] = "",
		[866] = "",
	},
	[859] = {
		[851] = "",
		[852] = "",
		[853] = "",
		[858] = "",
		[860] = "",
		[865] = "",
		[866] = "",
		[867] = "",
	},
	[860] = {
		[852] = "",
		[853] = "",
		[854] = "",
		[859] = "",
		[861] = "",
		[866] = "",
		[867] = "",
		[868] = "",
	},
	[861] = {
		[853] = "",
		[854] = "",
		[860] = "",
		[867] = "",
		[868] = "",
	},
	[862] = {
		[855] = "",
		[856] = "",
		[863] = "",
		[3619] = "",
	},
	[863] = {
		[855] = "",
		[856] = "",
		[857] = "",
		[862] = "",
		[864] = "",
	},
	[864] = {
		[856] = "",
		[857] = "",
		[858] = "",
		[863] = "",
		[865] = "",
	},
	[865] = {
		[857] = "",
		[858] = "",
		[859] = "",
		[864] = "",
		[866] = "",
		[3601] = "",
	},
	[866] = {
		[858] = "",
		[859] = "",
		[860] = "",
		[865] = "",
		[867] = "",
		[3601] = "",
		[3602] = "",
	},
	[867] = {
		[859] = "",
		[860] = "",
		[861] = "",
		[866] = "",
		[868] = "",
		[3601] = "",
		[3602] = "",
	},
	[868] = {
		[860] = "",
		[861] = "",
		[867] = "",
		[3601] = "",
		[3602] = "",
	},
	[869] = {
		[870] = "",
		[873] = "",
		[874] = "",
		[1234] = "",
		[1245] = "",
		[1256] = "",
		[2811] = "",
	},
	[870] = {
		[869] = "",
		[871] = "",
		[873] = "",
		[874] = "",
		[875] = "",
		[2810] = "",
		[2811] = "",
	},
	[871] = {
		[870] = "",
		[872] = "",
		[874] = "",
		[875] = "",
		[876] = "",
		[2810] = "",
		[2811] = "",
	},
	[872] = {
		[871] = "",
		[875] = "",
		[876] = "",
		[2238] = "",
		[2245] = "",
		[2252] = "",
		[2809] = "",
		[2810] = "",
	},
	[873] = {
		[869] = "",
		[870] = "",
		[874] = "",
		[877] = "",
		[878] = "",
		[1245] = "",
		[1256] = "",
		[1267] = "",
	},
	[874] = {
		[869] = "",
		[870] = "",
		[871] = "",
		[873] = "",
		[875] = "",
		[877] = "",
		[878] = "",
		[879] = "",
	},
	[875] = {
		[870] = "",
		[871] = "",
		[872] = "",
		[874] = "",
		[876] = "",
		[878] = "",
		[879] = "",
		[880] = "",
	},
	[876] = {
		[871] = "",
		[872] = "",
		[875] = "",
		[879] = "",
		[880] = "",
		[2245] = "",
		[2252] = "",
	},
	[877] = {
		[873] = "",
		[874] = "",
		[878] = "",
		[881] = "",
		[882] = "",
		[1256] = "",
		[1267] = "",
		[1278] = "",
	},
	[878] = {
		[873] = "",
		[874] = "",
		[875] = "",
		[877] = "",
		[879] = "",
		[881] = "",
		[882] = "",
		[883] = "",
	},
	[879] = {
		[874] = "",
		[875] = "",
		[876] = "",
		[878] = "",
		[880] = "",
		[882] = "",
		[883] = "",
		[884] = "",
	},
	[880] = {
		[875] = "",
		[876] = "",
		[879] = "",
		[883] = "",
		[884] = "",
	},
	[881] = {
		[877] = "",
		[878] = "",
		[882] = "",
		[885] = "",
		[886] = "",
		[1267] = "",
		[1278] = "",
		[1289] = "",
	},
	[882] = {
		[877] = "",
		[878] = "",
		[879] = "",
		[881] = "",
		[883] = "",
		[885] = "",
		[886] = "",
		[887] = "",
	},
	[883] = {
		[878] = "",
		[879] = "",
		[880] = "",
		[882] = "",
		[884] = "",
		[886] = "",
		[887] = "",
		[888] = "",
	},
	[884] = {
		[879] = "",
		[880] = "",
		[883] = "",
		[887] = "",
		[888] = "",
	},
	[885] = {
		[881] = "",
		[882] = "",
		[886] = "",
		[889] = "",
		[890] = "",
		[1278] = "",
		[1289] = "",
		[1300] = "",
	},
	[886] = {
		[881] = "",
		[882] = "",
		[883] = "",
		[885] = "",
		[887] = "",
		[889] = "",
		[890] = "",
		[891] = "",
	},
	[887] = {
		[882] = "",
		[883] = "",
		[884] = "",
		[886] = "",
		[888] = "",
		[890] = "",
		[891] = "",
		[892] = "",
	},
	[888] = {
		[883] = "",
		[884] = "",
		[887] = "",
		[891] = "",
		[892] = "",
	},
	[889] = {
		[885] = "",
		[886] = "",
		[890] = "",
		[893] = "",
		[894] = "",
		[1289] = "",
		[1300] = "",
		[1311] = "",
	},
	[890] = {
		[885] = "",
		[886] = "",
		[887] = "",
		[889] = "",
		[891] = "",
		[893] = "",
		[894] = "",
		[895] = "",
	},
	[891] = {
		[886] = "",
		[887] = "",
		[888] = "",
		[890] = "",
		[892] = "",
		[894] = "",
		[895] = "",
		[896] = "",
	},
	[892] = {
		[887] = "",
		[888] = "",
		[891] = "",
		[895] = "",
		[896] = "",
		[2273] = "",
		[2280] = "",
		[2287] = "",
	},
	[893] = {
		[889] = "",
		[890] = "",
		[894] = "",
		[897] = "",
		[898] = "",
		[1300] = "",
		[1311] = "",
		[1322] = "",
	},
	[894] = {
		[889] = "",
		[890] = "",
		[891] = "",
		[893] = "",
		[895] = "",
		[897] = "",
		[898] = "",
		[899] = "",
	},
	[895] = {
		[890] = "",
		[891] = "",
		[892] = "",
		[894] = "",
		[896] = "",
		[898] = "",
		[899] = "",
		[900] = "",
	},
	[896] = {
		[891] = "",
		[892] = "",
		[895] = "",
		[899] = "",
		[900] = "",
		[2280] = "",
		[2287] = "",
		[2294] = "",
	},
	[897] = {
		[893] = "",
		[894] = "",
		[898] = "",
		[901] = "",
		[902] = "",
		[1311] = "",
		[1322] = "",
		[2182] = "",
	},
	[898] = {
		[893] = "",
		[894] = "",
		[895] = "",
		[897] = "",
		[899] = "",
		[901] = "",
		[902] = "",
		[903] = "",
	},
	[899] = {
		[894] = "",
		[895] = "",
		[896] = "",
		[898] = "",
		[900] = "",
		[902] = "",
		[903] = "",
		[904] = "",
	},
	[900] = {
		[895] = "",
		[896] = "",
		[899] = "",
		[903] = "",
		[904] = "",
		[2287] = "",
		[2294] = "",
	},
	[901] = {
		[897] = "",
		[898] = "",
		[902] = "",
		[905] = "",
		[906] = "",
		[1322] = "",
		[2182] = "",
		[2186] = "",
	},
	[902] = {
		[897] = "",
		[898] = "",
		[899] = "",
		[901] = "",
		[903] = "",
		[905] = "",
		[906] = "",
		[907] = "",
	},
	[903] = {
		[898] = "",
		[899] = "",
		[900] = "",
		[902] = "",
		[904] = "",
		[906] = "",
		[907] = "",
		[908] = "",
	},
	[904] = {
		[899] = "",
		[900] = "",
		[903] = "",
		[907] = "",
		[908] = "",
	},
	[905] = {
		[901] = "",
		[902] = "",
		[906] = "",
		[909] = "",
		[910] = "",
		[2182] = "",
		[2186] = "",
		[2190] = "",
	},
	[906] = {
		[901] = "",
		[902] = "",
		[903] = "",
		[905] = "",
		[907] = "",
		[909] = "",
		[910] = "",
		[911] = "",
	},
	[907] = {
		[902] = "",
		[903] = "",
		[904] = "",
		[906] = "",
		[908] = "",
		[910] = "",
		[911] = "",
		[912] = "",
	},
	[908] = {
		[903] = "",
		[904] = "",
		[907] = "",
		[911] = "",
		[912] = "",
	},
	[909] = {
		[905] = "",
		[906] = "",
		[910] = "",
		[913] = "",
		[914] = "",
		[2186] = "",
		[2190] = "",
		[2194] = "",
	},
	[910] = {
		[905] = "",
		[906] = "",
		[907] = "",
		[909] = "",
		[911] = "",
		[913] = "",
		[914] = "",
		[915] = "",
	},
	[911] = {
		[906] = "",
		[907] = "",
		[908] = "",
		[910] = "",
		[912] = "",
		[914] = "",
		[915] = "",
		[916] = "",
	},
	[912] = {
		[907] = "",
		[908] = "",
		[911] = "",
		[915] = "",
		[916] = "",
	},
	[913] = {
		[909] = "",
		[910] = "",
		[914] = "",
		[917] = "",
		[918] = "",
		[2190] = "",
		[2194] = "",
		[2198] = "",
	},
	[914] = {
		[909] = "",
		[910] = "",
		[911] = "",
		[913] = "",
		[915] = "",
		[917] = "",
		[918] = "",
		[919] = "",
	},
	[915] = {
		[910] = "",
		[911] = "",
		[912] = "",
		[914] = "",
		[916] = "",
		[918] = "",
		[919] = "",
		[920] = "",
	},
	[916] = {
		[911] = "",
		[912] = "",
		[915] = "",
		[919] = "",
		[920] = "",
	},
	[917] = {
		[913] = "",
		[914] = "",
		[918] = "",
		[921] = "",
		[922] = "",
		[2194] = "",
		[2198] = "",
		[2202] = "",
	},
	[918] = {
		[913] = "",
		[914] = "",
		[915] = "",
		[917] = "",
		[919] = "",
		[921] = "",
		[922] = "",
		[923] = "",
	},
	[919] = {
		[914] = "",
		[915] = "",
		[916] = "",
		[918] = "",
		[920] = "",
		[922] = "",
		[923] = "",
		[924] = "",
	},
	[920] = {
		[915] = "",
		[916] = "",
		[919] = "",
		[923] = "",
		[924] = "",
	},
	[921] = {
		[917] = "",
		[918] = "",
		[922] = "",
		[2198] = "",
		[2202] = "",
		[2859] = "",
	},
	[922] = {
		[917] = "",
		[918] = "",
		[919] = "",
		[921] = "",
		[923] = "",
		[2859] = "",
	},
	[923] = {
		[918] = "",
		[919] = "",
		[920] = "",
		[922] = "",
		[924] = "",
	},
	[924] = {
		[919] = "",
		[920] = "",
		[923] = "",
	},
	[925] = {
		[936] = "",
		[937] = "",
		[3417] = "Jump",
		[3457] = "",
		[3458] = "",
	},
	[929] = {
		[930] = "",
		[939] = "",
		[940] = "",
		[941] = "",
		[3396] = "",
		[3398] = "",
	},
	[930] = {
		[929] = "",
		[931] = "",
		[940] = "",
		[941] = "",
		[942] = "",
		[3396] = "",
	},
	[931] = {
		[930] = "",
		[932] = "",
		[941] = "",
		[942] = "",
		[943] = "",
	},
	[932] = {
		[931] = "",
		[933] = "",
		[942] = "",
		[943] = "",
		[944] = "",
	},
	[933] = {
		[932] = "",
		[934] = "",
		[943] = "",
		[944] = "",
		[945] = "",
	},
	[934] = {
		[933] = "",
		[935] = "",
		[944] = "",
		[945] = "",
		[946] = "",
	},
	[935] = {
		[934] = "",
		[945] = "",
		[946] = "",
		[3395] = "",
	},
	[936] = {
		[925] = "",
		[937] = "",
		[947] = "",
		[948] = "",
		[3457] = "",
		[3458] = "",
	},
	[937] = {
		[925] = "",
		[936] = "",
		[938] = "",
		[947] = "",
		[948] = "",
		[949] = "",
	},
	[938] = {
		[937] = "",
		[939] = "",
		[948] = "",
		[949] = "",
		[950] = "",
		[3418] = "Jump",
	},
	[939] = {
		[929] = "",
		[938] = "",
		[940] = "",
		[949] = "",
		[950] = "",
		[951] = "",
		[3418] = "Jump",
	},
	[940] = {
		[929] = "",
		[930] = "",
		[939] = "",
		[941] = "",
		[950] = "",
		[951] = "",
		[952] = "",
	},
	[941] = {
		[929] = "",
		[930] = "",
		[931] = "",
		[940] = "",
		[942] = "",
		[951] = "",
		[952] = "",
		[953] = "",
	},
	[942] = {
		[930] = "",
		[931] = "",
		[932] = "",
		[941] = "",
		[943] = "",
		[952] = "",
		[953] = "",
		[954] = "",
	},
	[943] = {
		[931] = "",
		[932] = "",
		[933] = "",
		[942] = "",
		[944] = "",
		[953] = "",
		[954] = "",
		[955] = "",
	},
	[944] = {
		[932] = "",
		[933] = "",
		[934] = "",
		[943] = "",
		[945] = "",
		[954] = "",
		[955] = "",
		[956] = "",
	},
	[945] = {
		[933] = "",
		[934] = "",
		[935] = "",
		[944] = "",
		[946] = "",
		[955] = "",
		[956] = "",
		[957] = "",
	},
	[946] = {
		[934] = "",
		[935] = "",
		[945] = "",
		[956] = "",
		[957] = "",
	},
	[947] = {
		[936] = "",
		[937] = "",
		[948] = "",
		[958] = "",
		[959] = "",
		[3430] = "",
		[3457] = "",
		[3458] = "",
	},
	[948] = {
		[936] = "",
		[937] = "",
		[938] = "",
		[947] = "",
		[949] = "",
		[958] = "",
		[959] = "",
		[960] = "",
	},
	[949] = {
		[937] = "",
		[938] = "",
		[939] = "",
		[948] = "",
		[950] = "",
		[959] = "",
		[960] = "",
		[961] = "",
	},
	[950] = {
		[938] = "",
		[939] = "",
		[940] = "",
		[949] = "",
		[951] = "",
		[960] = "",
		[961] = "",
		[962] = "",
	},
	[951] = {
		[939] = "",
		[940] = "",
		[941] = "",
		[950] = "",
		[952] = "",
		[961] = "",
		[962] = "",
		[963] = "",
	},
	[952] = {
		[940] = "",
		[941] = "",
		[942] = "",
		[951] = "",
		[953] = "",
		[962] = "",
		[963] = "",
		[964] = "",
	},
	[953] = {
		[941] = "",
		[942] = "",
		[943] = "",
		[952] = "",
		[954] = "",
		[963] = "",
		[964] = "",
		[965] = "",
	},
	[954] = {
		[942] = "",
		[943] = "",
		[944] = "",
		[953] = "",
		[955] = "",
		[964] = "",
		[965] = "",
		[966] = "",
	},
	[955] = {
		[943] = "",
		[944] = "",
		[945] = "",
		[954] = "",
		[956] = "",
		[965] = "",
		[966] = "",
		[967] = "",
	},
	[956] = {
		[944] = "",
		[945] = "",
		[946] = "",
		[955] = "",
		[957] = "",
		[966] = "",
		[967] = "",
		[968] = "",
	},
	[957] = {
		[945] = "",
		[946] = "",
		[956] = "",
		[967] = "",
		[968] = "",
	},
	[958] = {
		[947] = "",
		[948] = "",
		[959] = "",
		[969] = "",
		[970] = "",
	},
	[959] = {
		[947] = "",
		[948] = "",
		[949] = "",
		[958] = "",
		[960] = "",
		[969] = "",
		[970] = "",
		[971] = "",
	},
	[960] = {
		[948] = "",
		[949] = "",
		[950] = "",
		[959] = "",
		[961] = "",
		[970] = "",
		[971] = "",
		[972] = "",
	},
	[961] = {
		[949] = "",
		[950] = "",
		[951] = "",
		[960] = "",
		[962] = "",
		[971] = "",
		[972] = "",
		[973] = "",
	},
	[962] = {
		[950] = "",
		[951] = "",
		[952] = "",
		[961] = "",
		[963] = "",
		[972] = "",
		[973] = "",
		[974] = "",
	},
	[963] = {
		[951] = "",
		[952] = "",
		[953] = "",
		[962] = "",
		[964] = "",
		[973] = "",
		[974] = "",
		[975] = "",
	},
	[964] = {
		[952] = "",
		[953] = "",
		[954] = "",
		[963] = "",
		[965] = "",
		[974] = "",
		[975] = "",
		[976] = "",
	},
	[965] = {
		[953] = "",
		[954] = "",
		[955] = "",
		[964] = "",
		[966] = "",
		[975] = "",
		[976] = "",
		[977] = "",
	},
	[966] = {
		[954] = "",
		[955] = "",
		[956] = "",
		[965] = "",
		[967] = "",
		[976] = "",
		[977] = "",
		[978] = "",
	},
	[967] = {
		[955] = "",
		[956] = "",
		[957] = "",
		[966] = "",
		[968] = "",
		[977] = "",
		[978] = "",
		[979] = "",
	},
	[968] = {
		[956] = "",
		[957] = "",
		[967] = "",
		[978] = "",
		[979] = "",
	},
	[969] = {
		[958] = "",
		[959] = "",
		[970] = "",
		[980] = "",
		[981] = "",
	},
	[970] = {
		[958] = "",
		[959] = "",
		[960] = "",
		[969] = "",
		[971] = "",
		[980] = "",
		[981] = "",
		[982] = "",
	},
	[971] = {
		[959] = "",
		[960] = "",
		[961] = "",
		[970] = "",
		[972] = "",
		[981] = "",
		[982] = "",
		[983] = "",
	},
	[972] = {
		[960] = "",
		[961] = "",
		[962] = "",
		[971] = "",
		[973] = "",
		[982] = "",
		[983] = "",
		[984] = "",
	},
	[973] = {
		[961] = "",
		[962] = "",
		[963] = "",
		[972] = "",
		[974] = "",
		[983] = "",
		[984] = "",
		[985] = "",
	},
	[974] = {
		[962] = "",
		[963] = "",
		[964] = "",
		[973] = "",
		[975] = "",
		[984] = "",
		[985] = "",
		[986] = "",
	},
	[975] = {
		[963] = "",
		[964] = "",
		[965] = "",
		[974] = "",
		[976] = "",
		[985] = "",
		[986] = "",
		[987] = "",
	},
	[976] = {
		[964] = "",
		[965] = "",
		[966] = "",
		[975] = "",
		[977] = "",
		[986] = "",
		[987] = "",
		[988] = "",
	},
	[977] = {
		[965] = "",
		[966] = "",
		[967] = "",
		[976] = "",
		[978] = "",
		[987] = "",
		[988] = "",
		[989] = "",
	},
	[978] = {
		[966] = "",
		[967] = "",
		[968] = "",
		[977] = "",
		[979] = "",
		[988] = "",
		[989] = "",
		[990] = "",
	},
	[979] = {
		[967] = "",
		[968] = "",
		[978] = "",
		[989] = "",
		[990] = "",
	},
	[980] = {
		[969] = "",
		[970] = "",
		[981] = "",
		[991] = "",
		[992] = "",
	},
	[981] = {
		[969] = "",
		[970] = "",
		[971] = "",
		[980] = "",
		[982] = "",
		[991] = "",
		[992] = "",
		[993] = "",
	},
	[982] = {
		[970] = "",
		[971] = "",
		[972] = "",
		[981] = "",
		[983] = "",
		[992] = "",
		[993] = "",
		[994] = "",
	},
	[983] = {
		[971] = "",
		[972] = "",
		[973] = "",
		[982] = "",
		[984] = "",
		[993] = "",
		[994] = "",
		[995] = "",
	},
	[984] = {
		[972] = "",
		[973] = "",
		[974] = "",
		[983] = "",
		[985] = "",
		[994] = "",
		[995] = "",
		[996] = "",
	},
	[985] = {
		[973] = "",
		[974] = "",
		[975] = "",
		[984] = "",
		[986] = "",
		[995] = "",
		[996] = "",
		[997] = "",
	},
	[986] = {
		[974] = "",
		[975] = "",
		[976] = "",
		[985] = "",
		[987] = "",
		[996] = "",
		[997] = "",
		[998] = "",
	},
	[987] = {
		[975] = "",
		[976] = "",
		[977] = "",
		[986] = "",
		[988] = "",
		[997] = "",
		[998] = "",
		[999] = "",
	},
	[988] = {
		[976] = "",
		[977] = "",
		[978] = "",
		[987] = "",
		[989] = "",
		[998] = "",
		[999] = "",
		[1000] = "",
	},
	[989] = {
		[977] = "",
		[978] = "",
		[979] = "",
		[988] = "",
		[990] = "",
		[999] = "",
		[1000] = "",
		[1001] = "",
	},
	[990] = {
		[978] = "",
		[979] = "",
		[989] = "",
		[1000] = "",
		[1001] = "",
		[3178] = "",
		[3179] = "",
	},
	[991] = {
		[980] = "",
		[981] = "",
		[992] = "",
		[1003] = "",
	},
	[992] = {
		[980] = "",
		[981] = "",
		[982] = "",
		[991] = "",
		[993] = "",
		[1003] = "",
		[1004] = "",
	},
	[993] = {
		[981] = "",
		[982] = "",
		[983] = "",
		[992] = "",
		[994] = "",
		[1003] = "",
		[1004] = "",
		[1005] = "",
	},
	[994] = {
		[982] = "",
		[983] = "",
		[984] = "",
		[993] = "",
		[995] = "",
		[1004] = "",
		[1005] = "",
		[1006] = "",
	},
	[995] = {
		[983] = "",
		[984] = "",
		[985] = "",
		[994] = "",
		[996] = "",
		[1005] = "",
		[1006] = "",
		[1007] = "",
	},
	[996] = {
		[984] = "",
		[985] = "",
		[986] = "",
		[995] = "",
		[997] = "",
		[1006] = "",
		[1007] = "",
		[1008] = "",
	},
	[997] = {
		[985] = "",
		[986] = "",
		[987] = "",
		[996] = "",
		[998] = "",
		[1007] = "",
		[1008] = "",
		[1009] = "",
	},
	[998] = {
		[986] = "",
		[987] = "",
		[988] = "",
		[997] = "",
		[999] = "",
		[1008] = "",
		[1009] = "",
		[1010] = "",
	},
	[999] = {
		[987] = "",
		[988] = "",
		[989] = "",
		[998] = "",
		[1000] = "",
		[1009] = "",
		[1010] = "",
		[1011] = "",
	},
	[1000] = {
		[988] = "",
		[989] = "",
		[990] = "",
		[999] = "",
		[1001] = "",
		[1010] = "",
		[1011] = "",
		[1012] = "",
	},
	[1001] = {
		[989] = "",
		[990] = "",
		[1000] = "",
		[1011] = "",
		[1012] = "",
		[3178] = "",
		[3179] = "",
	},
	[1003] = {
		[991] = "",
		[992] = "",
		[993] = "",
		[1004] = "",
		[1015] = "",
	},
	[1004] = {
		[992] = "",
		[993] = "",
		[994] = "",
		[1003] = "",
		[1005] = "",
		[1015] = "",
		[1016] = "",
	},
	[1005] = {
		[993] = "",
		[994] = "",
		[995] = "",
		[1004] = "",
		[1006] = "",
		[1015] = "",
		[1016] = "",
		[1017] = "",
	},
	[1006] = {
		[994] = "",
		[995] = "",
		[996] = "",
		[1005] = "",
		[1007] = "",
		[1016] = "",
		[1017] = "",
		[1018] = "",
	},
	[1007] = {
		[995] = "",
		[996] = "",
		[997] = "",
		[1006] = "",
		[1008] = "",
		[1017] = "",
		[1018] = "",
		[1019] = "",
	},
	[1008] = {
		[996] = "",
		[997] = "",
		[998] = "",
		[1007] = "",
		[1009] = "",
		[1018] = "",
		[1019] = "",
		[1020] = "",
	},
	[1009] = {
		[997] = "",
		[998] = "",
		[999] = "",
		[1008] = "",
		[1010] = "",
		[1019] = "",
		[1020] = "",
		[1021] = "",
	},
	[1010] = {
		[998] = "",
		[999] = "",
		[1000] = "",
		[1009] = "",
		[1011] = "",
		[1020] = "",
		[1021] = "",
		[1022] = "",
	},
	[1011] = {
		[999] = "",
		[1000] = "",
		[1001] = "",
		[1010] = "",
		[1012] = "",
		[1021] = "",
		[1022] = "",
		[1023] = "",
	},
	[1012] = {
		[1000] = "",
		[1001] = "",
		[1011] = "",
		[1022] = "",
		[1023] = "",
		[3178] = "",
		[3179] = "",
	},
	[1015] = {
		[1003] = "",
		[1004] = "",
		[1005] = "",
		[1016] = "",
		[3419] = "Jump",
	},
	[1016] = {
		[1004] = "",
		[1005] = "",
		[1006] = "",
		[1015] = "",
		[1017] = "",
		[3424] = "",
	},
	[1017] = {
		[1005] = "",
		[1006] = "",
		[1007] = "",
		[1016] = "",
		[1018] = "",
		[3423] = "",
		[3424] = "",
	},
	[1018] = {
		[1006] = "",
		[1007] = "",
		[1008] = "",
		[1017] = "",
		[1019] = "",
		[3422] = "",
		[3424] = "",
	},
	[1019] = {
		[1007] = "",
		[1008] = "",
		[1009] = "",
		[1018] = "",
		[1020] = "",
		[3429] = "",
	},
	[1020] = {
		[1008] = "",
		[1009] = "",
		[1010] = "",
		[1019] = "",
		[1021] = "",
		[3426] = "",
		[3429] = "",
	},
	[1021] = {
		[1009] = "",
		[1010] = "",
		[1011] = "",
		[1020] = "",
		[1022] = "",
	},
	[1022] = {
		[1010] = "",
		[1011] = "",
		[1012] = "",
		[1021] = "",
		[1023] = "",
	},
	[1023] = {
		[1011] = "",
		[1012] = "",
		[1022] = "",
	},
	[1027] = {
		[1028] = "",
		[1032] = "",
		[1033] = "",
		[1034] = "",
	},
	[1028] = {
		[1027] = "",
		[1029] = "",
		[1033] = "",
		[1034] = "",
		[1035] = "",
	},
	[1029] = {
		[1028] = "",
		[1034] = "",
		[1035] = "",
	},
	[1030] = {
		[1031] = "",
		[1036] = "",
		[1037] = "",
	},
	[1031] = {
		[1030] = "",
		[1032] = "",
		[1036] = "",
		[1037] = "",
		[1038] = "",
	},
	[1032] = {
		[1027] = "",
		[1031] = "",
		[1033] = "",
		[1037] = "",
		[1038] = "",
		[1039] = "",
	},
	[1033] = {
		[1027] = "",
		[1028] = "",
		[1032] = "",
		[1034] = "",
		[1038] = "",
		[1039] = "",
		[1040] = "",
	},
	[1034] = {
		[1027] = "",
		[1028] = "",
		[1029] = "",
		[1033] = "",
		[1035] = "",
		[1039] = "",
		[1040] = "",
		[1041] = "",
	},
	[1035] = {
		[1028] = "",
		[1029] = "",
		[1034] = "",
		[1040] = "",
		[1041] = "",
	},
	[1036] = {
		[1030] = "",
		[1031] = "",
		[1037] = "",
		[3396] = "",
	},
	[1037] = {
		[1030] = "",
		[1031] = "",
		[1032] = "",
		[1036] = "",
		[1038] = "",
	},
	[1038] = {
		[1031] = "",
		[1032] = "",
		[1033] = "",
		[1037] = "",
		[1039] = "",
	},
	[1039] = {
		[1032] = "",
		[1033] = "",
		[1034] = "",
		[1038] = "",
		[1040] = "",
	},
	[1040] = {
		[1033] = "",
		[1034] = "",
		[1035] = "",
		[1039] = "",
		[1041] = "",
	},
	[1041] = {
		[1034] = "",
		[1035] = "",
		[1040] = "",
	},
	[1048] = {
		[1049] = "",
		[1059] = "",
		[1060] = "",
	},
	[1049] = {
		[1048] = "",
		[1050] = "",
		[1059] = "",
		[1060] = "",
		[1061] = "",
	},
	[1050] = {
		[1049] = "",
		[1051] = "",
		[1060] = "",
		[1061] = "",
		[1062] = "",
	},
	[1051] = {
		[1050] = "",
		[1052] = "",
		[1061] = "",
		[1062] = "",
		[1063] = "",
	},
	[1052] = {
		[1051] = "",
		[1053] = "",
		[1062] = "",
		[1063] = "",
		[1064] = "",
	},
	[1053] = {
		[1052] = "",
		[1054] = "",
		[1063] = "",
		[1064] = "",
		[1065] = "",
	},
	[1054] = {
		[1053] = "",
		[1055] = "",
		[1064] = "",
		[1065] = "",
		[1066] = "",
	},
	[1055] = {
		[1054] = "",
		[1056] = "",
		[1065] = "",
		[1066] = "",
		[1067] = "",
	},
	[1056] = {
		[1055] = "",
		[1057] = "",
		[1066] = "",
		[1067] = "",
		[1068] = "",
	},
	[1057] = {
		[1056] = "",
		[1058] = "",
		[1067] = "",
		[1068] = "",
		[1069] = "",
	},
	[1058] = {
		[1057] = "",
		[1068] = "",
		[1069] = "",
	},
	[1059] = {
		[1048] = "",
		[1049] = "",
		[1060] = "",
		[1070] = "",
		[1071] = "",
	},
	[1060] = {
		[1048] = "",
		[1049] = "",
		[1050] = "",
		[1059] = "",
		[1061] = "",
		[1070] = "",
		[1071] = "",
		[1072] = "",
	},
	[1061] = {
		[1049] = "",
		[1050] = "",
		[1051] = "",
		[1060] = "",
		[1062] = "",
		[1071] = "",
		[1072] = "",
		[1073] = "",
	},
	[1062] = {
		[1050] = "",
		[1051] = "",
		[1052] = "",
		[1061] = "",
		[1063] = "",
		[1072] = "",
		[1073] = "",
		[1074] = "",
	},
	[1063] = {
		[1051] = "",
		[1052] = "",
		[1053] = "",
		[1062] = "",
		[1064] = "",
		[1073] = "",
		[1074] = "",
		[1075] = "",
	},
	[1064] = {
		[1052] = "",
		[1053] = "",
		[1054] = "",
		[1063] = "",
		[1065] = "",
		[1074] = "",
		[1075] = "",
		[1076] = "",
	},
	[1065] = {
		[1053] = "",
		[1054] = "",
		[1055] = "",
		[1064] = "",
		[1066] = "",
		[1075] = "",
		[1076] = "",
		[1077] = "",
	},
	[1066] = {
		[1054] = "",
		[1055] = "",
		[1056] = "",
		[1065] = "",
		[1067] = "",
		[1076] = "",
		[1077] = "",
		[1078] = "",
	},
	[1067] = {
		[1055] = "",
		[1056] = "",
		[1057] = "",
		[1066] = "",
		[1068] = "",
		[1077] = "",
		[1078] = "",
		[1079] = "",
	},
	[1068] = {
		[1056] = "",
		[1057] = "",
		[1058] = "",
		[1067] = "",
		[1069] = "",
		[1078] = "",
		[1079] = "",
		[1080] = "",
	},
	[1069] = {
		[1057] = "",
		[1058] = "",
		[1068] = "",
		[1079] = "",
		[1080] = "",
	},
	[1070] = {
		[1059] = "",
		[1060] = "",
		[1071] = "",
		[1081] = "",
		[1082] = "",
	},
	[1071] = {
		[1059] = "",
		[1060] = "",
		[1061] = "",
		[1070] = "",
		[1072] = "",
		[1081] = "",
		[1082] = "",
		[1083] = "",
	},
	[1072] = {
		[1060] = "",
		[1061] = "",
		[1062] = "",
		[1071] = "",
		[1073] = "",
		[1082] = "",
		[1083] = "",
		[1084] = "",
	},
	[1073] = {
		[1061] = "",
		[1062] = "",
		[1063] = "",
		[1072] = "",
		[1074] = "",
		[1083] = "",
		[1084] = "",
		[1085] = "",
	},
	[1074] = {
		[1062] = "",
		[1063] = "",
		[1064] = "",
		[1073] = "",
		[1075] = "",
		[1084] = "",
		[1085] = "",
		[1086] = "",
	},
	[1075] = {
		[1063] = "",
		[1064] = "",
		[1065] = "",
		[1074] = "",
		[1076] = "",
		[1085] = "",
		[1086] = "",
		[1087] = "",
	},
	[1076] = {
		[1064] = "",
		[1065] = "",
		[1066] = "",
		[1075] = "",
		[1077] = "",
		[1086] = "",
		[1087] = "",
		[1088] = "",
	},
	[1077] = {
		[1065] = "",
		[1066] = "",
		[1067] = "",
		[1076] = "",
		[1078] = "",
		[1087] = "",
		[1088] = "",
		[1089] = "",
	},
	[1078] = {
		[1066] = "",
		[1067] = "",
		[1068] = "",
		[1077] = "",
		[1079] = "",
		[1088] = "",
		[1089] = "",
		[1090] = "",
	},
	[1079] = {
		[1067] = "",
		[1068] = "",
		[1069] = "",
		[1078] = "",
		[1080] = "",
		[1089] = "",
		[1090] = "",
		[1091] = "",
	},
	[1080] = {
		[1068] = "",
		[1069] = "",
		[1079] = "",
		[1090] = "",
		[1091] = "",
	},
	[1081] = {
		[1070] = "",
		[1071] = "",
		[1082] = "",
		[1092] = "",
		[1093] = "",
	},
	[1082] = {
		[1070] = "",
		[1071] = "",
		[1072] = "",
		[1081] = "",
		[1083] = "",
		[1092] = "",
		[1093] = "",
		[1094] = "",
	},
	[1083] = {
		[1071] = "",
		[1072] = "",
		[1073] = "",
		[1082] = "",
		[1084] = "",
		[1093] = "",
		[1094] = "",
		[1095] = "",
	},
	[1084] = {
		[1072] = "",
		[1073] = "",
		[1074] = "",
		[1083] = "",
		[1085] = "",
		[1094] = "",
		[1095] = "",
		[1096] = "",
	},
	[1085] = {
		[1073] = "",
		[1074] = "",
		[1075] = "",
		[1084] = "",
		[1086] = "",
		[1095] = "",
		[1096] = "",
		[1097] = "",
	},
	[1086] = {
		[1074] = "",
		[1075] = "",
		[1076] = "",
		[1085] = "",
		[1087] = "",
		[1096] = "",
		[1097] = "",
		[1098] = "",
	},
	[1087] = {
		[1075] = "",
		[1076] = "",
		[1077] = "",
		[1086] = "",
		[1088] = "",
		[1097] = "",
		[1098] = "",
		[1099] = "",
	},
	[1088] = {
		[1076] = "",
		[1077] = "",
		[1078] = "",
		[1087] = "",
		[1089] = "",
		[1098] = "",
		[1099] = "",
		[1100] = "",
	},
	[1089] = {
		[1077] = "",
		[1078] = "",
		[1079] = "",
		[1088] = "",
		[1090] = "",
		[1099] = "",
		[1100] = "",
		[1101] = "",
	},
	[1090] = {
		[1078] = "",
		[1079] = "",
		[1080] = "",
		[1089] = "",
		[1091] = "",
		[1100] = "",
		[1101] = "",
		[1102] = "",
	},
	[1091] = {
		[1079] = "",
		[1080] = "",
		[1090] = "",
		[1101] = "",
		[1102] = "",
	},
	[1092] = {
		[1081] = "",
		[1082] = "",
		[1093] = "",
	},
	[1093] = {
		[1081] = "",
		[1082] = "",
		[1083] = "",
		[1092] = "",
		[1094] = "",
	},
	[1094] = {
		[1082] = "",
		[1083] = "",
		[1084] = "",
		[1093] = "",
		[1095] = "",
	},
	[1095] = {
		[1083] = "",
		[1084] = "",
		[1085] = "",
		[1094] = "",
		[1096] = "",
	},
	[1096] = {
		[1084] = "",
		[1085] = "",
		[1086] = "",
		[1095] = "",
		[1097] = "",
	},
	[1097] = {
		[1085] = "",
		[1086] = "",
		[1087] = "",
		[1096] = "",
		[1098] = "",
	},
	[1098] = {
		[1086] = "",
		[1087] = "",
		[1088] = "",
		[1097] = "",
		[1099] = "",
		[1110] = "",
	},
	[1099] = {
		[1087] = "",
		[1088] = "",
		[1089] = "",
		[1098] = "",
		[1100] = "",
		[1110] = "",
		[1111] = "",
	},
	[1100] = {
		[1088] = "",
		[1089] = "",
		[1090] = "",
		[1099] = "",
		[1101] = "",
		[1110] = "",
		[1111] = "",
		[1112] = "",
	},
	[1101] = {
		[1089] = "",
		[1090] = "",
		[1091] = "",
		[1100] = "",
		[1102] = "",
		[1111] = "",
		[1112] = "",
		[1113] = "",
	},
	[1102] = {
		[1090] = "",
		[1091] = "",
		[1101] = "",
		[1112] = "",
		[1113] = "",
		[3433] = "",
	},
	[1110] = {
		[1098] = "",
		[1099] = "",
		[1100] = "",
		[1111] = "",
		[1121] = "",
		[1122] = "",
		[3464] = "Jump",
	},
	[1111] = {
		[1099] = "",
		[1100] = "",
		[1101] = "",
		[1110] = "",
		[1112] = "",
		[1121] = "",
		[1122] = "",
		[1123] = "",
	},
	[1112] = {
		[1100] = "",
		[1101] = "",
		[1102] = "",
		[1111] = "",
		[1113] = "",
		[1122] = "",
		[1123] = "",
		[1124] = "",
	},
	[1113] = {
		[1101] = "",
		[1102] = "",
		[1112] = "",
		[1123] = "",
		[1124] = "",
		[3431] = "",
		[3433] = "",
	},
	[1121] = {
		[1110] = "",
		[1111] = "",
		[1122] = "",
		[1132] = "",
		[1133] = "",
		[3464] = "Jump",
	},
	[1122] = {
		[1110] = "",
		[1111] = "",
		[1112] = "",
		[1121] = "",
		[1123] = "",
		[1132] = "",
		[1133] = "",
		[1134] = "",
	},
	[1123] = {
		[1111] = "",
		[1112] = "",
		[1113] = "",
		[1122] = "",
		[1124] = "",
		[1133] = "",
		[1134] = "",
		[1135] = "",
	},
	[1124] = {
		[1112] = "",
		[1113] = "",
		[1123] = "",
		[1134] = "",
		[1135] = "",
		[3431] = "",
		[3433] = "",
	},
	[1132] = {
		[1121] = "",
		[1122] = "",
		[1133] = "",
		[1143] = "",
		[1144] = "",
		[3464] = "Jump",
	},
	[1133] = {
		[1121] = "",
		[1122] = "",
		[1123] = "",
		[1132] = "",
		[1134] = "",
		[1143] = "",
		[1144] = "",
		[1145] = "",
	},
	[1134] = {
		[1122] = "",
		[1123] = "",
		[1124] = "",
		[1133] = "",
		[1135] = "",
		[1144] = "",
		[1145] = "",
		[1146] = "",
	},
	[1135] = {
		[1123] = "",
		[1124] = "",
		[1134] = "",
		[1145] = "",
		[1146] = "",
		[3431] = "",
		[3433] = "",
	},
	[1143] = {
		[1132] = "",
		[1133] = "",
		[1144] = "",
		[1153] = "",
		[1154] = "",
		[1155] = "",
		[3464] = "Jump",
	},
	[1144] = {
		[1132] = "",
		[1133] = "",
		[1134] = "",
		[1143] = "",
		[1145] = "",
		[1154] = "",
		[1155] = "",
		[1156] = "",
	},
	[1145] = {
		[1133] = "",
		[1134] = "",
		[1135] = "",
		[1144] = "",
		[1146] = "",
		[1155] = "",
		[1156] = "",
		[1157] = "",
	},
	[1146] = {
		[1134] = "",
		[1135] = "",
		[1145] = "",
		[1156] = "",
		[1157] = "",
		[3431] = "",
	},
	[1147] = {
		[1148] = "",
		[1158] = "",
		[1159] = "",
	},
	[1148] = {
		[1147] = "",
		[1149] = "",
		[1158] = "",
		[1159] = "",
		[1160] = "",
	},
	[1149] = {
		[1148] = "",
		[1150] = "",
		[1159] = "",
		[1160] = "",
		[1161] = "",
	},
	[1150] = {
		[1149] = "",
		[1151] = "",
		[1160] = "",
		[1161] = "",
		[1162] = "",
	},
	[1151] = {
		[1150] = "",
		[1152] = "",
		[1161] = "",
		[1162] = "",
		[1163] = "",
	},
	[1152] = {
		[1151] = "",
		[1153] = "",
		[1162] = "",
		[1163] = "",
		[1164] = "",
	},
	[1153] = {
		[1143] = "",
		[1152] = "",
		[1154] = "",
		[1163] = "",
		[1164] = "",
		[1165] = "",
	},
	[1154] = {
		[1143] = "",
		[1144] = "",
		[1153] = "",
		[1155] = "",
		[1164] = "",
		[1165] = "",
		[1166] = "",
	},
	[1155] = {
		[1143] = "",
		[1144] = "",
		[1145] = "",
		[1154] = "",
		[1156] = "",
		[1165] = "",
		[1166] = "",
		[1167] = "",
	},
	[1156] = {
		[1144] = "",
		[1145] = "",
		[1146] = "",
		[1155] = "",
		[1157] = "",
		[1166] = "",
		[1167] = "",
		[1168] = "",
	},
	[1157] = {
		[1145] = "",
		[1146] = "",
		[1156] = "",
		[1167] = "",
		[1168] = "",
		[3431] = "",
	},
	[1158] = {
		[1147] = "",
		[1148] = "",
		[1159] = "",
		[1169] = "",
		[1170] = "",
	},
	[1159] = {
		[1147] = "",
		[1148] = "",
		[1149] = "",
		[1158] = "",
		[1160] = "",
		[1169] = "",
		[1170] = "",
		[1171] = "",
	},
	[1160] = {
		[1148] = "",
		[1149] = "",
		[1150] = "",
		[1159] = "",
		[1161] = "",
		[1170] = "",
		[1171] = "",
		[1172] = "",
	},
	[1161] = {
		[1149] = "",
		[1150] = "",
		[1151] = "",
		[1160] = "",
		[1162] = "",
		[1171] = "",
		[1172] = "",
		[1173] = "",
	},
	[1162] = {
		[1150] = "",
		[1151] = "",
		[1152] = "",
		[1161] = "",
		[1163] = "",
		[1172] = "",
		[1173] = "",
		[1174] = "",
	},
	[1163] = {
		[1151] = "",
		[1152] = "",
		[1153] = "",
		[1162] = "",
		[1164] = "",
		[1173] = "",
		[1174] = "",
		[1175] = "",
	},
	[1164] = {
		[1152] = "",
		[1153] = "",
		[1154] = "",
		[1163] = "",
		[1165] = "",
		[1174] = "",
		[1175] = "",
		[1176] = "",
	},
	[1165] = {
		[1153] = "",
		[1154] = "",
		[1155] = "",
		[1164] = "",
		[1166] = "",
		[1175] = "",
		[1176] = "",
		[1177] = "",
	},
	[1166] = {
		[1154] = "",
		[1155] = "",
		[1156] = "",
		[1165] = "",
		[1167] = "",
		[1176] = "",
		[1177] = "",
		[1178] = "",
	},
	[1167] = {
		[1155] = "",
		[1156] = "",
		[1157] = "",
		[1166] = "",
		[1168] = "",
		[1177] = "",
		[1178] = "",
		[1179] = "",
	},
	[1168] = {
		[1156] = "",
		[1157] = "",
		[1167] = "",
		[1178] = "",
		[1179] = "",
	},
	[1169] = {
		[1158] = "",
		[1159] = "",
		[1170] = "",
		[1180] = "",
		[1181] = "",
	},
	[1170] = {
		[1158] = "",
		[1159] = "",
		[1160] = "",
		[1169] = "",
		[1171] = "",
		[1180] = "",
		[1181] = "",
		[1182] = "",
	},
	[1171] = {
		[1159] = "",
		[1160] = "",
		[1161] = "",
		[1170] = "",
		[1172] = "",
		[1181] = "",
		[1182] = "",
		[1183] = "",
	},
	[1172] = {
		[1160] = "",
		[1161] = "",
		[1162] = "",
		[1171] = "",
		[1173] = "",
		[1182] = "",
		[1183] = "",
		[1184] = "",
	},
	[1173] = {
		[1161] = "",
		[1162] = "",
		[1163] = "",
		[1172] = "",
		[1174] = "",
		[1183] = "",
		[1184] = "",
		[1185] = "",
	},
	[1174] = {
		[1162] = "",
		[1163] = "",
		[1164] = "",
		[1173] = "",
		[1175] = "",
		[1184] = "",
		[1185] = "",
		[1186] = "",
	},
	[1175] = {
		[1163] = "",
		[1164] = "",
		[1165] = "",
		[1174] = "",
		[1176] = "",
		[1185] = "",
		[1186] = "",
		[1187] = "",
	},
	[1176] = {
		[1164] = "",
		[1165] = "",
		[1166] = "",
		[1175] = "",
		[1177] = "",
		[1186] = "",
		[1187] = "",
		[1188] = "",
	},
	[1177] = {
		[1165] = "",
		[1166] = "",
		[1167] = "",
		[1176] = "",
		[1178] = "",
		[1187] = "",
		[1188] = "",
		[1189] = "",
	},
	[1178] = {
		[1166] = "",
		[1167] = "",
		[1168] = "",
		[1177] = "",
		[1179] = "",
		[1188] = "",
		[1189] = "",
		[1190] = "",
	},
	[1179] = {
		[1167] = "",
		[1168] = "",
		[1178] = "",
		[1189] = "",
		[1190] = "",
	},
	[1180] = {
		[1169] = "",
		[1170] = "",
		[1181] = "",
		[1191] = "",
		[1192] = "",
	},
	[1181] = {
		[1169] = "",
		[1170] = "",
		[1171] = "",
		[1180] = "",
		[1182] = "",
		[1191] = "",
		[1192] = "",
		[1193] = "",
	},
	[1182] = {
		[1170] = "",
		[1171] = "",
		[1172] = "",
		[1181] = "",
		[1183] = "",
		[1192] = "",
		[1193] = "",
		[1194] = "",
	},
	[1183] = {
		[1171] = "",
		[1172] = "",
		[1173] = "",
		[1182] = "",
		[1184] = "",
		[1193] = "",
		[1194] = "",
		[1195] = "",
	},
	[1184] = {
		[1172] = "",
		[1173] = "",
		[1174] = "",
		[1183] = "",
		[1185] = "",
		[1194] = "",
		[1195] = "",
		[1196] = "",
	},
	[1185] = {
		[1173] = "",
		[1174] = "",
		[1175] = "",
		[1184] = "",
		[1186] = "",
		[1195] = "",
		[1196] = "",
		[1197] = "",
	},
	[1186] = {
		[1174] = "",
		[1175] = "",
		[1176] = "",
		[1185] = "",
		[1187] = "",
		[1196] = "",
		[1197] = "",
		[1198] = "",
	},
	[1187] = {
		[1175] = "",
		[1176] = "",
		[1177] = "",
		[1186] = "",
		[1188] = "",
		[1197] = "",
		[1198] = "",
		[1199] = "",
	},
	[1188] = {
		[1176] = "",
		[1177] = "",
		[1178] = "",
		[1187] = "",
		[1189] = "",
		[1198] = "",
		[1199] = "",
		[1200] = "",
	},
	[1189] = {
		[1177] = "",
		[1178] = "",
		[1179] = "",
		[1188] = "",
		[1190] = "",
		[1199] = "",
		[1200] = "",
		[1201] = "",
	},
	[1190] = {
		[1178] = "",
		[1179] = "",
		[1189] = "",
		[1200] = "",
		[1201] = "",
	},
	[1191] = {
		[1180] = "",
		[1181] = "",
		[1192] = "",
	},
	[1192] = {
		[1180] = "",
		[1181] = "",
		[1182] = "",
		[1191] = "",
		[1193] = "",
	},
	[1193] = {
		[1181] = "",
		[1182] = "",
		[1183] = "",
		[1192] = "",
		[1194] = "",
	},
	[1194] = {
		[1182] = "",
		[1183] = "",
		[1184] = "",
		[1193] = "",
		[1195] = "",
	},
	[1195] = {
		[1183] = "",
		[1184] = "",
		[1185] = "",
		[1194] = "",
		[1196] = "",
	},
	[1196] = {
		[1184] = "",
		[1185] = "",
		[1186] = "",
		[1195] = "",
		[1197] = "",
	},
	[1197] = {
		[1185] = "",
		[1186] = "",
		[1187] = "",
		[1196] = "",
		[1198] = "",
	},
	[1198] = {
		[1186] = "",
		[1187] = "",
		[1188] = "",
		[1197] = "",
		[1199] = "",
	},
	[1199] = {
		[1187] = "",
		[1188] = "",
		[1189] = "",
		[1198] = "",
		[1200] = "",
	},
	[1200] = {
		[1188] = "",
		[1189] = "",
		[1190] = "",
		[1199] = "",
		[1201] = "",
	},
	[1201] = {
		[1189] = "",
		[1190] = "",
		[1200] = "",
		[3435] = "",
	},
	[1202] = {
		[1203] = "",
		[1213] = "",
		[1214] = "",
	},
	[1203] = {
		[1202] = "",
		[1204] = "",
		[1213] = "",
		[1214] = "",
		[1215] = "",
	},
	[1204] = {
		[1203] = "",
		[1205] = "",
		[1214] = "",
		[1215] = "",
		[1216] = "",
	},
	[1205] = {
		[1204] = "",
		[1206] = "",
		[1215] = "",
		[1216] = "",
		[1217] = "",
	},
	[1206] = {
		[1205] = "",
		[1207] = "",
		[1216] = "",
		[1217] = "",
		[1218] = "",
	},
	[1207] = {
		[1206] = "",
		[1208] = "",
		[1217] = "",
		[1218] = "",
		[1219] = "",
	},
	[1208] = {
		[1207] = "",
		[1209] = "",
		[1218] = "",
		[1219] = "",
		[1220] = "",
		[2716] = "",
		[2717] = "",
	},
	[1209] = {
		[1208] = "",
		[1210] = "",
		[1219] = "",
		[1220] = "",
		[1221] = "",
		[2716] = "",
		[2717] = "",
		[2718] = "",
	},
	[1210] = {
		[1209] = "",
		[1211] = "",
		[1220] = "",
		[1221] = "",
		[1222] = "",
		[2717] = "",
		[2718] = "",
	},
	[1211] = {
		[1210] = "",
		[1221] = "",
		[1222] = "",
		[1223] = "",
	},
	[1213] = {
		[1202] = "",
		[1203] = "",
		[1214] = "",
		[1224] = "",
		[1225] = "",
	},
	[1214] = {
		[1202] = "",
		[1203] = "",
		[1204] = "",
		[1213] = "",
		[1215] = "",
		[1224] = "",
		[1225] = "",
		[1226] = "",
	},
	[1215] = {
		[1203] = "",
		[1204] = "",
		[1205] = "",
		[1214] = "",
		[1216] = "",
		[1225] = "",
		[1226] = "",
		[1227] = "",
	},
	[1216] = {
		[1204] = "",
		[1205] = "",
		[1206] = "",
		[1215] = "",
		[1217] = "",
		[1226] = "",
		[1227] = "",
		[1228] = "",
	},
	[1217] = {
		[1205] = "",
		[1206] = "",
		[1207] = "",
		[1216] = "",
		[1218] = "",
		[1227] = "",
		[1228] = "",
	},
	[1218] = {
		[1206] = "",
		[1207] = "",
		[1208] = "",
		[1217] = "",
		[1219] = "",
		[1228] = "",
	},
	[1219] = {
		[1207] = "",
		[1208] = "",
		[1209] = "",
		[1218] = "",
		[1220] = "",
		[1231] = "",
	},
	[1220] = {
		[1208] = "",
		[1209] = "",
		[1210] = "",
		[1219] = "",
		[1221] = "",
		[1231] = "",
		[1232] = "",
	},
	[1221] = {
		[1209] = "",
		[1210] = "",
		[1211] = "",
		[1220] = "",
		[1222] = "",
		[1231] = "",
		[1232] = "",
		[1233] = "",
	},
	[1222] = {
		[1210] = "",
		[1211] = "",
		[1221] = "",
		[1223] = "",
		[1232] = "",
		[1233] = "",
		[1234] = "",
	},
	[1223] = {
		[1211] = "",
		[1222] = "",
		[1233] = "",
		[1234] = "",
	},
	[1224] = {
		[1213] = "",
		[1214] = "",
		[1225] = "",
		[1235] = "",
		[1236] = "",
	},
	[1225] = {
		[1213] = "",
		[1214] = "",
		[1215] = "",
		[1224] = "",
		[1226] = "",
		[1235] = "",
		[1236] = "",
		[1237] = "",
	},
	[1226] = {
		[1214] = "",
		[1215] = "",
		[1216] = "",
		[1225] = "",
		[1227] = "",
		[1236] = "",
		[1237] = "",
		[1238] = "",
	},
	[1227] = {
		[1215] = "",
		[1216] = "",
		[1217] = "",
		[1226] = "",
		[1228] = "",
		[1237] = "",
		[1238] = "",
		[1239] = "",
	},
	[1228] = {
		[1216] = "",
		[1217] = "",
		[1218] = "",
		[1227] = "",
		[1238] = "",
		[1239] = "",
		[1240] = "",
	},
	[1231] = {
		[1219] = "",
		[1220] = "",
		[1221] = "",
		[1232] = "",
		[1241] = "",
		[1242] = "",
		[1243] = "",
	},
	[1232] = {
		[1220] = "",
		[1221] = "",
		[1222] = "",
		[1231] = "",
		[1233] = "",
		[1242] = "",
		[1243] = "",
		[1244] = "",
	},
	[1233] = {
		[1221] = "",
		[1222] = "",
		[1223] = "",
		[1232] = "",
		[1234] = "",
		[1243] = "",
		[1244] = "",
		[1245] = "",
	},
	[1234] = {
		[869] = "",
		[1222] = "",
		[1223] = "",
		[1233] = "",
		[1244] = "",
		[1245] = "",
	},
	[1235] = {
		[1224] = "",
		[1225] = "",
		[1236] = "",
		[1246] = "",
		[1247] = "",
	},
	[1236] = {
		[1224] = "",
		[1225] = "",
		[1226] = "",
		[1235] = "",
		[1237] = "",
		[1246] = "",
		[1247] = "",
		[1248] = "",
	},
	[1237] = {
		[1225] = "",
		[1226] = "",
		[1227] = "",
		[1236] = "",
		[1238] = "",
		[1247] = "",
		[1248] = "",
		[1249] = "",
	},
	[1238] = {
		[1226] = "",
		[1227] = "",
		[1228] = "",
		[1237] = "",
		[1239] = "",
		[1248] = "",
		[1249] = "",
		[1250] = "",
	},
	[1239] = {
		[1227] = "",
		[1228] = "",
		[1238] = "",
		[1240] = "",
		[1249] = "",
		[1250] = "",
		[1251] = "",
	},
	[1240] = {
		[1228] = "",
		[1239] = "",
		[1241] = "",
		[1250] = "",
		[1251] = "",
		[1252] = "",
	},
	[1241] = {
		[1231] = "",
		[1240] = "",
		[1242] = "",
		[1251] = "",
		[1252] = "",
		[1253] = "",
	},
	[1242] = {
		[1231] = "",
		[1232] = "",
		[1241] = "",
		[1243] = "",
		[1252] = "",
		[1253] = "",
		[1254] = "",
	},
	[1243] = {
		[1231] = "",
		[1232] = "",
		[1233] = "",
		[1242] = "",
		[1244] = "",
		[1253] = "",
		[1254] = "",
		[1255] = "",
	},
	[1244] = {
		[1232] = "",
		[1233] = "",
		[1234] = "",
		[1243] = "",
		[1245] = "",
		[1254] = "",
		[1255] = "",
		[1256] = "",
	},
	[1245] = {
		[869] = "",
		[873] = "",
		[1233] = "",
		[1234] = "",
		[1244] = "",
		[1255] = "",
		[1256] = "",
	},
	[1246] = {
		[1235] = "",
		[1236] = "",
		[1247] = "",
		[1257] = "",
		[1258] = "",
	},
	[1247] = {
		[1235] = "",
		[1236] = "",
		[1237] = "",
		[1246] = "",
		[1248] = "",
		[1257] = "",
		[1258] = "",
		[1259] = "",
	},
	[1248] = {
		[1236] = "",
		[1237] = "",
		[1238] = "",
		[1247] = "",
		[1249] = "",
		[1258] = "",
		[1259] = "",
		[1260] = "",
	},
	[1249] = {
		[1237] = "",
		[1238] = "",
		[1239] = "",
		[1248] = "",
		[1250] = "",
		[1259] = "",
		[1260] = "",
		[1261] = "",
	},
	[1250] = {
		[1238] = "",
		[1239] = "",
		[1240] = "",
		[1249] = "",
		[1251] = "",
		[1260] = "",
		[1261] = "",
		[1262] = "",
	},
	[1251] = {
		[1239] = "",
		[1240] = "",
		[1241] = "",
		[1250] = "",
		[1252] = "",
		[1261] = "",
		[1262] = "",
		[1263] = "",
	},
	[1252] = {
		[1240] = "",
		[1241] = "",
		[1242] = "",
		[1251] = "",
		[1253] = "",
		[1262] = "",
		[1263] = "",
		[1264] = "",
	},
	[1253] = {
		[1241] = "",
		[1242] = "",
		[1243] = "",
		[1252] = "",
		[1254] = "",
		[1263] = "",
		[1264] = "",
		[1265] = "",
	},
	[1254] = {
		[1242] = "",
		[1243] = "",
		[1244] = "",
		[1253] = "",
		[1255] = "",
		[1264] = "",
		[1265] = "",
		[1266] = "",
	},
	[1255] = {
		[1243] = "",
		[1244] = "",
		[1245] = "",
		[1254] = "",
		[1256] = "",
		[1265] = "",
		[1266] = "",
		[1267] = "",
	},
	[1256] = {
		[869] = "",
		[873] = "",
		[877] = "",
		[1244] = "",
		[1245] = "",
		[1255] = "",
		[1266] = "",
		[1267] = "",
	},
	[1257] = {
		[1246] = "",
		[1247] = "",
		[1258] = "",
		[1268] = "",
		[1269] = "",
	},
	[1258] = {
		[1246] = "",
		[1247] = "",
		[1248] = "",
		[1257] = "",
		[1259] = "",
		[1268] = "",
		[1269] = "",
		[1270] = "",
	},
	[1259] = {
		[1247] = "",
		[1248] = "",
		[1249] = "",
		[1258] = "",
		[1260] = "",
		[1269] = "",
		[1270] = "",
		[1271] = "",
	},
	[1260] = {
		[1248] = "",
		[1249] = "",
		[1250] = "",
		[1259] = "",
		[1261] = "",
		[1270] = "",
		[1271] = "",
		[1272] = "",
	},
	[1261] = {
		[1249] = "",
		[1250] = "",
		[1251] = "",
		[1260] = "",
		[1262] = "",
		[1271] = "",
		[1272] = "",
		[1273] = "",
	},
	[1262] = {
		[1250] = "",
		[1251] = "",
		[1252] = "",
		[1261] = "",
		[1263] = "",
		[1272] = "",
		[1273] = "",
		[1274] = "",
	},
	[1263] = {
		[1251] = "",
		[1252] = "",
		[1253] = "",
		[1262] = "",
		[1264] = "",
		[1273] = "",
		[1274] = "",
		[1275] = "",
	},
	[1264] = {
		[1252] = "",
		[1253] = "",
		[1254] = "",
		[1263] = "",
		[1265] = "",
		[1274] = "",
		[1275] = "",
		[1276] = "",
	},
	[1265] = {
		[1253] = "",
		[1254] = "",
		[1255] = "",
		[1264] = "",
		[1266] = "",
		[1275] = "",
		[1276] = "",
		[1277] = "",
	},
	[1266] = {
		[1254] = "",
		[1255] = "",
		[1256] = "",
		[1265] = "",
		[1267] = "",
		[1276] = "",
		[1277] = "",
		[1278] = "",
	},
	[1267] = {
		[873] = "",
		[877] = "",
		[881] = "",
		[1255] = "",
		[1256] = "",
		[1266] = "",
		[1277] = "",
		[1278] = "",
	},
	[1268] = {
		[1257] = "",
		[1258] = "",
		[1269] = "",
		[1279] = "",
		[1280] = "",
	},
	[1269] = {
		[1257] = "",
		[1258] = "",
		[1259] = "",
		[1268] = "",
		[1270] = "",
		[1279] = "",
		[1280] = "",
		[1281] = "",
	},
	[1270] = {
		[1258] = "",
		[1259] = "",
		[1260] = "",
		[1269] = "",
		[1271] = "",
		[1280] = "",
		[1281] = "",
		[1282] = "",
	},
	[1271] = {
		[1259] = "",
		[1260] = "",
		[1261] = "",
		[1270] = "",
		[1272] = "",
		[1281] = "",
		[1282] = "",
		[1283] = "",
	},
	[1272] = {
		[1260] = "",
		[1261] = "",
		[1262] = "",
		[1271] = "",
		[1273] = "",
		[1282] = "",
		[1283] = "",
		[1284] = "",
	},
	[1273] = {
		[1261] = "",
		[1262] = "",
		[1263] = "",
		[1272] = "",
		[1274] = "",
		[1283] = "",
		[1284] = "",
		[1285] = "",
	},
	[1274] = {
		[1262] = "",
		[1263] = "",
		[1264] = "",
		[1273] = "",
		[1275] = "",
		[1284] = "",
		[1285] = "",
		[1286] = "",
	},
	[1275] = {
		[1263] = "",
		[1264] = "",
		[1265] = "",
		[1274] = "",
		[1276] = "",
		[1285] = "",
		[1286] = "",
		[1287] = "",
	},
	[1276] = {
		[1264] = "",
		[1265] = "",
		[1266] = "",
		[1275] = "",
		[1277] = "",
		[1286] = "",
		[1287] = "",
		[1288] = "",
	},
	[1277] = {
		[1265] = "",
		[1266] = "",
		[1267] = "",
		[1276] = "",
		[1278] = "",
		[1287] = "",
		[1288] = "",
		[1289] = "",
	},
	[1278] = {
		[877] = "",
		[881] = "",
		[885] = "",
		[1266] = "",
		[1267] = "",
		[1277] = "",
		[1288] = "",
		[1289] = "",
	},
	[1279] = {
		[1268] = "",
		[1269] = "",
		[1280] = "",
		[1290] = "",
		[1291] = "",
	},
	[1280] = {
		[1268] = "",
		[1269] = "",
		[1270] = "",
		[1279] = "",
		[1281] = "",
		[1290] = "",
		[1291] = "",
		[1292] = "",
	},
	[1281] = {
		[1269] = "",
		[1270] = "",
		[1271] = "",
		[1280] = "",
		[1282] = "",
		[1291] = "",
		[1292] = "",
	},
	[1282] = {
		[1270] = "",
		[1271] = "",
		[1272] = "",
		[1281] = "",
		[1283] = "",
		[1294] = "",
	},
	[1283] = {
		[1271] = "",
		[1272] = "",
		[1273] = "",
		[1282] = "",
		[1284] = "",
		[1294] = "",
		[1295] = "",
	},
	[1284] = {
		[1272] = "",
		[1273] = "",
		[1274] = "",
		[1283] = "",
		[1285] = "",
		[1294] = "",
		[1295] = "",
		[1296] = "",
	},
	[1285] = {
		[1273] = "",
		[1274] = "",
		[1275] = "",
		[1284] = "",
		[1286] = "",
		[1295] = "",
		[1296] = "",
		[1297] = "",
	},
	[1286] = {
		[1274] = "",
		[1275] = "",
		[1276] = "",
		[1285] = "",
		[1287] = "",
		[1296] = "",
		[1297] = "",
		[1298] = "",
	},
	[1287] = {
		[1275] = "",
		[1276] = "",
		[1277] = "",
		[1286] = "",
		[1288] = "",
		[1297] = "",
		[1298] = "",
		[1299] = "",
	},
	[1288] = {
		[1276] = "",
		[1277] = "",
		[1278] = "",
		[1287] = "",
		[1289] = "",
		[1298] = "",
		[1299] = "",
		[1300] = "",
	},
	[1289] = {
		[881] = "",
		[885] = "",
		[889] = "",
		[1277] = "",
		[1278] = "",
		[1288] = "",
		[1299] = "",
		[1300] = "",
	},
	[1290] = {
		[1279] = "",
		[1280] = "",
		[1291] = "",
		[1301] = "",
		[1302] = "",
	},
	[1291] = {
		[1279] = "",
		[1280] = "",
		[1281] = "",
		[1290] = "",
		[1292] = "",
		[1301] = "",
		[1302] = "",
		[1303] = "",
	},
	[1292] = {
		[1280] = "",
		[1281] = "",
		[1291] = "",
		[1302] = "",
		[1303] = "",
		[1304] = "",
	},
	[1294] = {
		[1282] = "",
		[1283] = "",
		[1284] = "",
		[1295] = "",
		[1304] = "",
		[1305] = "",
		[1306] = "",
	},
	[1295] = {
		[1283] = "",
		[1284] = "",
		[1285] = "",
		[1294] = "",
		[1296] = "",
		[1305] = "",
		[1306] = "",
		[1307] = "",
	},
	[1296] = {
		[1284] = "",
		[1285] = "",
		[1286] = "",
		[1295] = "",
		[1297] = "",
		[1306] = "",
		[1307] = "",
		[1308] = "",
	},
	[1297] = {
		[1285] = "",
		[1286] = "",
		[1287] = "",
		[1296] = "",
		[1298] = "",
		[1307] = "",
		[1308] = "",
		[1309] = "",
	},
	[1298] = {
		[1286] = "",
		[1287] = "",
		[1288] = "",
		[1297] = "",
		[1299] = "",
		[1308] = "",
		[1309] = "",
		[1310] = "",
	},
	[1299] = {
		[1287] = "",
		[1288] = "",
		[1289] = "",
		[1298] = "",
		[1300] = "",
		[1309] = "",
		[1310] = "",
		[1311] = "",
	},
	[1300] = {
		[885] = "",
		[889] = "",
		[893] = "",
		[1288] = "",
		[1289] = "",
		[1299] = "",
		[1310] = "",
		[1311] = "",
	},
	[1301] = {
		[1290] = "",
		[1291] = "",
		[1302] = "",
		[1312] = "",
		[1313] = "",
	},
	[1302] = {
		[1290] = "",
		[1291] = "",
		[1292] = "",
		[1301] = "",
		[1303] = "",
		[1312] = "",
		[1313] = "",
		[1314] = "",
	},
	[1303] = {
		[1291] = "",
		[1292] = "",
		[1302] = "",
		[1304] = "",
		[1313] = "",
		[1314] = "",
		[1315] = "",
	},
	[1304] = {
		[1292] = "",
		[1294] = "",
		[1303] = "",
		[1305] = "",
		[1314] = "",
		[1315] = "",
		[1316] = "",
	},
	[1305] = {
		[1294] = "",
		[1295] = "",
		[1304] = "",
		[1306] = "",
		[1315] = "",
		[1316] = "",
		[1317] = "",
	},
	[1306] = {
		[1294] = "",
		[1295] = "",
		[1296] = "",
		[1305] = "",
		[1307] = "",
		[1316] = "",
		[1317] = "",
		[1318] = "",
	},
	[1307] = {
		[1295] = "",
		[1296] = "",
		[1297] = "",
		[1306] = "",
		[1308] = "",
		[1317] = "",
		[1318] = "",
		[1319] = "",
	},
	[1308] = {
		[1296] = "",
		[1297] = "",
		[1298] = "",
		[1307] = "",
		[1309] = "",
		[1318] = "",
		[1319] = "",
		[1320] = "",
	},
	[1309] = {
		[1297] = "",
		[1298] = "",
		[1299] = "",
		[1308] = "",
		[1310] = "",
		[1319] = "",
		[1320] = "",
		[1321] = "",
	},
	[1310] = {
		[1298] = "",
		[1299] = "",
		[1300] = "",
		[1309] = "",
		[1311] = "",
		[1320] = "",
		[1321] = "",
		[1322] = "",
	},
	[1311] = {
		[889] = "",
		[893] = "",
		[897] = "",
		[1299] = "",
		[1300] = "",
		[1310] = "",
		[1321] = "",
		[1322] = "",
	},
	[1312] = {
		[1301] = "",
		[1302] = "",
		[1313] = "",
	},
	[1313] = {
		[1301] = "",
		[1302] = "",
		[1303] = "",
		[1312] = "",
		[1314] = "",
	},
	[1314] = {
		[1302] = "",
		[1303] = "",
		[1304] = "",
		[1313] = "",
		[1315] = "",
	},
	[1315] = {
		[1303] = "",
		[1304] = "",
		[1305] = "",
		[1314] = "",
		[1316] = "",
	},
	[1316] = {
		[1304] = "",
		[1305] = "",
		[1306] = "",
		[1315] = "",
		[1317] = "",
	},
	[1317] = {
		[1305] = "",
		[1306] = "",
		[1307] = "",
		[1316] = "",
		[1318] = "",
	},
	[1318] = {
		[1306] = "",
		[1307] = "",
		[1308] = "",
		[1317] = "",
		[1319] = "",
	},
	[1319] = {
		[1307] = "",
		[1308] = "",
		[1309] = "",
		[1318] = "",
		[1320] = "",
		[2179] = "",
		[2180] = "",
		[2820] = "",
	},
	[1320] = {
		[1308] = "",
		[1309] = "",
		[1310] = "",
		[1319] = "",
		[1321] = "",
		[2179] = "",
		[2180] = "",
		[2181] = "",
	},
	[1321] = {
		[1309] = "",
		[1310] = "",
		[1311] = "",
		[1320] = "",
		[1322] = "",
		[2180] = "",
		[2181] = "",
		[2182] = "",
	},
	[1322] = {
		[893] = "",
		[897] = "",
		[901] = "",
		[1310] = "",
		[1311] = "",
		[1321] = "",
		[2181] = "",
		[2182] = "",
	},
	[1323] = {
		[1324] = "",
		[1334] = "",
		[1335] = "",
		[3607] = "",
		[3608] = "",
		[3609] = "",
	},
	[1324] = {
		[1323] = "",
		[1325] = "",
		[1334] = "",
		[1335] = "",
		[1336] = "",
	},
	[1325] = {
		[1324] = "",
		[1326] = "",
		[1335] = "",
		[1336] = "",
		[1337] = "",
	},
	[1326] = {
		[1325] = "",
		[1327] = "",
		[1336] = "",
		[1337] = "",
		[1338] = "",
	},
	[1327] = {
		[1326] = "",
		[1328] = "",
		[1337] = "",
		[1338] = "",
		[1339] = "",
	},
	[1328] = {
		[1327] = "",
		[1329] = "",
		[1338] = "",
		[1339] = "",
		[1340] = "",
	},
	[1329] = {
		[1328] = "",
		[1330] = "",
		[1339] = "",
		[1340] = "",
		[1341] = "",
	},
	[1330] = {
		[1329] = "",
		[1331] = "",
		[1340] = "",
		[1341] = "",
		[1342] = "",
	},
	[1331] = {
		[1330] = "",
		[1332] = "",
		[1341] = "",
		[1342] = "",
		[1343] = "",
	},
	[1332] = {
		[1331] = "",
		[1333] = "",
		[1342] = "",
		[1343] = "",
		[1344] = "",
	},
	[1333] = {
		[1332] = "",
		[1343] = "",
		[1344] = "",
	},
	[1334] = {
		[1323] = "",
		[1324] = "",
		[1335] = "",
		[1345] = "",
		[1346] = "",
		[3608] = "",
		[3609] = "",
		[3610] = "",
		[3611] = "",
	},
	[1335] = {
		[1323] = "",
		[1324] = "",
		[1325] = "",
		[1334] = "",
		[1336] = "",
		[1345] = "",
		[1346] = "",
		[1347] = "",
	},
	[1336] = {
		[1324] = "",
		[1325] = "",
		[1326] = "",
		[1335] = "",
		[1337] = "",
		[1346] = "",
		[1347] = "",
		[1348] = "",
	},
	[1337] = {
		[1325] = "",
		[1326] = "",
		[1327] = "",
		[1336] = "",
		[1338] = "",
		[1347] = "",
		[1348] = "",
		[1349] = "",
	},
	[1338] = {
		[1326] = "",
		[1327] = "",
		[1328] = "",
		[1337] = "",
		[1339] = "",
		[1348] = "",
		[1349] = "",
		[1350] = "",
	},
	[1339] = {
		[1327] = "",
		[1328] = "",
		[1329] = "",
		[1338] = "",
		[1340] = "",
		[1349] = "",
		[1350] = "",
		[1351] = "",
	},
	[1340] = {
		[1328] = "",
		[1329] = "",
		[1330] = "",
		[1339] = "",
		[1341] = "",
		[1350] = "",
		[1351] = "",
		[1352] = "",
	},
	[1341] = {
		[1329] = "",
		[1330] = "",
		[1331] = "",
		[1340] = "",
		[1342] = "",
		[1351] = "",
		[1352] = "",
		[1353] = "",
	},
	[1342] = {
		[1330] = "",
		[1331] = "",
		[1332] = "",
		[1341] = "",
		[1343] = "",
		[1352] = "",
		[1353] = "",
		[1354] = "",
	},
	[1343] = {
		[1331] = "",
		[1332] = "",
		[1333] = "",
		[1342] = "",
		[1344] = "",
		[1353] = "",
		[1354] = "",
		[1355] = "",
	},
	[1344] = {
		[1332] = "",
		[1333] = "",
		[1343] = "",
		[1354] = "",
		[1355] = "",
	},
	[1345] = {
		[1334] = "",
		[1335] = "",
		[1346] = "",
		[1356] = "",
		[1357] = "",
		[1442] = "Jump1",
		[3610] = "",
		[3611] = "",
		[3612] = "",
	},
	[1346] = {
		[1334] = "",
		[1335] = "",
		[1336] = "",
		[1345] = "",
		[1347] = "",
		[1356] = "",
		[1357] = "",
		[1358] = "",
	},
	[1347] = {
		[1335] = "",
		[1336] = "",
		[1337] = "",
		[1346] = "",
		[1348] = "",
		[1357] = "",
		[1358] = "",
		[1359] = "",
	},
	[1348] = {
		[1336] = "",
		[1337] = "",
		[1338] = "",
		[1347] = "",
		[1349] = "",
		[1358] = "",
		[1359] = "",
		[1360] = "",
	},
	[1349] = {
		[1337] = "",
		[1338] = "",
		[1339] = "",
		[1348] = "",
		[1350] = "",
		[1359] = "",
		[1360] = "",
		[1361] = "",
	},
	[1350] = {
		[1338] = "",
		[1339] = "",
		[1340] = "",
		[1349] = "",
		[1351] = "",
		[1360] = "",
		[1361] = "",
		[1362] = "",
	},
	[1351] = {
		[1339] = "",
		[1340] = "",
		[1341] = "",
		[1350] = "",
		[1352] = "",
		[1361] = "",
		[1362] = "",
		[1363] = "",
	},
	[1352] = {
		[1340] = "",
		[1341] = "",
		[1342] = "",
		[1351] = "",
		[1353] = "",
		[1362] = "",
		[1363] = "",
		[1364] = "",
	},
	[1353] = {
		[1341] = "",
		[1342] = "",
		[1343] = "",
		[1352] = "",
		[1354] = "",
		[1363] = "",
		[1364] = "",
		[1365] = "",
	},
	[1354] = {
		[1342] = "",
		[1343] = "",
		[1344] = "",
		[1353] = "",
		[1355] = "",
		[1364] = "",
		[1365] = "",
		[1366] = "",
	},
	[1355] = {
		[1343] = "",
		[1344] = "",
		[1354] = "",
		[1365] = "",
		[1366] = "",
	},
	[1356] = {
		[1345] = "",
		[1346] = "",
		[1357] = "",
		[1367] = "",
		[1368] = "",
		[1450] = "Jump1",
		[3611] = "",
		[3612] = "",
		[3613] = "",
		[3614] = "",
	},
	[1357] = {
		[1345] = "",
		[1346] = "",
		[1347] = "",
		[1356] = "",
		[1358] = "",
		[1367] = "",
		[1368] = "",
		[1369] = "",
	},
	[1358] = {
		[1346] = "",
		[1347] = "",
		[1348] = "",
		[1357] = "",
		[1359] = "",
		[1368] = "",
		[1369] = "",
		[1370] = "",
	},
	[1359] = {
		[1347] = "",
		[1348] = "",
		[1349] = "",
		[1358] = "",
		[1360] = "",
		[1369] = "",
		[1370] = "",
		[1371] = "",
	},
	[1360] = {
		[1348] = "",
		[1349] = "",
		[1350] = "",
		[1359] = "",
		[1361] = "",
		[1370] = "",
		[1371] = "",
		[1372] = "",
	},
	[1361] = {
		[1349] = "",
		[1350] = "",
		[1351] = "",
		[1360] = "",
		[1362] = "",
		[1371] = "",
		[1372] = "",
		[1373] = "",
	},
	[1362] = {
		[1350] = "",
		[1351] = "",
		[1352] = "",
		[1361] = "",
		[1363] = "",
		[1372] = "",
		[1373] = "",
		[1374] = "",
	},
	[1363] = {
		[1351] = "",
		[1352] = "",
		[1353] = "",
		[1362] = "",
		[1364] = "",
		[1373] = "",
		[1374] = "",
		[1375] = "",
	},
	[1364] = {
		[1352] = "",
		[1353] = "",
		[1354] = "",
		[1363] = "",
		[1365] = "",
		[1374] = "",
		[1375] = "",
		[1376] = "",
	},
	[1365] = {
		[1353] = "",
		[1354] = "",
		[1355] = "",
		[1364] = "",
		[1366] = "",
		[1375] = "",
		[1376] = "",
		[1377] = "",
	},
	[1366] = {
		[1354] = "",
		[1355] = "",
		[1365] = "",
		[1376] = "",
		[1377] = "",
	},
	[1367] = {
		[1356] = "",
		[1357] = "",
		[1368] = "",
		[1378] = "",
		[1379] = "",
		[1450] = "Jump1",
		[1458] = "Jump1",
		[3612] = "",
		[3613] = "",
		[3614] = "",
		[3615] = "",
	},
	[1368] = {
		[1356] = "",
		[1357] = "",
		[1358] = "",
		[1367] = "",
		[1369] = "",
		[1378] = "",
		[1379] = "",
		[1380] = "",
	},
	[1369] = {
		[1357] = "",
		[1358] = "",
		[1359] = "",
		[1368] = "",
		[1370] = "",
		[1379] = "",
		[1380] = "",
		[1381] = "",
	},
	[1370] = {
		[1358] = "",
		[1359] = "",
		[1360] = "",
		[1369] = "",
		[1371] = "",
		[1380] = "",
		[1381] = "",
		[1382] = "",
	},
	[1371] = {
		[1359] = "",
		[1360] = "",
		[1361] = "",
		[1370] = "",
		[1372] = "",
		[1381] = "",
		[1382] = "",
		[1383] = "",
	},
	[1372] = {
		[1360] = "",
		[1361] = "",
		[1362] = "",
		[1371] = "",
		[1373] = "",
		[1382] = "",
		[1383] = "",
		[1384] = "",
	},
	[1373] = {
		[1361] = "",
		[1362] = "",
		[1363] = "",
		[1372] = "",
		[1374] = "",
		[1383] = "",
		[1384] = "",
		[1385] = "",
	},
	[1374] = {
		[1362] = "",
		[1363] = "",
		[1364] = "",
		[1373] = "",
		[1375] = "",
		[1384] = "",
		[1385] = "",
		[1386] = "",
	},
	[1375] = {
		[1363] = "",
		[1364] = "",
		[1365] = "",
		[1374] = "",
		[1376] = "",
		[1385] = "",
		[1386] = "",
		[1387] = "",
	},
	[1376] = {
		[1364] = "",
		[1365] = "",
		[1366] = "",
		[1375] = "",
		[1377] = "",
		[1386] = "",
		[1387] = "",
		[1388] = "",
	},
	[1377] = {
		[1365] = "",
		[1366] = "",
		[1376] = "",
		[1387] = "",
		[1388] = "",
	},
	[1378] = {
		[1367] = "",
		[1368] = "",
		[1379] = "",
		[1389] = "",
		[1390] = "",
		[1458] = "Jump1",
		[1466] = "Jump1",
		[3614] = "",
		[3615] = "",
		[3616] = "",
		[3617] = "",
	},
	[1379] = {
		[1367] = "",
		[1368] = "",
		[1369] = "",
		[1378] = "",
		[1380] = "",
		[1389] = "",
		[1390] = "",
		[1391] = "",
	},
	[1380] = {
		[1368] = "",
		[1369] = "",
		[1370] = "",
		[1379] = "",
		[1381] = "",
		[1390] = "",
		[1391] = "",
		[1392] = "",
	},
	[1381] = {
		[1369] = "",
		[1370] = "",
		[1371] = "",
		[1380] = "",
		[1382] = "",
		[1391] = "",
		[1392] = "",
		[1393] = "",
	},
	[1382] = {
		[1370] = "",
		[1371] = "",
		[1372] = "",
		[1381] = "",
		[1383] = "",
		[1392] = "",
		[1393] = "",
		[1394] = "",
	},
	[1383] = {
		[1371] = "",
		[1372] = "",
		[1373] = "",
		[1382] = "",
		[1384] = "",
		[1393] = "",
		[1394] = "",
		[1395] = "",
	},
	[1384] = {
		[1372] = "",
		[1373] = "",
		[1374] = "",
		[1383] = "",
		[1385] = "",
		[1394] = "",
		[1395] = "",
		[1396] = "",
	},
	[1385] = {
		[1373] = "",
		[1374] = "",
		[1375] = "",
		[1384] = "",
		[1386] = "",
		[1395] = "",
		[1396] = "",
		[1397] = "",
	},
	[1386] = {
		[1374] = "",
		[1375] = "",
		[1376] = "",
		[1385] = "",
		[1387] = "",
		[1396] = "",
		[1397] = "",
		[1398] = "",
	},
	[1387] = {
		[1375] = "",
		[1376] = "",
		[1377] = "",
		[1386] = "",
		[1388] = "",
		[1397] = "",
		[1398] = "",
		[1399] = "",
	},
	[1388] = {
		[1376] = "",
		[1377] = "",
		[1387] = "",
		[1398] = "",
		[1399] = "",
	},
	[1389] = {
		[1378] = "",
		[1379] = "",
		[1390] = "",
		[1400] = "",
		[1401] = "",
		[1466] = "Jump1",
		[1474] = "Jump1",
		[3615] = "",
		[3616] = "",
		[3617] = "",
		[3618] = "",
	},
	[1390] = {
		[1378] = "",
		[1379] = "",
		[1380] = "",
		[1389] = "",
		[1391] = "",
		[1400] = "",
		[1401] = "",
		[1402] = "",
		[3551] = "",
	},
	[1391] = {
		[1379] = "",
		[1380] = "",
		[1381] = "",
		[1390] = "",
		[1392] = "",
		[1401] = "",
		[1402] = "",
		[1403] = "",
		[3550] = "",
		[3551] = "",
	},
	[1392] = {
		[1380] = "",
		[1381] = "",
		[1382] = "",
		[1391] = "",
		[1393] = "",
		[1402] = "",
		[1403] = "",
		[1404] = "",
		[3549] = "",
		[3550] = "",
		[3551] = "",
	},
	[1393] = {
		[1381] = "",
		[1382] = "",
		[1383] = "",
		[1392] = "",
		[1394] = "",
		[1403] = "",
		[1404] = "",
		[1405] = "",
		[3547] = "",
		[3548] = "",
		[3549] = "",
		[3550] = "",
		[3551] = "",
	},
	[1394] = {
		[1382] = "",
		[1383] = "",
		[1384] = "",
		[1393] = "",
		[1395] = "",
		[1404] = "",
		[1405] = "",
		[1406] = "",
		[3546] = "",
		[3547] = "",
		[3548] = "",
		[3549] = "",
	},
	[1395] = {
		[1383] = "",
		[1384] = "",
		[1385] = "",
		[1394] = "",
		[1396] = "",
		[1405] = "",
		[1406] = "",
		[1407] = "",
		[3545] = "",
		[3546] = "",
		[3547] = "",
		[3548] = "",
	},
	[1396] = {
		[1384] = "",
		[1385] = "",
		[1386] = "",
		[1395] = "",
		[1397] = "",
		[1406] = "",
		[1407] = "",
		[1408] = "",
		[3544] = "",
		[3545] = "",
		[3546] = "",
		[3547] = "",
	},
	[1397] = {
		[1385] = "",
		[1386] = "",
		[1387] = "",
		[1396] = "",
		[1398] = "",
		[1407] = "",
		[1408] = "",
		[1409] = "",
		[3542] = "",
		[3543] = "",
		[3544] = "",
	},
	[1398] = {
		[1386] = "",
		[1387] = "",
		[1388] = "",
		[1397] = "",
		[1399] = "",
		[1408] = "",
		[1409] = "",
		[1410] = "",
		[3541] = "",
		[3542] = "",
	},
	[1399] = {
		[1387] = "",
		[1388] = "",
		[1398] = "",
		[1409] = "",
		[1410] = "",
	},
	[1400] = {
		[1389] = "",
		[1390] = "",
		[1401] = "",
		[2152] = "",
		[2153] = "",
		[2158] = "",
		[3533] = "",
		[3534] = "",
		[3535] = "",
		[3617] = "",
		[3618] = "",
	},
	[1401] = {
		[1389] = "",
		[1390] = "",
		[1391] = "",
		[1400] = "",
		[1402] = "",
		[2152] = "",
		[2153] = "",
		[3533] = "",
		[3534] = "",
		[3535] = "",
		[3536] = "",
	},
	[1402] = {
		[1390] = "",
		[1391] = "",
		[1392] = "",
		[1401] = "",
		[1403] = "",
		[2153] = "",
		[3531] = "",
		[3536] = "",
		[3537] = "",
		[3563] = "",
	},
	[1403] = {
		[1391] = "",
		[1392] = "",
		[1393] = "",
		[1402] = "",
		[1404] = "",
		[3524] = "",
		[3561] = "",
		[3562] = "",
		[3563] = "",
	},
	[1404] = {
		[1392] = "",
		[1393] = "",
		[1394] = "",
		[1403] = "",
		[1405] = "",
		[3560] = "",
		[3561] = "",
		[3562] = "",
	},
	[1405] = {
		[1393] = "",
		[1394] = "",
		[1395] = "",
		[1404] = "",
		[1406] = "",
		[3559] = "",
		[3560] = "",
		[3561] = "",
	},
	[1406] = {
		[1394] = "",
		[1395] = "",
		[1396] = "",
		[1405] = "",
		[1407] = "",
		[3558] = "",
		[3559] = "",
		[3560] = "",
	},
	[1407] = {
		[1395] = "",
		[1396] = "",
		[1397] = "",
		[1406] = "",
		[1408] = "",
		[3558] = "",
		[3559] = "",
	},
	[1408] = {
		[1396] = "",
		[1397] = "",
		[1398] = "",
		[1407] = "",
		[1409] = "",
		[3556] = "",
		[3558] = "",
	},
	[1409] = {
		[1397] = "",
		[1398] = "",
		[1399] = "",
		[1408] = "",
		[1410] = "",
		[3557] = "",
		[3566] = "",
	},
	[1410] = {
		[1398] = "",
		[1399] = "",
		[1409] = "",
		[3554] = "",
		[3555] = "",
		[3565] = "",
	},
	[1411] = {
		[1412] = "",
		[1419] = "",
		[1420] = "",
	},
	[1412] = {
		[1411] = "",
		[1413] = "",
		[1419] = "",
		[1420] = "",
		[1421] = "",
	},
	[1413] = {
		[1412] = "",
		[1414] = "",
		[1420] = "",
		[1421] = "",
		[1422] = "",
	},
	[1414] = {
		[1413] = "",
		[1415] = "",
		[1421] = "",
		[1422] = "",
		[1423] = "",
	},
	[1415] = {
		[1414] = "",
		[1416] = "",
		[1422] = "",
		[1423] = "",
		[1424] = "",
	},
	[1416] = {
		[1415] = "",
		[1417] = "",
		[1423] = "",
		[1424] = "",
		[1425] = "",
	},
	[1417] = {
		[1416] = "",
		[1418] = "",
		[1424] = "",
		[1425] = "",
		[1426] = "",
	},
	[1418] = {
		[1323] = "",
		[1417] = "",
		[1425] = "",
		[1426] = "",
	},
	[1419] = {
		[1411] = "",
		[1412] = "",
		[1420] = "",
		[1427] = "",
		[1428] = "",
	},
	[1420] = {
		[1411] = "",
		[1412] = "",
		[1413] = "",
		[1419] = "",
		[1421] = "",
		[1427] = "",
		[1428] = "",
		[1429] = "",
	},
	[1421] = {
		[1412] = "",
		[1413] = "",
		[1414] = "",
		[1420] = "",
		[1422] = "",
		[1428] = "",
		[1429] = "",
		[1430] = "",
	},
	[1422] = {
		[1413] = "",
		[1414] = "",
		[1415] = "",
		[1421] = "",
		[1423] = "",
		[1429] = "",
		[1430] = "",
		[1431] = "",
	},
	[1423] = {
		[1414] = "",
		[1415] = "",
		[1416] = "",
		[1422] = "",
		[1424] = "",
		[1430] = "",
		[1431] = "",
		[1432] = "",
	},
	[1424] = {
		[1415] = "",
		[1416] = "",
		[1417] = "",
		[1423] = "",
		[1425] = "",
		[1431] = "",
		[1432] = "",
		[1433] = "",
	},
	[1425] = {
		[1416] = "",
		[1417] = "",
		[1418] = "",
		[1424] = "",
		[1426] = "",
		[1432] = "",
		[1433] = "",
		[1434] = "",
	},
	[1426] = {
		[1323] = "",
		[1334] = "",
		[1417] = "",
		[1418] = "",
		[1425] = "",
		[1433] = "",
		[1434] = "",
	},
	[1427] = {
		[1419] = "",
		[1420] = "",
		[1428] = "",
		[1435] = "",
	},
	[1428] = {
		[1419] = "",
		[1420] = "",
		[1421] = "",
		[1427] = "",
		[1429] = "",
		[1435] = "",
		[1437] = "",
	},
	[1429] = {
		[1420] = "",
		[1421] = "",
		[1422] = "",
		[1428] = "",
		[1430] = "",
		[1437] = "",
		[1438] = "",
	},
	[1430] = {
		[1421] = "",
		[1422] = "",
		[1423] = "",
		[1429] = "",
		[1431] = "",
		[1437] = "",
		[1438] = "",
		[1439] = "",
	},
	[1431] = {
		[1422] = "",
		[1423] = "",
		[1424] = "",
		[1430] = "",
		[1432] = "",
		[1438] = "",
		[1439] = "",
	},
	[1432] = {
		[1423] = "",
		[1424] = "",
		[1425] = "",
		[1431] = "",
		[1433] = "",
		[1439] = "",
	},
	[1433] = {
		[1424] = "",
		[1425] = "",
		[1426] = "",
		[1432] = "",
		[1434] = "",
		[1442] = "",
	},
	[1434] = {
		[1323] = "",
		[1334] = "",
		[1345] = "",
		[1425] = "",
		[1426] = "",
		[1433] = "",
		[1442] = "",
	},
	[1435] = {
		[1427] = "",
		[1428] = "",
		[1443] = "",
		[1444] = "",
	},
	[1437] = {
		[1428] = "",
		[1429] = "",
		[1430] = "",
		[1438] = "",
		[1444] = "",
		[1445] = "",
		[3606] = "",
	},
	[1438] = {
		[1429] = "",
		[1430] = "",
		[1431] = "",
		[1437] = "",
		[1439] = "",
		[1445] = "",
		[3606] = "",
	},
	[1439] = {
		[1430] = "",
		[1431] = "",
		[1432] = "",
		[1438] = "",
		[1448] = "",
		[3606] = "",
	},
	[1442] = {
		[1334] = "",
		[1345] = "",
		[1356] = "",
		[1433] = "",
		[1434] = "",
		[1449] = "",
		[1450] = "",
	},
	[1443] = {
		[1435] = "",
		[1444] = "",
		[1451] = "",
		[1452] = "",
	},
	[1444] = {
		[1435] = "",
		[1437] = "",
		[1443] = "",
		[1445] = "",
		[1451] = "",
		[1452] = "",
		[1453] = "",
	},
	[1445] = {
		[1437] = "",
		[1438] = "",
		[1444] = "",
		[1452] = "",
		[1453] = "",
		[3606] = "",
	},
	[1448] = {
		[1439] = "",
		[1449] = "",
		[1456] = "",
		[1457] = "",
		[3606] = "",
	},
	[1449] = {
		[1442] = "",
		[1448] = "",
		[1450] = "",
		[1456] = "",
		[1457] = "",
		[1458] = "",
	},
	[1450] = {
		[1345] = "",
		[1356] = "",
		[1367] = "",
		[1442] = "",
		[1449] = "",
		[1457] = "",
		[1458] = "",
	},
	[1451] = {
		[1443] = "",
		[1444] = "",
		[1452] = "",
		[1459] = "",
		[1460] = "",
	},
	[1452] = {
		[1443] = "",
		[1444] = "",
		[1445] = "",
		[1451] = "",
		[1453] = "",
		[1459] = "",
		[1460] = "",
		[1461] = "",
	},
	[1453] = {
		[1444] = "",
		[1445] = "",
		[1452] = "",
		[1460] = "",
		[1461] = "",
		[1462] = "",
		[3606] = "",
	},
	[1456] = {
		[1448] = "",
		[1449] = "",
		[1457] = "",
		[1463] = "",
		[1464] = "",
		[1465] = "",
		[3606] = "",
	},
	[1457] = {
		[1448] = "",
		[1449] = "",
		[1450] = "",
		[1456] = "",
		[1458] = "",
		[1464] = "",
		[1465] = "",
		[1466] = "",
	},
	[1458] = {
		[1356] = "",
		[1367] = "",
		[1378] = "",
		[1449] = "",
		[1450] = "",
		[1457] = "",
		[1465] = "",
		[1466] = "",
	},
	[1459] = {
		[1451] = "",
		[1452] = "",
		[1460] = "",
		[1467] = "",
		[1468] = "",
	},
	[1460] = {
		[1451] = "",
		[1452] = "",
		[1453] = "",
		[1459] = "",
		[1461] = "",
		[1467] = "",
		[1468] = "",
		[1469] = "",
	},
	[1461] = {
		[1452] = "",
		[1453] = "",
		[1460] = "",
		[1462] = "",
		[1468] = "",
		[1469] = "",
		[1470] = "",
		[3606] = "",
	},
	[1462] = {
		[1453] = "",
		[1461] = "",
		[1463] = "",
		[1469] = "",
		[1470] = "",
		[1471] = "",
		[3606] = "",
	},
	[1463] = {
		[1456] = "",
		[1462] = "",
		[1464] = "",
		[1470] = "",
		[1471] = "",
		[1472] = "",
		[3606] = "",
	},
	[1464] = {
		[1456] = "",
		[1457] = "",
		[1463] = "",
		[1465] = "",
		[1471] = "",
		[1472] = "",
		[1473] = "",
		[3606] = "",
	},
	[1465] = {
		[1456] = "",
		[1457] = "",
		[1458] = "",
		[1464] = "",
		[1466] = "",
		[1472] = "",
		[1473] = "",
		[1474] = "",
	},
	[1466] = {
		[1367] = "",
		[1378] = "",
		[1389] = "",
		[1457] = "",
		[1458] = "",
		[1465] = "",
		[1473] = "",
		[1474] = "",
	},
	[1467] = {
		[1459] = "",
		[1460] = "",
		[1468] = "",
		[1475] = "",
		[1476] = "",
	},
	[1468] = {
		[1459] = "",
		[1460] = "",
		[1461] = "",
		[1467] = "",
		[1469] = "",
		[1475] = "",
		[1476] = "",
		[1477] = "",
	},
	[1469] = {
		[1460] = "",
		[1461] = "",
		[1462] = "",
		[1468] = "",
		[1470] = "",
		[1476] = "",
		[1477] = "",
		[1478] = "",
	},
	[1470] = {
		[1461] = "",
		[1462] = "",
		[1463] = "",
		[1469] = "",
		[1471] = "",
		[1477] = "",
		[1478] = "",
		[1479] = "",
	},
	[1471] = {
		[1462] = "",
		[1463] = "",
		[1464] = "",
		[1470] = "",
		[1472] = "",
		[1478] = "",
		[1479] = "",
		[1480] = "",
	},
	[1472] = {
		[1463] = "",
		[1464] = "",
		[1465] = "",
		[1471] = "",
		[1473] = "",
		[1479] = "",
		[1480] = "",
		[1481] = "",
	},
	[1473] = {
		[1464] = "",
		[1465] = "",
		[1466] = "",
		[1472] = "",
		[1474] = "",
		[1480] = "",
		[1481] = "",
		[1482] = "",
	},
	[1474] = {
		[1378] = "",
		[1389] = "",
		[1400] = "",
		[1465] = "",
		[1466] = "",
		[1473] = "",
		[1481] = "",
		[1482] = "",
	},
	[1475] = {
		[1467] = "",
		[1468] = "",
		[1476] = "",
		[3472] = "",
		[3631] = "",
		[3632] = "",
	},
	[1476] = {
		[1467] = "",
		[1468] = "",
		[1469] = "",
		[1475] = "",
		[1477] = "",
		[2103] = "",
		[3472] = "",
	},
	[1477] = {
		[1468] = "",
		[1469] = "",
		[1470] = "",
		[1476] = "",
		[1478] = "",
		[2103] = "",
		[2105] = "",
		[2106] = "",
		[3468] = "",
		[3472] = "",
	},
	[1478] = {
		[1469] = "",
		[1470] = "",
		[1471] = "",
		[1477] = "",
		[1479] = "",
		[2103] = "",
		[2105] = "",
		[2106] = "",
		[2107] = "",
		[3468] = "",
		[3472] = "",
	},
	[1479] = {
		[1470] = "",
		[1471] = "",
		[1472] = "",
		[1478] = "",
		[1480] = "",
		[2103] = "",
		[2105] = "",
		[2106] = "",
		[2107] = "",
		[2148] = "",
		[2149] = "",
		[3468] = "",
		[3472] = "",
	},
	[1480] = {
		[1471] = "",
		[1472] = "",
		[1473] = "",
		[1479] = "",
		[1481] = "",
		[2106] = "",
		[2148] = "",
		[2149] = "",
		[2153] = "",
		[2158] = "",
		[3468] = "",
	},
	[1481] = {
		[1472] = "",
		[1473] = "",
		[1474] = "",
		[1480] = "",
		[1482] = "",
		[2107] = "",
		[2152] = "",
		[2153] = "",
		[2154] = "",
		[2156] = "",
		[2158] = "",
	},
	[1482] = {
		[1389] = "",
		[1400] = "",
		[1473] = "",
		[1474] = "",
		[1481] = "",
		[2107] = "",
		[2153] = "",
		[2154] = "",
		[2155] = "",
		[2156] = "",
		[2158] = "",
		[2159] = "",
	},
	[1483] = {
		[1484] = "",
		[1486] = "",
		[1487] = "",
	},
	[1484] = {
		[400] = "",
		[1483] = "",
		[1485] = "",
		[1486] = "",
		[1487] = "",
		[1488] = "",
	},
	[1485] = {
		[400] = "",
		[401] = "",
		[412] = "",
		[1484] = "",
		[1487] = "",
		[1488] = "",
	},
	[1486] = {
		[1483] = "",
		[1484] = "",
		[1487] = "",
		[1489] = "",
		[1490] = "",
	},
	[1487] = {
		[1483] = "",
		[1484] = "",
		[1485] = "",
		[1486] = "",
		[1488] = "",
		[1489] = "",
		[1490] = "",
		[1491] = "",
	},
	[1488] = {
		[400] = "",
		[412] = "",
		[424] = "",
		[1484] = "",
		[1485] = "",
		[1487] = "",
		[1490] = "",
		[1491] = "",
	},
	[1489] = {
		[1486] = "",
		[1487] = "",
		[1490] = "",
		[1492] = "",
		[1493] = "",
	},
	[1490] = {
		[1486] = "",
		[1487] = "",
		[1488] = "",
		[1489] = "",
		[1491] = "",
		[1492] = "",
		[1493] = "",
		[1494] = "",
	},
	[1491] = {
		[412] = "",
		[424] = "",
		[436] = "",
		[1487] = "",
		[1488] = "",
		[1490] = "",
		[1493] = "",
		[1494] = "",
	},
	[1492] = {
		[1489] = "",
		[1490] = "",
		[1493] = "",
		[1495] = "",
		[1496] = "",
	},
	[1493] = {
		[1489] = "",
		[1490] = "",
		[1491] = "",
		[1492] = "",
		[1494] = "",
		[1495] = "",
		[1496] = "",
		[1497] = "",
	},
	[1494] = {
		[424] = "",
		[436] = "",
		[448] = "",
		[1490] = "",
		[1491] = "",
		[1493] = "",
		[1496] = "",
		[1497] = "",
	},
	[1495] = {
		[1492] = "",
		[1493] = "",
		[1496] = "",
		[1498] = "",
		[1499] = "",
	},
	[1496] = {
		[1492] = "",
		[1493] = "",
		[1494] = "",
		[1495] = "",
		[1497] = "",
		[1498] = "",
		[1499] = "",
		[1500] = "",
	},
	[1497] = {
		[436] = "",
		[448] = "",
		[460] = "",
		[1493] = "",
		[1494] = "",
		[1496] = "",
		[1499] = "",
		[1500] = "",
	},
	[1498] = {
		[1495] = "",
		[1496] = "",
		[1499] = "",
		[1501] = "",
		[1502] = "",
	},
	[1499] = {
		[1495] = "",
		[1496] = "",
		[1497] = "",
		[1498] = "",
		[1500] = "",
		[1501] = "",
		[1502] = "",
		[1503] = "",
	},
	[1500] = {
		[448] = "",
		[460] = "",
		[472] = "",
		[1496] = "",
		[1497] = "",
		[1499] = "",
		[1502] = "",
		[1503] = "",
	},
	[1501] = {
		[1498] = "",
		[1499] = "",
		[1502] = "",
		[1504] = "",
		[1505] = "",
	},
	[1502] = {
		[1498] = "",
		[1499] = "",
		[1500] = "",
		[1501] = "",
		[1503] = "",
		[1504] = "",
		[1505] = "",
		[1506] = "",
	},
	[1503] = {
		[460] = "",
		[472] = "",
		[484] = "",
		[1499] = "",
		[1500] = "",
		[1502] = "",
		[1505] = "",
		[1506] = "",
	},
	[1504] = {
		[1501] = "",
		[1502] = "",
		[1505] = "",
		[1507] = "",
		[1508] = "",
	},
	[1505] = {
		[1501] = "",
		[1502] = "",
		[1503] = "",
		[1504] = "",
		[1506] = "",
		[1507] = "",
		[1508] = "",
		[1509] = "",
	},
	[1506] = {
		[472] = "",
		[484] = "",
		[496] = "",
		[1502] = "",
		[1503] = "",
		[1505] = "",
		[1508] = "",
		[1509] = "",
	},
	[1507] = {
		[1504] = "",
		[1505] = "",
		[1508] = "",
		[1510] = "",
		[1511] = "",
	},
	[1508] = {
		[1504] = "",
		[1505] = "",
		[1506] = "",
		[1507] = "",
		[1509] = "",
		[1510] = "",
		[1511] = "",
		[1512] = "",
	},
	[1509] = {
		[484] = "",
		[496] = "",
		[1505] = "",
		[1506] = "",
		[1508] = "",
		[1511] = "",
		[1512] = "",
	},
	[1510] = {
		[1507] = "",
		[1508] = "",
		[1511] = "",
		[1513] = "",
		[1514] = "",
	},
	[1511] = {
		[1507] = "",
		[1508] = "",
		[1509] = "",
		[1510] = "",
		[1512] = "",
		[1513] = "",
		[1514] = "",
		[1515] = "",
	},
	[1512] = {
		[496] = "",
		[520] = "",
		[1508] = "",
		[1509] = "",
		[1511] = "",
		[1514] = "",
		[1515] = "",
	},
	[1513] = {
		[1510] = "",
		[1511] = "",
		[1514] = "",
	},
	[1514] = {
		[520] = "",
		[1510] = "",
		[1511] = "",
		[1512] = "",
		[1513] = "",
		[1515] = "",
		[3167] = "",
	},
	[1515] = {
		[520] = "",
		[532] = "",
		[1511] = "",
		[1512] = "",
		[1514] = "",
		[3167] = "",
	},
	[1517] = {
		[1518] = "",
		[1526] = "",
		[1527] = "",
		[1528] = "",
	},
	[1518] = {
		[1517] = "",
		[1519] = "",
		[1527] = "",
		[1528] = "",
		[1529] = "",
	},
	[1519] = {
		[1518] = "",
		[1520] = "",
		[1528] = "",
		[1529] = "",
		[1530] = "",
	},
	[1520] = {
		[1519] = "",
		[1521] = "",
		[1529] = "",
		[1530] = "",
		[1531] = "",
		[3193] = "",
		[3194] = "",
	},
	[1521] = {
		[1520] = "",
		[1522] = "",
		[1530] = "",
		[1531] = "",
		[1532] = "",
		[3193] = "",
		[3194] = "",
	},
	[1522] = {
		[1521] = "",
		[1523] = "",
		[1531] = "",
		[1532] = "",
		[1533] = "",
	},
	[1523] = {
		[1522] = "",
		[1532] = "",
		[1533] = "",
		[1534] = "",
	},
	[1526] = {
		[1517] = "",
		[1527] = "",
		[1536] = "",
		[1537] = "",
	},
	[1527] = {
		[1517] = "",
		[1518] = "",
		[1526] = "",
		[1528] = "",
		[1536] = "",
		[1537] = "",
		[1538] = "",
	},
	[1528] = {
		[1517] = "",
		[1518] = "",
		[1519] = "",
		[1527] = "",
		[1529] = "",
		[1537] = "",
		[1538] = "",
		[1539] = "",
	},
	[1529] = {
		[1518] = "",
		[1519] = "",
		[1520] = "",
		[1528] = "",
		[1530] = "",
		[1538] = "",
		[1539] = "",
		[1540] = "",
	},
	[1530] = {
		[1519] = "",
		[1520] = "",
		[1521] = "",
		[1529] = "",
		[1531] = "",
		[1539] = "",
		[1540] = "",
		[1541] = "",
	},
	[1531] = {
		[1520] = "",
		[1521] = "",
		[1522] = "",
		[1530] = "",
		[1532] = "",
		[1540] = "",
		[1541] = "",
		[1542] = "",
	},
	[1532] = {
		[1521] = "",
		[1522] = "",
		[1523] = "",
		[1531] = "",
		[1533] = "",
		[1541] = "",
		[1542] = "",
		[1543] = "",
	},
	[1533] = {
		[1522] = "",
		[1523] = "",
		[1532] = "",
		[1534] = "",
		[1542] = "",
		[1543] = "",
		[1544] = "",
	},
	[1534] = {
		[1523] = "",
		[1533] = "",
		[1543] = "",
		[1544] = "",
		[1545] = "",
	},
	[1536] = {
		[1526] = "",
		[1527] = "",
		[1537] = "",
		[1546] = "",
		[1547] = "",
	},
	[1537] = {
		[1526] = "",
		[1527] = "",
		[1528] = "",
		[1536] = "",
		[1538] = "",
		[1546] = "",
		[1547] = "",
		[1548] = "",
	},
	[1538] = {
		[1527] = "",
		[1528] = "",
		[1529] = "",
		[1537] = "",
		[1539] = "",
		[1547] = "",
		[1548] = "",
		[1549] = "",
	},
	[1539] = {
		[1528] = "",
		[1529] = "",
		[1530] = "",
		[1538] = "",
		[1540] = "",
		[1548] = "",
		[1549] = "",
		[1550] = "",
	},
	[1540] = {
		[1529] = "",
		[1530] = "",
		[1531] = "",
		[1539] = "",
		[1541] = "",
		[1549] = "",
		[1550] = "",
		[1551] = "",
	},
	[1541] = {
		[1530] = "",
		[1531] = "",
		[1532] = "",
		[1540] = "",
		[1542] = "",
		[1550] = "",
		[1551] = "",
		[1552] = "",
	},
	[1542] = {
		[1531] = "",
		[1532] = "",
		[1533] = "",
		[1541] = "",
		[1543] = "",
		[1551] = "",
		[1552] = "",
		[1553] = "",
	},
	[1543] = {
		[1532] = "",
		[1533] = "",
		[1534] = "",
		[1542] = "",
		[1544] = "",
		[1552] = "",
		[1553] = "",
		[1554] = "",
	},
	[1544] = {
		[1533] = "",
		[1534] = "",
		[1543] = "",
		[1545] = "",
		[1553] = "",
		[1554] = "",
		[1555] = "",
	},
	[1545] = {
		[1534] = "",
		[1544] = "",
		[1554] = "",
		[1555] = "",
	},
	[1546] = {
		[1536] = "",
		[1537] = "",
		[1547] = "",
		[1556] = "",
		[1557] = "",
	},
	[1547] = {
		[1536] = "",
		[1537] = "",
		[1538] = "",
		[1546] = "",
		[1548] = "",
		[1556] = "",
		[1557] = "",
		[1558] = "",
	},
	[1548] = {
		[1537] = "",
		[1538] = "",
		[1539] = "",
		[1547] = "",
		[1549] = "",
		[1557] = "",
		[1558] = "",
		[1559] = "",
	},
	[1549] = {
		[1538] = "",
		[1539] = "",
		[1540] = "",
		[1548] = "",
		[1550] = "",
		[1558] = "",
		[1559] = "",
		[1560] = "",
	},
	[1550] = {
		[1539] = "",
		[1540] = "",
		[1541] = "",
		[1549] = "",
		[1551] = "",
		[1559] = "",
		[1560] = "",
		[1561] = "",
	},
	[1551] = {
		[1540] = "",
		[1541] = "",
		[1542] = "",
		[1550] = "",
		[1552] = "",
		[1560] = "",
		[1561] = "",
		[1562] = "",
	},
	[1552] = {
		[1541] = "",
		[1542] = "",
		[1543] = "",
		[1551] = "",
		[1553] = "",
		[1561] = "",
		[1562] = "",
		[1563] = "",
	},
	[1553] = {
		[1542] = "",
		[1543] = "",
		[1544] = "",
		[1552] = "",
		[1554] = "",
		[1562] = "",
		[1563] = "",
		[1564] = "",
	},
	[1554] = {
		[1543] = "",
		[1544] = "",
		[1545] = "",
		[1553] = "",
		[1555] = "",
		[1563] = "",
		[1564] = "",
		[1565] = "",
	},
	[1555] = {
		[1544] = "",
		[1545] = "",
		[1554] = "",
		[1564] = "",
		[1565] = "",
	},
	[1556] = {
		[410] = "",
		[411] = "",
		[423] = "",
		[1546] = "",
		[1547] = "",
		[1557] = "",
		[3195] = "",
	},
	[1557] = {
		[411] = "",
		[1546] = "",
		[1547] = "",
		[1548] = "",
		[1556] = "",
		[1558] = "",
		[3195] = "",
	},
	[1558] = {
		[1547] = "",
		[1548] = "",
		[1549] = "",
		[1557] = "",
		[1559] = "",
	},
	[1559] = {
		[1548] = "",
		[1549] = "",
		[1550] = "",
		[1558] = "",
		[1560] = "",
	},
	[1560] = {
		[1549] = "",
		[1550] = "",
		[1551] = "",
		[1559] = "",
		[1561] = "",
	},
	[1561] = {
		[1550] = "",
		[1551] = "",
		[1552] = "",
		[1560] = "",
		[1562] = "",
	},
	[1562] = {
		[1551] = "",
		[1552] = "",
		[1553] = "",
		[1561] = "",
		[1563] = "",
	},
	[1563] = {
		[1552] = "",
		[1553] = "",
		[1554] = "",
		[1562] = "",
		[1564] = "",
	},
	[1564] = {
		[1553] = "",
		[1554] = "",
		[1555] = "",
		[1563] = "",
		[1565] = "",
	},
	[1565] = {
		[1554] = "",
		[1555] = "",
		[1564] = "",
	},
	[1566] = {
		[1567] = "",
		[1569] = "",
		[1570] = "",
	},
	[1567] = {
		[1566] = "",
		[1568] = "",
		[1569] = "",
		[1570] = "",
		[1571] = "",
	},
	[1568] = {
		[1567] = "",
		[1570] = "",
		[1571] = "",
	},
	[1569] = {
		[1566] = "",
		[1567] = "",
		[1570] = "",
		[1573] = "",
		[3145] = "",
	},
	[1570] = {
		[1566] = "",
		[1567] = "",
		[1568] = "",
		[1569] = "",
		[1571] = "",
		[1573] = "",
		[1574] = "",
	},
	[1571] = {
		[1567] = "",
		[1568] = "",
		[1570] = "",
		[1573] = "",
		[1574] = "",
	},
	[1573] = {
		[1569] = "",
		[1570] = "",
		[1571] = "",
		[1574] = "",
		[1576] = "",
		[1577] = "",
		[3145] = "",
	},
	[1574] = {
		[1570] = "",
		[1571] = "",
		[1573] = "",
		[1576] = "",
		[1577] = "",
	},
	[1576] = {
		[1573] = "",
		[1574] = "",
		[1577] = "",
		[1580] = "",
		[3145] = "",
		[3146] = "",
		[3149] = "Jump",
	},
	[1577] = {
		[1573] = "",
		[1574] = "",
		[1576] = "",
		[1580] = "",
	},
	[1580] = {
		[1576] = "",
		[1577] = "",
		[1583] = "",
		[3146] = "",
	},
	[1583] = {
		[1580] = "",
		[1585] = "",
		[1586] = "",
		[3144] = "",
		[3146] = "",
		[3151] = "Jump",
	},
	[1585] = {
		[1583] = "",
		[1586] = "",
		[1587] = "",
		[1588] = "",
		[1589] = "",
		[3143] = "",
		[3144] = "",
	},
	[1586] = {
		[410] = "",
		[1583] = "",
		[1585] = "",
		[1588] = "",
		[1589] = "",
	},
	[1587] = {
		[407] = "",
		[408] = "",
		[409] = "",
		[1585] = "",
		[1588] = "",
		[3143] = "",
	},
	[1588] = {
		[408] = "",
		[409] = "",
		[410] = "",
		[1585] = "",
		[1586] = "",
		[1587] = "",
		[1589] = "",
	},
	[1589] = {
		[409] = "",
		[410] = "",
		[411] = "",
		[1585] = "",
		[1586] = "",
		[1588] = "",
	},
	[1590] = {
		[1591] = "",
		[1592] = "",
		[1593] = "",
	},
	[1591] = {
		[1566] = "",
		[1590] = "",
		[1592] = "",
		[1593] = "",
	},
	[1592] = {
		[1590] = "",
		[1591] = "",
		[1593] = "",
		[1594] = "",
		[1595] = "",
	},
	[1593] = {
		[1569] = "",
		[1590] = "",
		[1591] = "",
		[1592] = "",
		[1594] = "",
		[1595] = "",
	},
	[1594] = {
		[1592] = "",
		[1593] = "",
		[1595] = "",
		[1596] = "",
		[1597] = "",
	},
	[1595] = {
		[1592] = "",
		[1593] = "",
		[1594] = "",
		[1596] = "",
		[1597] = "",
	},
	[1596] = {
		[1594] = "",
		[1595] = "",
		[1597] = "",
		[1598] = "",
		[1599] = "",
	},
	[1597] = {
		[1594] = "",
		[1595] = "",
		[1596] = "",
		[1598] = "",
		[1599] = "",
		[3150] = "",
	},
	[1598] = {
		[1596] = "",
		[1597] = "",
		[1599] = "",
		[1600] = "",
		[1601] = "",
	},
	[1599] = {
		[1596] = "",
		[1597] = "",
		[1598] = "",
		[1600] = "",
		[1601] = "",
		[3149] = "",
	},
	[1600] = {
		[1598] = "",
		[1599] = "",
		[1601] = "",
		[1602] = "",
		[1603] = "",
		[1614] = "",
	},
	[1601] = {
		[1598] = "",
		[1599] = "",
		[1600] = "",
		[1602] = "",
		[1603] = "",
		[3148] = "",
	},
	[1602] = {
		[1600] = "",
		[1601] = "",
		[1603] = "",
		[1604] = "",
		[1605] = "",
		[1613] = "",
		[1614] = "",
		[1623] = "",
		[3147] = "",
	},
	[1603] = {
		[1600] = "",
		[1601] = "",
		[1602] = "",
		[1604] = "",
		[1605] = "",
		[1614] = "",
	},
	[1604] = {
		[406] = "",
		[407] = "",
		[1602] = "",
		[1603] = "",
		[1605] = "",
		[1614] = "",
		[1622] = "",
		[1623] = "",
	},
	[1605] = {
		[407] = "",
		[408] = "",
		[1587] = "",
		[1602] = "",
		[1603] = "",
		[1604] = "",
		[1623] = "",
	},
	[1606] = {
		[1607] = "",
		[1615] = "",
		[1616] = "",
		[3157] = "",
		[3158] = "",
	},
	[1607] = {
		[1606] = "",
		[1608] = "",
		[1615] = "",
		[1616] = "",
		[1617] = "",
		[3157] = "",
		[3158] = "",
	},
	[1608] = {
		[1607] = "",
		[1609] = "",
		[1616] = "",
		[1617] = "",
		[1618] = "",
		[3152] = "",
		[3154] = "",
		[3157] = "",
		[3158] = "",
	},
	[1609] = {
		[1608] = "",
		[1610] = "",
		[1617] = "",
		[1618] = "",
		[1619] = "",
		[3152] = "",
		[3154] = "",
		[3155] = "",
		[3158] = "",
	},
	[1610] = {
		[1609] = "",
		[1611] = "",
		[1618] = "",
		[1619] = "",
		[1620] = "",
	},
	[1611] = {
		[1610] = "",
		[1612] = "",
		[1619] = "",
		[1620] = "",
		[1621] = "",
	},
	[1612] = {
		[1611] = "",
		[1613] = "",
		[1620] = "",
		[1621] = "",
		[1622] = "",
	},
	[1613] = {
		[1602] = "",
		[1612] = "",
		[1614] = "",
		[1621] = "",
		[1622] = "",
		[1623] = "",
	},
	[1614] = {
		[1600] = "",
		[1602] = "",
		[1603] = "",
		[1604] = "",
		[1613] = "",
		[1622] = "",
		[1623] = "",
	},
	[1615] = {
		[1483] = "",
		[1484] = "",
		[1606] = "",
		[1607] = "",
		[1616] = "",
	},
	[1616] = {
		[1484] = "",
		[1485] = "",
		[1606] = "",
		[1607] = "",
		[1608] = "",
		[1615] = "",
		[1617] = "",
	},
	[1617] = {
		[400] = "",
		[1485] = "",
		[1607] = "",
		[1608] = "",
		[1609] = "",
		[1616] = "",
		[1618] = "",
	},
	[1618] = {
		[400] = "",
		[401] = "",
		[1608] = "",
		[1609] = "",
		[1610] = "",
		[1617] = "",
		[1619] = "",
	},
	[1619] = {
		[401] = "",
		[402] = "",
		[1609] = "",
		[1610] = "",
		[1611] = "",
		[1618] = "",
		[1620] = "",
	},
	[1620] = {
		[402] = "",
		[403] = "",
		[1610] = "",
		[1611] = "",
		[1612] = "",
		[1619] = "",
		[1621] = "",
	},
	[1621] = {
		[403] = "",
		[404] = "",
		[1611] = "",
		[1612] = "",
		[1613] = "",
		[1620] = "",
		[1622] = "",
	},
	[1622] = {
		[404] = "",
		[405] = "",
		[1604] = "",
		[1612] = "",
		[1613] = "",
		[1614] = "",
		[1621] = "",
		[1623] = "",
	},
	[1623] = {
		[405] = "",
		[406] = "",
		[1602] = "",
		[1604] = "",
		[1605] = "",
		[1613] = "",
		[1614] = "",
		[1622] = "",
	},
	[1624] = {
		[1625] = "",
		[1628] = "",
		[1629] = "",
	},
	[1625] = {
		[1624] = "",
		[1626] = "",
		[1628] = "",
		[1629] = "",
		[1630] = "",
	},
	[1626] = {
		[1625] = "",
		[1627] = "",
		[1629] = "",
		[1630] = "",
		[1631] = "",
	},
	[1627] = {
		[1626] = "",
		[1630] = "",
		[1631] = "",
		[1636] = "Jump",
		[1641] = "",
	},
	[1628] = {
		[1624] = "",
		[1625] = "",
		[1629] = "",
		[1632] = "",
		[1633] = "",
	},
	[1629] = {
		[1624] = "",
		[1625] = "",
		[1626] = "",
		[1628] = "",
		[1630] = "",
		[1632] = "",
		[1633] = "",
		[1634] = "",
	},
	[1630] = {
		[1625] = "",
		[1626] = "",
		[1627] = "",
		[1629] = "",
		[1631] = "",
		[1633] = "",
		[1634] = "",
		[1635] = "",
	},
	[1631] = {
		[1626] = "",
		[1627] = "",
		[1630] = "",
		[1634] = "",
		[1635] = "",
		[1636] = "",
		[1641] = "Jump",
		[1646] = "",
	},
	[1632] = {
		[1628] = "",
		[1629] = "",
		[1633] = "",
		[3159] = "",
		[3160] = "",
		[3163] = "",
	},
	[1633] = {
		[1628] = "",
		[1629] = "",
		[1630] = "",
		[1632] = "",
		[1634] = "",
		[3163] = "",
	},
	[1634] = {
		[1629] = "",
		[1630] = "",
		[1631] = "",
		[1633] = "",
		[1635] = "",
		[3155] = "",
		[3163] = "",
		[3164] = "",
	},
	[1635] = {
		[1630] = "",
		[1631] = "",
		[1634] = "",
		[1641] = "",
		[1646] = "Jump",
		[1651] = "",
		[3164] = "",
	},
	[1636] = {
		[1627] = "",
		[1631] = "",
		[1637] = "",
		[1641] = "",
	},
	[1637] = {
		[1636] = "",
		[1638] = "",
		[1641] = "",
	},
	[1638] = {
		[1637] = "",
		[1639] = "",
		[1644] = "",
	},
	[1639] = {
		[1638] = "",
		[1640] = "",
		[1644] = "",
		[1645] = "",
	},
	[1640] = {
		[1590] = "",
		[1592] = "",
		[1639] = "",
		[1644] = "",
		[1645] = "",
	},
	[1641] = {
		[1627] = "",
		[1631] = "",
		[1635] = "",
		[1636] = "",
		[1637] = "",
		[1646] = "",
	},
	[1644] = {
		[1638] = "",
		[1639] = "",
		[1640] = "",
		[1645] = "",
		[1649] = "",
		[1650] = "",
	},
	[1645] = {
		[1592] = "",
		[1594] = "",
		[1639] = "",
		[1640] = "",
		[1644] = "",
		[1649] = "",
		[1650] = "",
	},
	[1646] = {
		[1631] = "",
		[1635] = "",
		[1641] = "",
		[1651] = "",
		[1652] = "",
		[3165] = "",
	},
	[1649] = {
		[1644] = "",
		[1645] = "",
		[1650] = "",
		[1655] = "",
	},
	[1650] = {
		[1594] = "",
		[1596] = "",
		[1644] = "",
		[1645] = "",
		[1649] = "",
		[1655] = "",
	},
	[1651] = {
		[1635] = "",
		[1646] = "",
		[1652] = "",
		[1656] = "",
		[1657] = "",
		[3165] = "",
		[3166] = "",
	},
	[1652] = {
		[1646] = "",
		[1651] = "",
		[1656] = "",
		[1657] = "",
		[1658] = "",
	},
	[1655] = {
		[1596] = "",
		[1598] = "",
		[1649] = "",
		[1650] = "",
		[1659] = "",
		[1660] = "",
	},
	[1656] = {
		[1651] = "",
		[1652] = "",
		[1657] = "",
		[1661] = "",
		[1662] = "",
		[3165] = "",
		[3166] = "",
	},
	[1657] = {
		[1651] = "",
		[1652] = "",
		[1656] = "",
		[1658] = "",
		[1661] = "",
		[1662] = "",
		[1663] = "",
	},
	[1658] = {
		[1652] = "",
		[1657] = "",
		[1659] = "",
		[1662] = "",
		[1663] = "",
		[1664] = "",
	},
	[1659] = {
		[1655] = "",
		[1658] = "",
		[1660] = "",
		[1663] = "",
		[1664] = "",
		[1665] = "",
	},
	[1660] = {
		[1598] = "",
		[1600] = "",
		[1655] = "",
		[1659] = "",
		[1664] = "",
		[1665] = "",
	},
	[1661] = {
		[1610] = "",
		[1611] = "",
		[1656] = "",
		[1657] = "",
		[1662] = "",
		[3166] = "",
	},
	[1662] = {
		[1611] = "",
		[1612] = "",
		[1656] = "",
		[1657] = "",
		[1658] = "",
		[1661] = "",
		[1663] = "",
	},
	[1663] = {
		[1612] = "",
		[1613] = "",
		[1657] = "",
		[1658] = "",
		[1659] = "",
		[1662] = "",
		[1664] = "",
	},
	[1664] = {
		[1613] = "",
		[1614] = "",
		[1658] = "",
		[1659] = "",
		[1660] = "",
		[1663] = "",
		[1665] = "",
	},
	[1665] = {
		[1600] = "",
		[1602] = "",
		[1614] = "",
		[1659] = "",
		[1660] = "",
		[1664] = "",
	},
	[1667] = {
		[1668] = "",
		[1671] = "",
	},
	[1668] = {
		[1667] = "",
		[1669] = "",
	},
	[1669] = {
		[1668] = "",
		[1675] = "",
	},
	[1671] = {
		[1667] = "",
		[1676] = "",
	},
	[1675] = {
		[1669] = "",
		[1680] = "",
	},
	[1676] = {
		[1671] = "",
		[1681] = "",
		[1682] = "",
	},
	[1680] = {
		[1675] = "",
		[1684] = "",
		[1685] = "",
	},
	[1681] = {
		[1676] = "",
		[1682] = "",
		[1686] = "",
		[1687] = "",
	},
	[1682] = {
		[1676] = "",
		[1681] = "",
		[1683] = "",
		[1686] = "",
		[1687] = "",
		[1688] = "",
	},
	[1683] = {
		[1682] = "",
		[1684] = "",
		[1687] = "",
		[1688] = "",
		[1689] = "",
	},
	[1684] = {
		[1680] = "",
		[1683] = "",
		[1685] = "",
		[1688] = "",
		[1689] = "",
		[1690] = "",
	},
	[1685] = {
		[1680] = "",
		[1684] = "",
		[1689] = "",
		[1690] = "",
	},
	[1686] = {
		[1681] = "",
		[1682] = "",
		[1687] = "",
		[1691] = "",
		[1692] = "",
	},
	[1687] = {
		[1681] = "",
		[1682] = "",
		[1683] = "",
		[1686] = "",
		[1688] = "",
		[1691] = "",
		[1692] = "",
		[1693] = "",
	},
	[1688] = {
		[1682] = "",
		[1683] = "",
		[1684] = "",
		[1687] = "",
		[1689] = "",
		[1692] = "",
		[1693] = "",
		[1694] = "",
	},
	[1689] = {
		[1683] = "",
		[1684] = "",
		[1685] = "",
		[1688] = "",
		[1690] = "",
		[1693] = "",
		[1694] = "",
		[1695] = "",
	},
	[1690] = {
		[1684] = "",
		[1685] = "",
		[1689] = "",
		[1694] = "",
		[1695] = "",
	},
	[1691] = {
		[1686] = "",
		[1687] = "",
		[1692] = "",
		[3193] = "",
	},
	[1692] = {
		[1686] = "",
		[1687] = "",
		[1688] = "",
		[1691] = "",
		[1693] = "",
		[3193] = "",
		[3194] = "",
	},
	[1693] = {
		[1687] = "",
		[1688] = "",
		[1689] = "",
		[1692] = "",
		[1694] = "",
		[3193] = "",
		[3194] = "",
	},
	[1694] = {
		[1688] = "",
		[1689] = "",
		[1690] = "",
		[1693] = "",
		[1695] = "",
		[3194] = "",
	},
	[1695] = {
		[1689] = "",
		[1690] = "",
		[1694] = "",
		[3194] = "",
	},
	[1696] = {
		[1697] = "",
		[1703] = "",
		[1704] = "",
	},
	[1697] = {
		[1696] = "",
		[1698] = "",
		[1703] = "",
		[1704] = "",
		[1705] = "",
	},
	[1698] = {
		[1697] = "",
		[1699] = "",
		[1704] = "",
		[1705] = "",
		[1706] = "",
	},
	[1699] = {
		[1698] = "",
		[1700] = "",
		[1705] = "",
		[1706] = "",
		[1707] = "",
	},
	[1700] = {
		[1699] = "",
		[1701] = "",
		[1706] = "",
		[1707] = "",
		[1708] = "",
	},
	[1701] = {
		[1700] = "",
		[1702] = "",
		[1707] = "",
		[1708] = "",
		[1709] = "",
	},
	[1702] = {
		[1701] = "",
		[1708] = "",
		[1709] = "",
	},
	[1703] = {
		[1696] = "",
		[1697] = "",
		[1704] = "",
		[1710] = "",
		[1711] = "",
	},
	[1704] = {
		[1696] = "",
		[1697] = "",
		[1698] = "",
		[1703] = "",
		[1705] = "",
		[1710] = "",
		[1711] = "",
		[1712] = "",
	},
	[1705] = {
		[1697] = "",
		[1698] = "",
		[1699] = "",
		[1704] = "",
		[1706] = "",
		[1711] = "",
		[1712] = "",
		[1713] = "",
	},
	[1706] = {
		[1698] = "",
		[1699] = "",
		[1700] = "",
		[1705] = "",
		[1707] = "",
		[1712] = "",
		[1713] = "",
		[1714] = "",
	},
	[1707] = {
		[1699] = "",
		[1700] = "",
		[1701] = "",
		[1706] = "",
		[1708] = "",
		[1713] = "",
		[1714] = "",
		[1715] = "",
	},
	[1708] = {
		[1700] = "",
		[1701] = "",
		[1702] = "",
		[1707] = "",
		[1709] = "",
		[1714] = "",
		[1715] = "",
		[1716] = "",
	},
	[1709] = {
		[1701] = "",
		[1702] = "",
		[1708] = "",
		[1715] = "",
		[1716] = "",
		[2998] = "",
	},
	[1710] = {
		[1703] = "",
		[1704] = "",
		[1711] = "",
		[1717] = "",
		[1718] = "",
	},
	[1711] = {
		[1703] = "",
		[1704] = "",
		[1705] = "",
		[1710] = "",
		[1712] = "",
		[1717] = "",
		[1718] = "",
		[1719] = "",
	},
	[1712] = {
		[1704] = "",
		[1705] = "",
		[1706] = "",
		[1711] = "",
		[1713] = "",
		[1718] = "",
		[1719] = "",
		[1720] = "",
	},
	[1713] = {
		[1705] = "",
		[1706] = "",
		[1707] = "",
		[1712] = "",
		[1714] = "",
		[1719] = "",
		[1720] = "",
		[1721] = "",
	},
	[1714] = {
		[1706] = "",
		[1707] = "",
		[1708] = "",
		[1713] = "",
		[1715] = "",
		[1720] = "",
		[1721] = "",
		[1722] = "",
	},
	[1715] = {
		[1707] = "",
		[1708] = "",
		[1709] = "",
		[1714] = "",
		[1716] = "",
		[1721] = "",
		[1722] = "",
		[1723] = "",
	},
	[1716] = {
		[1708] = "",
		[1709] = "",
		[1715] = "",
		[1722] = "",
		[1723] = "",
		[2998] = "",
		[2999] = "",
	},
	[1717] = {
		[1710] = "",
		[1711] = "",
		[1718] = "",
		[1724] = "",
		[1725] = "",
	},
	[1718] = {
		[1710] = "",
		[1711] = "",
		[1712] = "",
		[1717] = "",
		[1719] = "",
		[1724] = "",
		[1725] = "",
		[1726] = "",
	},
	[1719] = {
		[1711] = "",
		[1712] = "",
		[1713] = "",
		[1718] = "",
		[1720] = "",
		[1725] = "",
		[1726] = "",
		[1727] = "",
	},
	[1720] = {
		[1712] = "",
		[1713] = "",
		[1714] = "",
		[1719] = "",
		[1721] = "",
		[1726] = "",
		[1727] = "",
		[1728] = "",
	},
	[1721] = {
		[1713] = "",
		[1714] = "",
		[1715] = "",
		[1720] = "",
		[1722] = "",
		[1727] = "",
		[1728] = "",
		[1729] = "",
	},
	[1722] = {
		[1714] = "",
		[1715] = "",
		[1716] = "",
		[1721] = "",
		[1723] = "",
		[1728] = "",
		[1729] = "",
		[1730] = "",
	},
	[1723] = {
		[1715] = "",
		[1716] = "",
		[1722] = "",
		[1729] = "",
		[1730] = "",
		[2998] = "",
		[2999] = "",
		[3000] = "",
	},
	[1724] = {
		[1717] = "",
		[1718] = "",
		[1725] = "",
		[1731] = "",
		[1732] = "",
	},
	[1725] = {
		[1717] = "",
		[1718] = "",
		[1719] = "",
		[1724] = "",
		[1726] = "",
		[1731] = "",
		[1732] = "",
		[1733] = "",
	},
	[1726] = {
		[1718] = "",
		[1719] = "",
		[1720] = "",
		[1725] = "",
		[1727] = "",
		[1732] = "",
		[1733] = "",
		[1734] = "",
	},
	[1727] = {
		[1719] = "",
		[1720] = "",
		[1721] = "",
		[1726] = "",
		[1728] = "",
		[1733] = "",
		[1734] = "",
		[1735] = "",
	},
	[1728] = {
		[1720] = "",
		[1721] = "",
		[1722] = "",
		[1727] = "",
		[1729] = "",
		[1734] = "",
		[1735] = "",
		[1736] = "",
	},
	[1729] = {
		[1721] = "",
		[1722] = "",
		[1723] = "",
		[1728] = "",
		[1730] = "",
		[1735] = "",
		[1736] = "",
		[1737] = "",
	},
	[1730] = {
		[1722] = "",
		[1723] = "",
		[1729] = "",
		[1736] = "",
		[1737] = "",
		[2999] = "",
		[3000] = "",
		[3001] = "",
	},
	[1731] = {
		[1724] = "",
		[1725] = "",
		[1732] = "",
		[1738] = "",
		[1739] = "",
	},
	[1732] = {
		[1724] = "",
		[1725] = "",
		[1726] = "",
		[1731] = "",
		[1733] = "",
		[1738] = "",
		[1739] = "",
		[1740] = "",
	},
	[1733] = {
		[1725] = "",
		[1726] = "",
		[1727] = "",
		[1732] = "",
		[1734] = "",
		[1739] = "",
		[1740] = "",
		[1741] = "",
	},
	[1734] = {
		[1726] = "",
		[1727] = "",
		[1728] = "",
		[1733] = "",
		[1735] = "",
		[1740] = "",
		[1741] = "",
		[1742] = "",
	},
	[1735] = {
		[1727] = "",
		[1728] = "",
		[1729] = "",
		[1734] = "",
		[1736] = "",
		[1741] = "",
		[1742] = "",
		[1743] = "",
	},
	[1736] = {
		[1728] = "",
		[1729] = "",
		[1730] = "",
		[1735] = "",
		[1737] = "",
		[1742] = "",
		[1743] = "",
		[1744] = "",
	},
	[1737] = {
		[1729] = "",
		[1730] = "",
		[1736] = "",
		[1743] = "",
		[1744] = "",
		[3000] = "",
		[3001] = "",
		[3002] = "",
	},
	[1738] = {
		[1731] = "",
		[1732] = "",
		[1739] = "",
		[1745] = "",
		[1746] = "",
	},
	[1739] = {
		[1731] = "",
		[1732] = "",
		[1733] = "",
		[1738] = "",
		[1740] = "",
		[1745] = "",
		[1746] = "",
		[1747] = "",
	},
	[1740] = {
		[1732] = "",
		[1733] = "",
		[1734] = "",
		[1739] = "",
		[1741] = "",
		[1746] = "",
		[1747] = "",
		[1748] = "",
	},
	[1741] = {
		[1733] = "",
		[1734] = "",
		[1735] = "",
		[1740] = "",
		[1742] = "",
		[1747] = "",
		[1748] = "",
		[1749] = "",
	},
	[1742] = {
		[1734] = "",
		[1735] = "",
		[1736] = "",
		[1741] = "",
		[1743] = "",
		[1748] = "",
		[1749] = "",
		[1750] = "",
	},
	[1743] = {
		[1735] = "",
		[1736] = "",
		[1737] = "",
		[1742] = "",
		[1744] = "",
		[1749] = "",
		[1750] = "",
		[1751] = "",
	},
	[1744] = {
		[1736] = "",
		[1737] = "",
		[1743] = "",
		[1750] = "",
		[1751] = "",
		[3001] = "",
		[3002] = "",
		[3003] = "",
	},
	[1745] = {
		[1738] = "",
		[1739] = "",
		[1746] = "",
		[1752] = "",
		[1753] = "",
	},
	[1746] = {
		[1738] = "",
		[1739] = "",
		[1740] = "",
		[1745] = "",
		[1747] = "",
		[1752] = "",
		[1753] = "",
		[1754] = "",
	},
	[1747] = {
		[1739] = "",
		[1740] = "",
		[1741] = "",
		[1746] = "",
		[1748] = "",
		[1753] = "",
		[1754] = "",
		[1755] = "",
	},
	[1748] = {
		[1740] = "",
		[1741] = "",
		[1742] = "",
		[1747] = "",
		[1749] = "",
		[1754] = "",
		[1755] = "",
		[1756] = "",
	},
	[1749] = {
		[1741] = "",
		[1742] = "",
		[1743] = "",
		[1748] = "",
		[1750] = "",
		[1755] = "",
		[1756] = "",
		[1757] = "",
	},
	[1750] = {
		[1742] = "",
		[1743] = "",
		[1744] = "",
		[1749] = "",
		[1751] = "",
		[1756] = "",
		[1757] = "",
		[1758] = "",
	},
	[1751] = {
		[1743] = "",
		[1744] = "",
		[1750] = "",
		[1757] = "",
		[1758] = "",
		[3002] = "",
		[3003] = "",
		[3004] = "",
	},
	[1752] = {
		[1745] = "",
		[1746] = "",
		[1753] = "",
		[1759] = "",
		[1760] = "",
	},
	[1753] = {
		[1745] = "",
		[1746] = "",
		[1747] = "",
		[1752] = "",
		[1754] = "",
		[1759] = "",
		[1760] = "",
		[1761] = "",
	},
	[1754] = {
		[1746] = "",
		[1747] = "",
		[1748] = "",
		[1753] = "",
		[1755] = "",
		[1760] = "",
		[1761] = "",
		[1762] = "",
	},
	[1755] = {
		[1747] = "",
		[1748] = "",
		[1749] = "",
		[1754] = "",
		[1756] = "",
		[1761] = "",
		[1762] = "",
		[1763] = "",
	},
	[1756] = {
		[1748] = "",
		[1749] = "",
		[1750] = "",
		[1755] = "",
		[1757] = "",
		[1762] = "",
		[1763] = "",
		[1764] = "",
	},
	[1757] = {
		[1749] = "",
		[1750] = "",
		[1751] = "",
		[1756] = "",
		[1758] = "",
		[1763] = "",
		[1764] = "",
		[1765] = "",
	},
	[1758] = {
		[1750] = "",
		[1751] = "",
		[1757] = "",
		[1764] = "",
		[1765] = "",
		[3003] = "",
		[3004] = "",
		[3005] = "",
	},
	[1759] = {
		[1752] = "",
		[1753] = "",
		[1760] = "",
	},
	[1760] = {
		[1752] = "",
		[1753] = "",
		[1754] = "",
		[1759] = "",
		[1761] = "",
	},
	[1761] = {
		[1753] = "",
		[1754] = "",
		[1755] = "",
		[1760] = "",
		[1762] = "",
	},
	[1762] = {
		[1754] = "",
		[1755] = "",
		[1756] = "",
		[1761] = "",
		[1763] = "",
		[3081] = "",
	},
	[1763] = {
		[1755] = "",
		[1756] = "",
		[1757] = "",
		[1762] = "",
		[1764] = "",
		[3080] = "",
		[3081] = "",
	},
	[1764] = {
		[1756] = "",
		[1757] = "",
		[1758] = "",
		[1763] = "",
		[1765] = "",
		[3080] = "",
	},
	[1765] = {
		[1757] = "",
		[1758] = "",
		[1764] = "",
		[3004] = "",
		[3005] = "",
	},
	[1766] = {
		[1767] = "",
		[1771] = "",
		[1772] = "",
	},
	[1767] = {
		[1766] = "",
		[1768] = "",
		[1771] = "",
		[1772] = "",
		[1773] = "",
	},
	[1768] = {
		[1767] = "",
		[1769] = "",
		[1772] = "",
		[1773] = "",
		[1774] = "",
	},
	[1769] = {
		[1768] = "",
		[1770] = "",
		[1773] = "",
		[1774] = "",
		[1775] = "",
	},
	[1770] = {
		[1769] = "",
		[1774] = "",
		[1775] = "",
		[2997] = "",
	},
	[1771] = {
		[1766] = "",
		[1767] = "",
		[1772] = "",
		[1776] = "",
		[1777] = "",
	},
	[1772] = {
		[1766] = "",
		[1767] = "",
		[1768] = "",
		[1771] = "",
		[1773] = "",
		[1776] = "",
		[1777] = "",
		[1778] = "",
	},
	[1773] = {
		[1767] = "",
		[1768] = "",
		[1769] = "",
		[1772] = "",
		[1774] = "",
		[1777] = "",
		[1778] = "",
		[1779] = "",
	},
	[1774] = {
		[1768] = "",
		[1769] = "",
		[1770] = "",
		[1773] = "",
		[1775] = "",
		[1778] = "",
		[1779] = "",
		[1780] = "",
	},
	[1775] = {
		[1769] = "",
		[1770] = "",
		[1774] = "",
		[1779] = "",
		[1780] = "",
		[2996] = "",
		[2997] = "",
	},
	[1776] = {
		[1771] = "",
		[1772] = "",
		[1777] = "",
		[1781] = "",
		[1782] = "",
	},
	[1777] = {
		[1771] = "",
		[1772] = "",
		[1773] = "",
		[1776] = "",
		[1778] = "",
		[1781] = "",
		[1782] = "",
		[1783] = "",
	},
	[1778] = {
		[1772] = "",
		[1773] = "",
		[1774] = "",
		[1777] = "",
		[1779] = "",
		[1782] = "",
		[1783] = "",
		[1784] = "",
	},
	[1779] = {
		[1773] = "",
		[1774] = "",
		[1775] = "",
		[1778] = "",
		[1780] = "",
		[1783] = "",
		[1784] = "",
		[1785] = "",
	},
	[1780] = {
		[1774] = "",
		[1775] = "",
		[1779] = "",
		[1784] = "",
		[1785] = "",
		[2996] = "",
		[2997] = "",
	},
	[1781] = {
		[1776] = "",
		[1777] = "",
		[1782] = "",
		[1786] = "",
		[1787] = "",
		[2995] = "",
	},
	[1782] = {
		[1776] = "",
		[1777] = "",
		[1778] = "",
		[1781] = "",
		[1783] = "",
		[1786] = "",
		[1787] = "",
		[1788] = "",
	},
	[1783] = {
		[1777] = "",
		[1778] = "",
		[1779] = "",
		[1782] = "",
		[1784] = "",
		[1787] = "",
		[1788] = "",
		[1789] = "",
	},
	[1784] = {
		[1778] = "",
		[1779] = "",
		[1780] = "",
		[1783] = "",
		[1785] = "",
		[1788] = "",
		[1789] = "",
		[1790] = "",
	},
	[1785] = {
		[1779] = "",
		[1780] = "",
		[1784] = "",
		[1789] = "",
		[1790] = "",
		[2996] = "",
		[2997] = "",
		[3681] = "",
	},
	[1786] = {
		[1781] = "",
		[1782] = "",
		[1787] = "",
	},
	[1787] = {
		[1781] = "",
		[1782] = "",
		[1783] = "",
		[1786] = "",
		[1788] = "",
		[1792] = "",
		[1793] = "",
	},
	[1788] = {
		[1782] = "",
		[1783] = "",
		[1784] = "",
		[1787] = "",
		[1789] = "",
		[1792] = "",
		[1793] = "",
		[1794] = "",
	},
	[1789] = {
		[1783] = "",
		[1784] = "",
		[1785] = "",
		[1788] = "",
		[1790] = "",
		[1793] = "",
		[1794] = "",
		[1795] = "",
	},
	[1790] = {
		[1784] = "",
		[1785] = "",
		[1789] = "",
		[1794] = "",
		[1795] = "",
		[3681] = "",
	},
	[1792] = {
		[1787] = "",
		[1788] = "",
		[1793] = "",
		[1797] = "",
		[1798] = "",
	},
	[1793] = {
		[1787] = "",
		[1788] = "",
		[1789] = "",
		[1792] = "",
		[1794] = "",
		[1797] = "",
		[1798] = "",
		[1799] = "",
	},
	[1794] = {
		[1788] = "",
		[1789] = "",
		[1790] = "",
		[1793] = "",
		[1795] = "",
		[1798] = "",
		[1799] = "",
		[1800] = "",
	},
	[1795] = {
		[1789] = "",
		[1790] = "",
		[1794] = "",
		[1799] = "",
		[1800] = "",
	},
	[1797] = {
		[1792] = "",
		[1793] = "",
		[1798] = "",
		[1801] = "",
		[1802] = "",
		[1803] = "",
	},
	[1798] = {
		[1792] = "",
		[1793] = "",
		[1794] = "",
		[1797] = "",
		[1799] = "",
		[1802] = "",
		[1803] = "",
		[1804] = "",
	},
	[1799] = {
		[1793] = "",
		[1794] = "",
		[1795] = "",
		[1798] = "",
		[1800] = "",
		[1803] = "",
		[1804] = "",
		[1805] = "",
	},
	[1800] = {
		[1794] = "",
		[1795] = "",
		[1799] = "",
		[1804] = "",
		[1805] = "",
		[2921] = "",
	},
	[1801] = {
		[1797] = "",
		[1802] = "",
		[1806] = "",
		[1807] = "",
		[2998] = "",
		[2999] = "",
	},
	[1802] = {
		[1797] = "",
		[1798] = "",
		[1801] = "",
		[1803] = "",
		[1806] = "",
		[1807] = "",
		[1808] = "",
	},
	[1803] = {
		[1797] = "",
		[1798] = "",
		[1799] = "",
		[1802] = "",
		[1804] = "",
		[1807] = "",
		[1808] = "",
		[1809] = "",
	},
	[1804] = {
		[1798] = "",
		[1799] = "",
		[1800] = "",
		[1803] = "",
		[1805] = "",
		[1808] = "",
		[1809] = "",
		[1810] = "",
	},
	[1805] = {
		[1799] = "",
		[1800] = "",
		[1804] = "",
		[1809] = "",
		[1810] = "",
		[2920] = "",
		[2921] = "",
	},
	[1806] = {
		[1801] = "",
		[1802] = "",
		[1807] = "",
		[1811] = "",
		[1812] = "",
		[2998] = "",
		[2999] = "",
		[3000] = "",
	},
	[1807] = {
		[1801] = "",
		[1802] = "",
		[1803] = "",
		[1806] = "",
		[1808] = "",
		[1811] = "",
		[1812] = "",
		[1813] = "",
	},
	[1808] = {
		[1802] = "",
		[1803] = "",
		[1804] = "",
		[1807] = "",
		[1809] = "",
		[1812] = "",
		[1813] = "",
		[1814] = "",
	},
	[1809] = {
		[1803] = "",
		[1804] = "",
		[1805] = "",
		[1808] = "",
		[1810] = "",
		[1813] = "",
		[1814] = "",
		[1815] = "",
	},
	[1810] = {
		[1804] = "",
		[1805] = "",
		[1809] = "",
		[1814] = "",
		[1815] = "",
		[2915] = "",
		[2920] = "",
		[2921] = "",
	},
	[1811] = {
		[1806] = "",
		[1807] = "",
		[1812] = "",
		[1816] = "",
		[1817] = "",
		[2999] = "",
		[3000] = "",
		[3001] = "",
	},
	[1812] = {
		[1806] = "",
		[1807] = "",
		[1808] = "",
		[1811] = "",
		[1813] = "",
		[1816] = "",
		[1817] = "",
		[1818] = "",
	},
	[1813] = {
		[1807] = "",
		[1808] = "",
		[1809] = "",
		[1812] = "",
		[1814] = "",
		[1817] = "",
		[1818] = "",
		[1819] = "",
	},
	[1814] = {
		[1808] = "",
		[1809] = "",
		[1810] = "",
		[1813] = "",
		[1815] = "",
		[1818] = "",
		[1819] = "",
		[1820] = "",
	},
	[1815] = {
		[1809] = "",
		[1810] = "",
		[1814] = "",
		[1819] = "",
		[1820] = "",
		[2915] = "",
		[2920] = "",
	},
	[1816] = {
		[1811] = "",
		[1812] = "",
		[1817] = "",
		[1821] = "",
		[1822] = "",
		[3000] = "",
		[3001] = "",
		[3002] = "",
	},
	[1817] = {
		[1811] = "",
		[1812] = "",
		[1813] = "",
		[1816] = "",
		[1818] = "",
		[1821] = "",
		[1822] = "",
		[1823] = "",
	},
	[1818] = {
		[1812] = "",
		[1813] = "",
		[1814] = "",
		[1817] = "",
		[1819] = "",
		[1822] = "",
		[1823] = "",
		[1824] = "",
	},
	[1819] = {
		[1813] = "",
		[1814] = "",
		[1815] = "",
		[1818] = "",
		[1820] = "",
		[1823] = "",
		[1824] = "",
		[1825] = "",
	},
	[1820] = {
		[1814] = "",
		[1815] = "",
		[1819] = "",
		[1824] = "",
		[1825] = "",
		[3017] = "",
		[3023] = "",
	},
	[1821] = {
		[1816] = "",
		[1817] = "",
		[1822] = "",
		[1826] = "",
		[1827] = "",
		[3001] = "",
		[3002] = "",
		[3003] = "",
	},
	[1822] = {
		[1816] = "",
		[1817] = "",
		[1818] = "",
		[1821] = "",
		[1823] = "",
		[1826] = "",
		[1827] = "",
		[1828] = "",
	},
	[1823] = {
		[1817] = "",
		[1818] = "",
		[1819] = "",
		[1822] = "",
		[1824] = "",
		[1827] = "",
		[1828] = "",
		[1829] = "",
	},
	[1824] = {
		[1818] = "",
		[1819] = "",
		[1820] = "",
		[1823] = "",
		[1825] = "",
		[1828] = "",
		[1829] = "",
		[1830] = "",
	},
	[1825] = {
		[1819] = "",
		[1820] = "",
		[1824] = "",
		[1829] = "",
		[1830] = "",
		[3017] = "",
		[3023] = "",
	},
	[1826] = {
		[1821] = "",
		[1822] = "",
		[1827] = "",
		[3002] = "",
		[3003] = "",
		[3004] = "",
		[3008] = "",
		[3011] = "",
	},
	[1827] = {
		[1821] = "",
		[1822] = "",
		[1823] = "",
		[1826] = "",
		[1828] = "",
		[3011] = "",
		[3012] = "",
	},
	[1828] = {
		[1822] = "",
		[1823] = "",
		[1824] = "",
		[1827] = "",
		[1829] = "",
		[3012] = "",
		[3013] = "",
	},
	[1829] = {
		[1823] = "",
		[1824] = "",
		[1825] = "",
		[1828] = "",
		[1830] = "",
		[3013] = "",
		[3014] = "",
	},
	[1830] = {
		[1824] = "",
		[1825] = "",
		[1829] = "",
		[2990] = "",
		[3014] = "",
		[3015] = "",
		[3017] = "",
	},
	[1831] = {
		[1832] = "",
		[1838] = "",
		[1839] = "",
		[3212] = "",
	},
	[1832] = {
		[1831] = "",
		[1833] = "",
		[1838] = "",
		[1839] = "",
		[1840] = "",
		[3211] = "",
		[3212] = "",
	},
	[1833] = {
		[1832] = "",
		[1839] = "",
		[1840] = "",
		[1841] = "",
		[3211] = "",
		[3237] = "Jump1",
		[3293] = "Jump",
	},
	[1838] = {
		[1831] = "",
		[1832] = "",
		[1839] = "",
		[1845] = "",
		[1846] = "",
		[3212] = "",
	},
	[1839] = {
		[1831] = "",
		[1832] = "",
		[1833] = "",
		[1838] = "",
		[1840] = "",
		[1845] = "",
		[1846] = "",
		[1847] = "",
		[3211] = "",
		[3212] = "",
	},
	[1840] = {
		[1832] = "",
		[1833] = "",
		[1839] = "",
		[1841] = "",
		[1846] = "",
		[1847] = "",
		[1848] = "",
		[3211] = "",
	},
	[1841] = {
		[1833] = "",
		[1840] = "",
		[1842] = "",
		[1847] = "",
		[1848] = "",
		[1849] = "",
	},
	[1842] = {
		[1841] = "",
		[1843] = "",
		[1848] = "",
		[1849] = "",
		[1850] = "",
	},
	[1843] = {
		[1842] = "",
		[1844] = "",
		[1849] = "",
		[1850] = "",
		[1851] = "",
	},
	[1844] = {
		[1843] = "",
		[1850] = "",
		[1851] = "",
	},
	[1845] = {
		[1838] = "",
		[1839] = "",
		[1846] = "",
		[1852] = "",
		[1853] = "",
		[3209] = "",
	},
	[1846] = {
		[1838] = "",
		[1839] = "",
		[1840] = "",
		[1845] = "",
		[1847] = "",
		[1852] = "",
		[1853] = "",
		[1854] = "",
	},
	[1847] = {
		[1839] = "",
		[1840] = "",
		[1841] = "",
		[1846] = "",
		[1848] = "",
		[1853] = "",
		[1854] = "",
		[1855] = "",
	},
	[1848] = {
		[1840] = "",
		[1841] = "",
		[1842] = "",
		[1847] = "",
		[1849] = "",
		[1854] = "",
		[1855] = "",
		[1856] = "",
	},
	[1849] = {
		[1841] = "",
		[1842] = "",
		[1843] = "",
		[1848] = "",
		[1850] = "",
		[1855] = "",
		[1856] = "",
		[1857] = "",
	},
	[1850] = {
		[1842] = "",
		[1843] = "",
		[1844] = "",
		[1849] = "",
		[1851] = "",
		[1856] = "",
		[1857] = "",
		[1858] = "",
	},
	[1851] = {
		[1843] = "",
		[1844] = "",
		[1850] = "",
		[1857] = "",
		[1858] = "",
	},
	[1852] = {
		[1845] = "",
		[1846] = "",
		[1853] = "",
		[1859] = "",
		[1860] = "",
		[3206] = "",
		[3209] = "",
	},
	[1853] = {
		[1845] = "",
		[1846] = "",
		[1847] = "",
		[1852] = "",
		[1854] = "",
		[1859] = "",
		[1860] = "",
		[1861] = "",
	},
	[1854] = {
		[1846] = "",
		[1847] = "",
		[1848] = "",
		[1853] = "",
		[1855] = "",
		[1860] = "",
		[1861] = "",
		[1862] = "",
	},
	[1855] = {
		[1847] = "",
		[1848] = "",
		[1849] = "",
		[1854] = "",
		[1856] = "",
		[1861] = "",
		[1862] = "",
		[1863] = "",
	},
	[1856] = {
		[1848] = "",
		[1849] = "",
		[1850] = "",
		[1855] = "",
		[1857] = "",
		[1862] = "",
		[1863] = "",
		[1864] = "",
	},
	[1857] = {
		[1849] = "",
		[1850] = "",
		[1851] = "",
		[1856] = "",
		[1858] = "",
		[1863] = "",
		[1864] = "",
		[1865] = "",
	},
	[1858] = {
		[1850] = "",
		[1851] = "",
		[1857] = "",
		[1864] = "",
		[1865] = "",
	},
	[1859] = {
		[1852] = "",
		[1853] = "",
		[1860] = "",
		[1866] = "",
		[1867] = "",
		[3206] = "",
		[3209] = "",
	},
	[1860] = {
		[1852] = "",
		[1853] = "",
		[1854] = "",
		[1859] = "",
		[1861] = "",
		[1866] = "",
		[1867] = "",
		[1868] = "",
	},
	[1861] = {
		[1853] = "",
		[1854] = "",
		[1855] = "",
		[1860] = "",
		[1862] = "",
		[1867] = "",
		[1868] = "",
		[1869] = "",
	},
	[1862] = {
		[1854] = "",
		[1855] = "",
		[1856] = "",
		[1861] = "",
		[1863] = "",
		[1868] = "",
		[1869] = "",
		[1870] = "",
	},
	[1863] = {
		[1855] = "",
		[1856] = "",
		[1857] = "",
		[1862] = "",
		[1864] = "",
		[1869] = "",
		[1870] = "",
		[1871] = "",
	},
	[1864] = {
		[1856] = "",
		[1857] = "",
		[1858] = "",
		[1863] = "",
		[1865] = "",
		[1870] = "",
		[1871] = "",
		[1872] = "",
	},
	[1865] = {
		[1857] = "",
		[1858] = "",
		[1864] = "",
		[1871] = "",
		[1872] = "",
	},
	[1866] = {
		[1859] = "",
		[1860] = "",
		[1867] = "",
		[1873] = "",
		[1874] = "",
		[3206] = "",
	},
	[1867] = {
		[1859] = "",
		[1860] = "",
		[1861] = "",
		[1866] = "",
		[1868] = "",
		[1873] = "",
		[1874] = "",
		[1875] = "",
	},
	[1868] = {
		[1860] = "",
		[1861] = "",
		[1862] = "",
		[1867] = "",
		[1869] = "",
		[1874] = "",
		[1875] = "",
		[1876] = "",
	},
	[1869] = {
		[1861] = "",
		[1862] = "",
		[1863] = "",
		[1868] = "",
		[1870] = "",
		[1875] = "",
		[1876] = "",
		[1877] = "",
	},
	[1870] = {
		[1862] = "",
		[1863] = "",
		[1864] = "",
		[1869] = "",
		[1871] = "",
		[1876] = "",
		[1877] = "",
		[1878] = "",
	},
	[1871] = {
		[1863] = "",
		[1864] = "",
		[1865] = "",
		[1870] = "",
		[1872] = "",
		[1877] = "",
		[1878] = "",
		[1879] = "",
	},
	[1872] = {
		[1864] = "",
		[1865] = "",
		[1871] = "",
		[1878] = "",
		[1879] = "",
	},
	[1873] = {
		[1866] = "",
		[1867] = "",
		[1874] = "",
		[1880] = "",
		[1881] = "",
	},
	[1874] = {
		[1866] = "",
		[1867] = "",
		[1868] = "",
		[1873] = "",
		[1875] = "",
		[1880] = "",
		[1881] = "",
		[1882] = "",
	},
	[1875] = {
		[1867] = "",
		[1868] = "",
		[1869] = "",
		[1874] = "",
		[1876] = "",
		[1881] = "",
		[1882] = "",
		[1883] = "",
	},
	[1876] = {
		[1868] = "",
		[1869] = "",
		[1870] = "",
		[1875] = "",
		[1877] = "",
		[1882] = "",
		[1883] = "",
		[1884] = "",
	},
	[1877] = {
		[1869] = "",
		[1870] = "",
		[1871] = "",
		[1876] = "",
		[1878] = "",
		[1883] = "",
		[1884] = "",
		[1885] = "",
	},
	[1878] = {
		[1870] = "",
		[1871] = "",
		[1872] = "",
		[1877] = "",
		[1879] = "",
		[1884] = "",
		[1885] = "",
		[1886] = "",
	},
	[1879] = {
		[1871] = "",
		[1872] = "",
		[1878] = "",
		[1885] = "",
		[1886] = "",
	},
	[1880] = {
		[1873] = "",
		[1874] = "",
		[1881] = "",
		[1887] = "",
		[1888] = "",
	},
	[1881] = {
		[1873] = "",
		[1874] = "",
		[1875] = "",
		[1880] = "",
		[1882] = "",
		[1887] = "",
		[1888] = "",
		[1889] = "",
	},
	[1882] = {
		[1874] = "",
		[1875] = "",
		[1876] = "",
		[1881] = "",
		[1883] = "",
		[1888] = "",
		[1889] = "",
		[1890] = "",
	},
	[1883] = {
		[1875] = "",
		[1876] = "",
		[1877] = "",
		[1882] = "",
		[1884] = "",
		[1889] = "",
		[1890] = "",
		[1891] = "",
	},
	[1884] = {
		[1876] = "",
		[1877] = "",
		[1878] = "",
		[1883] = "",
		[1885] = "",
		[1890] = "",
		[1891] = "",
		[1892] = "",
	},
	[1885] = {
		[1877] = "",
		[1878] = "",
		[1879] = "",
		[1884] = "",
		[1886] = "",
		[1891] = "",
		[1892] = "",
		[1893] = "",
	},
	[1886] = {
		[1878] = "",
		[1879] = "",
		[1885] = "",
		[1892] = "",
		[1893] = "",
	},
	[1887] = {
		[1880] = "",
		[1881] = "",
		[1888] = "",
		[1894] = "",
		[1895] = "",
	},
	[1888] = {
		[1880] = "",
		[1881] = "",
		[1882] = "",
		[1887] = "",
		[1889] = "",
		[1894] = "",
		[1895] = "",
		[1896] = "",
	},
	[1889] = {
		[1881] = "",
		[1882] = "",
		[1883] = "",
		[1888] = "",
		[1890] = "",
		[1895] = "",
		[1896] = "",
		[1897] = "",
	},
	[1890] = {
		[1882] = "",
		[1883] = "",
		[1884] = "",
		[1889] = "",
		[1891] = "",
		[1896] = "",
		[1897] = "",
		[1898] = "",
	},
	[1891] = {
		[1883] = "",
		[1884] = "",
		[1885] = "",
		[1890] = "",
		[1892] = "",
		[1897] = "",
		[1898] = "",
		[1899] = "",
	},
	[1892] = {
		[1884] = "",
		[1885] = "",
		[1886] = "",
		[1891] = "",
		[1893] = "",
		[1898] = "",
		[1899] = "",
		[1900] = "",
	},
	[1893] = {
		[1885] = "",
		[1886] = "",
		[1892] = "",
		[1899] = "",
		[1900] = "",
		[3243] = "",
		[3252] = "",
	},
	[1894] = {
		[1887] = "",
		[1888] = "",
		[1895] = "",
	},
	[1895] = {
		[1887] = "",
		[1888] = "",
		[1889] = "",
		[1894] = "",
		[1896] = "",
	},
	[1896] = {
		[1888] = "",
		[1889] = "",
		[1890] = "",
		[1895] = "",
		[1897] = "",
	},
	[1897] = {
		[1889] = "",
		[1890] = "",
		[1891] = "",
		[1896] = "",
		[1898] = "",
	},
	[1898] = {
		[1890] = "",
		[1891] = "",
		[1892] = "",
		[1897] = "",
		[1899] = "",
	},
	[1899] = {
		[1891] = "",
		[1892] = "",
		[1893] = "",
		[1898] = "",
		[1900] = "",
		[3241] = "",
	},
	[1900] = {
		[1892] = "",
		[1893] = "",
		[1899] = "",
		[3241] = "",
		[3242] = "",
		[3243] = "",
	},
	[1906] = {
		[1907] = "",
		[1911] = "",
		[1912] = "",
	},
	[1907] = {
		[1906] = "",
		[1908] = "",
		[1911] = "",
		[1912] = "",
		[1913] = "",
	},
	[1908] = {
		[1907] = "",
		[1909] = "",
		[1912] = "",
		[1913] = "",
		[1914] = "",
	},
	[1909] = {
		[1908] = "",
		[1910] = "",
		[1913] = "",
		[1914] = "",
		[1915] = "",
	},
	[1910] = {
		[1909] = "",
		[1914] = "",
		[1915] = "",
	},
	[1911] = {
		[1906] = "",
		[1907] = "",
		[1912] = "",
		[1916] = "",
		[1917] = "",
	},
	[1912] = {
		[1906] = "",
		[1907] = "",
		[1908] = "",
		[1911] = "",
		[1913] = "",
		[1916] = "",
		[1917] = "",
		[1918] = "",
	},
	[1913] = {
		[1907] = "",
		[1908] = "",
		[1909] = "",
		[1912] = "",
		[1914] = "",
		[1917] = "",
		[1918] = "",
		[1919] = "",
	},
	[1914] = {
		[1908] = "",
		[1909] = "",
		[1910] = "",
		[1913] = "",
		[1915] = "",
		[1918] = "",
		[1919] = "",
		[1920] = "",
	},
	[1915] = {
		[1909] = "",
		[1910] = "",
		[1914] = "",
		[1919] = "",
		[1920] = "",
		[1952] = "",
	},
	[1916] = {
		[1911] = "",
		[1912] = "",
		[1917] = "",
		[1921] = "",
		[1922] = "",
	},
	[1917] = {
		[1911] = "",
		[1912] = "",
		[1913] = "",
		[1916] = "",
		[1918] = "",
		[1921] = "",
		[1922] = "",
		[1923] = "",
	},
	[1918] = {
		[1912] = "",
		[1913] = "",
		[1914] = "",
		[1917] = "",
		[1919] = "",
		[1922] = "",
		[1923] = "",
		[1924] = "",
	},
	[1919] = {
		[1913] = "",
		[1914] = "",
		[1915] = "",
		[1918] = "",
		[1920] = "",
		[1923] = "",
		[1924] = "",
		[1925] = "",
	},
	[1920] = {
		[1914] = "",
		[1915] = "",
		[1919] = "",
		[1924] = "",
		[1925] = "",
	},
	[1921] = {
		[1916] = "",
		[1917] = "",
		[1922] = "",
		[1926] = "",
		[1927] = "",
	},
	[1922] = {
		[1916] = "",
		[1917] = "",
		[1918] = "",
		[1921] = "",
		[1923] = "",
		[1926] = "",
		[1927] = "",
		[1928] = "",
	},
	[1923] = {
		[1917] = "",
		[1918] = "",
		[1919] = "",
		[1922] = "",
		[1924] = "",
		[1927] = "",
		[1928] = "",
		[1929] = "",
	},
	[1924] = {
		[1918] = "",
		[1919] = "",
		[1920] = "",
		[1923] = "",
		[1925] = "",
		[1928] = "",
		[1929] = "",
		[1930] = "",
	},
	[1925] = {
		[1919] = "",
		[1920] = "",
		[1924] = "",
		[1929] = "",
		[1930] = "",
	},
	[1926] = {
		[1921] = "",
		[1922] = "",
		[1927] = "",
		[1931] = "",
		[1932] = "",
	},
	[1927] = {
		[1921] = "",
		[1922] = "",
		[1923] = "",
		[1926] = "",
		[1928] = "",
		[1931] = "",
		[1932] = "",
		[1933] = "",
	},
	[1928] = {
		[1922] = "",
		[1923] = "",
		[1924] = "",
		[1927] = "",
		[1929] = "",
		[1932] = "",
		[1933] = "",
		[1934] = "",
	},
	[1929] = {
		[1923] = "",
		[1924] = "",
		[1925] = "",
		[1928] = "",
		[1930] = "",
		[1933] = "",
		[1934] = "",
		[1935] = "",
	},
	[1930] = {
		[1924] = "",
		[1925] = "",
		[1929] = "",
		[1934] = "",
		[1935] = "",
	},
	[1931] = {
		[1926] = "",
		[1927] = "",
		[1932] = "",
	},
	[1932] = {
		[1926] = "",
		[1927] = "",
		[1928] = "",
		[1931] = "",
		[1933] = "",
		[3253] = "",
		[3254] = "",
	},
	[1933] = {
		[1927] = "",
		[1928] = "",
		[1929] = "",
		[1932] = "",
		[1934] = "",
		[3253] = "",
		[3254] = "",
	},
	[1934] = {
		[1928] = "",
		[1929] = "",
		[1930] = "",
		[1933] = "",
		[1935] = "",
		[3253] = "",
		[3254] = "",
	},
	[1935] = {
		[1929] = "",
		[1930] = "",
		[1934] = "",
	},
	[1936] = {
		[1937] = "",
		[1940] = "",
	},
	[1937] = {
		[1936] = "",
		[1938] = "",
	},
	[1938] = {
		[1937] = "",
		[1939] = "",
		[1943] = "",
	},
	[1939] = {
		[1938] = "",
		[1943] = "",
	},
	[1940] = {
		[1936] = "",
		[1944] = "",
		[1945] = "",
	},
	[1943] = {
		[1938] = "",
		[1939] = "",
		[1946] = "",
		[1947] = "",
	},
	[1944] = {
		[1940] = "",
		[1945] = "",
		[1948] = "",
		[1949] = "",
	},
	[1945] = {
		[1940] = "",
		[1944] = "",
		[1946] = "",
		[1948] = "",
		[1949] = "",
		[1950] = "",
	},
	[1946] = {
		[1943] = "",
		[1945] = "",
		[1947] = "",
		[1949] = "",
		[1950] = "",
		[1951] = "",
	},
	[1947] = {
		[1943] = "",
		[1946] = "",
		[1950] = "",
		[1951] = "",
	},
	[1948] = {
		[1944] = "",
		[1945] = "",
		[1949] = "",
		[1952] = "",
		[1953] = "",
	},
	[1949] = {
		[1944] = "",
		[1945] = "",
		[1946] = "",
		[1948] = "",
		[1950] = "",
		[1952] = "",
		[1953] = "",
		[1954] = "",
	},
	[1950] = {
		[1945] = "",
		[1946] = "",
		[1947] = "",
		[1949] = "",
		[1951] = "",
		[1953] = "",
		[1954] = "",
		[1955] = "",
	},
	[1951] = {
		[1946] = "",
		[1947] = "",
		[1950] = "",
		[1954] = "",
		[1955] = "",
	},
	[1952] = {
		[1915] = "",
		[1948] = "",
		[1949] = "",
		[1953] = "",
		[1956] = "",
		[1957] = "",
	},
	[1953] = {
		[1948] = "",
		[1949] = "",
		[1950] = "",
		[1952] = "",
		[1954] = "",
		[1956] = "",
		[1957] = "",
		[1958] = "",
	},
	[1954] = {
		[1949] = "",
		[1950] = "",
		[1951] = "",
		[1953] = "",
		[1955] = "",
		[1957] = "",
		[1958] = "",
		[1959] = "",
	},
	[1955] = {
		[1950] = "",
		[1951] = "",
		[1954] = "",
		[1958] = "",
		[1959] = "",
		[1982] = "",
		[1984] = "",
	},
	[1956] = {
		[1952] = "",
		[1953] = "",
		[1957] = "",
		[1961] = "",
		[3290] = "",
		[3305] = "",
	},
	[1957] = {
		[1952] = "",
		[1953] = "",
		[1954] = "",
		[1956] = "",
		[1958] = "",
		[1961] = "",
		[1962] = "",
	},
	[1958] = {
		[1953] = "",
		[1954] = "",
		[1955] = "",
		[1957] = "",
		[1959] = "",
		[1961] = "",
		[1962] = "",
		[1963] = "",
	},
	[1959] = {
		[1954] = "",
		[1955] = "",
		[1958] = "",
		[1962] = "",
		[1963] = "",
		[1982] = "",
		[1984] = "",
		[1986] = "",
	},
	[1961] = {
		[1956] = "",
		[1957] = "",
		[1958] = "",
		[1962] = "",
		[1965] = "",
		[1966] = "",
		[3290] = "",
		[3305] = "",
	},
	[1962] = {
		[1957] = "",
		[1958] = "",
		[1959] = "",
		[1961] = "",
		[1963] = "",
		[1965] = "",
		[1966] = "",
		[1967] = "",
	},
	[1963] = {
		[1958] = "",
		[1959] = "",
		[1962] = "",
		[1966] = "",
		[1967] = "",
		[1984] = "",
		[1986] = "",
		[1988] = "",
	},
	[1965] = {
		[1961] = "",
		[1962] = "",
		[1966] = "",
		[1969] = "",
		[1970] = "",
		[3290] = "",
		[3291] = "",
		[3304] = "",
	},
	[1966] = {
		[1961] = "",
		[1962] = "",
		[1963] = "",
		[1965] = "",
		[1967] = "",
		[1969] = "",
		[1970] = "",
		[1971] = "",
	},
	[1967] = {
		[1962] = "",
		[1963] = "",
		[1966] = "",
		[1970] = "",
		[1971] = "",
		[1986] = "",
		[1988] = "",
		[1990] = "",
	},
	[1969] = {
		[1965] = "",
		[1966] = "",
		[1970] = "",
		[1973] = "",
		[1974] = "",
		[3291] = "",
	},
	[1970] = {
		[1965] = "",
		[1966] = "",
		[1967] = "",
		[1969] = "",
		[1971] = "",
		[1973] = "",
		[1974] = "",
		[1975] = "",
	},
	[1971] = {
		[1966] = "",
		[1967] = "",
		[1970] = "",
		[1974] = "",
		[1975] = "",
		[1988] = "",
		[1990] = "",
		[1992] = "",
	},
	[1973] = {
		[1969] = "",
		[1970] = "",
		[1974] = "",
		[1977] = "",
		[1978] = "",
		[3291] = "",
	},
	[1974] = {
		[1969] = "",
		[1970] = "",
		[1971] = "",
		[1973] = "",
		[1975] = "",
		[1977] = "",
		[1978] = "",
		[1979] = "",
	},
	[1975] = {
		[1970] = "",
		[1971] = "",
		[1974] = "",
		[1978] = "",
		[1979] = "",
		[1990] = "",
		[1992] = "",
		[1994] = "",
	},
	[1977] = {
		[1973] = "",
		[1974] = "",
		[1978] = "",
		[3257] = "",
		[3260] = "",
	},
	[1978] = {
		[1973] = "",
		[1974] = "",
		[1975] = "",
		[1977] = "",
		[1979] = "",
		[2343] = "",
		[2344] = "",
	},
	[1979] = {
		[1974] = "",
		[1975] = "",
		[1978] = "",
		[1994] = "",
		[1996] = "",
		[2343] = "",
		[2344] = "",
	},
	[1980] = {
		[1981] = "",
		[1982] = "",
	},
	[1981] = {
		[1980] = "",
		[1982] = "",
	},
	[1982] = {
		[1980] = "",
		[1981] = "",
		[1984] = "",
		[1985] = "",
	},
	[1984] = {
		[1982] = "",
		[1985] = "",
		[1986] = "",
		[1987] = "",
	},
	[1985] = {
		[1982] = "",
		[1984] = "",
		[1986] = "",
		[1987] = "",
	},
	[1986] = {
		[1984] = "",
		[1985] = "",
		[1987] = "",
		[1988] = "",
		[1989] = "",
	},
	[1987] = {
		[1984] = "",
		[1985] = "",
		[1986] = "",
		[1988] = "",
		[1989] = "",
	},
	[1988] = {
		[1986] = "",
		[1987] = "",
		[1989] = "",
		[1990] = "",
		[1991] = "",
	},
	[1989] = {
		[1986] = "",
		[1987] = "",
		[1988] = "",
		[1990] = "",
		[1991] = "",
	},
	[1990] = {
		[1988] = "",
		[1989] = "",
		[1991] = "",
		[1992] = "",
		[1993] = "",
	},
	[1991] = {
		[1988] = "",
		[1989] = "",
		[1990] = "",
		[1992] = "",
		[1993] = "",
	},
	[1992] = {
		[1990] = "",
		[1991] = "",
		[1993] = "",
		[1994] = "",
		[1995] = "",
	},
	[1993] = {
		[1990] = "",
		[1991] = "",
		[1992] = "",
		[1994] = "",
		[1995] = "",
		[3466] = "",
	},
	[1994] = {
		[1992] = "",
		[1993] = "",
		[1995] = "",
		[1996] = "",
		[1997] = "",
	},
	[1995] = {
		[1992] = "",
		[1993] = "",
		[1994] = "",
		[1996] = "",
		[1997] = "",
		[2842] = "",
		[3466] = "",
	},
	[1996] = {
		[1994] = "",
		[1995] = "",
		[1997] = "",
		[2347] = "",
		[2348] = "",
		[2804] = "",
	},
	[1997] = {
		[1994] = "",
		[1995] = "",
		[1996] = "",
		[2804] = "",
		[2842] = "",
	},
	[1998] = {
		[1843] = "",
		[1850] = "",
		[1999] = "",
		[2005] = "",
		[2006] = "",
	},
	[1999] = {
		[1998] = "",
		[2005] = "",
		[2006] = "",
	},
	[2005] = {
		[1843] = "",
		[1850] = "",
		[1857] = "",
		[1998] = "",
		[1999] = "",
		[2006] = "",
		[2012] = "",
		[2013] = "",
	},
	[2006] = {
		[1998] = "",
		[1999] = "",
		[2005] = "",
		[2012] = "",
		[2013] = "",
	},
	[2010] = {
		[2011] = "",
		[2017] = "",
		[2018] = "",
	},
	[2011] = {
		[1952] = "",
		[1956] = "",
		[2010] = "",
		[2017] = "",
		[2018] = "",
	},
	[2012] = {
		[1850] = "",
		[1857] = "",
		[1864] = "",
		[2005] = "",
		[2006] = "",
		[2013] = "",
		[2019] = "",
		[2020] = "",
	},
	[2013] = {
		[2005] = "",
		[2006] = "",
		[2012] = "",
		[2019] = "",
		[2020] = "",
	},
	[2017] = {
		[2010] = "",
		[2011] = "",
		[2018] = "",
		[2023] = "",
		[2024] = "",
		[3292] = "",
	},
	[2018] = {
		[1956] = "",
		[1961] = "",
		[2010] = "",
		[2011] = "",
		[2017] = "",
		[2024] = "",
		[3292] = "",
	},
	[2019] = {
		[1857] = "",
		[1864] = "",
		[1871] = "",
		[2012] = "",
		[2013] = "",
		[2020] = "",
		[2026] = "",
		[2027] = "",
	},
	[2020] = {
		[2012] = "",
		[2013] = "",
		[2019] = "",
		[2021] = "",
		[2026] = "",
		[2027] = "",
		[2028] = "",
	},
	[2021] = {
		[2020] = "",
		[2022] = "",
		[2027] = "",
		[2028] = "",
		[2029] = "",
		[3296] = "Jump1",
	},
	[2022] = {
		[2021] = "",
		[2023] = "",
		[2028] = "",
		[2029] = "",
		[2030] = "",
		[3295] = "Jump1",
	},
	[2023] = {
		[2017] = "",
		[2022] = "",
		[2024] = "",
		[2029] = "",
		[2030] = "",
		[2031] = "",
		[3294] = "Jump1",
	},
	[2024] = {
		[2017] = "",
		[2018] = "",
		[2023] = "",
		[2030] = "",
		[2031] = "",
		[3292] = "",
	},
	[2026] = {
		[1864] = "",
		[1871] = "",
		[1878] = "",
		[2019] = "",
		[2020] = "",
		[2027] = "",
		[2033] = "",
		[2034] = "",
	},
	[2027] = {
		[2019] = "",
		[2020] = "",
		[2021] = "",
		[2026] = "",
		[2028] = "",
		[2033] = "",
		[2034] = "",
		[2035] = "",
	},
	[2028] = {
		[2020] = "",
		[2021] = "",
		[2022] = "",
		[2027] = "",
		[2029] = "",
		[2034] = "",
		[2035] = "",
		[2036] = "",
	},
	[2029] = {
		[2021] = "",
		[2022] = "",
		[2023] = "",
		[2028] = "",
		[2030] = "",
		[2035] = "",
		[2036] = "",
		[2037] = "",
	},
	[2030] = {
		[2022] = "",
		[2023] = "",
		[2024] = "",
		[2029] = "",
		[2031] = "",
		[2036] = "",
		[2037] = "",
		[2038] = "",
	},
	[2031] = {
		[2023] = "",
		[2024] = "",
		[2030] = "",
		[2037] = "",
		[2038] = "",
		[3292] = "",
		[3686] = "",
	},
	[2033] = {
		[1871] = "",
		[1878] = "",
		[1885] = "",
		[2026] = "",
		[2027] = "",
		[2034] = "",
		[2040] = "",
		[2041] = "",
	},
	[2034] = {
		[2026] = "",
		[2027] = "",
		[2028] = "",
		[2033] = "",
		[2035] = "",
		[2040] = "",
		[2041] = "",
		[2042] = "",
	},
	[2035] = {
		[2027] = "",
		[2028] = "",
		[2029] = "",
		[2034] = "",
		[2036] = "",
		[2041] = "",
		[2042] = "",
		[2043] = "",
	},
	[2036] = {
		[2028] = "",
		[2029] = "",
		[2030] = "",
		[2035] = "",
		[2037] = "",
		[2042] = "",
		[2043] = "",
		[2044] = "",
	},
	[2037] = {
		[2029] = "",
		[2030] = "",
		[2031] = "",
		[2036] = "",
		[2038] = "",
		[2043] = "",
		[2044] = "",
		[2045] = "",
	},
	[2038] = {
		[2030] = "",
		[2031] = "",
		[2037] = "",
		[2044] = "",
		[2045] = "",
	},
	[2039] = {
		[1969] = "",
		[1973] = "",
		[2046] = "",
		[3686] = "",
	},
	[2040] = {
		[1878] = "",
		[1885] = "",
		[2033] = "",
		[2034] = "",
		[2041] = "",
	},
	[2041] = {
		[2033] = "",
		[2034] = "",
		[2035] = "",
		[2040] = "",
		[2042] = "",
	},
	[2042] = {
		[2034] = "",
		[2035] = "",
		[2036] = "",
		[2041] = "",
		[2043] = "",
	},
	[2043] = {
		[2035] = "",
		[2036] = "",
		[2037] = "",
		[2042] = "",
		[2044] = "",
	},
	[2044] = {
		[2036] = "",
		[2037] = "",
		[2038] = "",
		[2043] = "",
		[2045] = "",
	},
	[2045] = {
		[2037] = "",
		[2038] = "",
		[2044] = "",
		[2046] = "",
	},
	[2046] = {
		[1973] = "",
		[1977] = "",
		[2039] = "",
		[2045] = "",
	},
	[2047] = {
		[2048] = "",
		[2051] = "",
		[2052] = "",
	},
	[2048] = {
		[2047] = "",
		[2049] = "",
		[2051] = "",
		[2052] = "",
		[2053] = "",
		[2105] = "",
	},
	[2049] = {
		[2048] = "",
		[2050] = "",
		[2052] = "",
		[2053] = "",
		[2054] = "",
		[2105] = "",
		[2106] = "",
	},
	[2050] = {
		[2049] = "",
		[2053] = "",
		[2054] = "",
		[2105] = "",
		[2106] = "",
		[2107] = "",
	},
	[2051] = {
		[2047] = "",
		[2048] = "",
		[2052] = "",
		[2055] = "",
		[2056] = "",
	},
	[2052] = {
		[2047] = "",
		[2048] = "",
		[2049] = "",
		[2051] = "",
		[2053] = "",
		[2055] = "",
		[2056] = "",
		[2057] = "",
		[3635] = "",
	},
	[2053] = {
		[2048] = "",
		[2049] = "",
		[2050] = "",
		[2052] = "",
		[2054] = "",
		[2056] = "",
		[2057] = "",
	},
	[2054] = {
		[2049] = "",
		[2050] = "",
		[2053] = "",
		[2057] = "",
	},
	[2055] = {
		[2051] = "",
		[2052] = "",
		[2056] = "",
		[2059] = "",
		[2060] = "",
	},
	[2056] = {
		[2051] = "",
		[2052] = "",
		[2053] = "",
		[2055] = "",
		[2057] = "",
		[2059] = "",
		[2060] = "",
		[2061] = "",
	},
	[2057] = {
		[2052] = "",
		[2053] = "",
		[2054] = "",
		[2056] = "",
		[2060] = "",
		[2061] = "",
		[2062] = "",
	},
	[2059] = {
		[2055] = "",
		[2056] = "",
		[2060] = "",
		[2063] = "",
		[2064] = "",
		[3467] = "",
		[3468] = "",
	},
	[2060] = {
		[2055] = "",
		[2056] = "",
		[2057] = "",
		[2059] = "",
		[2061] = "",
		[2063] = "",
		[2064] = "",
		[2065] = "",
	},
	[2061] = {
		[2056] = "",
		[2057] = "",
		[2060] = "",
		[2062] = "",
		[2064] = "",
		[2065] = "",
		[2066] = "",
	},
	[2062] = {
		[2057] = "",
		[2061] = "",
		[2065] = "",
		[2066] = "",
	},
	[2063] = {
		[2059] = "",
		[2060] = "",
		[2064] = "",
		[2067] = "",
		[2068] = "",
	},
	[2064] = {
		[2059] = "",
		[2060] = "",
		[2061] = "",
		[2063] = "",
		[2065] = "",
		[2067] = "",
		[2068] = "",
		[2069] = "",
	},
	[2065] = {
		[2060] = "",
		[2061] = "",
		[2062] = "",
		[2064] = "",
		[2066] = "",
		[2068] = "",
		[2069] = "",
		[2070] = "",
	},
	[2066] = {
		[2061] = "",
		[2062] = "",
		[2065] = "",
		[2069] = "",
		[2070] = "",
	},
	[2067] = {
		[2063] = "",
		[2064] = "",
		[2068] = "",
		[2071] = "",
		[2072] = "",
		[3466] = "",
	},
	[2068] = {
		[2063] = "",
		[2064] = "",
		[2065] = "",
		[2067] = "",
		[2069] = "",
		[2071] = "",
		[2072] = "",
		[2073] = "",
	},
	[2069] = {
		[2064] = "",
		[2065] = "",
		[2066] = "",
		[2068] = "",
		[2070] = "",
		[2072] = "",
		[2073] = "",
		[2074] = "",
	},
	[2070] = {
		[2065] = "",
		[2066] = "",
		[2069] = "",
		[2073] = "",
		[2074] = "",
	},
	[2071] = {
		[2067] = "",
		[2068] = "",
		[2072] = "",
		[2842] = "",
	},
	[2072] = {
		[2067] = "",
		[2068] = "",
		[2069] = "",
		[2071] = "",
		[2073] = "",
	},
	[2073] = {
		[2068] = "",
		[2069] = "",
		[2070] = "",
		[2072] = "",
		[2074] = "",
	},
	[2074] = {
		[2069] = "",
		[2070] = "",
		[2073] = "",
	},
	[2075] = {
		[2076] = "",
		[2078] = "",
		[2079] = "",
	},
	[2076] = {
		[2075] = "",
		[2077] = "",
		[2078] = "",
		[2079] = "",
		[2080] = "",
	},
	[2077] = {
		[2076] = "",
		[2079] = "",
		[2080] = "",
	},
	[2078] = {
		[2075] = "",
		[2076] = "",
		[2079] = "",
		[2081] = "",
		[2082] = "",
	},
	[2079] = {
		[2075] = "",
		[2076] = "",
		[2077] = "",
		[2078] = "",
		[2080] = "",
		[2081] = "",
		[2082] = "",
		[3465] = "",
	},
	[2080] = {
		[2076] = "",
		[2077] = "",
		[2079] = "",
		[2082] = "",
		[2120] = "",
		[3465] = "",
	},
	[2081] = {
		[2078] = "",
		[2079] = "",
		[2082] = "",
		[2084] = "",
		[2085] = "",
	},
	[2082] = {
		[2078] = "",
		[2079] = "",
		[2080] = "",
		[2081] = "",
		[2084] = "",
		[2085] = "",
		[3465] = "",
	},
	[2084] = {
		[2081] = "",
		[2082] = "",
		[2085] = "",
		[2087] = "",
		[2088] = "",
	},
	[2085] = {
		[2081] = "",
		[2082] = "",
		[2084] = "",
		[2087] = "",
		[2088] = "",
		[3465] = "",
	},
	[2087] = {
		[2084] = "",
		[2085] = "",
		[2088] = "",
		[2090] = "",
		[2091] = "",
	},
	[2088] = {
		[2084] = "",
		[2085] = "",
		[2087] = "",
		[2090] = "",
		[2091] = "",
		[3465] = "",
	},
	[2090] = {
		[2087] = "",
		[2088] = "",
		[2091] = "",
		[2093] = "",
		[2094] = "",
	},
	[2091] = {
		[2087] = "",
		[2088] = "",
		[2090] = "",
		[2093] = "",
		[2094] = "",
	},
	[2093] = {
		[2090] = "",
		[2091] = "",
		[2094] = "",
		[2096] = "",
		[2097] = "",
	},
	[2094] = {
		[2090] = "",
		[2091] = "",
		[2093] = "",
		[2096] = "",
		[2097] = "",
		[3469] = "",
	},
	[2096] = {
		[2093] = "",
		[2094] = "",
		[2097] = "",
		[2099] = "",
		[2100] = "",
	},
	[2097] = {
		[2093] = "",
		[2094] = "",
		[2096] = "",
		[2099] = "",
		[2100] = "",
		[3469] = "",
	},
	[2099] = {
		[2096] = "",
		[2097] = "",
		[2100] = "",
		[2103] = "",
		[3472] = "",
	},
	[2100] = {
		[2096] = "",
		[2097] = "",
		[2099] = "",
		[2103] = "",
		[3468] = "",
		[3469] = "",
		[3472] = "",
	},
	[2103] = {
		[2099] = "",
		[2100] = "",
		[2105] = "",
		[2106] = "",
		[2107] = "",
		[3468] = "",
		[3472] = "",
	},
	[2105] = {
		[2048] = "",
		[2049] = "",
		[2050] = "",
		[2103] = "",
		[2106] = "",
		[3472] = "",
	},
	[2106] = {
		[2049] = "",
		[2050] = "",
		[2103] = "",
		[2105] = "",
		[2107] = "",
		[3468] = "",
		[3472] = "",
	},
	[2107] = {
		[2050] = "",
		[2103] = "",
		[2106] = "",
		[3468] = "",
	},
	[2120] = {
		[2080] = "",
		[2121] = "",
		[3465] = "",
	},
	[2121] = {
		[2120] = "",
		[2122] = "",
	},
	[2122] = {
		[2121] = "",
		[2123] = "",
	},
	[2123] = {
		[2122] = "",
		[2124] = "",
	},
	[2124] = {
		[2123] = "",
		[2125] = "",
	},
	[2125] = {
		[2124] = "",
		[2126] = "",
	},
	[2126] = {
		[2125] = "",
		[2127] = "",
	},
	[2127] = {
		[2126] = "",
		[2128] = "",
	},
	[2128] = {
		[2127] = "",
		[2129] = "",
	},
	[2129] = {
		[2128] = "",
		[2130] = "",
	},
	[2130] = {
		[2129] = "",
		[2131] = "",
	},
	[2131] = {
		[2130] = "",
	},
	[2144] = {
		[2145] = "",
		[2148] = "",
		[2149] = "",
	},
	[2145] = {
		[2144] = "",
		[2146] = "",
		[2148] = "",
		[2149] = "",
		[2150] = "",
	},
	[2146] = {
		[2145] = "",
		[2147] = "",
		[2149] = "",
		[2150] = "",
		[2151] = "",
	},
	[2147] = {
		[2146] = "",
		[2150] = "",
		[2151] = "",
	},
	[2148] = {
		[2144] = "",
		[2145] = "",
		[2149] = "",
		[2152] = "",
		[2153] = "",
		[3468] = "",
		[3469] = "",
		[3470] = "",
		[3471] = "",
	},
	[2149] = {
		[2144] = "",
		[2145] = "",
		[2146] = "",
		[2148] = "",
		[2150] = "",
		[2152] = "",
		[2153] = "",
		[2154] = "",
	},
	[2150] = {
		[2145] = "",
		[2146] = "",
		[2147] = "",
		[2149] = "",
		[2151] = "",
		[2153] = "",
		[2154] = "",
		[2155] = "",
	},
	[2151] = {
		[2146] = "",
		[2147] = "",
		[2150] = "",
		[2154] = "",
		[2155] = "",
	},
	[2152] = {
		[2107] = "",
		[2148] = "",
		[2149] = "",
		[2153] = "",
		[2156] = "",
		[2157] = "",
		[3468] = "",
	},
	[2153] = {
		[2148] = "",
		[2149] = "",
		[2150] = "",
		[2152] = "",
		[2154] = "",
		[2156] = "",
		[2157] = "",
		[2158] = "",
	},
	[2154] = {
		[2149] = "",
		[2150] = "",
		[2151] = "",
		[2153] = "",
		[2155] = "",
		[2157] = "",
		[2158] = "",
		[2159] = "",
	},
	[2155] = {
		[2150] = "",
		[2151] = "",
		[2154] = "",
		[2158] = "",
		[2159] = "",
	},
	[2156] = {
		[2050] = "",
		[2100] = "",
		[2152] = "",
		[2153] = "",
		[2157] = "",
	},
	[2157] = {
		[2152] = "",
		[2153] = "",
		[2154] = "",
		[2156] = "",
		[2158] = "",
		[3470] = "",
		[3471] = "",
	},
	[2158] = {
		[2153] = "",
		[2154] = "",
		[2155] = "",
		[2157] = "",
		[2159] = "",
		[3470] = "",
		[3471] = "",
	},
	[2159] = {
		[2154] = "",
		[2155] = "",
		[2158] = "",
		[3470] = "",
		[3471] = "",
	},
	[2168] = {
		[2169] = "",
		[2170] = "",
		[2171] = "",
		[2172] = "",
		[3604] = "",
		[3605] = "",
		[3622] = "Jump1",
		[3623] = "Jump1",
	},
	[2169] = {
		[2168] = "",
		[2171] = "",
		[2172] = "",
		[3604] = "",
		[3605] = "",
	},
	[2170] = {
		[2168] = "",
		[2171] = "",
		[2173] = "",
		[2174] = "",
		[3623] = "Jump1",
		[3624] = "Jump1",
	},
	[2171] = {
		[2168] = "",
		[2169] = "",
		[2170] = "",
		[2172] = "",
		[2173] = "",
		[2174] = "",
		[2175] = "",
		[3623] = "Jump1",
	},
	[2172] = {
		[2168] = "",
		[2169] = "",
		[2171] = "",
		[2174] = "",
		[2175] = "",
	},
	[2173] = {
		[2170] = "",
		[2171] = "",
		[2174] = "",
		[2176] = "",
		[2177] = "",
		[3620] = "",
		[3623] = "Jump1",
		[3624] = "Jump1",
	},
	[2174] = {
		[2170] = "",
		[2171] = "",
		[2172] = "",
		[2173] = "",
		[2175] = "",
		[2176] = "",
		[2177] = "",
		[2178] = "",
	},
	[2175] = {
		[2171] = "",
		[2172] = "",
		[2174] = "",
		[2177] = "",
		[2178] = "",
	},
	[2176] = {
		[806] = "",
		[807] = "",
		[2173] = "",
		[2174] = "",
		[2177] = "",
		[3620] = "",
		[3624] = "Jump1",
	},
	[2177] = {
		[807] = "",
		[808] = "",
		[2173] = "",
		[2174] = "",
		[2175] = "",
		[2176] = "",
		[2178] = "",
	},
	[2178] = {
		[808] = "",
		[809] = "",
		[2174] = "",
		[2175] = "",
		[2177] = "",
	},
	[2179] = {
		[1319] = "",
		[1320] = "",
		[2180] = "",
		[2183] = "",
		[2184] = "",
		[2819] = "",
		[2820] = "",
	},
	[2180] = {
		[1319] = "",
		[1320] = "",
		[1321] = "",
		[2179] = "",
		[2181] = "",
		[2183] = "",
		[2184] = "",
		[2185] = "",
	},
	[2181] = {
		[1320] = "",
		[1321] = "",
		[1322] = "",
		[2180] = "",
		[2182] = "",
		[2184] = "",
		[2185] = "",
		[2186] = "",
	},
	[2182] = {
		[897] = "",
		[901] = "",
		[905] = "",
		[1321] = "",
		[1322] = "",
		[2181] = "",
		[2185] = "",
		[2186] = "",
	},
	[2183] = {
		[2179] = "",
		[2180] = "",
		[2184] = "",
		[2187] = "",
		[2188] = "",
		[2818] = "",
		[2819] = "",
	},
	[2184] = {
		[2179] = "",
		[2180] = "",
		[2181] = "",
		[2183] = "",
		[2185] = "",
		[2187] = "",
		[2188] = "",
		[2189] = "",
	},
	[2185] = {
		[2180] = "",
		[2181] = "",
		[2182] = "",
		[2184] = "",
		[2186] = "",
		[2188] = "",
		[2189] = "",
		[2190] = "",
	},
	[2186] = {
		[901] = "",
		[905] = "",
		[909] = "",
		[2181] = "",
		[2182] = "",
		[2185] = "",
		[2189] = "",
		[2190] = "",
	},
	[2187] = {
		[2183] = "",
		[2184] = "",
		[2188] = "",
		[2191] = "",
		[2192] = "",
		[2818] = "",
		[2819] = "",
	},
	[2188] = {
		[2183] = "",
		[2184] = "",
		[2185] = "",
		[2187] = "",
		[2189] = "",
		[2191] = "",
		[2192] = "",
		[2193] = "",
	},
	[2189] = {
		[2184] = "",
		[2185] = "",
		[2186] = "",
		[2188] = "",
		[2190] = "",
		[2192] = "",
		[2193] = "",
		[2194] = "",
	},
	[2190] = {
		[905] = "",
		[909] = "",
		[913] = "",
		[2185] = "",
		[2186] = "",
		[2189] = "",
		[2193] = "",
		[2194] = "",
	},
	[2191] = {
		[2187] = "",
		[2188] = "",
		[2192] = "",
		[2195] = "",
		[2196] = "",
		[2362] = "",
		[2364] = "",
	},
	[2192] = {
		[2187] = "",
		[2188] = "",
		[2189] = "",
		[2191] = "",
		[2193] = "",
		[2195] = "",
		[2196] = "",
		[2197] = "",
	},
	[2193] = {
		[2188] = "",
		[2189] = "",
		[2190] = "",
		[2192] = "",
		[2194] = "",
		[2196] = "",
		[2197] = "",
		[2198] = "",
	},
	[2194] = {
		[909] = "",
		[913] = "",
		[917] = "",
		[2189] = "",
		[2190] = "",
		[2193] = "",
		[2197] = "",
		[2198] = "",
	},
	[2195] = {
		[2191] = "",
		[2192] = "",
		[2196] = "",
		[2199] = "",
		[2200] = "",
		[2362] = "",
		[2364] = "",
		[2366] = "",
	},
	[2196] = {
		[2191] = "",
		[2192] = "",
		[2193] = "",
		[2195] = "",
		[2197] = "",
		[2199] = "",
		[2200] = "",
		[2201] = "",
	},
	[2197] = {
		[2192] = "",
		[2193] = "",
		[2194] = "",
		[2196] = "",
		[2198] = "",
		[2200] = "",
		[2201] = "",
		[2202] = "",
	},
	[2198] = {
		[913] = "",
		[917] = "",
		[921] = "",
		[2193] = "",
		[2194] = "",
		[2197] = "",
		[2201] = "",
		[2202] = "",
	},
	[2199] = {
		[2195] = "",
		[2196] = "",
		[2200] = "",
		[2364] = "",
		[2366] = "",
	},
	[2200] = {
		[2195] = "",
		[2196] = "",
		[2197] = "",
		[2199] = "",
		[2201] = "",
	},
	[2201] = {
		[2196] = "",
		[2197] = "",
		[2198] = "",
		[2200] = "",
		[2202] = "",
	},
	[2202] = {
		[917] = "",
		[921] = "",
		[2197] = "",
		[2198] = "",
		[2201] = "",
	},
	[2203] = {
		[2204] = "",
		[2210] = "",
		[2211] = "",
		[2358] = "",
		[2808] = "",
	},
	[2204] = {
		[2203] = "",
		[2205] = "",
		[2210] = "",
		[2211] = "",
		[2212] = "",
		[2358] = "",
		[2359] = "",
		[2808] = "",
	},
	[2205] = {
		[2204] = "",
		[2206] = "",
		[2211] = "",
		[2212] = "",
		[2213] = "",
		[2355] = "",
		[2358] = "",
		[2359] = "",
		[2360] = "",
	},
	[2206] = {
		[2205] = "",
		[2207] = "",
		[2212] = "",
		[2213] = "",
		[2214] = "",
		[2358] = "",
		[2359] = "",
		[2360] = "",
	},
	[2207] = {
		[2206] = "",
		[2208] = "",
		[2213] = "",
		[2214] = "",
		[2215] = "",
		[2357] = "",
		[2359] = "",
		[2360] = "",
		[2855] = "",
		[2856] = "",
	},
	[2208] = {
		[2207] = "",
		[2214] = "",
		[2215] = "",
		[2360] = "",
		[2846] = "",
		[2856] = "",
	},
	[2210] = {
		[2203] = "",
		[2204] = "",
		[2211] = "",
		[2217] = "",
		[2218] = "",
	},
	[2211] = {
		[2203] = "",
		[2204] = "",
		[2205] = "",
		[2210] = "",
		[2212] = "",
		[2217] = "",
		[2218] = "",
		[2219] = "",
	},
	[2212] = {
		[2204] = "",
		[2205] = "",
		[2206] = "",
		[2211] = "",
		[2213] = "",
		[2218] = "",
		[2219] = "",
		[2220] = "",
	},
	[2213] = {
		[2205] = "",
		[2206] = "",
		[2207] = "",
		[2212] = "",
		[2214] = "",
		[2219] = "",
		[2220] = "",
		[2221] = "",
	},
	[2214] = {
		[2206] = "",
		[2207] = "",
		[2208] = "",
		[2213] = "",
		[2215] = "",
		[2220] = "",
		[2221] = "",
		[2222] = "",
	},
	[2215] = {
		[2207] = "",
		[2208] = "",
		[2214] = "",
		[2221] = "",
		[2222] = "",
		[2846] = "",
	},
	[2217] = {
		[2210] = "",
		[2211] = "",
	},
	[2218] = {
		[2210] = "",
		[2211] = "",
		[2212] = "",
		[2219] = "",
		[2224] = "",
		[2225] = "",
		[2226] = "",
	},
	[2219] = {
		[2211] = "",
		[2212] = "",
		[2213] = "",
		[2218] = "",
		[2220] = "",
		[2225] = "",
		[2226] = "",
		[2227] = "",
	},
	[2220] = {
		[2212] = "",
		[2213] = "",
		[2214] = "",
		[2219] = "",
		[2221] = "",
		[2226] = "",
		[2227] = "",
		[2228] = "",
	},
	[2221] = {
		[2213] = "",
		[2214] = "",
		[2215] = "",
		[2220] = "",
		[2222] = "",
		[2227] = "",
		[2228] = "",
		[2229] = "",
	},
	[2222] = {
		[2214] = "",
		[2215] = "",
		[2221] = "",
		[2228] = "",
		[2229] = "",
	},
	[2224] = {
		[2218] = "",
		[2225] = "",
		[2231] = "",
		[2232] = "",
		[2812] = "",
	},
	[2225] = {
		[2218] = "",
		[2219] = "",
		[2224] = "",
		[2226] = "",
		[2231] = "",
		[2232] = "",
		[2233] = "",
	},
	[2226] = {
		[2218] = "",
		[2219] = "",
		[2220] = "",
		[2225] = "",
		[2227] = "",
		[2232] = "",
		[2233] = "",
		[2234] = "",
	},
	[2227] = {
		[2219] = "",
		[2220] = "",
		[2221] = "",
		[2226] = "",
		[2228] = "",
		[2233] = "",
		[2234] = "",
		[2235] = "",
	},
	[2228] = {
		[2220] = "",
		[2221] = "",
		[2222] = "",
		[2227] = "",
		[2229] = "",
		[2234] = "",
		[2235] = "",
		[2236] = "",
	},
	[2229] = {
		[2221] = "",
		[2222] = "",
		[2228] = "",
		[2235] = "",
		[2236] = "",
	},
	[2231] = {
		[2224] = "",
		[2225] = "",
		[2232] = "",
		[2238] = "",
		[2239] = "",
		[2812] = "",
		[2814] = "",
	},
	[2232] = {
		[2224] = "",
		[2225] = "",
		[2226] = "",
		[2231] = "",
		[2233] = "",
		[2238] = "",
		[2239] = "",
		[2240] = "",
	},
	[2233] = {
		[2225] = "",
		[2226] = "",
		[2227] = "",
		[2232] = "",
		[2234] = "",
		[2239] = "",
		[2240] = "",
		[2241] = "",
	},
	[2234] = {
		[2226] = "",
		[2227] = "",
		[2228] = "",
		[2233] = "",
		[2235] = "",
		[2240] = "",
		[2241] = "",
		[2242] = "",
	},
	[2235] = {
		[2227] = "",
		[2228] = "",
		[2229] = "",
		[2234] = "",
		[2236] = "",
		[2241] = "",
		[2242] = "",
		[2243] = "",
	},
	[2236] = {
		[2228] = "",
		[2229] = "",
		[2235] = "",
		[2242] = "",
		[2243] = "",
	},
	[2238] = {
		[872] = "",
		[2231] = "",
		[2232] = "",
		[2239] = "",
		[2245] = "",
		[2246] = "",
		[2809] = "",
		[2812] = "",
	},
	[2239] = {
		[2231] = "",
		[2232] = "",
		[2233] = "",
		[2238] = "",
		[2240] = "",
		[2245] = "",
		[2246] = "",
		[2247] = "",
	},
	[2240] = {
		[2232] = "",
		[2233] = "",
		[2234] = "",
		[2239] = "",
		[2241] = "",
		[2246] = "",
		[2247] = "",
		[2248] = "",
	},
	[2241] = {
		[2233] = "",
		[2234] = "",
		[2235] = "",
		[2240] = "",
		[2242] = "",
		[2247] = "",
		[2248] = "",
		[2249] = "",
	},
	[2242] = {
		[2234] = "",
		[2235] = "",
		[2236] = "",
		[2241] = "",
		[2243] = "",
		[2248] = "",
		[2249] = "",
		[2250] = "",
	},
	[2243] = {
		[2235] = "",
		[2236] = "",
		[2242] = "",
		[2249] = "",
		[2250] = "",
	},
	[2245] = {
		[872] = "",
		[876] = "",
		[2238] = "",
		[2239] = "",
		[2246] = "",
		[2252] = "",
		[2253] = "",
		[2809] = "",
	},
	[2246] = {
		[2238] = "",
		[2239] = "",
		[2240] = "",
		[2245] = "",
		[2247] = "",
		[2252] = "",
		[2253] = "",
		[2254] = "",
	},
	[2247] = {
		[2239] = "",
		[2240] = "",
		[2241] = "",
		[2246] = "",
		[2248] = "",
		[2253] = "",
		[2254] = "",
		[2255] = "",
	},
	[2248] = {
		[2240] = "",
		[2241] = "",
		[2242] = "",
		[2247] = "",
		[2249] = "",
		[2254] = "",
		[2255] = "",
		[2256] = "",
	},
	[2249] = {
		[2241] = "",
		[2242] = "",
		[2243] = "",
		[2248] = "",
		[2250] = "",
		[2255] = "",
		[2256] = "",
		[2257] = "",
	},
	[2250] = {
		[2242] = "",
		[2243] = "",
		[2249] = "",
		[2256] = "",
		[2257] = "",
	},
	[2252] = {
		[872] = "",
		[876] = "",
		[2245] = "",
		[2246] = "",
		[2253] = "",
		[2259] = "",
		[2260] = "",
	},
	[2253] = {
		[2245] = "",
		[2246] = "",
		[2247] = "",
		[2252] = "",
		[2254] = "",
		[2259] = "",
		[2260] = "",
		[2261] = "",
	},
	[2254] = {
		[2246] = "",
		[2247] = "",
		[2248] = "",
		[2253] = "",
		[2255] = "",
		[2260] = "",
		[2261] = "",
		[2262] = "",
	},
	[2255] = {
		[2247] = "",
		[2248] = "",
		[2249] = "",
		[2254] = "",
		[2256] = "",
		[2261] = "",
		[2262] = "",
		[2263] = "",
	},
	[2256] = {
		[2248] = "",
		[2249] = "",
		[2250] = "",
		[2255] = "",
		[2257] = "",
		[2262] = "",
		[2263] = "",
		[2264] = "",
	},
	[2257] = {
		[2249] = "",
		[2250] = "",
		[2256] = "",
		[2263] = "",
		[2264] = "",
	},
	[2259] = {
		[2252] = "",
		[2253] = "",
		[2260] = "",
		[2267] = "",
	},
	[2260] = {
		[2252] = "",
		[2253] = "",
		[2254] = "",
		[2259] = "",
		[2261] = "",
		[2267] = "",
		[2268] = "",
	},
	[2261] = {
		[2253] = "",
		[2254] = "",
		[2255] = "",
		[2260] = "",
		[2262] = "",
		[2267] = "",
		[2268] = "",
		[2269] = "",
	},
	[2262] = {
		[2254] = "",
		[2255] = "",
		[2256] = "",
		[2261] = "",
		[2263] = "",
		[2268] = "",
		[2269] = "",
		[2270] = "",
	},
	[2263] = {
		[2255] = "",
		[2256] = "",
		[2257] = "",
		[2262] = "",
		[2264] = "",
		[2269] = "",
		[2270] = "",
		[2271] = "",
	},
	[2264] = {
		[2256] = "",
		[2257] = "",
		[2263] = "",
		[2270] = "",
		[2271] = "",
	},
	[2267] = {
		[2259] = "",
		[2260] = "",
		[2261] = "",
		[2268] = "",
		[2274] = "",
		[2275] = "",
	},
	[2268] = {
		[2260] = "",
		[2261] = "",
		[2262] = "",
		[2267] = "",
		[2269] = "",
		[2274] = "",
		[2275] = "",
		[2276] = "",
	},
	[2269] = {
		[2261] = "",
		[2262] = "",
		[2263] = "",
		[2268] = "",
		[2270] = "",
		[2275] = "",
		[2276] = "",
		[2277] = "",
	},
	[2270] = {
		[2262] = "",
		[2263] = "",
		[2264] = "",
		[2269] = "",
		[2271] = "",
		[2276] = "",
		[2277] = "",
		[2278] = "",
	},
	[2271] = {
		[2263] = "",
		[2264] = "",
		[2270] = "",
		[2277] = "",
		[2278] = "",
	},
	[2273] = {
		[892] = "",
		[2274] = "",
		[2280] = "",
		[2848] = "",
	},
	[2274] = {
		[2267] = "",
		[2268] = "",
		[2273] = "",
		[2275] = "",
		[2280] = "",
		[2282] = "",
		[2848] = "",
	},
	[2275] = {
		[2267] = "",
		[2268] = "",
		[2269] = "",
		[2274] = "",
		[2276] = "",
		[2282] = "",
		[2283] = "",
	},
	[2276] = {
		[2268] = "",
		[2269] = "",
		[2270] = "",
		[2275] = "",
		[2277] = "",
		[2282] = "",
		[2283] = "",
		[2284] = "",
	},
	[2277] = {
		[2269] = "",
		[2270] = "",
		[2271] = "",
		[2276] = "",
		[2278] = "",
		[2283] = "",
		[2284] = "",
		[2285] = "",
	},
	[2278] = {
		[2270] = "",
		[2271] = "",
		[2277] = "",
		[2284] = "",
		[2285] = "",
	},
	[2280] = {
		[892] = "",
		[896] = "",
		[2273] = "",
		[2274] = "",
		[2287] = "",
		[2848] = "",
		[2849] = "",
	},
	[2282] = {
		[2274] = "",
		[2275] = "",
		[2276] = "",
		[2283] = "",
		[2289] = "",
		[2290] = "",
		[2847] = "",
	},
	[2283] = {
		[2275] = "",
		[2276] = "",
		[2277] = "",
		[2282] = "",
		[2284] = "",
		[2289] = "",
		[2290] = "",
		[2291] = "",
	},
	[2284] = {
		[2276] = "",
		[2277] = "",
		[2278] = "",
		[2283] = "",
		[2285] = "",
		[2290] = "",
		[2291] = "",
		[2292] = "",
	},
	[2285] = {
		[2277] = "",
		[2278] = "",
		[2284] = "",
		[2291] = "",
		[2292] = "",
	},
	[2287] = {
		[892] = "",
		[896] = "",
		[900] = "",
		[2280] = "",
		[2294] = "",
		[2295] = "",
		[2848] = "",
		[2849] = "",
	},
	[2289] = {
		[2282] = "",
		[2283] = "",
		[2290] = "",
		[2295] = "",
		[2296] = "",
		[2297] = "",
		[2847] = "",
	},
	[2290] = {
		[2282] = "",
		[2283] = "",
		[2284] = "",
		[2289] = "",
		[2291] = "",
		[2296] = "",
		[2297] = "",
		[2298] = "",
	},
	[2291] = {
		[2283] = "",
		[2284] = "",
		[2285] = "",
		[2290] = "",
		[2292] = "",
		[2297] = "",
		[2298] = "",
		[2299] = "",
	},
	[2292] = {
		[2284] = "",
		[2285] = "",
		[2291] = "",
		[2298] = "",
		[2299] = "",
	},
	[2294] = {
		[896] = "",
		[900] = "",
		[2287] = "",
		[2295] = "",
		[2302] = "",
		[2849] = "",
	},
	[2295] = {
		[2287] = "",
		[2289] = "",
		[2294] = "",
		[2296] = "",
		[2302] = "",
		[2303] = "",
		[2849] = "",
	},
	[2296] = {
		[2289] = "",
		[2290] = "",
		[2295] = "",
		[2297] = "",
		[2302] = "",
		[2303] = "",
		[2304] = "",
	},
	[2297] = {
		[2289] = "",
		[2290] = "",
		[2291] = "",
		[2296] = "",
		[2298] = "",
		[2303] = "",
		[2304] = "",
		[2305] = "",
	},
	[2298] = {
		[2290] = "",
		[2291] = "",
		[2292] = "",
		[2297] = "",
		[2299] = "",
		[2304] = "",
		[2305] = "",
		[2306] = "",
	},
	[2299] = {
		[2291] = "",
		[2292] = "",
		[2298] = "",
		[2305] = "",
		[2306] = "",
	},
	[2302] = {
		[2294] = "",
		[2295] = "",
		[2296] = "",
		[2303] = "",
		[2309] = "",
		[2310] = "",
	},
	[2303] = {
		[2295] = "",
		[2296] = "",
		[2297] = "",
		[2302] = "",
		[2304] = "",
		[2309] = "",
		[2310] = "",
		[2311] = "",
	},
	[2304] = {
		[2296] = "",
		[2297] = "",
		[2298] = "",
		[2303] = "",
		[2305] = "",
		[2310] = "",
		[2311] = "",
		[2312] = "",
	},
	[2305] = {
		[2297] = "",
		[2298] = "",
		[2299] = "",
		[2304] = "",
		[2306] = "",
		[2311] = "",
		[2312] = "",
		[2313] = "",
	},
	[2306] = {
		[2298] = "",
		[2299] = "",
		[2305] = "",
		[2312] = "",
		[2313] = "",
	},
	[2309] = {
		[2302] = "",
		[2303] = "",
		[2310] = "",
		[2315] = "",
		[2316] = "",
		[2317] = "",
	},
	[2310] = {
		[2302] = "",
		[2303] = "",
		[2304] = "",
		[2309] = "",
		[2311] = "",
		[2316] = "",
		[2317] = "",
		[2318] = "",
	},
	[2311] = {
		[2303] = "",
		[2304] = "",
		[2305] = "",
		[2310] = "",
		[2312] = "",
		[2317] = "",
		[2318] = "",
		[2319] = "",
	},
	[2312] = {
		[2304] = "",
		[2305] = "",
		[2306] = "",
		[2311] = "",
		[2313] = "",
		[2318] = "",
		[2319] = "",
		[2320] = "",
	},
	[2313] = {
		[2305] = "",
		[2306] = "",
		[2312] = "",
		[2319] = "",
		[2320] = "",
		[2321] = "",
	},
	[2315] = {
		[2309] = "",
		[2316] = "",
		[2322] = "",
		[2323] = "",
	},
	[2316] = {
		[2309] = "",
		[2310] = "",
		[2315] = "",
		[2317] = "",
		[2322] = "",
		[2323] = "",
		[2324] = "",
	},
	[2317] = {
		[2309] = "",
		[2310] = "",
		[2311] = "",
		[2316] = "",
		[2318] = "",
		[2323] = "",
		[2324] = "",
		[2325] = "",
	},
	[2318] = {
		[2310] = "",
		[2311] = "",
		[2312] = "",
		[2317] = "",
		[2319] = "",
		[2324] = "",
		[2325] = "",
		[2326] = "",
	},
	[2319] = {
		[2311] = "",
		[2312] = "",
		[2313] = "",
		[2318] = "",
		[2320] = "",
		[2325] = "",
		[2326] = "",
	},
	[2320] = {
		[2312] = "",
		[2313] = "",
		[2319] = "",
		[2321] = "",
		[2326] = "",
	},
	[2321] = {
		[2313] = "",
		[2320] = "",
		[2730] = "MultiJump",
		[2731] = "MultiJump",
	},
	[2322] = {
		[2315] = "",
		[2316] = "",
		[2323] = "",
		[2329] = "",
		[2330] = "",
	},
	[2323] = {
		[2315] = "",
		[2316] = "",
		[2317] = "",
		[2322] = "",
		[2324] = "",
		[2329] = "",
		[2330] = "",
		[2331] = "",
	},
	[2324] = {
		[2316] = "",
		[2317] = "",
		[2318] = "",
		[2323] = "",
		[2325] = "",
		[2330] = "",
		[2331] = "",
		[2332] = "",
	},
	[2325] = {
		[2317] = "",
		[2318] = "",
		[2319] = "",
		[2324] = "",
		[2326] = "",
		[2331] = "",
		[2332] = "",
		[2333] = "",
	},
	[2326] = {
		[2318] = "",
		[2319] = "",
		[2320] = "",
		[2325] = "",
		[2332] = "",
		[2333] = "",
		[2729] = "Jump",
	},
	[2329] = {
		[2322] = "",
		[2323] = "",
		[2330] = "",
		[2336] = "",
		[2337] = "",
	},
	[2330] = {
		[2322] = "",
		[2323] = "",
		[2324] = "",
		[2329] = "",
		[2331] = "",
		[2336] = "",
		[2337] = "",
		[2338] = "",
	},
	[2331] = {
		[2323] = "",
		[2324] = "",
		[2325] = "",
		[2330] = "",
		[2332] = "",
		[2337] = "",
		[2338] = "",
		[2339] = "",
	},
	[2332] = {
		[2324] = "",
		[2325] = "",
		[2326] = "",
		[2331] = "",
		[2333] = "",
		[2338] = "",
		[2339] = "",
		[2340] = "",
	},
	[2333] = {
		[2325] = "",
		[2326] = "",
		[2332] = "",
		[2339] = "",
		[2340] = "",
		[2729] = "Jump",
	},
	[2336] = {
		[2329] = "",
		[2330] = "",
		[2337] = "",
	},
	[2337] = {
		[2329] = "",
		[2330] = "",
		[2331] = "",
		[2336] = "",
		[2338] = "",
	},
	[2338] = {
		[2330] = "",
		[2331] = "",
		[2332] = "",
		[2337] = "",
		[2339] = "",
		[2795] = "",
	},
	[2339] = {
		[2331] = "",
		[2332] = "",
		[2333] = "",
		[2338] = "",
		[2340] = "",
	},
	[2340] = {
		[2332] = "",
		[2333] = "",
		[2339] = "",
	},
	[2343] = {
		[2344] = "",
		[2346] = "",
		[2347] = "",
	},
	[2344] = {
		[2343] = "",
		[2346] = "",
		[2347] = "",
		[2348] = "",
	},
	[2346] = {
		[2343] = "",
		[2344] = "",
		[2347] = "",
		[2349] = "",
		[2350] = "",
	},
	[2347] = {
		[2343] = "",
		[2344] = "",
		[2346] = "",
		[2348] = "",
		[2349] = "",
		[2350] = "",
		[2351] = "",
	},
	[2348] = {
		[2344] = "",
		[2347] = "",
		[2350] = "",
		[2351] = "",
	},
	[2349] = {
		[2346] = "",
		[2347] = "",
		[2350] = "",
		[2352] = "",
		[2353] = "",
		[2805] = "",
	},
	[2350] = {
		[2346] = "",
		[2347] = "",
		[2348] = "",
		[2349] = "",
		[2351] = "",
		[2352] = "",
		[2353] = "",
		[2354] = "",
	},
	[2351] = {
		[2347] = "",
		[2348] = "",
		[2350] = "",
		[2353] = "",
		[2354] = "",
	},
	[2352] = {
		[2349] = "",
		[2350] = "",
		[2353] = "",
		[2355] = "",
		[2356] = "",
		[2805] = "",
	},
	[2353] = {
		[2349] = "",
		[2350] = "",
		[2351] = "",
		[2352] = "",
		[2354] = "",
		[2355] = "",
		[2356] = "",
		[2357] = "",
	},
	[2354] = {
		[2350] = "",
		[2351] = "",
		[2353] = "",
		[2356] = "",
		[2357] = "",
		[2851] = "",
		[2858] = "",
	},
	[2355] = {
		[2205] = "",
		[2352] = "",
		[2353] = "",
		[2356] = "",
		[2358] = "",
		[2359] = "",
		[2805] = "",
		[2807] = "",
		[2808] = "",
	},
	[2356] = {
		[2352] = "",
		[2353] = "",
		[2354] = "",
		[2355] = "",
		[2357] = "",
		[2358] = "",
		[2359] = "",
		[2360] = "",
	},
	[2357] = {
		[2207] = "",
		[2353] = "",
		[2354] = "",
		[2356] = "",
		[2359] = "",
		[2360] = "",
		[2851] = "",
		[2858] = "",
	},
	[2358] = {
		[2203] = "",
		[2204] = "",
		[2205] = "",
		[2206] = "",
		[2355] = "",
		[2356] = "",
		[2359] = "",
		[2807] = "",
		[2808] = "",
	},
	[2359] = {
		[2204] = "",
		[2205] = "",
		[2206] = "",
		[2207] = "",
		[2355] = "",
		[2356] = "",
		[2357] = "",
		[2358] = "",
		[2360] = "",
	},
	[2360] = {
		[2205] = "",
		[2206] = "",
		[2207] = "",
		[2208] = "",
		[2356] = "",
		[2357] = "",
		[2359] = "",
		[2796] = "",
		[2850] = "",
		[2855] = "",
		[2858] = "",
	},
	[2361] = {
		[283] = "",
		[288] = "",
		[2362] = "",
		[2363] = "",
		[2364] = "",
	},
	[2362] = {
		[2191] = "",
		[2195] = "",
		[2361] = "",
		[2363] = "",
		[2364] = "",
	},
	[2363] = {
		[283] = "",
		[288] = "",
		[293] = "",
		[2361] = "",
		[2362] = "",
		[2364] = "",
		[2366] = "",
		[2854] = "",
	},
	[2364] = {
		[2191] = "",
		[2195] = "",
		[2199] = "",
		[2361] = "",
		[2362] = "",
		[2363] = "",
		[2366] = "",
		[2854] = "",
	},
	[2366] = {
		[2195] = "",
		[2199] = "",
		[2363] = "",
		[2364] = "",
		[2854] = "",
	},
	[2367] = {
		[2199] = "",
		[2200] = "",
		[2368] = "",
		[2374] = "",
		[2375] = "",
		[2861] = "Jump",
	},
	[2368] = {
		[2200] = "",
		[2201] = "",
		[2367] = "",
		[2369] = "",
		[2374] = "",
		[2375] = "",
		[2376] = "",
	},
	[2369] = {
		[2201] = "",
		[2202] = "",
		[2368] = "",
		[2370] = "",
		[2375] = "",
		[2376] = "",
		[2377] = "",
	},
	[2370] = {
		[921] = "",
		[2202] = "",
		[2369] = "",
		[2371] = "",
		[2376] = "",
		[2377] = "",
		[2378] = "",
	},
	[2371] = {
		[921] = "",
		[922] = "",
		[2370] = "",
		[2372] = "",
		[2375] = "",
		[2377] = "",
		[2378] = "",
		[2379] = "",
		[2382] = "",
		[2859] = "",
	},
	[2372] = {
		[922] = "",
		[923] = "",
		[2371] = "",
		[2373] = "",
		[2378] = "",
		[2379] = "",
		[2380] = "",
	},
	[2373] = {
		[923] = "",
		[924] = "",
		[2372] = "",
		[2379] = "",
		[2380] = "",
	},
	[2374] = {
		[2367] = "",
		[2368] = "",
		[2375] = "",
		[2381] = "",
		[2382] = "",
		[2861] = "Jump",
	},
	[2375] = {
		[2367] = "",
		[2368] = "",
		[2369] = "",
		[2371] = "",
		[2374] = "",
		[2376] = "",
		[2381] = "",
		[2382] = "",
		[2383] = "",
	},
	[2376] = {
		[2368] = "",
		[2369] = "",
		[2370] = "",
		[2375] = "",
		[2377] = "",
		[2382] = "",
		[2383] = "",
		[2384] = "",
	},
	[2377] = {
		[2369] = "",
		[2370] = "",
		[2371] = "",
		[2376] = "",
		[2378] = "",
		[2383] = "",
		[2384] = "",
		[2385] = "",
	},
	[2378] = {
		[2370] = "",
		[2371] = "",
		[2372] = "",
		[2377] = "",
		[2379] = "",
		[2384] = "",
		[2385] = "",
		[2386] = "",
	},
	[2379] = {
		[2371] = "",
		[2372] = "",
		[2373] = "",
		[2378] = "",
		[2380] = "",
		[2385] = "",
		[2386] = "",
	},
	[2380] = {
		[2372] = "",
		[2373] = "",
		[2379] = "",
		[2386] = "",
	},
	[2381] = {
		[2374] = "",
		[2375] = "",
		[2382] = "",
		[2861] = "Jump",
		[2875] = "",
	},
	[2382] = {
		[2371] = "",
		[2374] = "",
		[2375] = "",
		[2376] = "",
		[2381] = "",
		[2383] = "",
		[2860] = "",
	},
	[2383] = {
		[2375] = "",
		[2376] = "",
		[2377] = "",
		[2382] = "",
		[2384] = "",
		[2876] = "",
	},
	[2384] = {
		[2376] = "",
		[2377] = "",
		[2378] = "",
		[2383] = "",
		[2385] = "",
	},
	[2385] = {
		[2377] = "",
		[2378] = "",
		[2379] = "",
		[2384] = "",
		[2386] = "",
	},
	[2386] = {
		[2378] = "",
		[2379] = "",
		[2380] = "",
		[2385] = "",
	},
	[2388] = {
		[2389] = "",
		[2397] = "",
		[2398] = "",
	},
	[2389] = {
		[2388] = "",
		[2390] = "",
		[2397] = "",
		[2398] = "",
		[2399] = "",
	},
	[2390] = {
		[2389] = "",
		[2391] = "",
		[2398] = "",
		[2399] = "",
		[2400] = "",
	},
	[2391] = {
		[2390] = "",
		[2392] = "",
		[2399] = "",
		[2400] = "",
		[2401] = "",
	},
	[2392] = {
		[158] = "",
		[2391] = "",
		[2393] = "",
		[2400] = "",
		[2401] = "",
		[2402] = "",
		[2980] = "",
	},
	[2393] = {
		[153] = "",
		[158] = "",
		[159] = "",
		[2392] = "",
		[2394] = "",
		[2401] = "",
		[2402] = "",
		[2403] = "",
		[2980] = "",
	},
	[2394] = {
		[158] = "",
		[159] = "",
		[160] = "",
		[2393] = "",
		[2395] = "",
		[2402] = "",
		[2403] = "",
		[2404] = "",
	},
	[2395] = {
		[159] = "",
		[160] = "",
		[161] = "",
		[2394] = "",
		[2396] = "",
		[2403] = "",
		[2404] = "",
		[2405] = "",
	},
	[2396] = {
		[160] = "",
		[161] = "",
		[162] = "",
		[2395] = "",
		[2404] = "",
		[2405] = "",
		[2902] = "",
		[2903] = "",
	},
	[2397] = {
		[2388] = "",
		[2389] = "",
		[2398] = "",
		[2406] = "",
		[2407] = "",
	},
	[2398] = {
		[2388] = "",
		[2389] = "",
		[2390] = "",
		[2397] = "",
		[2399] = "",
		[2406] = "",
		[2407] = "",
		[2408] = "",
	},
	[2399] = {
		[2389] = "",
		[2390] = "",
		[2391] = "",
		[2398] = "",
		[2400] = "",
		[2407] = "",
		[2408] = "",
		[2409] = "",
	},
	[2400] = {
		[2390] = "",
		[2391] = "",
		[2392] = "",
		[2399] = "",
		[2401] = "",
		[2408] = "",
		[2409] = "",
		[2410] = "",
	},
	[2401] = {
		[2391] = "",
		[2392] = "",
		[2393] = "",
		[2400] = "",
		[2402] = "",
		[2409] = "",
		[2410] = "",
		[2411] = "",
	},
	[2402] = {
		[2392] = "",
		[2393] = "",
		[2394] = "",
		[2401] = "",
		[2403] = "",
		[2410] = "",
		[2411] = "",
		[2412] = "",
	},
	[2403] = {
		[2393] = "",
		[2394] = "",
		[2395] = "",
		[2402] = "",
		[2404] = "",
		[2411] = "",
		[2412] = "",
		[2413] = "",
	},
	[2404] = {
		[2394] = "",
		[2395] = "",
		[2396] = "",
		[2403] = "",
		[2405] = "",
		[2412] = "",
		[2413] = "",
		[2414] = "",
	},
	[2405] = {
		[161] = "",
		[2395] = "",
		[2396] = "",
		[2404] = "",
		[2413] = "",
		[2414] = "",
		[2902] = "",
		[2903] = "",
	},
	[2406] = {
		[2397] = "",
		[2398] = "",
		[2407] = "",
		[2415] = "",
		[2416] = "",
	},
	[2407] = {
		[2397] = "",
		[2398] = "",
		[2399] = "",
		[2406] = "",
		[2408] = "",
		[2415] = "",
		[2416] = "",
		[2417] = "",
	},
	[2408] = {
		[2398] = "",
		[2399] = "",
		[2400] = "",
		[2407] = "",
		[2409] = "",
		[2416] = "",
		[2417] = "",
		[2418] = "",
	},
	[2409] = {
		[2399] = "",
		[2400] = "",
		[2401] = "",
		[2408] = "",
		[2410] = "",
		[2417] = "",
		[2418] = "",
		[2419] = "",
	},
	[2410] = {
		[2400] = "",
		[2401] = "",
		[2402] = "",
		[2409] = "",
		[2411] = "",
		[2418] = "",
		[2419] = "",
		[2420] = "",
	},
	[2411] = {
		[2401] = "",
		[2402] = "",
		[2403] = "",
		[2410] = "",
		[2412] = "",
		[2419] = "",
		[2420] = "",
		[2421] = "",
	},
	[2412] = {
		[2402] = "",
		[2403] = "",
		[2404] = "",
		[2411] = "",
		[2413] = "",
		[2420] = "",
		[2421] = "",
		[2422] = "",
	},
	[2413] = {
		[2403] = "",
		[2404] = "",
		[2405] = "",
		[2412] = "",
		[2414] = "",
		[2421] = "",
		[2422] = "",
		[2423] = "",
	},
	[2414] = {
		[2404] = "",
		[2405] = "",
		[2413] = "",
		[2422] = "",
		[2423] = "",
		[2902] = "",
	},
	[2415] = {
		[2406] = "",
		[2407] = "",
		[2416] = "",
		[2424] = "",
		[2425] = "",
	},
	[2416] = {
		[2406] = "",
		[2407] = "",
		[2408] = "",
		[2415] = "",
		[2417] = "",
		[2424] = "",
		[2425] = "",
		[2426] = "",
	},
	[2417] = {
		[2407] = "",
		[2408] = "",
		[2409] = "",
		[2416] = "",
		[2418] = "",
		[2425] = "",
		[2426] = "",
		[2427] = "",
	},
	[2418] = {
		[2408] = "",
		[2409] = "",
		[2410] = "",
		[2417] = "",
		[2419] = "",
		[2426] = "",
		[2427] = "",
		[2428] = "",
	},
	[2419] = {
		[2409] = "",
		[2410] = "",
		[2411] = "",
		[2418] = "",
		[2420] = "",
		[2427] = "",
		[2428] = "",
		[2429] = "",
	},
	[2420] = {
		[2410] = "",
		[2411] = "",
		[2412] = "",
		[2419] = "",
		[2421] = "",
		[2428] = "",
		[2429] = "",
		[2430] = "",
	},
	[2421] = {
		[2411] = "",
		[2412] = "",
		[2413] = "",
		[2420] = "",
		[2422] = "",
		[2429] = "",
		[2430] = "",
		[2431] = "",
	},
	[2422] = {
		[2412] = "",
		[2413] = "",
		[2414] = "",
		[2421] = "",
		[2423] = "",
		[2430] = "",
		[2431] = "",
		[2432] = "",
	},
	[2423] = {
		[2413] = "",
		[2414] = "",
		[2422] = "",
		[2431] = "",
		[2432] = "",
		[2902] = "",
	},
	[2424] = {
		[2415] = "",
		[2416] = "",
		[2425] = "",
		[2433] = "",
		[2434] = "",
	},
	[2425] = {
		[2415] = "",
		[2416] = "",
		[2417] = "",
		[2424] = "",
		[2426] = "",
		[2433] = "",
		[2434] = "",
		[2435] = "",
	},
	[2426] = {
		[2416] = "",
		[2417] = "",
		[2418] = "",
		[2425] = "",
		[2427] = "",
		[2434] = "",
		[2435] = "",
		[2436] = "",
	},
	[2427] = {
		[2417] = "",
		[2418] = "",
		[2419] = "",
		[2426] = "",
		[2428] = "",
		[2435] = "",
		[2436] = "",
		[2437] = "",
	},
	[2428] = {
		[2418] = "",
		[2419] = "",
		[2420] = "",
		[2427] = "",
		[2429] = "",
		[2436] = "",
		[2437] = "",
		[2438] = "",
	},
	[2429] = {
		[2419] = "",
		[2420] = "",
		[2421] = "",
		[2428] = "",
		[2430] = "",
		[2437] = "",
		[2438] = "",
		[2439] = "",
	},
	[2430] = {
		[2420] = "",
		[2421] = "",
		[2422] = "",
		[2429] = "",
		[2431] = "",
		[2438] = "",
		[2439] = "",
		[2440] = "",
	},
	[2431] = {
		[2421] = "",
		[2422] = "",
		[2423] = "",
		[2430] = "",
		[2432] = "",
		[2439] = "",
		[2440] = "",
		[2441] = "",
	},
	[2432] = {
		[2422] = "",
		[2423] = "",
		[2431] = "",
		[2440] = "",
		[2441] = "",
		[2902] = "",
	},
	[2433] = {
		[2424] = "",
		[2425] = "",
		[2434] = "",
		[2442] = "",
		[2443] = "",
	},
	[2434] = {
		[2424] = "",
		[2425] = "",
		[2426] = "",
		[2433] = "",
		[2435] = "",
		[2442] = "",
		[2443] = "",
		[2444] = "",
	},
	[2435] = {
		[2425] = "",
		[2426] = "",
		[2427] = "",
		[2434] = "",
		[2436] = "",
		[2443] = "",
		[2444] = "",
		[2445] = "",
	},
	[2436] = {
		[2426] = "",
		[2427] = "",
		[2428] = "",
		[2435] = "",
		[2437] = "",
		[2444] = "",
		[2445] = "",
		[2446] = "",
	},
	[2437] = {
		[2427] = "",
		[2428] = "",
		[2429] = "",
		[2436] = "",
		[2438] = "",
		[2445] = "",
		[2446] = "",
		[2447] = "",
	},
	[2438] = {
		[2428] = "",
		[2429] = "",
		[2430] = "",
		[2437] = "",
		[2439] = "",
		[2446] = "",
		[2447] = "",
		[2448] = "",
	},
	[2439] = {
		[2429] = "",
		[2430] = "",
		[2431] = "",
		[2438] = "",
		[2440] = "",
		[2447] = "",
		[2448] = "",
		[2449] = "",
	},
	[2440] = {
		[2430] = "",
		[2431] = "",
		[2432] = "",
		[2439] = "",
		[2441] = "",
		[2448] = "",
		[2449] = "",
		[2450] = "",
	},
	[2441] = {
		[2431] = "",
		[2432] = "",
		[2440] = "",
		[2449] = "",
		[2450] = "",
	},
	[2442] = {
		[2433] = "",
		[2434] = "",
		[2443] = "",
		[2451] = "",
		[2452] = "",
	},
	[2443] = {
		[2433] = "",
		[2434] = "",
		[2435] = "",
		[2442] = "",
		[2444] = "",
		[2451] = "",
		[2452] = "",
		[2453] = "",
	},
	[2444] = {
		[2434] = "",
		[2435] = "",
		[2436] = "",
		[2443] = "",
		[2445] = "",
		[2452] = "",
		[2453] = "",
		[2454] = "",
	},
	[2445] = {
		[2435] = "",
		[2436] = "",
		[2437] = "",
		[2444] = "",
		[2446] = "",
		[2453] = "",
		[2454] = "",
		[2455] = "",
	},
	[2446] = {
		[2436] = "",
		[2437] = "",
		[2438] = "",
		[2445] = "",
		[2447] = "",
		[2454] = "",
		[2455] = "",
		[2456] = "",
	},
	[2447] = {
		[2437] = "",
		[2438] = "",
		[2439] = "",
		[2446] = "",
		[2448] = "",
		[2455] = "",
		[2456] = "",
		[2457] = "",
	},
	[2448] = {
		[2438] = "",
		[2439] = "",
		[2440] = "",
		[2447] = "",
		[2449] = "",
		[2456] = "",
		[2457] = "",
		[2458] = "",
	},
	[2449] = {
		[2439] = "",
		[2440] = "",
		[2441] = "",
		[2448] = "",
		[2450] = "",
		[2457] = "",
		[2458] = "",
		[2459] = "",
	},
	[2450] = {
		[2440] = "",
		[2441] = "",
		[2449] = "",
		[2458] = "",
		[2459] = "",
		[2837] = "",
		[2839] = "",
	},
	[2451] = {
		[2442] = "",
		[2443] = "",
		[2452] = "",
		[2460] = "",
		[2461] = "",
	},
	[2452] = {
		[2442] = "",
		[2443] = "",
		[2444] = "",
		[2451] = "",
		[2453] = "",
		[2460] = "",
		[2461] = "",
		[2462] = "",
	},
	[2453] = {
		[2443] = "",
		[2444] = "",
		[2445] = "",
		[2452] = "",
		[2454] = "",
		[2461] = "",
		[2462] = "",
		[2463] = "",
	},
	[2454] = {
		[2444] = "",
		[2445] = "",
		[2446] = "",
		[2453] = "",
		[2455] = "",
		[2462] = "",
		[2463] = "",
		[2464] = "",
	},
	[2455] = {
		[2445] = "",
		[2446] = "",
		[2447] = "",
		[2454] = "",
		[2456] = "",
		[2463] = "",
		[2464] = "",
		[2465] = "",
	},
	[2456] = {
		[2446] = "",
		[2447] = "",
		[2448] = "",
		[2455] = "",
		[2457] = "",
		[2464] = "",
		[2465] = "",
		[2466] = "",
	},
	[2457] = {
		[2447] = "",
		[2448] = "",
		[2449] = "",
		[2456] = "",
		[2458] = "",
		[2465] = "",
		[2466] = "",
		[2467] = "",
	},
	[2458] = {
		[2448] = "",
		[2449] = "",
		[2450] = "",
		[2457] = "",
		[2459] = "",
		[2466] = "",
		[2467] = "",
		[2468] = "",
	},
	[2459] = {
		[2449] = "",
		[2450] = "",
		[2458] = "",
		[2467] = "",
		[2468] = "",
		[2836] = "",
		[2837] = "",
		[2839] = "",
	},
	[2460] = {
		[103] = "",
		[2451] = "",
		[2452] = "",
		[2461] = "",
	},
	[2461] = {
		[103] = "",
		[104] = "",
		[2451] = "",
		[2452] = "",
		[2453] = "",
		[2460] = "",
		[2462] = "",
	},
	[2462] = {
		[103] = "",
		[104] = "",
		[105] = "",
		[2452] = "",
		[2453] = "",
		[2454] = "",
		[2461] = "",
		[2463] = "",
	},
	[2463] = {
		[104] = "",
		[105] = "",
		[106] = "",
		[2453] = "",
		[2454] = "",
		[2455] = "",
		[2462] = "",
		[2464] = "",
	},
	[2464] = {
		[105] = "",
		[106] = "",
		[107] = "",
		[2454] = "",
		[2455] = "",
		[2456] = "",
		[2463] = "",
		[2465] = "",
	},
	[2465] = {
		[106] = "",
		[107] = "",
		[108] = "",
		[2455] = "",
		[2456] = "",
		[2457] = "",
		[2464] = "",
		[2466] = "",
	},
	[2466] = {
		[107] = "",
		[108] = "",
		[109] = "",
		[2456] = "",
		[2457] = "",
		[2458] = "",
		[2465] = "",
		[2467] = "",
	},
	[2467] = {
		[108] = "",
		[109] = "",
		[110] = "",
		[2457] = "",
		[2458] = "",
		[2459] = "",
		[2466] = "",
		[2468] = "",
	},
	[2468] = {
		[109] = "",
		[110] = "",
		[2458] = "",
		[2459] = "",
		[2467] = "",
		[2836] = "",
		[2837] = "",
	},
	[2470] = {
		[2329] = "",
		[2330] = "",
		[2331] = "",
		[2471] = "",
		[2475] = "",
		[2476] = "",
		[2477] = "",
	},
	[2471] = {
		[2329] = "",
		[2330] = "",
		[2331] = "",
		[2332] = "",
		[2470] = "",
		[2476] = "",
		[2477] = "",
		[2478] = "",
	},
	[2473] = {
		[2331] = "",
		[2332] = "",
		[2333] = "",
		[2474] = "",
		[2479] = "",
		[2480] = "",
	},
	[2474] = {
		[2332] = "",
		[2333] = "",
		[2473] = "",
		[2479] = "",
		[2480] = "",
		[2734] = "",
	},
	[2475] = {
		[923] = "",
		[2372] = "",
		[2373] = "",
		[2379] = "",
		[2470] = "",
		[2476] = "",
		[2481] = "",
		[2482] = "",
	},
	[2476] = {
		[2470] = "",
		[2471] = "",
		[2475] = "",
		[2477] = "",
		[2481] = "",
		[2482] = "",
		[2483] = "",
	},
	[2477] = {
		[2470] = "",
		[2471] = "",
		[2476] = "",
		[2478] = "",
		[2482] = "",
		[2483] = "",
		[2484] = "",
	},
	[2478] = {
		[2471] = "",
		[2477] = "",
		[2479] = "",
		[2483] = "",
		[2484] = "",
		[2485] = "",
	},
	[2479] = {
		[2473] = "",
		[2474] = "",
		[2478] = "",
		[2480] = "",
		[2484] = "",
		[2485] = "",
		[2486] = "",
	},
	[2480] = {
		[2473] = "",
		[2474] = "",
		[2479] = "",
		[2485] = "",
		[2486] = "",
		[2734] = "",
		[2740] = "",
	},
	[2481] = {
		[2372] = "",
		[2373] = "",
		[2379] = "",
		[2475] = "",
		[2476] = "",
		[2482] = "",
		[2487] = "",
		[2488] = "",
	},
	[2482] = {
		[2475] = "",
		[2476] = "",
		[2477] = "",
		[2481] = "",
		[2483] = "",
		[2487] = "",
		[2488] = "",
		[2489] = "",
	},
	[2483] = {
		[2476] = "",
		[2477] = "",
		[2478] = "",
		[2482] = "",
		[2484] = "",
		[2488] = "",
		[2489] = "",
		[2490] = "",
	},
	[2484] = {
		[2477] = "",
		[2478] = "",
		[2479] = "",
		[2483] = "",
		[2485] = "",
		[2489] = "",
		[2490] = "",
		[2491] = "",
	},
	[2485] = {
		[2478] = "",
		[2479] = "",
		[2480] = "",
		[2484] = "",
		[2486] = "",
		[2490] = "",
		[2491] = "",
	},
	[2486] = {
		[2479] = "",
		[2480] = "",
		[2485] = "",
		[2491] = "",
		[2733] = "",
		[2740] = "",
	},
	[2487] = {
		[648] = "",
		[658] = "",
		[2379] = "",
		[2385] = "",
		[2481] = "",
		[2482] = "",
		[2488] = "",
		[3637] = "",
		[3641] = "",
	},
	[2488] = {
		[2481] = "",
		[2482] = "",
		[2483] = "",
		[2487] = "",
		[2489] = "",
		[3637] = "",
		[3639] = "",
		[3640] = "",
		[3641] = "",
		[3663] = "",
	},
	[2489] = {
		[2482] = "",
		[2483] = "",
		[2484] = "",
		[2488] = "",
		[2490] = "",
		[3637] = "",
		[3639] = "",
		[3640] = "",
		[3641] = "",
	},
	[2490] = {
		[2483] = "",
		[2484] = "",
		[2485] = "",
		[2489] = "",
		[2491] = "",
		[3639] = "",
	},
	[2491] = {
		[2484] = "",
		[2485] = "",
		[2486] = "",
		[2490] = "",
		[3639] = "",
	},
	[2493] = {
		[2494] = "",
		[2502] = "",
		[2503] = "",
	},
	[2494] = {
		[2493] = "",
		[2495] = "",
		[2502] = "",
		[2503] = "",
		[2504] = "",
	},
	[2495] = {
		[2494] = "",
		[2496] = "",
		[2503] = "",
		[2504] = "",
		[2505] = "",
	},
	[2496] = {
		[2495] = "",
		[2497] = "",
		[2504] = "",
		[2505] = "",
		[2506] = "",
	},
	[2497] = {
		[2496] = "",
		[2498] = "",
		[2505] = "",
		[2506] = "",
		[2507] = "",
	},
	[2498] = {
		[2497] = "",
		[2499] = "",
		[2506] = "",
		[2507] = "",
		[2508] = "",
	},
	[2499] = {
		[2498] = "",
		[2500] = "",
		[2507] = "",
		[2508] = "",
		[2509] = "",
	},
	[2500] = {
		[2499] = "",
		[2501] = "",
		[2508] = "",
		[2509] = "",
		[2510] = "",
	},
	[2501] = {
		[2500] = "",
		[2509] = "",
		[2510] = "",
	},
	[2502] = {
		[2493] = "",
		[2494] = "",
		[2503] = "",
		[2511] = "",
		[2512] = "",
	},
	[2503] = {
		[2493] = "",
		[2494] = "",
		[2495] = "",
		[2502] = "",
		[2504] = "",
		[2511] = "",
		[2512] = "",
		[2513] = "",
	},
	[2504] = {
		[2494] = "",
		[2495] = "",
		[2496] = "",
		[2503] = "",
		[2505] = "",
		[2512] = "",
		[2513] = "",
		[2514] = "",
	},
	[2505] = {
		[2495] = "",
		[2496] = "",
		[2497] = "",
		[2504] = "",
		[2506] = "",
		[2513] = "",
		[2514] = "",
		[2515] = "",
	},
	[2506] = {
		[2496] = "",
		[2497] = "",
		[2498] = "",
		[2505] = "",
		[2507] = "",
		[2514] = "",
		[2515] = "",
		[2516] = "",
	},
	[2507] = {
		[2497] = "",
		[2498] = "",
		[2499] = "",
		[2506] = "",
		[2508] = "",
		[2515] = "",
		[2516] = "",
		[2517] = "",
	},
	[2508] = {
		[2498] = "",
		[2499] = "",
		[2500] = "",
		[2507] = "",
		[2509] = "",
		[2516] = "",
		[2517] = "",
		[2518] = "",
	},
	[2509] = {
		[2499] = "",
		[2500] = "",
		[2501] = "",
		[2508] = "",
		[2510] = "",
		[2517] = "",
		[2518] = "",
		[2519] = "",
	},
	[2510] = {
		[2500] = "",
		[2501] = "",
		[2509] = "",
		[2518] = "",
		[2519] = "",
	},
	[2511] = {
		[2502] = "",
		[2503] = "",
		[2512] = "",
		[2520] = "",
		[2521] = "",
	},
	[2512] = {
		[2502] = "",
		[2503] = "",
		[2504] = "",
		[2511] = "",
		[2513] = "",
		[2520] = "",
		[2521] = "",
		[2522] = "",
	},
	[2513] = {
		[2503] = "",
		[2504] = "",
		[2505] = "",
		[2512] = "",
		[2514] = "",
		[2521] = "",
		[2522] = "",
		[2523] = "",
	},
	[2514] = {
		[2504] = "",
		[2505] = "",
		[2506] = "",
		[2513] = "",
		[2515] = "",
		[2522] = "",
		[2523] = "",
		[2524] = "",
	},
	[2515] = {
		[2505] = "",
		[2506] = "",
		[2507] = "",
		[2514] = "",
		[2516] = "",
		[2523] = "",
		[2524] = "",
		[2525] = "",
	},
	[2516] = {
		[2506] = "",
		[2507] = "",
		[2508] = "",
		[2515] = "",
		[2517] = "",
		[2524] = "",
		[2525] = "",
		[2526] = "",
	},
	[2517] = {
		[2507] = "",
		[2508] = "",
		[2509] = "",
		[2516] = "",
		[2518] = "",
		[2525] = "",
		[2526] = "",
		[2527] = "",
	},
	[2518] = {
		[2508] = "",
		[2509] = "",
		[2510] = "",
		[2517] = "",
		[2519] = "",
		[2526] = "",
		[2527] = "",
		[2528] = "",
	},
	[2519] = {
		[2509] = "",
		[2510] = "",
		[2518] = "",
		[2527] = "",
		[2528] = "",
	},
	[2520] = {
		[2511] = "",
		[2512] = "",
		[2521] = "",
		[2529] = "",
		[2530] = "",
	},
	[2521] = {
		[2511] = "",
		[2512] = "",
		[2513] = "",
		[2520] = "",
		[2522] = "",
		[2529] = "",
		[2530] = "",
		[2531] = "",
	},
	[2522] = {
		[2512] = "",
		[2513] = "",
		[2514] = "",
		[2521] = "",
		[2523] = "",
		[2530] = "",
		[2531] = "",
		[2532] = "",
	},
	[2523] = {
		[2513] = "",
		[2514] = "",
		[2515] = "",
		[2522] = "",
		[2524] = "",
		[2531] = "",
		[2532] = "",
		[2533] = "",
	},
	[2524] = {
		[2514] = "",
		[2515] = "",
		[2516] = "",
		[2523] = "",
		[2525] = "",
		[2532] = "",
		[2533] = "",
		[2534] = "",
	},
	[2525] = {
		[2515] = "",
		[2516] = "",
		[2517] = "",
		[2524] = "",
		[2526] = "",
		[2533] = "",
		[2534] = "",
		[2535] = "",
	},
	[2526] = {
		[2516] = "",
		[2517] = "",
		[2518] = "",
		[2525] = "",
		[2527] = "",
		[2534] = "",
		[2535] = "",
		[2536] = "",
	},
	[2527] = {
		[2517] = "",
		[2518] = "",
		[2519] = "",
		[2526] = "",
		[2528] = "",
		[2535] = "",
		[2536] = "",
		[2537] = "",
	},
	[2528] = {
		[2518] = "",
		[2519] = "",
		[2527] = "",
		[2536] = "",
		[2537] = "",
		[3265] = "Jump1",
		[3297] = "Jump1",
	},
	[2529] = {
		[2520] = "",
		[2521] = "",
		[2530] = "",
		[2538] = "",
		[2539] = "",
	},
	[2530] = {
		[2520] = "",
		[2521] = "",
		[2522] = "",
		[2529] = "",
		[2531] = "",
		[2538] = "",
		[2539] = "",
		[2540] = "",
	},
	[2531] = {
		[2521] = "",
		[2522] = "",
		[2523] = "",
		[2530] = "",
		[2532] = "",
		[2539] = "",
		[2540] = "",
		[2541] = "",
	},
	[2532] = {
		[2522] = "",
		[2523] = "",
		[2524] = "",
		[2531] = "",
		[2533] = "",
		[2540] = "",
		[2541] = "",
		[2542] = "",
	},
	[2533] = {
		[2523] = "",
		[2524] = "",
		[2525] = "",
		[2532] = "",
		[2534] = "",
		[2541] = "",
		[2542] = "",
		[2543] = "",
	},
	[2534] = {
		[2524] = "",
		[2525] = "",
		[2526] = "",
		[2533] = "",
		[2535] = "",
		[2542] = "",
		[2543] = "",
		[2544] = "",
	},
	[2535] = {
		[2525] = "",
		[2526] = "",
		[2527] = "",
		[2534] = "",
		[2536] = "",
		[2543] = "",
		[2544] = "",
		[2545] = "",
	},
	[2536] = {
		[2526] = "",
		[2527] = "",
		[2528] = "",
		[2535] = "",
		[2537] = "",
		[2544] = "",
		[2545] = "",
		[2546] = "",
	},
	[2537] = {
		[2527] = "",
		[2528] = "",
		[2536] = "",
		[2545] = "",
		[2546] = "",
		[3297] = "Jump",
	},
	[2538] = {
		[2529] = "",
		[2530] = "",
		[2539] = "",
		[2547] = "",
		[2548] = "",
	},
	[2539] = {
		[2529] = "",
		[2530] = "",
		[2531] = "",
		[2538] = "",
		[2540] = "",
		[2547] = "",
		[2548] = "",
		[2549] = "",
	},
	[2540] = {
		[2530] = "",
		[2531] = "",
		[2532] = "",
		[2539] = "",
		[2541] = "",
		[2548] = "",
		[2549] = "",
		[2550] = "",
	},
	[2541] = {
		[2531] = "",
		[2532] = "",
		[2533] = "",
		[2540] = "",
		[2542] = "",
		[2549] = "",
		[2550] = "",
		[2551] = "",
	},
	[2542] = {
		[2532] = "",
		[2533] = "",
		[2534] = "",
		[2541] = "",
		[2543] = "",
		[2550] = "",
		[2551] = "",
		[2552] = "",
	},
	[2543] = {
		[2533] = "",
		[2534] = "",
		[2535] = "",
		[2542] = "",
		[2544] = "",
		[2551] = "",
		[2552] = "",
		[2553] = "",
	},
	[2544] = {
		[2534] = "",
		[2535] = "",
		[2536] = "",
		[2543] = "",
		[2545] = "",
		[2552] = "",
		[2553] = "",
		[2554] = "",
	},
	[2545] = {
		[2535] = "",
		[2536] = "",
		[2537] = "",
		[2544] = "",
		[2546] = "",
		[2553] = "",
		[2554] = "",
		[2555] = "",
	},
	[2546] = {
		[151] = "",
		[152] = "",
		[2536] = "",
		[2537] = "",
		[2545] = "",
		[2554] = "",
		[2555] = "",
	},
	[2547] = {
		[2538] = "",
		[2539] = "",
		[2548] = "",
	},
	[2548] = {
		[2538] = "",
		[2539] = "",
		[2540] = "",
		[2547] = "",
		[2549] = "",
	},
	[2549] = {
		[2539] = "",
		[2540] = "",
		[2541] = "",
		[2548] = "",
		[2550] = "",
	},
	[2550] = {
		[2540] = "",
		[2541] = "",
		[2542] = "",
		[2549] = "",
		[2551] = "",
	},
	[2551] = {
		[148] = "",
		[153] = "",
		[2541] = "",
		[2542] = "",
		[2543] = "",
		[2550] = "",
		[2552] = "",
		[2977] = "Jump",
	},
	[2552] = {
		[148] = "",
		[149] = "",
		[153] = "",
		[2542] = "",
		[2543] = "",
		[2544] = "",
		[2551] = "",
		[2553] = "",
	},
	[2553] = {
		[148] = "",
		[149] = "",
		[153] = "",
		[2543] = "",
		[2544] = "",
		[2545] = "",
		[2552] = "",
		[2554] = "",
	},
	[2554] = {
		[149] = "",
		[2544] = "",
		[2545] = "",
		[2546] = "",
		[2553] = "",
		[2555] = "",
	},
	[2555] = {
		[151] = "",
		[152] = "",
		[157] = "",
		[2545] = "",
		[2546] = "",
		[2554] = "",
	},
	[2556] = {
		[2557] = "",
		[2564] = "",
		[2565] = "",
		[3082] = "",
		[3090] = "",
	},
	[2557] = {
		[2556] = "",
		[2558] = "",
		[2564] = "",
		[2565] = "",
		[2566] = "",
		[3080] = "",
		[3082] = "",
	},
	[2558] = {
		[2557] = "",
		[2559] = "",
		[2565] = "",
		[2566] = "",
		[2567] = "",
		[3080] = "",
		[3081] = "",
		[3082] = "",
	},
	[2559] = {
		[2558] = "",
		[2560] = "",
		[2566] = "",
		[2567] = "",
		[2568] = "",
		[3007] = "",
		[3080] = "",
		[3081] = "",
	},
	[2560] = {
		[2559] = "",
		[2561] = "",
		[2567] = "",
		[2568] = "",
		[2569] = "",
		[3007] = "",
		[3080] = "",
	},
	[2561] = {
		[2560] = "",
		[2562] = "",
		[2568] = "",
		[2569] = "",
		[2570] = "",
		[3010] = "",
	},
	[2562] = {
		[2561] = "",
		[2563] = "",
		[2569] = "",
		[2570] = "",
		[2571] = "",
		[3010] = "",
		[3029] = "",
	},
	[2563] = {
		[2562] = "",
		[2570] = "",
		[2571] = "",
		[3010] = "",
		[3029] = "",
	},
	[2564] = {
		[2556] = "",
		[2557] = "",
		[2565] = "",
		[2572] = "",
		[2573] = "",
		[3090] = "",
	},
	[2565] = {
		[2556] = "",
		[2557] = "",
		[2558] = "",
		[2564] = "",
		[2566] = "",
		[2572] = "",
		[2573] = "",
		[2574] = "",
	},
	[2566] = {
		[2557] = "",
		[2558] = "",
		[2559] = "",
		[2565] = "",
		[2567] = "",
		[2573] = "",
		[2574] = "",
		[2575] = "",
	},
	[2567] = {
		[2558] = "",
		[2559] = "",
		[2560] = "",
		[2566] = "",
		[2568] = "",
		[2574] = "",
		[2575] = "",
		[2576] = "",
	},
	[2568] = {
		[2559] = "",
		[2560] = "",
		[2561] = "",
		[2567] = "",
		[2569] = "",
		[2575] = "",
		[2576] = "",
		[2577] = "",
	},
	[2569] = {
		[2560] = "",
		[2561] = "",
		[2562] = "",
		[2568] = "",
		[2570] = "",
		[2576] = "",
		[2577] = "",
		[2578] = "",
	},
	[2570] = {
		[2561] = "",
		[2562] = "",
		[2563] = "",
		[2569] = "",
		[2571] = "",
		[2577] = "",
		[2578] = "",
		[2579] = "",
	},
	[2571] = {
		[2562] = "",
		[2563] = "",
		[2570] = "",
		[2578] = "",
		[2579] = "",
	},
	[2572] = {
		[2564] = "",
		[2565] = "",
		[2573] = "",
		[2580] = "",
		[2581] = "",
		[3090] = "",
		[3091] = "",
	},
	[2573] = {
		[2564] = "",
		[2565] = "",
		[2566] = "",
		[2572] = "",
		[2574] = "",
		[2580] = "",
		[2581] = "",
		[2582] = "",
	},
	[2574] = {
		[2565] = "",
		[2566] = "",
		[2567] = "",
		[2573] = "",
		[2575] = "",
		[2581] = "",
		[2582] = "",
		[2583] = "",
	},
	[2575] = {
		[2566] = "",
		[2567] = "",
		[2568] = "",
		[2574] = "",
		[2576] = "",
		[2582] = "",
		[2583] = "",
		[2584] = "",
	},
	[2576] = {
		[2567] = "",
		[2568] = "",
		[2569] = "",
		[2575] = "",
		[2577] = "",
		[2583] = "",
		[2584] = "",
		[2585] = "",
	},
	[2577] = {
		[2568] = "",
		[2569] = "",
		[2570] = "",
		[2576] = "",
		[2578] = "",
		[2584] = "",
		[2585] = "",
		[2586] = "",
	},
	[2578] = {
		[2569] = "",
		[2570] = "",
		[2571] = "",
		[2577] = "",
		[2579] = "",
		[2585] = "",
		[2586] = "",
		[2587] = "",
	},
	[2579] = {
		[2570] = "",
		[2571] = "",
		[2578] = "",
		[2586] = "",
		[2587] = "",
	},
	[2580] = {
		[2572] = "",
		[2573] = "",
		[2581] = "",
		[2588] = "",
		[2589] = "",
		[3091] = "",
		[3092] = "",
	},
	[2581] = {
		[2572] = "",
		[2573] = "",
		[2574] = "",
		[2580] = "",
		[2582] = "",
		[2588] = "",
		[2589] = "",
		[2590] = "",
	},
	[2582] = {
		[2573] = "",
		[2574] = "",
		[2575] = "",
		[2581] = "",
		[2583] = "",
		[2589] = "",
		[2590] = "",
		[2591] = "",
	},
	[2583] = {
		[2574] = "",
		[2575] = "",
		[2576] = "",
		[2582] = "",
		[2584] = "",
		[2590] = "",
		[2591] = "",
		[2592] = "",
	},
	[2584] = {
		[2575] = "",
		[2576] = "",
		[2577] = "",
		[2583] = "",
		[2585] = "",
		[2591] = "",
		[2592] = "",
		[2593] = "",
	},
	[2585] = {
		[2576] = "",
		[2577] = "",
		[2578] = "",
		[2584] = "",
		[2586] = "",
		[2592] = "",
		[2593] = "",
		[2594] = "",
	},
	[2586] = {
		[2577] = "",
		[2578] = "",
		[2579] = "",
		[2585] = "",
		[2587] = "",
		[2593] = "",
		[2594] = "",
		[2595] = "",
	},
	[2587] = {
		[2578] = "",
		[2579] = "",
		[2586] = "",
		[2594] = "",
		[2595] = "",
	},
	[2588] = {
		[2580] = "",
		[2581] = "",
		[2589] = "",
		[2596] = "",
		[2597] = "",
		[3091] = "",
		[3092] = "",
	},
	[2589] = {
		[2580] = "",
		[2581] = "",
		[2582] = "",
		[2588] = "",
		[2590] = "",
		[2596] = "",
		[2597] = "",
		[2598] = "",
	},
	[2590] = {
		[2581] = "",
		[2582] = "",
		[2583] = "",
		[2589] = "",
		[2591] = "",
		[2597] = "",
		[2598] = "",
		[2599] = "",
	},
	[2591] = {
		[2582] = "",
		[2583] = "",
		[2584] = "",
		[2590] = "",
		[2592] = "",
		[2598] = "",
		[2599] = "",
		[2600] = "",
	},
	[2592] = {
		[2583] = "",
		[2584] = "",
		[2585] = "",
		[2591] = "",
		[2593] = "",
		[2599] = "",
		[2600] = "",
		[2601] = "",
	},
	[2593] = {
		[2584] = "",
		[2585] = "",
		[2586] = "",
		[2592] = "",
		[2594] = "",
		[2600] = "",
		[2601] = "",
		[2602] = "",
	},
	[2594] = {
		[2585] = "",
		[2586] = "",
		[2587] = "",
		[2593] = "",
		[2595] = "",
		[2601] = "",
		[2602] = "",
		[2603] = "",
	},
	[2595] = {
		[2586] = "",
		[2587] = "",
		[2594] = "",
		[2602] = "",
		[2603] = "",
	},
	[2596] = {
		[2588] = "",
		[2589] = "",
		[2597] = "",
		[2604] = "",
		[2605] = "",
		[3092] = "",
	},
	[2597] = {
		[2588] = "",
		[2589] = "",
		[2590] = "",
		[2596] = "",
		[2598] = "",
		[2604] = "",
		[2605] = "",
		[2606] = "",
	},
	[2598] = {
		[2589] = "",
		[2590] = "",
		[2591] = "",
		[2597] = "",
		[2599] = "",
		[2605] = "",
		[2606] = "",
		[2607] = "",
	},
	[2599] = {
		[2590] = "",
		[2591] = "",
		[2592] = "",
		[2598] = "",
		[2600] = "",
		[2606] = "",
		[2607] = "",
		[2608] = "",
	},
	[2600] = {
		[2591] = "",
		[2592] = "",
		[2593] = "",
		[2599] = "",
		[2601] = "",
		[2607] = "",
		[2608] = "",
		[2609] = "",
	},
	[2601] = {
		[2592] = "",
		[2593] = "",
		[2594] = "",
		[2600] = "",
		[2602] = "",
		[2608] = "",
		[2609] = "",
		[2610] = "",
	},
	[2602] = {
		[2593] = "",
		[2594] = "",
		[2595] = "",
		[2601] = "",
		[2603] = "",
		[2609] = "",
		[2610] = "",
		[2611] = "",
	},
	[2603] = {
		[2594] = "",
		[2595] = "",
		[2602] = "",
		[2610] = "",
		[2611] = "",
	},
	[2604] = {
		[2596] = "",
		[2597] = "",
		[2605] = "",
		[2612] = "",
		[2613] = "",
		[3093] = "",
	},
	[2605] = {
		[2596] = "",
		[2597] = "",
		[2598] = "",
		[2604] = "",
		[2606] = "",
		[2612] = "",
		[2613] = "",
		[2614] = "",
	},
	[2606] = {
		[2597] = "",
		[2598] = "",
		[2599] = "",
		[2605] = "",
		[2607] = "",
		[2613] = "",
		[2614] = "",
		[2615] = "",
	},
	[2607] = {
		[2598] = "",
		[2599] = "",
		[2600] = "",
		[2606] = "",
		[2608] = "",
		[2614] = "",
		[2615] = "",
		[2616] = "",
	},
	[2608] = {
		[2599] = "",
		[2600] = "",
		[2601] = "",
		[2607] = "",
		[2609] = "",
		[2615] = "",
		[2616] = "",
		[2617] = "",
	},
	[2609] = {
		[2600] = "",
		[2601] = "",
		[2602] = "",
		[2608] = "",
		[2610] = "",
		[2616] = "",
		[2617] = "",
		[2618] = "",
	},
	[2610] = {
		[2601] = "",
		[2602] = "",
		[2603] = "",
		[2609] = "",
		[2611] = "",
		[2617] = "",
		[2618] = "",
		[2619] = "",
	},
	[2611] = {
		[2602] = "",
		[2603] = "",
		[2610] = "",
		[2618] = "",
		[2619] = "",
	},
	[2612] = {
		[2604] = "",
		[2605] = "",
		[2613] = "",
		[3093] = "",
		[3094] = "",
	},
	[2613] = {
		[2604] = "",
		[2605] = "",
		[2606] = "",
		[2612] = "",
		[2614] = "",
	},
	[2614] = {
		[2605] = "",
		[2606] = "",
		[2607] = "",
		[2613] = "",
		[2615] = "",
	},
	[2615] = {
		[2606] = "",
		[2607] = "",
		[2608] = "",
		[2614] = "",
		[2616] = "",
	},
	[2616] = {
		[2607] = "",
		[2608] = "",
		[2609] = "",
		[2615] = "",
		[2617] = "",
	},
	[2617] = {
		[2608] = "",
		[2609] = "",
		[2610] = "",
		[2616] = "",
		[2618] = "",
	},
	[2618] = {
		[2609] = "",
		[2610] = "",
		[2611] = "",
		[2617] = "",
		[2619] = "",
	},
	[2619] = {
		[2610] = "",
		[2611] = "",
		[2618] = "",
	},
	[2620] = {
		[2621] = "",
		[2635] = "",
		[2636] = "",
	},
	[2621] = {
		[2620] = "",
		[2622] = "",
		[2635] = "",
		[2636] = "",
		[2637] = "",
	},
	[2622] = {
		[2621] = "",
		[2623] = "",
		[2636] = "",
		[2637] = "",
		[2638] = "",
	},
	[2623] = {
		[2622] = "",
		[2624] = "",
		[2637] = "",
		[2638] = "",
		[2639] = "",
	},
	[2624] = {
		[2623] = "",
		[2625] = "",
		[2638] = "",
		[2639] = "",
		[2640] = "",
	},
	[2625] = {
		[2624] = "",
		[2626] = "",
		[2639] = "",
		[2640] = "",
		[2641] = "",
	},
	[2626] = {
		[2625] = "",
		[2627] = "",
		[2640] = "",
		[2641] = "",
		[2642] = "",
	},
	[2627] = {
		[2626] = "",
		[2628] = "",
		[2641] = "",
		[2642] = "",
		[2643] = "",
	},
	[2628] = {
		[2627] = "",
		[2629] = "",
		[2642] = "",
		[2643] = "",
		[2644] = "",
	},
	[2629] = {
		[2628] = "",
		[2630] = "",
		[2643] = "",
		[2644] = "",
		[2645] = "",
	},
	[2630] = {
		[2629] = "",
		[2631] = "",
		[2644] = "",
		[2645] = "",
		[2646] = "",
	},
	[2631] = {
		[2630] = "",
		[2632] = "",
		[2645] = "",
		[2646] = "",
		[2647] = "",
	},
	[2632] = {
		[2631] = "",
		[2633] = "",
		[2646] = "",
		[2647] = "",
		[2648] = "",
	},
	[2633] = {
		[2632] = "",
		[2647] = "",
		[2648] = "",
		[2649] = "",
	},
	[2635] = {
		[2620] = "",
		[2621] = "",
		[2636] = "",
		[2650] = "",
		[2651] = "",
	},
	[2636] = {
		[2620] = "",
		[2621] = "",
		[2622] = "",
		[2635] = "",
		[2637] = "",
		[2650] = "",
		[2651] = "",
		[2652] = "",
	},
	[2637] = {
		[2621] = "",
		[2622] = "",
		[2623] = "",
		[2636] = "",
		[2638] = "",
		[2651] = "",
		[2652] = "",
		[2653] = "",
	},
	[2638] = {
		[2622] = "",
		[2623] = "",
		[2624] = "",
		[2637] = "",
		[2639] = "",
		[2652] = "",
		[2653] = "",
		[2654] = "",
	},
	[2639] = {
		[2623] = "",
		[2624] = "",
		[2625] = "",
		[2638] = "",
		[2640] = "",
		[2653] = "",
		[2654] = "",
		[2655] = "",
	},
	[2640] = {
		[2624] = "",
		[2625] = "",
		[2626] = "",
		[2639] = "",
		[2641] = "",
		[2654] = "",
		[2655] = "",
		[2656] = "",
	},
	[2641] = {
		[2625] = "",
		[2626] = "",
		[2627] = "",
		[2640] = "",
		[2642] = "",
		[2655] = "",
		[2656] = "",
		[2657] = "",
	},
	[2642] = {
		[2626] = "",
		[2627] = "",
		[2628] = "",
		[2641] = "",
		[2643] = "",
		[2656] = "",
		[2657] = "",
		[2658] = "",
	},
	[2643] = {
		[2627] = "",
		[2628] = "",
		[2629] = "",
		[2642] = "",
		[2644] = "",
		[2657] = "",
		[2658] = "",
		[2659] = "",
	},
	[2644] = {
		[2628] = "",
		[2629] = "",
		[2630] = "",
		[2643] = "",
		[2645] = "",
		[2658] = "",
		[2659] = "",
		[2660] = "",
	},
	[2645] = {
		[2629] = "",
		[2630] = "",
		[2631] = "",
		[2644] = "",
		[2646] = "",
		[2659] = "",
		[2660] = "",
		[2661] = "",
	},
	[2646] = {
		[2630] = "",
		[2631] = "",
		[2632] = "",
		[2645] = "",
		[2647] = "",
		[2660] = "",
		[2661] = "",
		[2662] = "",
	},
	[2647] = {
		[2631] = "",
		[2632] = "",
		[2633] = "",
		[2646] = "",
		[2648] = "",
		[2661] = "",
		[2662] = "",
		[2663] = "",
	},
	[2648] = {
		[2632] = "",
		[2633] = "",
		[2647] = "",
		[2649] = "",
		[2662] = "",
		[2663] = "",
		[2664] = "",
	},
	[2649] = {
		[2633] = "",
		[2648] = "",
		[2663] = "",
		[2664] = "",
		[2807] = "",
		[3689] = "",
	},
	[2650] = {
		[2635] = "",
		[2636] = "",
		[2651] = "",
		[2665] = "",
		[2666] = "",
	},
	[2651] = {
		[2635] = "",
		[2636] = "",
		[2637] = "",
		[2650] = "",
		[2652] = "",
		[2665] = "",
		[2666] = "",
		[2667] = "",
	},
	[2652] = {
		[2636] = "",
		[2637] = "",
		[2638] = "",
		[2651] = "",
		[2653] = "",
		[2666] = "",
		[2667] = "",
		[2668] = "",
	},
	[2653] = {
		[2637] = "",
		[2638] = "",
		[2639] = "",
		[2652] = "",
		[2654] = "",
		[2667] = "",
		[2668] = "",
		[2669] = "",
	},
	[2654] = {
		[2638] = "",
		[2639] = "",
		[2640] = "",
		[2653] = "",
		[2655] = "",
		[2668] = "",
		[2669] = "",
		[2670] = "",
	},
	[2655] = {
		[2639] = "",
		[2640] = "",
		[2641] = "",
		[2654] = "",
		[2656] = "",
		[2669] = "",
		[2670] = "",
		[2671] = "",
	},
	[2656] = {
		[2640] = "",
		[2641] = "",
		[2642] = "",
		[2655] = "",
		[2657] = "",
		[2670] = "",
		[2671] = "",
		[2672] = "",
	},
	[2657] = {
		[2641] = "",
		[2642] = "",
		[2643] = "",
		[2656] = "",
		[2658] = "",
		[2671] = "",
		[2672] = "",
		[2673] = "",
	},
	[2658] = {
		[2642] = "",
		[2643] = "",
		[2644] = "",
		[2657] = "",
		[2659] = "",
		[2672] = "",
		[2673] = "",
		[2674] = "",
	},
	[2659] = {
		[2643] = "",
		[2644] = "",
		[2645] = "",
		[2658] = "",
		[2660] = "",
		[2673] = "",
		[2674] = "",
		[2675] = "",
	},
	[2660] = {
		[2644] = "",
		[2645] = "",
		[2646] = "",
		[2659] = "",
		[2661] = "",
		[2674] = "",
		[2675] = "",
		[2676] = "",
	},
	[2661] = {
		[2645] = "",
		[2646] = "",
		[2647] = "",
		[2660] = "",
		[2662] = "",
		[2675] = "",
		[2676] = "",
		[2677] = "",
	},
	[2662] = {
		[2646] = "",
		[2647] = "",
		[2648] = "",
		[2661] = "",
		[2663] = "",
		[2676] = "",
		[2677] = "",
		[2678] = "",
	},
	[2663] = {
		[2647] = "",
		[2648] = "",
		[2649] = "",
		[2662] = "",
		[2664] = "",
		[2677] = "",
		[2678] = "",
		[2679] = "",
	},
	[2664] = {
		[2648] = "",
		[2649] = "",
		[2663] = "",
		[2678] = "",
		[2679] = "",
		[2807] = "",
		[2808] = "",
		[3689] = "",
	},
	[2665] = {
		[2650] = "",
		[2651] = "",
		[2666] = "",
		[2680] = "",
		[2681] = "",
	},
	[2666] = {
		[2650] = "",
		[2651] = "",
		[2652] = "",
		[2665] = "",
		[2667] = "",
		[2680] = "",
		[2681] = "",
		[2682] = "",
	},
	[2667] = {
		[2651] = "",
		[2652] = "",
		[2653] = "",
		[2666] = "",
		[2668] = "",
		[2681] = "",
		[2682] = "",
		[2683] = "",
	},
	[2668] = {
		[2652] = "",
		[2653] = "",
		[2654] = "",
		[2667] = "",
		[2669] = "",
		[2682] = "",
		[2683] = "",
		[2684] = "",
	},
	[2669] = {
		[2653] = "",
		[2654] = "",
		[2655] = "",
		[2668] = "",
		[2670] = "",
		[2683] = "",
		[2684] = "",
		[2685] = "",
	},
	[2670] = {
		[2654] = "",
		[2655] = "",
		[2656] = "",
		[2669] = "",
		[2671] = "",
		[2684] = "",
		[2685] = "",
		[2686] = "",
	},
	[2671] = {
		[2655] = "",
		[2656] = "",
		[2657] = "",
		[2670] = "",
		[2672] = "",
		[2685] = "",
		[2686] = "",
		[2687] = "",
	},
	[2672] = {
		[2656] = "",
		[2657] = "",
		[2658] = "",
		[2671] = "",
		[2673] = "",
		[2686] = "",
		[2687] = "",
		[2688] = "",
	},
	[2673] = {
		[2657] = "",
		[2658] = "",
		[2659] = "",
		[2672] = "",
		[2674] = "",
		[2687] = "",
		[2688] = "",
		[2689] = "",
	},
	[2674] = {
		[2658] = "",
		[2659] = "",
		[2660] = "",
		[2673] = "",
		[2675] = "",
		[2688] = "",
		[2689] = "",
		[2690] = "",
	},
	[2675] = {
		[2659] = "",
		[2660] = "",
		[2661] = "",
		[2674] = "",
		[2676] = "",
		[2689] = "",
		[2690] = "",
		[2691] = "",
	},
	[2676] = {
		[2660] = "",
		[2661] = "",
		[2662] = "",
		[2675] = "",
		[2677] = "",
		[2690] = "",
		[2691] = "",
		[2692] = "",
	},
	[2677] = {
		[2661] = "",
		[2662] = "",
		[2663] = "",
		[2676] = "",
		[2678] = "",
		[2691] = "",
		[2692] = "",
		[2693] = "",
	},
	[2678] = {
		[2662] = "",
		[2663] = "",
		[2664] = "",
		[2677] = "",
		[2679] = "",
		[2692] = "",
		[2693] = "",
		[2694] = "",
	},
	[2679] = {
		[2663] = "",
		[2664] = "",
		[2678] = "",
		[2693] = "",
		[2694] = "",
		[2807] = "",
		[2808] = "",
	},
	[2680] = {
		[2665] = "",
		[2666] = "",
		[2681] = "",
		[2695] = "",
		[2696] = "",
	},
	[2681] = {
		[2665] = "",
		[2666] = "",
		[2667] = "",
		[2680] = "",
		[2682] = "",
		[2695] = "",
		[2696] = "",
		[2697] = "",
	},
	[2682] = {
		[2666] = "",
		[2667] = "",
		[2668] = "",
		[2681] = "",
		[2683] = "",
		[2696] = "",
		[2697] = "",
		[2698] = "",
	},
	[2683] = {
		[2667] = "",
		[2668] = "",
		[2669] = "",
		[2682] = "",
		[2684] = "",
		[2697] = "",
		[2698] = "",
		[2699] = "",
	},
	[2684] = {
		[2668] = "",
		[2669] = "",
		[2670] = "",
		[2683] = "",
		[2685] = "",
		[2698] = "",
		[2699] = "",
		[2700] = "",
	},
	[2685] = {
		[2669] = "",
		[2670] = "",
		[2671] = "",
		[2684] = "",
		[2686] = "",
		[2699] = "",
		[2700] = "",
		[2701] = "",
	},
	[2686] = {
		[2670] = "",
		[2671] = "",
		[2672] = "",
		[2685] = "",
		[2687] = "",
		[2700] = "",
		[2701] = "",
		[2702] = "",
	},
	[2687] = {
		[2671] = "",
		[2672] = "",
		[2673] = "",
		[2686] = "",
		[2688] = "",
		[2701] = "",
		[2702] = "",
		[2703] = "",
	},
	[2688] = {
		[2672] = "",
		[2673] = "",
		[2674] = "",
		[2687] = "",
		[2689] = "",
		[2702] = "",
		[2703] = "",
		[2704] = "",
	},
	[2689] = {
		[2673] = "",
		[2674] = "",
		[2675] = "",
		[2688] = "",
		[2690] = "",
		[2703] = "",
		[2704] = "",
		[2705] = "",
	},
	[2690] = {
		[2674] = "",
		[2675] = "",
		[2676] = "",
		[2689] = "",
		[2691] = "",
		[2704] = "",
		[2705] = "",
		[2706] = "",
	},
	[2691] = {
		[2675] = "",
		[2676] = "",
		[2677] = "",
		[2690] = "",
		[2692] = "",
		[2705] = "",
		[2706] = "",
		[2707] = "",
	},
	[2692] = {
		[2676] = "",
		[2677] = "",
		[2678] = "",
		[2691] = "",
		[2693] = "",
		[2706] = "",
		[2707] = "",
		[2708] = "",
	},
	[2693] = {
		[2677] = "",
		[2678] = "",
		[2679] = "",
		[2692] = "",
		[2694] = "",
		[2707] = "",
		[2708] = "",
		[2709] = "",
	},
	[2694] = {
		[2678] = "",
		[2679] = "",
		[2693] = "",
		[2708] = "",
		[2709] = "",
	},
	[2695] = {
		[2680] = "",
		[2681] = "",
		[2696] = "",
		[2710] = "",
		[2711] = "",
	},
	[2696] = {
		[2680] = "",
		[2681] = "",
		[2682] = "",
		[2695] = "",
		[2697] = "",
		[2710] = "",
		[2711] = "",
		[2712] = "",
	},
	[2697] = {
		[2681] = "",
		[2682] = "",
		[2683] = "",
		[2696] = "",
		[2698] = "",
		[2711] = "",
		[2712] = "",
		[2713] = "",
	},
	[2698] = {
		[2682] = "",
		[2683] = "",
		[2684] = "",
		[2697] = "",
		[2699] = "",
		[2712] = "",
		[2713] = "",
		[2714] = "",
	},
	[2699] = {
		[2683] = "",
		[2684] = "",
		[2685] = "",
		[2698] = "",
		[2700] = "",
		[2713] = "",
		[2714] = "",
		[2715] = "",
	},
	[2700] = {
		[2684] = "",
		[2685] = "",
		[2686] = "",
		[2699] = "",
		[2701] = "",
		[2714] = "",
		[2715] = "",
		[2716] = "",
	},
	[2701] = {
		[2685] = "",
		[2686] = "",
		[2687] = "",
		[2700] = "",
		[2702] = "",
		[2715] = "",
		[2716] = "",
		[2717] = "",
	},
	[2702] = {
		[2686] = "",
		[2687] = "",
		[2688] = "",
		[2701] = "",
		[2703] = "",
		[2716] = "",
		[2717] = "",
		[2718] = "",
	},
	[2703] = {
		[2687] = "",
		[2688] = "",
		[2689] = "",
		[2702] = "",
		[2704] = "",
		[2717] = "",
		[2718] = "",
		[2719] = "",
	},
	[2704] = {
		[2688] = "",
		[2689] = "",
		[2690] = "",
		[2703] = "",
		[2705] = "",
		[2718] = "",
		[2719] = "",
		[2720] = "",
	},
	[2705] = {
		[2689] = "",
		[2690] = "",
		[2691] = "",
		[2704] = "",
		[2706] = "",
		[2719] = "",
		[2720] = "",
		[2721] = "",
	},
	[2706] = {
		[2690] = "",
		[2691] = "",
		[2692] = "",
		[2705] = "",
		[2707] = "",
		[2720] = "",
		[2721] = "",
		[2722] = "",
	},
	[2707] = {
		[2691] = "",
		[2692] = "",
		[2693] = "",
		[2706] = "",
		[2708] = "",
		[2721] = "",
		[2722] = "",
		[2723] = "",
	},
	[2708] = {
		[2692] = "",
		[2693] = "",
		[2694] = "",
		[2707] = "",
		[2709] = "",
		[2722] = "",
		[2723] = "",
		[2724] = "",
	},
	[2709] = {
		[2693] = "",
		[2694] = "",
		[2708] = "",
		[2723] = "",
		[2724] = "",
	},
	[2710] = {
		[2695] = "",
		[2696] = "",
		[2711] = "",
	},
	[2711] = {
		[2695] = "",
		[2696] = "",
		[2697] = "",
		[2710] = "",
		[2712] = "",
	},
	[2712] = {
		[2696] = "",
		[2697] = "",
		[2698] = "",
		[2711] = "",
		[2713] = "",
	},
	[2713] = {
		[2697] = "",
		[2698] = "",
		[2699] = "",
		[2712] = "",
		[2714] = "",
	},
	[2714] = {
		[2698] = "",
		[2699] = "",
		[2700] = "",
		[2713] = "",
		[2715] = "",
	},
	[2715] = {
		[2699] = "",
		[2700] = "",
		[2701] = "",
		[2714] = "",
		[2716] = "",
	},
	[2716] = {
		[1208] = "",
		[1209] = "",
		[2700] = "",
		[2701] = "",
		[2702] = "",
		[2715] = "",
		[2717] = "",
	},
	[2717] = {
		[1208] = "",
		[1209] = "",
		[1210] = "",
		[2701] = "",
		[2702] = "",
		[2703] = "",
		[2716] = "",
		[2718] = "",
	},
	[2718] = {
		[1209] = "",
		[1210] = "",
		[2702] = "",
		[2703] = "",
		[2704] = "",
		[2717] = "",
		[2719] = "",
	},
	[2719] = {
		[2703] = "",
		[2704] = "",
		[2705] = "",
		[2718] = "",
		[2720] = "",
	},
	[2720] = {
		[2704] = "",
		[2705] = "",
		[2706] = "",
		[2719] = "",
		[2721] = "",
	},
	[2721] = {
		[2705] = "",
		[2706] = "",
		[2707] = "",
		[2720] = "",
		[2722] = "",
	},
	[2722] = {
		[2706] = "",
		[2707] = "",
		[2708] = "",
		[2721] = "",
		[2723] = "",
	},
	[2723] = {
		[2707] = "",
		[2708] = "",
		[2709] = "",
		[2722] = "",
		[2724] = "",
	},
	[2724] = {
		[2708] = "",
		[2709] = "",
		[2723] = "",
	},
	[2725] = {
		[2804] = "",
		[2840] = "",
		[2843] = "",
	},
	[2726] = {
		[3076] = "",
		[3077] = "",
		[3078] = "",
		[3079] = "",
	},
	[2727] = {
		[255] = "",
		[256] = "",
		[263] = "",
		[264] = "",
	},
	[2728] = {
		[199] = "",
		[207] = "",
		[318] = "Jump",
	},
	[2729] = {
		[2319] = "",
		[2326] = "",
		[2333] = "",
		[2730] = "Jump",
	},
	[2730] = {
		[2321] = "",
		[2729] = "",
		[2731] = "",
		[2734] = "",
		[2736] = "",
		[2738] = "",
		[2739] = "",
	},
	[2731] = {
		[2321] = "",
		[2730] = "",
		[2738] = "",
		[2739] = "",
		[2793] = "",
		[2794] = "",
	},
	[2732] = {
		[2733] = "",
	},
	[2733] = {
		[2732] = "",
		[2734] = "",
		[2735] = "",
	},
	[2734] = {
		[2729] = "",
		[2730] = "",
		[2733] = "",
		[2735] = "",
		[2739] = "",
	},
	[2735] = {
		[2729] = "",
		[2733] = "",
		[2734] = "",
		[2736] = "",
	},
	[2736] = {
		[2730] = "",
		[2735] = "",
		[2737] = "",
		[2739] = "",
	},
	[2737] = {
		[2736] = "",
		[2738] = "",
		[2739] = "",
	},
	[2738] = {
		[2730] = "",
		[2731] = "",
		[2737] = "",
		[2739] = "",
		[2744] = "",
	},
	[2739] = {
		[2730] = "",
		[2731] = "",
		[2734] = "",
		[2736] = "",
		[2737] = "",
		[2738] = "",
	},
	[2740] = {
		[2732] = "",
		[2734] = "",
		[2735] = "",
	},
	[2741] = {
		[2735] = "",
		[2736] = "",
		[2740] = "",
		[2742] = "",
	},
	[2742] = {
		[2735] = "",
		[2736] = "",
		[2741] = "",
	},
	[2743] = {
		[2737] = "",
		[2744] = "",
		[2745] = "",
		[2746] = "",
	},
	[2744] = {
		[2738] = "",
		[2743] = "",
		[2745] = "",
		[2746] = "",
	},
	[2745] = {
		[1] = "",
		[8] = "",
		[15] = "",
		[2737] = "",
		[2743] = "",
		[2744] = "",
		[2746] = "",
		[2768] = "",
	},
	[2746] = {
		[2743] = "",
		[2744] = "",
		[2745] = "",
		[2746] = "",
		[2767] = "",
		[2768] = "",
	},
	[2747] = {
		[2748] = "",
		[2752] = "",
	},
	[2748] = {
		[2747] = "",
		[2749] = "",
		[2751] = "",
		[2752] = "",
	},
	[2749] = {
		[2748] = "",
		[2751] = "",
	},
	[2750] = {
		[2751] = "",
		[2754] = "",
		[2755] = "",
	},
	[2751] = {
		[2748] = "",
		[2749] = "",
		[2750] = "",
		[2752] = "",
		[2753] = "",
		[2754] = "",
		[2755] = "",
	},
	[2752] = {
		[2747] = "",
		[2748] = "",
		[2751] = "",
		[2753] = "",
		[2754] = "",
	},
	[2753] = {
		[2751] = "",
		[2752] = "",
		[2754] = "",
		[2769] = "",
		[2770] = "",
	},
	[2754] = {
		[2750] = "",
		[2751] = "",
		[2752] = "",
		[2753] = "",
		[2755] = "",
	},
	[2755] = {
		[2750] = "",
		[2751] = "",
		[2754] = "",
		[2766] = "",
	},
	[2756] = {
		[2757] = "",
		[2759] = "",
	},
	[2757] = {
		[2756] = "",
		[2758] = "",
	},
	[2758] = {
		[2757] = "",
		[2759] = "",
		[2760] = "",
		[2761] = "",
	},
	[2759] = {
		[2756] = "",
		[2758] = "",
		[2760] = "",
		[2761] = "",
	},
	[2760] = {
		[2758] = "",
		[2759] = "",
		[2761] = "",
		[2767] = "",
	},
	[2761] = {
		[2758] = "",
		[2759] = "",
		[2760] = "",
		[2762] = "",
		[2767] = "",
	},
	[2762] = {
		[22] = "",
		[2761] = "",
		[2763] = "",
		[2767] = "",
		[2768] = "",
	},
	[2763] = {
		[22] = "",
		[23] = "",
		[31] = "",
		[38] = "",
		[2762] = "",
		[2764] = "",
		[2766] = "",
	},
	[2764] = {
		[38] = "",
		[2763] = "",
		[2765] = "",
		[2790] = "",
		[2791] = "",
	},
	[2765] = {
		[38] = "",
		[39] = "",
		[40] = "",
		[2764] = "",
		[2783] = "",
		[2790] = "",
		[2791] = "",
	},
	[2766] = {
		[38] = "",
		[2755] = "",
		[2762] = "",
		[2763] = "",
		[2764] = "",
	},
	[2767] = {
		[2746] = "",
		[2760] = "",
		[2761] = "",
		[2762] = "",
		[2768] = "",
	},
	[2768] = {
		[8] = "",
		[15] = "",
		[22] = "",
		[2745] = "",
		[2746] = "",
		[2762] = "",
		[2767] = "",
	},
	[2769] = {
		[2770] = "",
		[2783] = "",
	},
	[2770] = {
		[2769] = "",
		[2771] = "",
		[2785] = "",
	},
	[2771] = {
		[2770] = "",
		[2772] = "",
		[2785] = "",
	},
	[2772] = {
		[2771] = "",
		[2773] = "",
	},
	[2773] = {
		[2772] = "",
		[2774] = "",
	},
	[2774] = {
		[2773] = "",
		[2775] = "",
	},
	[2775] = {
		[2774] = "",
		[2776] = "",
	},
	[2776] = {
		[4] = "",
		[5] = "",
		[6] = "",
		[2775] = "",
		[2777] = "",
	},
	[2777] = {
		[4] = "",
		[5] = "",
		[6] = "",
		[2776] = "",
		[2778] = "Jump1",
	},
	[2778] = {
		[2] = "",
		[3] = "",
		[4] = "",
		[5] = "",
		[2777] = "",
		[2779] = "",
		[2782] = "",
	},
	[2779] = {
		[2778] = "",
		[2780] = "",
		[2781] = "",
		[2782] = "",
	},
	[2780] = {
		[2737] = "",
		[2744] = "",
		[2779] = "",
		[2781] = "",
		[2782] = "",
	},
	[2781] = {
		[2744] = "",
		[2779] = "Jump",
	},
	[2782] = {
		[8] = "",
		[9] = "",
		[10] = "",
		[11] = "",
		[2778] = "",
		[2779] = "",
		[2780] = "",
	},
	[2783] = {
		[2765] = "",
		[2769] = "",
		[2784] = "",
		[2789] = "",
		[2791] = "",
	},
	[2784] = {
		[2783] = "",
		[2785] = "",
		[2789] = "",
		[2791] = "",
	},
	[2785] = {
		[2770] = "",
		[2771] = "",
		[2784] = "",
		[2786] = "",
	},
	[2786] = {
		[2785] = "",
		[2787] = "",
		[2789] = "",
	},
	[2787] = {
		[41] = "",
		[42] = "",
		[2786] = "",
		[2788] = "",
	},
	[2788] = {
		[40] = "",
		[41] = "",
		[42] = "",
		[2787] = "",
		[2789] = "",
		[2790] = "",
	},
	[2789] = {
		[2783] = "",
		[2784] = "",
		[2786] = "",
		[2788] = "",
		[2790] = "",
	},
	[2790] = {
		[38] = "",
		[39] = "",
		[40] = "",
		[41] = "",
		[2764] = "",
		[2765] = "",
		[2788] = "",
		[2789] = "",
		[2791] = "",
	},
	[2791] = {
		[38] = "",
		[39] = "",
		[2764] = "",
		[2765] = "",
		[2783] = "",
		[2784] = "",
		[2790] = "",
	},
	[2792] = {},
	[2793] = {
		[2320] = "",
		[2321] = "",
		[2333] = "",
		[2731] = "Jump",
	},
	[2794] = {
		[2321] = "",
		[2731] = "Jump",
	},
	[2795] = {
		[2338] = "",
	},
	[2796] = {
		[2360] = "",
		[2797] = "",
		[2846] = "",
		[2850] = "",
		[2855] = "",
		[2856] = "",
		[3619] = "",
	},
	[2797] = {
		[2796] = "",
		[2798] = "",
		[2802] = "",
		[2845] = "",
		[2850] = "",
		[3619] = "",
	},
	[2798] = {
		[2797] = "",
		[2799] = "",
		[2800] = "",
		[2801] = "",
		[2844] = "",
		[2845] = "",
		[2857] = "",
		[3619] = "",
	},
	[2799] = {
		[2798] = "",
		[2800] = "",
		[2801] = "",
	},
	[2800] = {
		[2798] = "",
		[2799] = "",
		[2801] = "",
		[2844] = "",
	},
	[2801] = {
		[2798] = "",
		[2799] = "",
		[2800] = "",
		[2802] = "",
		[2843] = "",
		[2844] = "",
		[2845] = "",
	},
	[2802] = {
		[2797] = "",
		[2801] = "",
		[2803] = "",
		[2843] = "",
		[2845] = "",
		[3619] = "",
	},
	[2803] = {
		[2802] = "",
	},
	[2804] = {
		[1996] = "",
		[1997] = "",
		[2347] = "",
		[2350] = "",
		[2351] = "",
		[2353] = "",
		[2354] = "",
		[2725] = "",
		[2842] = "",
		[2844] = "",
		[2852] = "",
		[2853] = "",
	},
	[2805] = {
		[2349] = "",
		[2352] = "",
		[2355] = "",
		[2807] = "",
		[3689] = "",
	},
	[2807] = {
		[2355] = "",
		[2358] = "",
		[2649] = "",
		[2664] = "",
		[2679] = "",
		[2805] = "",
		[2808] = "",
		[3689] = "",
	},
	[2808] = {
		[2203] = "",
		[2204] = "",
		[2355] = "",
		[2358] = "",
		[2664] = "",
		[2679] = "",
		[2807] = "",
	},
	[2809] = {
		[872] = "",
		[2238] = "",
		[2245] = "",
		[2810] = "",
		[2812] = "",
		[2813] = "",
	},
	[2810] = {
		[870] = "",
		[871] = "",
		[872] = "",
		[2809] = "",
		[2811] = "",
		[2812] = "",
		[2813] = "",
		[2817] = "",
	},
	[2811] = {
		[869] = "",
		[870] = "",
		[871] = "",
		[2810] = "",
		[2813] = "",
		[2817] = "",
	},
	[2812] = {
		[2224] = "",
		[2231] = "",
		[2238] = "",
		[2809] = "",
		[2810] = "",
		[2813] = "",
		[2814] = "",
		[2815] = "",
	},
	[2813] = {
		[2809] = "",
		[2810] = "",
		[2811] = "",
		[2812] = "",
		[2814] = "",
		[2815] = "",
	},
	[2814] = {
		[2231] = "",
		[2812] = "",
		[2813] = "",
		[2815] = "",
	},
	[2815] = {
		[2812] = "",
		[2813] = "",
		[2814] = "",
		[2816] = "",
	},
	[2816] = {
		[2815] = "",
		[2817] = "",
	},
	[2817] = {
		[2810] = "",
		[2811] = "",
		[2816] = "",
	},
	[2818] = {
		[2183] = "",
		[2187] = "",
		[2191] = "",
		[2361] = "",
		[2819] = "",
		[2821] = "",
		[2822] = "",
	},
	[2819] = {
		[2179] = "",
		[2183] = "",
		[2187] = "",
		[2818] = "",
		[2820] = "",
		[2821] = "",
		[2822] = "",
		[2823] = "",
	},
	[2820] = {
		[1318] = "",
		[1319] = "",
		[2179] = "",
		[2819] = "",
		[2822] = "",
		[2823] = "",
	},
	[2821] = {
		[283] = "",
		[2362] = "",
		[2818] = "",
		[2819] = "",
		[2822] = "",
		[2824] = "",
		[2825] = "",
	},
	[2822] = {
		[2818] = "",
		[2819] = "",
		[2820] = "",
		[2821] = "",
		[2823] = "",
		[2824] = "",
		[2825] = "",
		[2826] = "",
	},
	[2823] = {
		[1305] = "",
		[1307] = "",
		[2819] = "",
		[2820] = "",
		[2822] = "",
		[2825] = "",
		[2826] = "",
	},
	[2824] = {
		[282] = "",
		[283] = "",
		[2362] = "",
		[2821] = "",
		[2822] = "",
		[2825] = "",
		[2827] = "",
		[2828] = "",
	},
	[2825] = {
		[2821] = "",
		[2822] = "",
		[2823] = "",
		[2824] = "",
		[2826] = "",
		[2827] = "",
		[2828] = "",
		[2829] = "",
	},
	[2826] = {
		[1305] = "",
		[1306] = "",
		[2822] = "",
		[2823] = "",
		[2825] = "",
		[2828] = "",
		[2829] = "",
	},
	[2827] = {
		[282] = "",
		[283] = "",
		[2361] = "",
		[2824] = "",
		[2825] = "",
		[2828] = "",
		[2830] = "",
		[2831] = "",
	},
	[2828] = {
		[2824] = "",
		[2825] = "",
		[2826] = "",
		[2827] = "",
		[2829] = "",
		[2830] = "",
		[2831] = "",
		[2832] = "",
	},
	[2829] = {
		[1304] = "",
		[1305] = "",
		[2825] = "",
		[2826] = "",
		[2828] = "",
		[2831] = "",
		[2832] = "",
	},
	[2830] = {
		[281] = "",
		[283] = "",
		[2827] = "",
		[2828] = "",
		[2831] = "",
		[2833] = "",
		[2834] = "",
	},
	[2831] = {
		[2827] = "",
		[2828] = "",
		[2829] = "",
		[2830] = "",
		[2832] = "",
		[2833] = "",
		[2834] = "",
		[2835] = "",
	},
	[2832] = {
		[1303] = "",
		[1304] = "",
		[2828] = "",
		[2829] = "",
		[2831] = "",
		[2834] = "",
		[2835] = "",
	},
	[2833] = {
		[280] = "",
		[281] = "",
		[2830] = "",
		[2831] = "",
		[2834] = "",
		[2836] = "",
		[2837] = "",
	},
	[2834] = {
		[2830] = "",
		[2831] = "",
		[2832] = "",
		[2833] = "",
		[2835] = "",
		[2836] = "",
		[2837] = "",
		[2839] = "",
	},
	[2835] = {
		[2831] = "",
		[2832] = "",
		[2834] = "",
		[2837] = "",
		[2838] = "",
	},
	[2836] = {
		[2459] = "",
		[2468] = "",
		[2833] = "",
		[2834] = "",
		[2837] = "",
	},
	[2837] = {
		[2450] = "",
		[2459] = "",
		[2468] = "",
		[2833] = "",
		[2834] = "",
		[2835] = "",
		[2836] = "",
		[2839] = "",
	},
	[2838] = {
		[1302] = "",
		[2835] = "",
		[2839] = "",
	},
	[2839] = {
		[2450] = "",
		[2459] = "",
		[2834] = "",
		[2837] = "",
		[2838] = "",
	},
	[2840] = {
		[2725] = "",
		[2841] = "",
		[2842] = "",
		[2843] = "",
		[2844] = "",
	},
	[2841] = {
		[2840] = "",
		[2842] = "",
		[3466] = "",
	},
	[2842] = {
		[1995] = "",
		[1997] = "",
		[2804] = "",
		[2840] = "",
		[2841] = "",
		[2843] = "",
		[2844] = "",
		[2845] = "",
		[3466] = "",
	},
	[2843] = {
		[2725] = "",
		[2801] = "",
		[2802] = "",
		[2840] = "",
		[2842] = "",
		[2844] = "",
		[2845] = "",
	},
	[2844] = {
		[2798] = "",
		[2800] = "",
		[2801] = "",
		[2804] = "",
		[2840] = "",
		[2842] = "",
		[2843] = "",
		[2853] = "",
	},
	[2845] = {
		[2797] = "",
		[2798] = "",
		[2801] = "",
		[2802] = "",
		[2842] = "",
		[2843] = "",
		[3619] = "",
	},
	[2846] = {
		[2208] = "",
		[2215] = "",
		[2796] = "Jump",
		[2857] = "Jump",
	},
	[2847] = {
		[2282] = "",
		[2289] = "",
		[2848] = "",
		[2849] = "",
	},
	[2848] = {
		[2273] = "",
		[2274] = "",
		[2280] = "",
		[2287] = "",
		[2847] = "",
		[2849] = "",
	},
	[2849] = {
		[2280] = "",
		[2287] = "",
		[2294] = "",
		[2295] = "",
		[2847] = "",
		[2848] = "",
	},
	[2850] = {
		[2360] = "",
		[2796] = "",
		[2797] = "",
		[2858] = "",
	},
	[2851] = {
		[2354] = "",
		[2357] = "",
		[2858] = "",
	},
	[2852] = {
		[2804] = "",
		[2853] = "",
	},
	[2853] = {
		[2804] = "",
		[2844] = "",
		[2852] = "",
	},
	[2854] = {
		[288] = "",
		[293] = "",
		[298] = "",
		[2363] = "",
		[2364] = "",
		[2366] = "",
	},
	[2855] = {
		[2207] = "",
		[2360] = "",
		[2796] = "",
	},
	[2856] = {
		[2207] = "",
		[2208] = "",
		[2796] = "Jump",
	},
	[2857] = {
		[2798] = "",
		[2846] = "",
	},
	[2858] = {
		[2354] = "",
		[2357] = "",
		[2360] = "",
		[2850] = "",
		[2851] = "",
	},
	[2859] = {
		[921] = "",
		[922] = "",
		[2371] = "",
	},
	[2860] = {
		[643] = "",
		[644] = "",
		[653] = "",
		[654] = "",
		[2382] = "",
	},
	[2861] = {
		[2367] = "",
		[2374] = "",
		[2381] = "",
	},
	[2862] = {
		[751] = "",
		[752] = "",
		[760] = "",
		[761] = "",
	},
	[2863] = {
		[753] = "",
		[754] = "",
		[761] = "",
		[2864] = "",
		[2869] = "",
		[2872] = "",
		[2873] = "",
	},
	[2864] = {
		[761] = "",
		[763] = "",
		[2863] = "",
		[2869] = "",
		[2872] = "",
		[2873] = "",
	},
	[2865] = {
		[758] = "",
		[2866] = "",
		[2870] = "",
		[2871] = "",
	},
	[2866] = {
		[757] = "",
		[758] = "",
		[2865] = "",
		[2867] = "",
		[2870] = "",
		[2871] = "",
		[2872] = "",
	},
	[2867] = {
		[756] = "",
		[757] = "",
		[758] = "",
		[2866] = "",
		[2868] = "",
		[2871] = "",
		[2872] = "",
		[2873] = "",
	},
	[2868] = {
		[755] = "",
		[756] = "",
		[757] = "",
		[2867] = "",
		[2869] = "",
		[2872] = "",
		[2873] = "",
	},
	[2869] = {
		[754] = "",
		[755] = "",
		[756] = "",
		[2863] = "",
		[2864] = "",
		[2868] = "",
		[2873] = "",
	},
	[2870] = {
		[2865] = "",
		[2866] = "",
		[2871] = "",
	},
	[2871] = {
		[2865] = "",
		[2866] = "",
		[2867] = "",
		[2870] = "",
		[2872] = "",
	},
	[2872] = {
		[2863] = "",
		[2864] = "",
		[2866] = "",
		[2867] = "",
		[2868] = "",
		[2871] = "",
		[2873] = "",
		[2874] = "Jump1",
	},
	[2873] = {
		[2863] = "",
		[2864] = "",
		[2867] = "",
		[2868] = "",
		[2869] = "",
		[2872] = "",
		[2878] = "Jump1",
	},
	[2874] = {
		[777] = "",
		[2871] = "",
		[2872] = "",
		[2873] = "",
	},
	[2875] = {
		[2381] = "",
	},
	[2876] = {
		[2383] = "",
	},
	[2877] = {
		[2859] = "Reset",
	},
	[2878] = {
		[777] = "",
		[779] = "",
		[2873] = "",
	},
	[2879] = {
		[361] = "",
		[362] = "",
		[363] = "",
		[2880] = "",
		[2881] = "",
	},
	[2880] = {
		[360] = "",
		[361] = "",
		[362] = "",
		[2879] = "",
		[2881] = "",
	},
	[2881] = {
		[364] = "",
		[365] = "",
		[366] = "",
		[2879] = "",
		[2880] = "",
		[2882] = "",
	},
	[2882] = {
		[365] = "",
		[366] = "",
		[2881] = "",
	},
	[2883] = {
		[367] = "",
		[371] = "",
		[2884] = "",
	},
	[2884] = {
		[371] = "",
		[375] = "",
		[2883] = "",
		[2885] = "",
	},
	[2885] = {
		[373] = "",
		[375] = "",
		[379] = "",
		[2884] = "",
	},
	[2886] = {
		[384] = "",
		[2887] = "",
		[2888] = "",
	},
	[2887] = {
		[380] = "",
		[384] = "",
		[2886] = "",
	},
	[2888] = {
		[381] = "",
		[382] = "",
		[2886] = "",
		[2889] = "",
	},
	[2889] = {
		[2888] = "",
		[2890] = "",
	},
	[2890] = {
		[2889] = "",
		[2891] = "",
		[2894] = "Jump",
	},
	[2891] = {
		[2890] = "",
		[2892] = "",
		[2894] = "",
	},
	[2892] = {
		[390] = "",
		[2891] = "",
		[2894] = "",
		[2896] = "",
	},
	[2893] = {
		[2890] = "",
	},
	[2894] = {
		[390] = "",
		[2890] = "",
		[2891] = "",
		[2892] = "",
		[2895] = "Jump1",
		[2896] = "",
	},
	[2895] = {
		[390] = "",
		[393] = "",
		[396] = "",
		[2890] = "",
		[2894] = "",
	},
	[2896] = {
		[390] = "",
		[2892] = "",
		[2894] = "",
	},
	[2897] = {
		[355] = "",
		[356] = "",
		[360] = "",
	},
	[2898] = {
		[355] = "",
		[356] = "",
		[357] = "",
	},
	[2899] = {
		[356] = "",
		[357] = "",
		[358] = "",
	},
	[2900] = {
		[362] = "",
		[363] = "",
		[741] = "",
		[750] = "",
		[751] = "",
	},
	[2901] = {
		[355] = "",
		[356] = "",
		[357] = "",
	},
	[2902] = {
		[1257] = "",
		[1268] = "",
		[1279] = "",
		[2396] = "",
		[2405] = "",
		[2414] = "",
		[2423] = "",
		[2432] = "",
		[2903] = "",
	},
	[2903] = {
		[161] = "",
		[162] = "",
		[1246] = "",
		[1257] = "",
		[1268] = "",
		[2396] = "",
		[2405] = "",
		[2902] = "",
	},
	[2904] = {
		[165] = "",
		[166] = "",
		[169] = "",
		[197] = "",
	},
	[2905] = {
		[95] = "",
		[96] = "",
		[100] = "",
		[171] = "",
		[2906] = "",
	},
	[2906] = {
		[90] = "",
		[169] = "",
		[2905] = "",
		[2907] = "",
	},
	[2907] = {
		[167] = "",
		[340] = "",
		[345] = "",
		[350] = "",
		[355] = "",
		[360] = "",
		[2904] = "",
		[2906] = "",
		[2908] = "",
		[2909] = "",
	},
	[2908] = {
		[2907] = "",
		[2909] = "",
		[2911] = "",
		[2916] = "",
	},
	[2909] = {
		[345] = "",
		[350] = "",
		[355] = "",
		[360] = "",
		[2907] = "",
		[2908] = "",
		[2910] = "",
	},
	[2910] = {
		[350] = "",
		[355] = "",
		[360] = "",
		[2909] = "",
		[2916] = "",
	},
	[2911] = {
		[2908] = "",
		[2912] = "",
		[2916] = "",
		[2917] = "",
	},
	[2912] = {
		[2911] = "",
		[2913] = "",
		[2917] = "",
		[2918] = "",
	},
	[2913] = {
		[2912] = "",
		[2914] = "",
		[2917] = "",
		[2918] = "",
		[2919] = "",
	},
	[2914] = {
		[2913] = "",
		[2915] = "",
		[2918] = "",
		[2919] = "",
		[2920] = "",
	},
	[2915] = {
		[1810] = "",
		[1815] = "",
		[2914] = "",
		[2919] = "",
		[2920] = "",
		[2921] = "",
		[2922] = "",
	},
	[2916] = {
		[2908] = "",
		[2910] = "",
		[2911] = "",
		[2917] = "",
	},
	[2917] = {
		[2911] = "",
		[2912] = "",
		[2913] = "",
		[2916] = "",
		[2918] = "",
	},
	[2918] = {
		[2912] = "",
		[2913] = "",
		[2914] = "",
		[2917] = "",
		[2919] = "",
		[2922] = "",
	},
	[2919] = {
		[2913] = "",
		[2914] = "",
		[2915] = "",
		[2918] = "",
		[2920] = "",
		[2922] = "",
	},
	[2920] = {
		[1805] = "",
		[1810] = "",
		[1815] = "",
		[2914] = "",
		[2915] = "",
		[2919] = "",
		[2921] = "",
		[2922] = "",
	},
	[2921] = {
		[1800] = "",
		[1805] = "",
		[1810] = "",
		[2915] = "",
		[2920] = "",
		[2922] = "",
	},
	[2922] = {
		[2915] = "",
		[2918] = "",
		[2919] = "",
		[2920] = "",
		[2921] = "",
		[2923] = "",
	},
	[2923] = {
		[2917] = "",
		[2918] = "",
		[2919] = "",
		[2922] = "",
		[2924] = "",
	},
	[2924] = {
		[2917] = "",
		[2918] = "",
		[2923] = "",
		[2925] = "Jump",
	},
	[2925] = {
		[2908] = "",
		[2910] = "",
		[2911] = "",
		[2912] = "",
		[2917] = "",
		[2918] = "",
		[2924] = "",
		[2926] = "",
	},
	[2926] = {
		[2908] = "",
		[2910] = "",
		[2911] = "",
		[2912] = "",
		[2925] = "",
		[2927] = "",
		[2928] = "",
	},
	[2927] = {
		[2926] = "",
		[2928] = "",
		[2929] = "",
	},
	[2928] = {
		[354] = "",
		[360] = "",
		[2910] = "",
		[2916] = "",
		[2926] = "",
		[2927] = "",
	},
	[2929] = {
		[2927] = "",
		[2930] = "",
		[2937] = "",
		[2938] = "",
	},
	[2930] = {
		[2929] = "",
		[2931] = "",
		[2936] = "",
		[2937] = "",
		[2938] = "",
	},
	[2931] = {
		[2930] = "",
		[2932] = "",
		[2935] = "",
		[2936] = "",
		[2937] = "",
	},
	[2932] = {
		[2931] = "",
		[2933] = "",
		[2934] = "",
		[2935] = "",
		[2936] = "",
	},
	[2933] = {
		[2932] = "",
		[2934] = "",
		[2935] = "",
	},
	[2934] = {
		[2932] = "",
		[2933] = "",
		[2935] = "",
		[2941] = "",
		[2942] = "",
	},
	[2935] = {
		[2931] = "",
		[2932] = "",
		[2933] = "",
		[2934] = "",
		[2936] = "",
		[2940] = "",
		[2941] = "",
		[2942] = "",
	},
	[2936] = {
		[2930] = "",
		[2931] = "",
		[2932] = "",
		[2935] = "",
		[2937] = "",
		[2939] = "",
		[2940] = "",
		[2941] = "",
	},
	[2937] = {
		[2929] = "",
		[2930] = "",
		[2931] = "",
		[2936] = "",
		[2938] = "",
		[2939] = "",
		[2940] = "",
	},
	[2938] = {
		[2929] = "",
		[2930] = "",
		[2937] = "",
		[2939] = "",
	},
	[2939] = {
		[2936] = "",
		[2937] = "",
		[2938] = "",
		[2940] = "",
		[2945] = "",
		[2946] = "",
	},
	[2940] = {
		[2935] = "",
		[2936] = "",
		[2937] = "",
		[2939] = "",
		[2941] = "",
		[2944] = "",
		[2945] = "",
		[2946] = "",
	},
	[2941] = {
		[2934] = "",
		[2935] = "",
		[2936] = "",
		[2940] = "",
		[2942] = "",
		[2943] = "",
		[2944] = "",
		[2945] = "",
	},
	[2942] = {
		[2934] = "",
		[2935] = "",
		[2941] = "",
		[2943] = "",
		[2944] = "",
	},
	[2943] = {
		[2941] = "",
		[2942] = "",
		[2944] = "",
		[2945] = "",
		[2950] = "",
		[2951] = "",
	},
	[2944] = {
		[2940] = "",
		[2941] = "",
		[2942] = "",
		[2943] = "",
		[2945] = "",
		[2949] = "",
		[2950] = "",
		[2951] = "",
	},
	[2945] = {
		[2939] = "",
		[2940] = "",
		[2941] = "",
		[2943] = "",
		[2944] = "",
		[2946] = "",
		[2948] = "",
		[2949] = "",
		[2950] = "",
	},
	[2946] = {
		[2939] = "",
		[2940] = "",
		[2945] = "",
		[2947] = "",
		[2948] = "",
		[2949] = "",
	},
	[2947] = {
		[2946] = "",
		[2948] = "",
		[2949] = "",
		[2955] = "",
	},
	[2948] = {
		[2945] = "",
		[2946] = "",
		[2947] = "",
		[2949] = "",
		[2954] = "",
		[2955] = "",
	},
	[2949] = {
		[2944] = "",
		[2945] = "",
		[2946] = "",
		[2947] = "",
		[2948] = "",
		[2950] = "",
		[2952] = "",
		[2953] = "",
		[2954] = "",
		[2955] = "",
	},
	[2950] = {
		[2943] = "",
		[2944] = "",
		[2945] = "",
		[2949] = "",
		[2951] = "",
		[2952] = "",
		[2953] = "",
		[2954] = "",
	},
	[2951] = {
		[2943] = "",
		[2944] = "",
		[2950] = "",
		[2952] = "",
		[2953] = "",
	},
	[2952] = {
		[2949] = "",
		[2950] = "",
		[2951] = "",
		[2953] = "",
	},
	[2953] = {
		[2949] = "",
		[2950] = "",
		[2951] = "",
		[2952] = "",
		[2954] = "",
	},
	[2954] = {
		[2948] = "",
		[2949] = "",
		[2950] = "",
		[2953] = "",
		[2955] = "",
	},
	[2955] = {
		[2947] = "",
		[2948] = "",
		[2949] = "",
		[2954] = "",
	},
	[2956] = {
		[359] = "",
		[360] = "",
		[2957] = "",
	},
	[2957] = {
		[2956] = "",
		[2958] = "",
	},
	[2958] = {
		[2957] = "",
		[2959] = "Jump",
	},
	[2959] = {
		[2957] = "",
		[2958] = "",
		[2960] = "",
		[2961] = "",
	},
	[2960] = {
		[2959] = "",
		[2961] = "",
		[2962] = "",
		[2963] = "",
	},
	[2961] = {
		[2959] = "",
		[2960] = "",
		[2962] = "",
		[2963] = "",
	},
	[2962] = {
		[2960] = "",
		[2961] = "",
		[2963] = "",
	},
	[2963] = {
		[2960] = "",
		[2961] = "",
		[2962] = "",
	},
	[2964] = {
		[2962] = "",
		[2963] = "",
		[2965] = "",
		[2966] = "",
		[2967] = "",
	},
	[2965] = {
		[2962] = "",
		[2963] = "",
		[2964] = "",
		[2966] = "",
		[2967] = "",
	},
	[2966] = {
		[2964] = "",
		[2965] = "",
		[2967] = "",
	},
	[2967] = {
		[2964] = "",
		[2965] = "",
		[2966] = "",
	},
	[2968] = {
		[149] = "",
		[154] = "",
		[155] = "",
	},
	[2969] = {
		[2390] = "",
		[2391] = "",
		[2392] = "",
		[2970] = "",
		[2975] = "",
		[2976] = "",
	},
	[2970] = {
		[2969] = "",
		[2971] = "",
		[2974] = "",
		[2975] = "",
		[2976] = "",
		[2978] = "",
		[2979] = "",
	},
	[2971] = {
		[2970] = "",
		[2972] = "",
		[2973] = "",
		[2974] = "",
		[2975] = "",
		[2977] = "",
		[2978] = "",
	},
	[2972] = {
		[2549] = "",
		[2550] = "",
		[2551] = "",
		[2971] = "",
		[2973] = "",
		[2974] = "",
		[2977] = "",
	},
	[2973] = {
		[2549] = "",
		[2550] = "",
		[2971] = "",
		[2972] = "",
		[2974] = "",
	},
	[2974] = {
		[2970] = "",
		[2971] = "",
		[2972] = "",
		[2973] = "",
		[2976] = "",
	},
	[2975] = {
		[2969] = "",
		[2970] = "",
		[2971] = "",
		[2976] = "",
	},
	[2976] = {
		[2390] = "",
		[2391] = "",
		[2969] = "",
		[2970] = "",
		[2974] = "",
		[2975] = "",
	},
	[2977] = {
		[148] = "",
		[153] = "",
		[2551] = "",
		[2552] = "",
		[2971] = "Jump",
		[2972] = "Jump",
		[2978] = "",
	},
	[2978] = {
		[2970] = "Jump",
		[2971] = "Jump",
		[2977] = "",
		[2979] = "",
		[2980] = "",
	},
	[2979] = {
		[2978] = "",
		[2980] = "",
	},
	[2980] = {
		[148] = "",
		[153] = "",
		[158] = "",
		[2392] = "",
		[2393] = "",
		[2978] = "Jump",
		[2979] = "Jump",
	},
	[2981] = {
		[2904] = "Reset",
	},
	[2982] = {
		[49] = "",
	},
	[2983] = {
		[146] = "",
		[147] = "",
		[2987] = "",
	},
	[2984] = {
		[2985] = "",
		[2986] = "",
	},
	[2985] = {
		[295] = "",
		[300] = "",
		[2984] = "",
		[2986] = "",
	},
	[2986] = {
		[2984] = "",
		[2985] = "",
	},
	[2987] = {
		[146] = "",
		[147] = "",
		[290] = "",
		[295] = "",
		[300] = "",
		[305] = "",
		[2983] = "",
	},
	[2988] = {
		[2989] = "",
	},
	[2989] = {
		[110] = "",
		[2988] = "",
	},
	[2990] = {
		[1830] = "",
		[2991] = "",
		[3016] = "",
		[3017] = "",
	},
	[2991] = {
		[2990] = "",
		[2992] = "TunnelBearDrop",
	},
	[2992] = {
		[2993] = "DropWait",
	},
	[2993] = {
		[2994] = "",
	},
	[2994] = {
		[2993] = "",
	},
	[2995] = {
		[1781] = "",
	},
	[2996] = {
		[69] = "",
		[74] = "",
		[75] = "",
		[80] = "",
		[81] = "",
		[86] = "",
		[87] = "",
		[93] = "",
		[1775] = "",
		[1780] = "",
		[1785] = "",
		[2997] = "",
		[3681] = "",
	},
	[2997] = {
		[63] = "",
		[68] = "",
		[69] = "",
		[74] = "",
		[75] = "",
		[80] = "",
		[81] = "",
		[87] = "",
		[1770] = "",
		[1775] = "",
		[1780] = "",
		[1785] = "",
		[2996] = "",
		[3681] = "",
	},
	[2998] = {
		[1709] = "",
		[1716] = "",
		[1723] = "",
		[1801] = "",
		[1806] = "",
		[2999] = "",
	},
	[2999] = {
		[1716] = "",
		[1723] = "",
		[1730] = "",
		[1801] = "",
		[1806] = "",
		[1811] = "",
		[2998] = "",
		[3000] = "",
	},
	[3000] = {
		[1723] = "",
		[1730] = "",
		[1737] = "",
		[1806] = "",
		[1811] = "",
		[1816] = "",
		[2999] = "",
		[3001] = "",
	},
	[3001] = {
		[1730] = "",
		[1737] = "",
		[1744] = "",
		[1811] = "",
		[1816] = "",
		[1821] = "",
		[3000] = "",
		[3002] = "",
	},
	[3002] = {
		[1737] = "",
		[1744] = "",
		[1751] = "",
		[1816] = "",
		[1821] = "",
		[1826] = "",
		[3001] = "",
		[3003] = "",
	},
	[3003] = {
		[1744] = "",
		[1751] = "",
		[1758] = "",
		[1821] = "",
		[1826] = "",
		[3002] = "",
		[3004] = "",
	},
	[3004] = {
		[1751] = "",
		[1758] = "",
		[1765] = "",
		[1826] = "",
		[3003] = "",
		[3005] = "",
		[3008] = "",
	},
	[3005] = {
		[1758] = "",
		[1765] = "",
		[3004] = "",
		[3006] = "",
		[3008] = "",
		[3009] = "",
	},
	[3006] = {
		[3005] = "",
		[3007] = "",
		[3008] = "",
		[3009] = "",
		[3010] = "",
	},
	[3007] = {
		[2559] = "MultiJump",
		[2560] = "MultiJump",
		[3006] = "",
		[3009] = "",
		[3010] = "",
	},
	[3008] = {
		[1826] = "",
		[3004] = "",
		[3005] = "",
		[3006] = "",
		[3009] = "",
		[3011] = "",
		[3036] = "",
	},
	[3009] = {
		[3005] = "",
		[3006] = "",
		[3007] = "",
		[3008] = "",
		[3010] = "",
		[3037] = "",
	},
	[3010] = {
		[3006] = "",
		[3007] = "",
		[3009] = "",
		[3027] = "",
		[3029] = "",
	},
	[3011] = {
		[1826] = "",
		[1827] = "",
		[3008] = "",
		[3012] = "",
	},
	[3012] = {
		[1827] = "",
		[1828] = "",
		[3011] = "",
		[3013] = "",
	},
	[3013] = {
		[1828] = "",
		[1829] = "",
		[3012] = "",
		[3014] = "",
	},
	[3014] = {
		[1829] = "",
		[1830] = "",
		[3013] = "",
		[3015] = "",
	},
	[3015] = {
		[1830] = "",
		[3014] = "",
		[3016] = "",
	},
	[3016] = {
		[2990] = "",
		[3015] = "",
		[3024] = "",
	},
	[3017] = {
		[1820] = "",
		[1825] = "",
		[1830] = "",
		[2990] = "",
		[3018] = "",
		[3023] = "",
	},
	[3018] = {
		[3017] = "",
		[3019] = "",
		[3023] = "",
	},
	[3019] = {
		[3018] = "",
	},
	[3020] = {
		[3021] = "",
		[3024] = "",
	},
	[3021] = {
		[3020] = "",
		[3022] = "",
	},
	[3022] = {
		[3021] = "",
		[3023] = "",
	},
	[3023] = {
		[1820] = "",
		[1825] = "",
		[3017] = "",
		[3018] = "",
		[3022] = "",
	},
	[3024] = {
		[3016] = "",
		[3020] = "",
	},
	[3025] = {
		[3024] = "",
	},
	[3026] = {
		[1820] = "",
		[3018] = "",
	},
	[3027] = {
		[3010] = "",
		[3028] = "",
		[3029] = "",
		[3030] = "",
	},
	[3028] = {
		[3027] = "",
		[3029] = "",
		[3030] = "",
	},
	[3029] = {
		[3010] = "",
		[3027] = "",
		[3028] = "",
		[3030] = "",
		[3031] = "",
	},
	[3030] = {
		[3027] = "",
		[3028] = "",
		[3029] = "",
		[3031] = "",
	},
	[3031] = {
		[3029] = "",
		[3030] = "",
		[3032] = "",
		[3033] = "",
		[3034] = "",
		[3035] = "",
	},
	[3032] = {
		[3031] = "",
		[3033] = "",
	},
	[3033] = {
		[3031] = "",
		[3032] = "",
		[3034] = "",
	},
	[3034] = {
		[3031] = "",
		[3033] = "",
		[3035] = "",
	},
	[3035] = {
		[3031] = "",
		[3034] = "",
	},
	[3036] = {
		[3008] = "",
		[3011] = "",
		[3012] = "",
		[3013] = "",
		[3037] = "",
		[3038] = "",
		[3039] = "",
	},
	[3037] = {
		[3007] = "",
		[3009] = "",
		[3010] = "",
		[3036] = "",
		[3038] = "",
		[3039] = "",
	},
	[3038] = {
		[3007] = "",
		[3010] = "",
		[3036] = "",
		[3037] = "",
		[3039] = "",
		[3040] = "",
		[3041] = "",
	},
	[3039] = {
		[3012] = "",
		[3013] = "",
		[3014] = "",
		[3036] = "",
		[3037] = "",
		[3038] = "",
		[3040] = "",
		[3041] = "",
	},
	[3040] = {
		[3013] = "",
		[3014] = "",
		[3038] = "",
		[3039] = "",
		[3041] = "",
		[3042] = "",
		[3043] = "",
	},
	[3041] = {
		[3038] = "",
		[3039] = "",
		[3040] = "",
		[3042] = "",
		[3043] = "",
		[3051] = "Jump",
	},
	[3042] = {
		[3040] = "",
		[3041] = "",
		[3043] = "",
		[3044] = "",
		[3045] = "",
		[3050] = "Jump",
	},
	[3043] = {
		[3014] = "",
		[3015] = "",
		[3040] = "",
		[3041] = "",
		[3042] = "",
		[3044] = "",
		[3045] = "",
	},
	[3044] = {
		[3015] = "",
		[3016] = "",
		[3042] = "",
		[3043] = "",
		[3045] = "",
		[3046] = "",
		[3047] = "",
	},
	[3045] = {
		[3042] = "",
		[3043] = "",
		[3044] = "",
		[3046] = "",
		[3047] = "",
	},
	[3046] = {
		[3044] = "",
		[3045] = "",
		[3047] = "",
		[3048] = "",
		[3049] = "",
	},
	[3047] = {
		[3044] = "",
		[3045] = "",
		[3046] = "",
		[3048] = "",
		[3049] = "",
	},
	[3048] = {
		[3046] = "",
		[3047] = "",
		[3049] = "",
		[3056] = "",
		[3057] = "",
		[3060] = "",
		[3061] = "",
		[3062] = "",
	},
	[3049] = {
		[3046] = "",
		[3047] = "",
		[3048] = "",
		[3056] = "",
		[3057] = "",
	},
	[3050] = {
		[3042] = "",
		[3051] = "",
		[3052] = "",
	},
	[3051] = {
		[3041] = "",
		[3050] = "",
		[3052] = "",
		[3055] = "",
	},
	[3052] = {
		[3050] = "",
		[3051] = "",
		[3053] = "",
		[3054] = "",
		[3055] = "",
	},
	[3053] = {
		[3052] = "",
		[3054] = "",
	},
	[3054] = {
		[3028] = "",
		[3030] = "",
		[3052] = "",
		[3053] = "",
		[3055] = "",
	},
	[3055] = {
		[3027] = "",
		[3028] = "",
		[3030] = "",
		[3051] = "",
		[3052] = "",
		[3054] = "",
	},
	[3056] = {
		[3048] = "",
		[3049] = "",
		[3057] = "",
		[3058] = "",
		[3059] = "",
	},
	[3057] = {
		[3048] = "",
		[3049] = "",
		[3056] = "",
		[3058] = "",
		[3059] = "",
		[3060] = "",
		[3061] = "",
		[3062] = "",
	},
	[3058] = {
		[3056] = "",
		[3057] = "",
		[3059] = "",
		[3061] = "",
		[3062] = "",
	},
	[3059] = {
		[3056] = "",
		[3057] = "",
		[3058] = "",
	},
	[3060] = {
		[3048] = "",
		[3057] = "",
		[3061] = "",
		[3072] = "Jump1",
	},
	[3061] = {
		[3048] = "",
		[3057] = "",
		[3058] = "",
		[3060] = "",
		[3062] = "",
		[3071] = "Jump",
		[3072] = "Jump",
	},
	[3062] = {
		[3048] = "",
		[3057] = "",
		[3058] = "",
		[3061] = "",
		[3063] = "",
		[3065] = "",
		[3066] = "",
		[3071] = "Jump",
	},
	[3063] = {
		[3062] = "",
		[3064] = "",
		[3065] = "",
		[3066] = "",
		[3067] = "",
		[3071] = "Jump",
		[3074] = "Jump",
	},
	[3064] = {
		[2917] = "Jump",
		[3063] = "",
		[3066] = "",
		[3067] = "",
		[3074] = "Jump",
	},
	[3065] = {
		[3062] = "",
		[3063] = "",
		[3066] = "",
		[3068] = "",
	},
	[3066] = {
		[3062] = "",
		[3063] = "",
		[3064] = "",
		[3065] = "",
		[3067] = "",
		[3068] = "",
		[3069] = "",
		[3070] = "",
	},
	[3067] = {
		[2916] = "Jump",
		[2917] = "Jump",
		[3063] = "",
		[3064] = "",
		[3066] = "",
		[3069] = "",
		[3070] = "",
	},
	[3068] = {
		[3065] = "",
		[3066] = "",
		[3069] = "",
	},
	[3069] = {
		[3066] = "",
		[3067] = "",
		[3068] = "",
		[3070] = "",
	},
	[3070] = {
		[2910] = "Jump",
		[2916] = "Jump",
		[2917] = "Jump",
		[2927] = "Jump",
		[3066] = "",
		[3067] = "",
		[3069] = "",
	},
	[3071] = {
		[3061] = "",
		[3062] = "",
		[3063] = "",
		[3072] = "",
		[3073] = "",
		[3074] = "",
		[3075] = "",
	},
	[3072] = {
		[3026] = "",
		[3060] = "",
		[3061] = "",
		[3071] = "",
		[3073] = "",
		[3074] = "",
		[3075] = "",
	},
	[3073] = {
		[3026] = "",
		[3071] = "",
		[3072] = "",
		[3075] = "",
	},
	[3074] = {
		[3063] = "",
		[3064] = "",
		[3071] = "",
		[3072] = "",
		[3075] = "",
	},
	[3075] = {
		[3071] = "",
		[3072] = "",
		[3073] = "",
		[3074] = "",
	},
	[3076] = {
		[2726] = "",
		[3057] = "",
		[3061] = "",
		[3062] = "",
	},
	[3077] = {
		[2726] = "",
		[2931] = "Jump",
		[2932] = "Jump",
		[2933] = "Jump",
		[3079] = "",
	},
	[3078] = {
		[3048] = "",
		[3061] = "",
		[3062] = "",
		[3066] = "",
		[3076] = "",
		[3079] = "",
	},
	[3079] = {
		[2930] = "Jump",
		[2931] = "Jump",
		[2932] = "Jump",
		[3078] = "",
	},
	[3080] = {
		[1763] = "",
		[1764] = "",
		[2557] = "MultiJump",
		[2558] = "MultiJump",
		[2559] = "MultiJump",
		[2560] = "MultiJump",
		[3081] = "",
	},
	[3081] = {
		[1762] = "",
		[1763] = "",
		[2558] = "MultiJump",
		[2559] = "MultiJump",
		[3080] = "",
		[3082] = "",
	},
	[3082] = {
		[2556] = "",
		[2557] = "",
		[2558] = "",
		[3081] = "MultiJump",
		[3083] = "",
	},
	[3083] = {
		[3082] = "",
		[3084] = "Jump",
	},
	[3084] = {
		[3083] = "",
		[3085] = "",
		[3090] = "",
	},
	[3085] = {
		[3084] = "",
		[3086] = "",
		[3090] = "",
	},
	[3086] = {
		[3085] = "",
		[3087] = "",
		[3090] = "",
		[3091] = "",
	},
	[3087] = {
		[3086] = "",
		[3088] = "",
		[3090] = "",
		[3091] = "",
		[3092] = "",
	},
	[3088] = {
		[3087] = "",
		[3089] = "",
		[3091] = "",
		[3092] = "",
	},
	[3089] = {
		[3088] = "",
		[3092] = "",
		[3093] = "",
		[3095] = "MultiJump",
	},
	[3090] = {
		[2556] = "Jump",
		[2564] = "Jump",
		[2572] = "Jump",
		[3082] = "",
		[3083] = "",
		[3084] = "",
		[3085] = "",
		[3086] = "",
		[3087] = "",
		[3091] = "",
	},
	[3091] = {
		[2572] = "Jump",
		[2580] = "Jump",
		[2588] = "Jump",
		[3086] = "",
		[3087] = "",
		[3088] = "",
		[3090] = "",
		[3092] = "",
	},
	[3092] = {
		[2580] = "Jump",
		[2588] = "Jump",
		[2596] = "Jump",
		[3087] = "",
		[3088] = "",
		[3089] = "",
		[3091] = "",
		[3093] = "",
	},
	[3093] = {
		[2604] = "Jump",
		[2612] = "Jump",
		[3089] = "",
		[3092] = "",
		[3094] = "",
	},
	[3094] = {
		[2612] = "Jump",
		[3093] = "",
	},
	[3095] = {
		[3089] = "",
		[3096] = "",
		[3099] = "",
	},
	[3096] = {
		[3087] = "",
		[3088] = "",
		[3095] = "",
		[3097] = "",
		[3099] = "",
	},
	[3097] = {
		[3086] = "",
		[3087] = "",
		[3096] = "",
		[3098] = "",
		[3099] = "",
		[3100] = "",
	},
	[3098] = {
		[3085] = "",
		[3086] = "",
		[3097] = "",
		[3099] = "",
		[3100] = "",
	},
	[3099] = {
		[3095] = "",
		[3096] = "",
		[3097] = "",
		[3098] = "",
		[3100] = "",
	},
	[3100] = {
		[3097] = "",
		[3098] = "",
		[3099] = "",
		[3103] = "MultiJump",
	},
	[3101] = {
		[3099] = "",
		[3102] = "",
	},
	[3102] = {
		[3101] = "",
		[3103] = "",
	},
	[3103] = {
		[3100] = "",
		[3102] = "",
		[3104] = "",
	},
	[3104] = {
		[3103] = "",
		[3105] = "",
	},
	[3105] = {
		[3104] = "",
		[3106] = "",
	},
	[3106] = {
		[3105] = "",
		[3107] = "",
	},
	[3107] = {
		[3106] = "",
		[3108] = "Jump",
	},
	[3108] = {
		[3107] = "",
		[3109] = "Jump",
	},
	[3109] = {
		[3108] = "",
		[3110] = "",
		[3114] = "",
		[3118] = "",
	},
	[3110] = {
		[3109] = "",
		[3114] = "",
		[3118] = "",
		[3119] = "",
	},
	[3111] = {
		[3097] = "",
		[3098] = "",
		[3101] = "",
		[3112] = "",
		[3115] = "",
		[3116] = "",
	},
	[3112] = {
		[3103] = "",
		[3104] = "",
		[3105] = "",
		[3111] = "",
		[3113] = "",
		[3116] = "",
	},
	[3113] = {
		[3104] = "",
		[3105] = "",
		[3106] = "",
		[3112] = "",
		[3114] = "",
	},
	[3114] = {
		[3105] = "",
		[3106] = "",
		[3107] = "",
		[3109] = "",
		[3110] = "",
		[3113] = "",
	},
	[3115] = {
		[3096] = "",
		[3097] = "",
		[3098] = "",
		[3111] = "",
		[3116] = "",
		[3117] = "",
		[3121] = "",
		[3122] = "",
	},
	[3116] = {
		[3111] = "",
		[3112] = "",
		[3115] = "",
		[3117] = "",
		[3121] = "",
	},
	[3117] = {
		[3096] = "",
		[3097] = "",
		[3115] = "",
		[3116] = "",
		[3120] = "",
		[3121] = "",
		[3123] = "",
		[3124] = "",
	},
	[3118] = {
		[3109] = "",
		[3110] = "",
	},
	[3119] = {
		[3110] = "",
		[3121] = "",
	},
	[3120] = {
		[3091] = "",
		[3092] = "",
		[3096] = "",
		[3117] = "",
		[3123] = "",
		[3124] = "",
		[3129] = "",
		[3131] = "",
	},
	[3121] = {
		[3115] = "",
		[3116] = "",
		[3117] = "",
		[3119] = "",
		[3122] = "",
	},
	[3122] = {
		[3115] = "",
		[3121] = "",
		[3123] = "Jump",
	},
	[3123] = {
		[3116] = "",
		[3117] = "",
		[3120] = "",
		[3122] = "",
		[3124] = "",
		[3125] = "",
		[3126] = "",
		[3129] = "",
	},
	[3124] = {
		[3116] = "",
		[3117] = "",
		[3120] = "",
		[3123] = "",
		[3125] = "",
		[3126] = "",
		[3131] = "",
	},
	[3125] = {
		[3123] = "",
		[3124] = "",
		[3126] = "",
		[3127] = "",
		[3129] = "",
		[3130] = "",
	},
	[3126] = {
		[3123] = "",
		[3124] = "",
		[3125] = "",
		[3128] = "",
		[3129] = "",
	},
	[3127] = {
		[3125] = "",
		[3128] = "",
		[3129] = "",
		[3130] = "",
	},
	[3128] = {
		[3126] = "",
		[3127] = "",
		[3129] = "",
	},
	[3129] = {
		[3120] = "",
		[3123] = "",
		[3125] = "",
		[3126] = "",
		[3127] = "",
		[3128] = "",
	},
	[3130] = {
		[3125] = "",
		[3127] = "",
	},
	[3131] = {
		[3091] = "",
		[3092] = "",
		[3120] = "Jump",
		[3124] = "Jump",
		[3132] = "",
	},
	[3132] = {
		[3091] = "",
		[3092] = "",
		[3131] = "",
		[3133] = "",
	},
	[3133] = {
		[3132] = "",
		[3134] = "",
	},
	[3134] = {
		[3133] = "",
		[3135] = "",
	},
	[3135] = {
		[3134] = "",
		[3136] = "",
	},
	[3136] = {
		[3135] = "Jump",
		[3137] = "",
	},
	[3137] = {
		[3136] = "Jump",
		[3138] = "",
	},
	[3138] = {
		[3137] = "Jump",
		[3139] = "",
	},
	[3139] = {
		[3138] = "",
		[3140] = "",
		[3141] = "",
	},
	[3140] = {
		[3139] = "",
		[3141] = "",
	},
	[3141] = {
		[3139] = "",
		[3140] = "",
	},
	[3142] = {
		[471] = "",
		[483] = "",
		[495] = "",
		[3203] = "",
		[3286] = "",
		[3289] = "",
	},
	[3143] = {
		[1585] = "",
		[1587] = "",
		[3144] = "",
		[3147] = "Jump",
	},
	[3144] = {
		[1583] = "",
		[1585] = "",
		[3143] = "",
		[3147] = "Jump",
		[3151] = "Jump",
	},
	[3145] = {
		[1569] = "",
		[1573] = "",
		[1576] = "",
		[3150] = "Jump",
	},
	[3146] = {
		[1576] = "",
		[1580] = "",
		[1583] = "",
		[3151] = "Jump",
	},
	[3147] = {
		[1602] = "Jump",
		[3143] = "",
		[3144] = "",
		[3148] = "",
		[3151] = "",
	},
	[3148] = {
		[1601] = "Jump",
		[3147] = "",
		[3149] = "",
		[3151] = "",
	},
	[3149] = {
		[1576] = "",
		[1599] = "Jump",
		[3148] = "",
		[3150] = "",
		[3151] = "",
	},
	[3150] = {
		[1597] = "Jump",
		[3145] = "",
		[3149] = "",
		[3151] = "",
	},
	[3151] = {
		[1583] = "",
		[3144] = "",
		[3146] = "",
		[3147] = "",
		[3148] = "",
		[3149] = "",
		[3150] = "",
	},
	[3152] = {
		[1608] = "",
		[1609] = "",
		[3153] = "",
		[3154] = "",
		[3155] = "",
	},
	[3153] = {
		[3152] = "",
		[3154] = "",
		[3155] = "",
		[3156] = "",
	},
	[3154] = {
		[1608] = "",
		[1609] = "",
		[3152] = "",
		[3153] = "",
		[3155] = "",
		[3156] = "",
		[3157] = "",
		[3158] = "",
	},
	[3155] = {
		[1609] = "",
		[3152] = "",
		[3153] = "",
		[3154] = "",
		[3156] = "",
		[3157] = "",
	},
	[3156] = {
		[3153] = "",
		[3154] = "",
		[3155] = "",
		[3160] = "Jump",
		[3161] = "Jump",
	},
	[3157] = {
		[1606] = "",
		[1607] = "",
		[1608] = "",
		[3154] = "",
		[3155] = "",
		[3158] = "",
		[3160] = "Jump",
	},
	[3158] = {
		[1606] = "",
		[1607] = "",
		[1608] = "",
		[1609] = "",
		[3154] = "",
		[3157] = "",
		[3159] = "Jump",
	},
	[3159] = {
		[3158] = "",
		[3160] = "",
		[3161] = "",
		[3162] = "",
	},
	[3160] = {
		[3156] = "",
		[3157] = "",
		[3159] = "",
		[3161] = "",
		[3162] = "",
	},
	[3161] = {
		[3156] = "",
		[3159] = "",
		[3160] = "",
		[3162] = "",
		[3163] = "Jump",
	},
	[3162] = {
		[3159] = "",
		[3160] = "",
		[3161] = "",
		[3163] = "Jump",
	},
	[3163] = {
		[1632] = "",
		[1633] = "",
		[1634] = "",
		[3161] = "",
		[3162] = "",
		[3164] = "",
	},
	[3164] = {
		[1634] = "",
		[1635] = "",
		[3153] = "",
		[3155] = "",
		[3163] = "",
		[3165] = "Jump",
	},
	[3165] = {
		[1646] = "",
		[1651] = "",
		[1656] = "",
		[3164] = "",
		[3166] = "",
	},
	[3166] = {
		[1609] = "",
		[1610] = "",
		[1651] = "",
		[1656] = "",
		[1661] = "",
		[3165] = "",
	},
	[3167] = {
		[1514] = "",
		[1515] = "",
		[3168] = "",
	},
	[3168] = {
		[3167] = "",
		[3169] = "",
	},
	[3169] = {
		[3168] = "",
		[3170] = "",
		[3172] = "",
	},
	[3170] = {
		[3169] = "",
		[3171] = "",
		[3172] = "",
	},
	[3171] = {
		[3170] = "",
		[3172] = "",
	},
	[3172] = {
		[3169] = "",
		[3170] = "",
		[3171] = "",
		[3173] = "",
	},
	[3173] = {
		[3172] = "",
		[3175] = "",
		[3185] = "",
	},
	[3174] = {
		[3175] = "",
		[3176] = "",
		[3185] = "",
		[3186] = "Jump1",
		[3192] = "",
	},
	[3175] = {
		[3173] = "",
		[3174] = "",
		[3176] = "",
		[3177] = "",
		[3182] = "",
		[3185] = "",
		[3192] = "",
	},
	[3176] = {
		[3174] = "",
		[3175] = "",
		[3182] = "",
		[3190] = "",
		[3191] = "",
		[3192] = "",
	},
	[3177] = {
		[3175] = "",
		[3178] = "",
		[3180] = "",
		[3181] = "",
		[3182] = "",
	},
	[3178] = {
		[990] = "",
		[1001] = "",
		[1012] = "",
		[3177] = "",
		[3179] = "",
		[3180] = "",
	},
	[3179] = {
		[46] = "",
		[52] = "",
		[58] = "",
		[141] = "",
		[990] = "",
		[1001] = "",
		[1012] = "",
		[3178] = "",
		[3180] = "",
	},
	[3180] = {
		[105] = "",
		[114] = "",
		[123] = "",
		[132] = "",
		[3177] = "",
		[3178] = "",
		[3179] = "",
		[3181] = "",
	},
	[3181] = {
		[3177] = "",
		[3180] = "",
		[3182] = "",
		[3183] = "",
	},
	[3182] = {
		[2417] = "",
		[2426] = "",
		[2435] = "",
		[2444] = "",
		[3175] = "",
		[3176] = "",
		[3177] = "",
		[3181] = "",
		[3192] = "",
	},
	[3183] = {
		[3181] = "",
		[3184] = "DropWait",
	},
	[3184] = {},
	[3185] = {
		[3173] = "",
		[3174] = "",
		[3175] = "",
		[3187] = "Jump1",
	},
	[3186] = {
		[3174] = "",
		[3187] = "",
		[3188] = "",
	},
	[3187] = {
		[3185] = "",
		[3186] = "",
		[3188] = "",
	},
	[3188] = {
		[3186] = "",
		[3187] = "",
		[3189] = "",
	},
	[3189] = {
		[611] = "",
		[612] = "",
		[623] = "",
		[624] = "",
		[3188] = "",
	},
	[3190] = {
		[612] = "Jump",
		[613] = "Jump",
		[614] = "Jump",
		[615] = "Jump",
		[3176] = "",
		[3191] = "",
		[3192] = "",
	},
	[3191] = {
		[148] = "Jump",
		[2392] = "Jump",
		[2400] = "Jump",
		[2401] = "Jump",
		[2540] = "Jump",
		[2551] = "Jump",
		[2552] = "Jump",
		[3176] = "",
		[3190] = "",
		[3192] = "",
	},
	[3192] = {
		[2392] = "Jump",
		[2400] = "Jump",
		[2401] = "Jump",
		[3174] = "",
		[3175] = "",
		[3176] = "",
		[3182] = "",
		[3190] = "",
		[3191] = "",
	},
	[3193] = {
		[1520] = "",
		[1521] = "",
		[1691] = "",
		[1692] = "",
		[1693] = "",
		[3194] = "",
	},
	[3194] = {
		[1520] = "",
		[1521] = "",
		[1692] = "",
		[1693] = "",
		[1694] = "",
		[1695] = "",
		[3193] = "",
	},
	[3195] = {
		[411] = "",
		[423] = "",
		[1556] = "",
		[1557] = "",
		[3196] = "",
	},
	[3196] = {
		[423] = "",
		[3195] = "",
		[3197] = "",
	},
	[3197] = {
		[1859] = "",
		[1866] = "",
		[3196] = "",
		[3198] = "",
		[3199] = "",
	},
	[3198] = {
		[1838] = "",
		[1839] = "",
		[1853] = "",
		[1861] = "",
		[1866] = "",
		[1867] = "",
		[3197] = "",
		[3199] = "",
		[3200] = "",
	},
	[3199] = {
		[3197] = "",
		[3198] = "",
		[3200] = "",
	},
	[3200] = {
		[3210] = "Jump",
	},
	[3201] = {
		[447] = "",
		[459] = "",
		[3202] = "",
		[3203] = "",
		[3204] = "",
		[3207] = "",
	},
	[3202] = {
		[423] = "",
		[435] = "",
		[3201] = "",
		[3204] = "",
		[3207] = "",
	},
	[3203] = {
		[459] = "",
		[471] = "",
		[3142] = "",
		[3201] = "",
		[3286] = "",
		[3289] = "",
	},
	[3204] = {
		[3201] = "",
		[3202] = "",
		[3205] = "",
	},
	[3205] = {
		[3204] = "",
		[3206] = "",
		[3209] = "",
	},
	[3206] = {
		[1852] = "",
		[1859] = "",
		[1866] = "",
		[3205] = "",
		[3208] = "",
		[3209] = "",
	},
	[3207] = {
		[3201] = "",
		[3202] = "",
		[3208] = "",
	},
	[3208] = {
		[3206] = "",
		[3207] = "",
		[3209] = "",
	},
	[3209] = {
		[1845] = "",
		[1852] = "",
		[1859] = "",
		[3205] = "",
		[3206] = "",
		[3208] = "",
	},
	[3210] = {
		[3213] = "",
		[3216] = "",
		[3218] = "",
		[3230] = "",
		[3231] = "",
		[3232] = "",
		[3233] = "",
		[3237] = "",
	},
	[3211] = {
		[1832] = "",
		[1833] = "",
		[1839] = "",
		[1840] = "",
		[3212] = "",
		[3213] = "Jump1",
		[3237] = "Jump1",
	},
	[3212] = {
		[1831] = "",
		[1832] = "",
		[1838] = "",
		[1839] = "",
		[3211] = "",
		[3213] = "Jump1",
		[3236] = "Jump1",
	},
	[3213] = {
		[3210] = "MultiJump",
		[3211] = "",
		[3212] = "",
		[3230] = "Jump",
		[3236] = "",
		[3237] = "",
	},
	[3214] = {
		[3215] = "Jump1",
		[3217] = "MultiJump",
	},
	[3215] = {
		[3214] = "",
		[3216] = "MultiJump",
		[3237] = "",
		[3293] = "",
	},
	[3216] = {
		[3210] = "",
		[3211] = "",
		[3212] = "",
		[3215] = "",
		[3217] = "",
		[3218] = "",
		[3221] = "",
		[3237] = "",
	},
	[3217] = {
		[3214] = "",
		[3215] = "",
		[3216] = "Jump1",
		[3221] = "Jump1",
		[3223] = "",
	},
	[3218] = {
		[3210] = "",
		[3216] = "",
		[3219] = "Jump1",
		[3221] = "",
		[3224] = "",
	},
	[3219] = {
		[3218] = "",
		[3220] = "",
		[3222] = "",
		[3310] = "",
		[3311] = "",
	},
	[3220] = {
		[3210] = "",
		[3213] = "",
		[3216] = "",
		[3219] = "",
		[3310] = "",
	},
	[3221] = {
		[3216] = "",
		[3217] = "",
		[3218] = "",
		[3223] = "",
		[3224] = "",
	},
	[3222] = {
		[3219] = "",
		[3221] = "",
		[3225] = "",
		[3309] = "",
		[3310] = "",
	},
	[3223] = {
		[3217] = "",
		[3221] = "Jump1",
		[3224] = "",
		[3226] = "",
		[3229] = "",
	},
	[3224] = {
		[3218] = "Jump1",
		[3221] = "Jump1",
		[3223] = "",
		[3225] = "",
		[3227] = "",
		[3229] = "",
	},
	[3225] = {
		[3222] = "Jump1",
		[3224] = "",
		[3227] = "",
		[3228] = "",
	},
	[3226] = {
		[3223] = "Jump1",
		[3227] = "",
		[3229] = "",
	},
	[3227] = {
		[3224] = "Jump1",
		[3226] = "",
		[3229] = "",
	},
	[3228] = {
		[3225] = "Jump1",
	},
	[3229] = {
		[3223] = "Jump1",
		[3224] = "Jump1",
		[3226] = "",
		[3227] = "",
	},
	[3230] = {
		[3210] = "MultiJump",
		[3213] = "",
		[3231] = "Jump1",
		[3235] = "",
		[3236] = "",
	},
	[3231] = {
		[3210] = "Jump1",
		[3230] = "",
		[3232] = "",
		[3235] = "",
		[3238] = "",
	},
	[3232] = {
		[3210] = "Jump1",
		[3231] = "",
		[3233] = "",
		[3238] = "",
		[3239] = "",
	},
	[3233] = {
		[3210] = "Jump1",
		[3232] = "",
		[3234] = "",
		[3240] = "",
	},
	[3234] = {
		[3233] = "",
	},
	[3235] = {
		[3230] = "",
		[3231] = "Jump1",
		[3236] = "",
		[3238] = "",
	},
	[3236] = {
		[1831] = "",
		[3212] = "",
		[3213] = "",
		[3230] = "Jump1",
		[3235] = "Jump1",
		[3237] = "",
	},
	[3237] = {
		[1833] = "",
		[3211] = "",
		[3213] = "",
		[3215] = "",
		[3236] = "",
		[3293] = "",
	},
	[3238] = {
		[3231] = "Jump1",
		[3232] = "Jump1",
		[3235] = "",
	},
	[3239] = {
		[3232] = "Jump1",
		[3240] = "",
	},
	[3240] = {
		[3233] = "Jump1",
		[3239] = "",
	},
	[3241] = {
		[1899] = "",
		[1900] = "",
		[2628] = "",
		[2641] = "",
		[2642] = "",
		[3242] = "",
		[3243] = "",
		[3261] = "",
	},
	[3242] = {
		[1900] = "",
		[2628] = "",
		[2629] = "",
		[2643] = "",
		[2644] = "",
		[3241] = "",
		[3243] = "",
		[3244] = "",
		[3245] = "",
	},
	[3243] = {
		[1893] = "",
		[1900] = "",
		[3242] = "",
		[3244] = "",
		[3245] = "",
		[3252] = "",
	},
	[3244] = {
		[2628] = "",
		[2629] = "",
		[2630] = "",
		[2643] = "",
		[2644] = "",
		[2645] = "",
		[3242] = "",
		[3243] = "",
		[3245] = "",
		[3246] = "",
		[3247] = "",
	},
	[3245] = {
		[3242] = "",
		[3243] = "",
		[3244] = "",
		[3246] = "",
		[3247] = "",
		[3252] = "",
		[3253] = "",
	},
	[3246] = {
		[2629] = "",
		[2630] = "",
		[2631] = "",
		[2644] = "",
		[2645] = "",
		[2646] = "",
		[3244] = "",
		[3245] = "",
		[3247] = "",
		[3248] = "",
		[3249] = "",
	},
	[3247] = {
		[3244] = "",
		[3245] = "",
		[3246] = "",
		[3248] = "",
		[3249] = "",
		[3252] = "",
		[3253] = "",
		[3254] = "",
	},
	[3248] = {
		[2630] = "",
		[2631] = "",
		[2632] = "",
		[2645] = "",
		[2646] = "",
		[2647] = "",
		[3246] = "",
		[3247] = "",
		[3249] = "",
		[3250] = "",
		[3251] = "",
	},
	[3249] = {
		[3246] = "",
		[3247] = "",
		[3248] = "",
		[3250] = "",
		[3251] = "",
		[3253] = "",
		[3254] = "",
	},
	[3250] = {
		[2632] = "",
		[2633] = "",
		[2647] = "",
		[2648] = "",
		[2649] = "",
		[3248] = "",
		[3249] = "",
		[3251] = "",
		[3255] = "",
		[3256] = "",
	},
	[3251] = {
		[3248] = "",
		[3249] = "",
		[3250] = "",
		[3254] = "",
		[3255] = "",
		[3260] = "",
	},
	[3252] = {
		[1893] = "",
		[3243] = "",
		[3245] = "",
		[3247] = "",
		[3253] = "",
	},
	[3253] = {
		[1932] = "",
		[1933] = "",
		[1934] = "",
		[3245] = "",
		[3247] = "",
		[3249] = "",
		[3252] = "",
		[3254] = "",
	},
	[3254] = {
		[1932] = "",
		[1933] = "",
		[1934] = "",
		[3247] = "",
		[3249] = "",
		[3251] = "",
		[3253] = "",
	},
	[3255] = {
		[3250] = "",
		[3251] = "",
		[3256] = "",
		[3257] = "Jump1",
		[3260] = "",
	},
	[3256] = {
		[3250] = "",
		[3255] = "",
		[3257] = "Jump1",
		[3259] = "Jump1",
	},
	[3257] = {
		[3255] = "",
		[3256] = "",
		[3258] = "",
		[3259] = "",
		[3260] = "",
	},
	[3258] = {
		[2349] = "",
		[2352] = "",
		[2649] = "",
		[2805] = "",
		[3257] = "",
		[3259] = "",
	},
	[3259] = {
		[2648] = "",
		[2649] = "",
		[3256] = "",
		[3257] = "",
		[3258] = "",
	},
	[3260] = {
		[3251] = "",
		[3255] = "",
		[3257] = "Jump1",
	},
	[3261] = {
		[3241] = "",
		[3262] = "",
	},
	[3262] = {
		[1888] = "",
		[2638] = "",
		[3261] = "",
		[3263] = "",
		[3266] = "",
		[3281] = "",
	},
	[3263] = {
		[2623] = "",
		[2638] = "",
		[2653] = "",
		[3264] = "",
		[3275] = "",
		[3280] = "",
		[3297] = "",
		[3298] = "",
	},
	[3264] = {
		[2653] = "",
		[2668] = "",
		[2683] = "",
		[3263] = "",
		[3265] = "",
		[3280] = "",
		[3298] = "",
	},
	[3265] = {
		[2528] = "",
		[3264] = "Jump",
		[3297] = "",
	},
	[3266] = {
		[3262] = "",
		[3267] = "",
		[3281] = "",
		[3282] = "",
	},
	[3267] = {
		[3266] = "",
		[3268] = "",
		[3282] = "",
	},
	[3268] = {
		[3267] = "",
		[3269] = "",
		[3283] = "",
		[3284] = "",
		[3285] = "",
		[3302] = "",
	},
	[3269] = {
		[3268] = "",
		[3270] = "",
		[3283] = "",
		[3284] = "",
		[3285] = "",
		[3302] = "",
	},
	[3270] = {
		[3269] = "",
		[3271] = "",
		[3272] = "",
		[3288] = "Jump",
	},
	[3271] = {
		[3204] = "",
		[3206] = "",
		[3209] = "",
		[3270] = "",
		[3272] = "",
		[3286] = "",
		[3289] = "",
	},
	[3272] = {
		[3270] = "",
		[3271] = "",
		[3286] = "",
		[3287] = "Jump",
		[3288] = "Jump",
		[3289] = "",
	},
	[3273] = {
		[3274] = "",
		[3287] = "",
		[3288] = "",
	},
	[3274] = {
		[3273] = "",
		[3275] = "Jump",
	},
	[3275] = {
		[519] = "",
		[531] = "",
		[543] = "",
		[3263] = "",
		[3276] = "",
		[3279] = "",
		[3280] = "",
		[3298] = "",
	},
	[3276] = {
		[2505] = "",
		[2506] = "",
		[2507] = "",
		[2508] = "",
		[3275] = "",
		[3298] = "",
		[3299] = "",
	},
	[3277] = {
		[3278] = "",
	},
	[3278] = {
		[3277] = "",
		[3279] = "",
	},
	[3279] = {
		[3275] = "Jump",
		[3278] = "",
		[3280] = "",
	},
	[3280] = {
		[3263] = "",
		[3264] = "",
		[3275] = "Jump",
		[3279] = "",
	},
	[3281] = {
		[3262] = "",
		[3263] = "",
		[3266] = "",
		[3282] = "",
		[3283] = "",
		[3284] = "",
	},
	[3282] = {
		[3266] = "",
		[3267] = "",
		[3281] = "",
		[3283] = "",
		[3284] = "",
	},
	[3283] = {
		[3268] = "",
		[3269] = "",
		[3281] = "",
		[3282] = "",
		[3284] = "",
	},
	[3284] = {
		[1874] = "",
		[1881] = "",
		[1888] = "",
		[3268] = "",
		[3269] = "",
		[3281] = "",
		[3282] = "",
		[3283] = "",
		[3285] = "",
	},
	[3285] = {
		[1867] = "",
		[1874] = "",
		[1881] = "",
		[3268] = "",
		[3269] = "",
		[3284] = "",
	},
	[3286] = {
		[3142] = "",
		[3203] = "",
		[3271] = "",
		[3272] = "",
		[3287] = "Jump",
	},
	[3287] = {
		[3272] = "",
		[3273] = "",
		[3286] = "",
		[3288] = "",
	},
	[3288] = {
		[3270] = "",
		[3272] = "",
		[3273] = "",
		[3287] = "",
	},
	[3289] = {
		[3142] = "",
		[3203] = "",
		[3205] = "",
		[3208] = "",
		[3271] = "",
		[3272] = "",
	},
	[3290] = {
		[1956] = "",
		[1961] = "",
		[1965] = "",
		[3291] = "",
		[3292] = "",
	},
	[3291] = {
		[1965] = "",
		[1969] = "",
		[1973] = "",
		[3290] = "",
		[3304] = "",
	},
	[3292] = {
		[1961] = "",
		[1965] = "",
		[2017] = "",
		[2018] = "",
		[2024] = "",
		[2031] = "",
		[3290] = "",
		[3686] = "",
	},
	[3293] = {
		[1833] = "",
		[3215] = "",
		[3237] = "",
	},
	[3294] = {
		[2017] = "",
		[2023] = "",
		[2024] = "",
		[3295] = "",
	},
	[3295] = {
		[2022] = "",
		[3294] = "",
		[3296] = "",
	},
	[3296] = {
		[2006] = "",
		[2013] = "",
		[2020] = "",
		[2021] = "",
		[3295] = "",
	},
	[3297] = {
		[152] = "",
		[2528] = "",
		[2537] = "",
		[3263] = "",
		[3265] = "",
		[3298] = "",
	},
	[3298] = {
		[3263] = "",
		[3264] = "",
		[3275] = "",
		[3276] = "",
		[3297] = "",
	},
	[3299] = {
		[531] = "",
		[543] = "",
		[2504] = "",
		[3276] = "",
	},
	[3300] = {
		[3301] = "",
	},
	[3301] = {
		[3300] = "",
		[3302] = "",
	},
	[3302] = {
		[3268] = "",
		[3269] = "",
		[3301] = "",
	},
	[3303] = {
		[3304] = "",
		[3305] = "",
	},
	[3304] = {
		[1965] = "",
		[3291] = "",
		[3303] = "",
	},
	[3305] = {
		[1956] = "",
		[1961] = "",
		[3303] = "",
	},
	[3306] = {
		[3218] = "",
		[3311] = "",
	},
	[3307] = {
		[3306] = "Reset",
	},
	[3308] = {
		[3307] = "Reset",
		[3309] = "",
	},
	[3309] = {
		[3222] = "",
		[3308] = "",
		[3310] = "",
	},
	[3310] = {
		[3219] = "",
		[3220] = "",
		[3222] = "",
		[3309] = "",
	},
	[3311] = {
		[3219] = "",
		[3306] = "",
	},
	[3312] = {
		[3145] = "",
		[3313] = "",
		[3320] = "",
		[3321] = "",
	},
	[3313] = {
		[1576] = "",
		[3145] = "",
		[3146] = "",
		[3312] = "",
		[3314] = "",
		[3320] = "",
		[3321] = "",
		[3322] = "",
	},
	[3314] = {
		[1576] = "",
		[1583] = "",
		[3145] = "",
		[3146] = "",
		[3313] = "",
		[3315] = "",
		[3321] = "",
		[3322] = "",
		[3323] = "",
	},
	[3315] = {
		[1576] = "",
		[1583] = "",
		[1585] = "",
		[1586] = "",
		[3146] = "",
		[3314] = "",
		[3316] = "",
		[3322] = "",
		[3323] = "",
		[3324] = "",
	},
	[3316] = {
		[1585] = "",
		[1586] = "",
		[3144] = "",
		[3146] = "",
		[3315] = "",
		[3317] = "",
		[3323] = "",
		[3324] = "",
		[3325] = "",
	},
	[3317] = {
		[408] = "",
		[421] = "",
		[422] = "",
		[423] = "",
		[3144] = "",
		[3316] = "",
		[3324] = "",
		[3325] = "",
		[3326] = "",
	},
	[3320] = {
		[3312] = "",
		[3313] = "",
		[3321] = "",
		[3328] = "",
		[3329] = "",
	},
	[3321] = {
		[3312] = "",
		[3313] = "",
		[3314] = "",
		[3320] = "",
		[3322] = "",
		[3328] = "",
		[3329] = "",
		[3330] = "",
	},
	[3322] = {
		[3313] = "",
		[3314] = "",
		[3315] = "",
		[3321] = "",
		[3323] = "",
		[3329] = "",
		[3330] = "",
		[3331] = "",
	},
	[3323] = {
		[3314] = "",
		[3315] = "",
		[3316] = "",
		[3322] = "",
		[3324] = "",
		[3330] = "",
		[3331] = "",
		[3332] = "",
	},
	[3324] = {
		[3315] = "",
		[3316] = "",
		[3317] = "",
		[3323] = "",
		[3325] = "",
		[3331] = "",
		[3332] = "",
		[3333] = "",
	},
	[3325] = {
		[3316] = "",
		[3317] = "",
		[3324] = "",
		[3326] = "",
		[3332] = "",
		[3333] = "",
		[3334] = "",
	},
	[3326] = {
		[409] = "",
		[421] = "",
		[422] = "",
		[423] = "",
		[434] = "",
		[3317] = "",
		[3325] = "",
		[3333] = "",
		[3334] = "",
		[3335] = "",
	},
	[3328] = {
		[3320] = "",
		[3321] = "",
		[3329] = "",
		[3336] = "",
		[3337] = "",
	},
	[3329] = {
		[3320] = "",
		[3321] = "",
		[3322] = "",
		[3328] = "",
		[3330] = "",
		[3336] = "",
		[3337] = "",
		[3338] = "",
	},
	[3330] = {
		[3321] = "",
		[3322] = "",
		[3323] = "",
		[3329] = "",
		[3331] = "",
		[3337] = "",
		[3338] = "",
		[3339] = "",
	},
	[3331] = {
		[3322] = "",
		[3323] = "",
		[3324] = "",
		[3330] = "",
		[3332] = "",
		[3338] = "",
		[3339] = "",
		[3340] = "",
	},
	[3332] = {
		[3323] = "",
		[3324] = "",
		[3325] = "",
		[3331] = "",
		[3333] = "",
		[3339] = "",
		[3340] = "",
		[3341] = "",
	},
	[3333] = {
		[3324] = "",
		[3325] = "",
		[3326] = "",
		[3332] = "",
		[3334] = "",
		[3340] = "",
		[3341] = "",
		[3342] = "",
	},
	[3334] = {
		[3325] = "",
		[3326] = "",
		[3333] = "",
		[3335] = "",
		[3341] = "",
		[3342] = "",
		[3343] = "",
	},
	[3335] = {
		[422] = "",
		[434] = "",
		[447] = "",
		[459] = "",
		[3326] = "",
		[3334] = "",
		[3342] = "",
		[3343] = "",
	},
	[3336] = {
		[3328] = "",
		[3329] = "",
		[3337] = "",
		[3344] = "",
		[3345] = "",
	},
	[3337] = {
		[3328] = "",
		[3329] = "",
		[3330] = "",
		[3336] = "",
		[3338] = "",
		[3344] = "",
		[3345] = "",
		[3346] = "",
	},
	[3338] = {
		[3329] = "",
		[3330] = "",
		[3331] = "",
		[3337] = "",
		[3339] = "",
		[3345] = "",
		[3346] = "",
		[3347] = "",
	},
	[3339] = {
		[3330] = "",
		[3331] = "",
		[3332] = "",
		[3338] = "",
		[3340] = "",
		[3346] = "",
		[3347] = "",
		[3348] = "",
	},
	[3340] = {
		[3331] = "",
		[3332] = "",
		[3333] = "",
		[3339] = "",
		[3341] = "",
		[3347] = "",
		[3348] = "",
		[3349] = "",
	},
	[3341] = {
		[3332] = "",
		[3333] = "",
		[3334] = "",
		[3340] = "",
		[3342] = "",
		[3348] = "",
		[3349] = "",
		[3350] = "",
	},
	[3342] = {
		[3333] = "",
		[3334] = "",
		[3335] = "",
		[3341] = "",
		[3343] = "",
		[3349] = "",
		[3350] = "",
		[3351] = "",
	},
	[3343] = {
		[435] = "",
		[447] = "",
		[459] = "",
		[3205] = "",
		[3207] = "",
		[3208] = "",
		[3334] = "",
		[3335] = "",
		[3342] = "",
		[3350] = "",
		[3351] = "",
	},
	[3344] = {
		[3336] = "",
		[3337] = "",
		[3345] = "",
		[3352] = "",
		[3353] = "",
	},
	[3345] = {
		[3336] = "",
		[3337] = "",
		[3338] = "",
		[3344] = "",
		[3346] = "",
		[3352] = "",
		[3353] = "",
		[3354] = "",
	},
	[3346] = {
		[3337] = "",
		[3338] = "",
		[3339] = "",
		[3345] = "",
		[3347] = "",
		[3353] = "",
		[3354] = "",
		[3355] = "",
	},
	[3347] = {
		[3338] = "",
		[3339] = "",
		[3340] = "",
		[3346] = "",
		[3348] = "",
		[3354] = "",
		[3355] = "",
		[3356] = "",
	},
	[3348] = {
		[3339] = "",
		[3340] = "",
		[3341] = "",
		[3347] = "",
		[3349] = "",
		[3355] = "",
		[3356] = "",
		[3357] = "",
	},
	[3349] = {
		[3340] = "",
		[3341] = "",
		[3342] = "",
		[3348] = "",
		[3350] = "",
		[3356] = "",
		[3357] = "",
		[3358] = "",
	},
	[3350] = {
		[3341] = "",
		[3342] = "",
		[3343] = "",
		[3349] = "",
		[3351] = "",
		[3357] = "",
		[3358] = "",
		[3359] = "",
	},
	[3351] = {
		[435] = "",
		[447] = "",
		[459] = "",
		[3205] = "",
		[3206] = "",
		[3208] = "",
		[3342] = "",
		[3343] = "",
		[3350] = "",
		[3358] = "",
		[3359] = "",
	},
	[3352] = {
		[3344] = "",
		[3345] = "",
		[3353] = "",
		[3360] = "",
		[3361] = "",
	},
	[3353] = {
		[3344] = "",
		[3345] = "",
		[3346] = "",
		[3352] = "",
		[3354] = "",
		[3360] = "",
		[3361] = "",
		[3362] = "",
	},
	[3354] = {
		[3345] = "",
		[3346] = "",
		[3347] = "",
		[3353] = "",
		[3355] = "",
		[3361] = "",
		[3362] = "",
		[3363] = "",
	},
	[3355] = {
		[3346] = "",
		[3347] = "",
		[3348] = "",
		[3354] = "",
		[3356] = "",
		[3362] = "",
		[3363] = "",
		[3364] = "",
	},
	[3356] = {
		[3347] = "",
		[3348] = "",
		[3349] = "",
		[3355] = "",
		[3357] = "",
		[3363] = "",
		[3364] = "",
		[3365] = "",
	},
	[3357] = {
		[3348] = "",
		[3349] = "",
		[3350] = "",
		[3356] = "",
		[3358] = "",
		[3364] = "",
		[3365] = "",
		[3366] = "",
	},
	[3358] = {
		[3349] = "",
		[3350] = "",
		[3351] = "",
		[3357] = "",
		[3359] = "",
		[3365] = "",
		[3366] = "",
		[3367] = "",
	},
	[3359] = {
		[447] = "",
		[459] = "",
		[3206] = "",
		[3350] = "",
		[3351] = "",
		[3358] = "",
		[3366] = "",
		[3367] = "",
	},
	[3360] = {
		[3352] = "",
		[3353] = "",
		[3361] = "",
		[3368] = "",
		[3392] = "",
	},
	[3361] = {
		[3352] = "",
		[3353] = "",
		[3354] = "",
		[3360] = "",
		[3362] = "",
		[3368] = "",
		[3370] = "",
		[3392] = "",
		[3393] = "",
	},
	[3362] = {
		[3353] = "",
		[3354] = "",
		[3355] = "",
		[3361] = "",
		[3363] = "",
		[3370] = "",
		[3371] = "",
		[3393] = "",
	},
	[3363] = {
		[3354] = "",
		[3355] = "",
		[3356] = "",
		[3362] = "",
		[3364] = "",
		[3370] = "",
		[3371] = "",
		[3372] = "",
	},
	[3364] = {
		[3355] = "",
		[3356] = "",
		[3357] = "",
		[3363] = "",
		[3365] = "",
		[3371] = "",
		[3372] = "",
		[3373] = "",
	},
	[3365] = {
		[3356] = "",
		[3357] = "",
		[3358] = "",
		[3364] = "",
		[3366] = "",
		[3372] = "",
		[3373] = "",
		[3374] = "",
	},
	[3366] = {
		[3357] = "",
		[3358] = "",
		[3359] = "",
		[3365] = "",
		[3367] = "",
		[3373] = "",
		[3374] = "",
		[3375] = "",
	},
	[3367] = {
		[3206] = "",
		[3358] = "",
		[3359] = "",
		[3366] = "",
		[3374] = "",
		[3375] = "",
	},
	[3368] = {
		[3360] = "",
		[3361] = "",
		[3376] = "",
		[3377] = "",
		[3392] = "",
		[3393] = "",
	},
	[3370] = {
		[3361] = "",
		[3362] = "",
		[3363] = "",
		[3371] = "",
		[3377] = "",
		[3378] = "",
		[3379] = "",
		[3393] = "",
	},
	[3371] = {
		[3362] = "",
		[3363] = "",
		[3364] = "",
		[3370] = "",
		[3372] = "",
		[3378] = "",
		[3379] = "",
		[3380] = "",
	},
	[3372] = {
		[3363] = "",
		[3364] = "",
		[3365] = "",
		[3371] = "",
		[3373] = "",
		[3379] = "",
		[3380] = "",
		[3381] = "",
	},
	[3373] = {
		[3364] = "",
		[3365] = "",
		[3366] = "",
		[3372] = "",
		[3374] = "",
		[3380] = "",
		[3381] = "",
		[3382] = "",
	},
	[3374] = {
		[3365] = "",
		[3366] = "",
		[3367] = "",
		[3373] = "",
		[3375] = "",
		[3381] = "",
		[3382] = "",
		[3383] = "",
	},
	[3375] = {
		[1866] = "",
		[3198] = "",
		[3206] = "",
		[3366] = "",
		[3367] = "",
		[3374] = "",
		[3382] = "",
		[3383] = "",
	},
	[3376] = {
		[3368] = "",
		[3377] = "",
		[3384] = "",
		[3385] = "",
		[3392] = "",
	},
	[3377] = {
		[3368] = "",
		[3370] = "",
		[3376] = "",
		[3378] = "",
		[3384] = "",
		[3385] = "",
		[3386] = "",
		[3392] = "",
	},
	[3378] = {
		[3370] = "",
		[3371] = "",
		[3377] = "",
		[3379] = "",
		[3385] = "",
		[3386] = "",
		[3387] = "",
	},
	[3379] = {
		[3370] = "",
		[3371] = "",
		[3372] = "",
		[3378] = "",
		[3380] = "",
		[3386] = "",
		[3387] = "",
		[3388] = "",
	},
	[3380] = {
		[3371] = "",
		[3372] = "",
		[3373] = "",
		[3379] = "",
		[3381] = "",
		[3387] = "",
		[3388] = "",
		[3389] = "",
	},
	[3381] = {
		[3372] = "",
		[3373] = "",
		[3374] = "",
		[3380] = "",
		[3382] = "",
		[3388] = "",
		[3389] = "",
		[3390] = "",
	},
	[3382] = {
		[3373] = "",
		[3374] = "",
		[3375] = "",
		[3381] = "",
		[3383] = "",
		[3389] = "",
		[3390] = "",
	},
	[3383] = {
		[1866] = "",
		[3198] = "",
		[3211] = "",
		[3374] = "",
		[3375] = "",
		[3382] = "",
		[3390] = "",
	},
	[3384] = {
		[3376] = "",
		[3377] = "",
		[3385] = "",
	},
	[3385] = {
		[3376] = "",
		[3377] = "",
		[3378] = "",
		[3384] = "",
		[3386] = "",
	},
	[3386] = {
		[3377] = "",
		[3378] = "",
		[3379] = "",
		[3385] = "",
		[3387] = "",
	},
	[3387] = {
		[3378] = "",
		[3379] = "",
		[3380] = "",
		[3386] = "",
		[3388] = "",
	},
	[3388] = {
		[1846] = "",
		[1853] = "",
		[3379] = "",
		[3380] = "",
		[3381] = "",
		[3387] = "",
		[3389] = "",
	},
	[3389] = {
		[1846] = "",
		[1852] = "",
		[1853] = "",
		[3200] = "",
		[3380] = "",
		[3381] = "",
		[3382] = "",
		[3388] = "",
		[3390] = "",
	},
	[3390] = {
		[1853] = "",
		[1866] = "",
		[3198] = "",
		[3200] = "",
		[3381] = "",
		[3382] = "",
		[3383] = "",
		[3389] = "",
	},
	[3392] = {
		[3360] = "",
		[3361] = "",
		[3368] = "",
		[3376] = "",
		[3377] = "",
		[3394] = "",
	},
	[3393] = {
		[3361] = "",
		[3362] = "",
		[3368] = "",
		[3370] = "",
		[3394] = "",
	},
	[3394] = {
		[3392] = "",
		[3393] = "",
	},
	[3395] = {
		[3177] = "DropWait",
	},
	[3396] = {
		[929] = "",
		[930] = "",
		[1036] = "",
		[3397] = "",
		[3398] = "",
		[3415] = "",
	},
	[3397] = {
		[3396] = "",
		[3415] = "",
		[3416] = "",
	},
	[3398] = {
		[929] = "",
		[3396] = "",
		[3415] = "",
	},
	[3399] = {
		[3169] = "",
		[3170] = "",
		[3171] = "",
		[3173] = "",
		[3400] = "",
		[3403] = "",
	},
	[3400] = {
		[3399] = "",
		[3401] = "",
		[3402] = "",
		[3403] = "",
		[3404] = "",
		[3416] = "",
	},
	[3401] = {
		[3400] = "",
		[3402] = "",
		[3403] = "",
		[3418] = "",
	},
	[3402] = {
		[937] = "",
		[938] = "",
		[939] = "",
		[3400] = "",
		[3401] = "",
		[3403] = "",
		[3404] = "",
		[3417] = "",
	},
	[3403] = {
		[3399] = "",
		[3400] = "",
		[3401] = "",
		[3402] = "",
		[3404] = "",
		[3405] = "Jump",
	},
	[3404] = {
		[3400] = "",
		[3402] = "",
		[3403] = "",
		[3417] = "",
	},
	[3405] = {
		[3399] = "",
		[3400] = "",
		[3401] = "",
		[3403] = "",
		[3406] = "Jump",
	},
	[3406] = {
		[3405] = "",
		[3407] = "",
	},
	[3407] = {
		[3406] = "",
		[3408] = "DiamondGlider",
	},
	[3408] = {
		[424] = "",
		[436] = "",
		[448] = "",
		[460] = "",
		[472] = "",
		[1503] = "",
		[1506] = "",
		[3409] = "",
	},
	[3409] = {
		[3408] = "",
		[3410] = "Diamond1",
	},
	[3410] = {
		[3409] = "Diamond3",
		[3411] = "",
	},
	[3411] = {
		[3410] = "",
		[3412] = "Diamond1",
	},
	[3412] = {
		[3411] = "Diamond3",
		[3413] = "",
	},
	[3413] = {
		[3412] = "",
		[3414] = "Diamond1",
	},
	[3414] = {
		[3413] = "Diamond2",
	},
	[3415] = {
		[3396] = "",
		[3397] = "",
		[3398] = "",
		[3416] = "",
	},
	[3416] = {
		[3397] = "",
		[3400] = "Jump",
		[3415] = "",
	},
	[3417] = {
		[925] = "",
		[3402] = "Jump",
		[3418] = "",
	},
	[3418] = {
		[938] = "",
		[939] = "",
		[3401] = "Jump",
		[3417] = "",
	},
	[3419] = {
		[1015] = "",
		[3420] = "",
		[3421] = "",
		[3423] = "",
		[3426] = "",
		[3427] = "",
	},
	[3420] = {
		[1003] = "",
		[1004] = "",
		[3419] = "",
	},
	[3421] = {
		[3425] = "",
		[3426] = "",
		[3427] = "",
		[3428] = "",
		[3429] = "",
	},
	[3422] = {
		[1018] = "Jump",
		[3423] = "",
		[3424] = "",
	},
	[3423] = {
		[1017] = "Jump",
		[3422] = "",
	},
	[3424] = {
		[3422] = "",
		[3425] = "",
	},
	[3425] = {
		[3421] = "",
		[3424] = "Jump",
		[3426] = "",
		[3427] = "",
		[3428] = "",
	},
	[3426] = {
		[1777] = "",
		[1782] = "",
		[1787] = "",
		[3421] = "",
		[3425] = "",
		[3427] = "",
		[3429] = "",
	},
	[3427] = {
		[1806] = "",
		[2999] = "",
		[3421] = "",
		[3425] = "",
		[3426] = "",
		[3428] = "",
		[3429] = "",
	},
	[3428] = {
		[1734] = "",
		[1736] = "",
		[1737] = "",
		[3000] = "",
		[3421] = "",
		[3425] = "",
		[3427] = "",
		[3429] = "",
	},
	[3429] = {
		[3421] = "",
		[3426] = "",
		[3427] = "",
		[3428] = "",
	},
	[3430] = {
		[947] = "",
		[3431] = "Jump",
		[3432] = "",
		[3434] = "",
		[3457] = "",
		[3458] = "",
	},
	[3431] = {
		[1113] = "",
		[1124] = "",
		[1135] = "",
		[1146] = "",
		[1157] = "",
		[3430] = "",
		[3432] = "",
		[3433] = "",
	},
	[3432] = {
		[3430] = "",
		[3433] = "Jump",
		[3457] = "",
		[3458] = "",
	},
	[3433] = {
		[1102] = "",
		[1113] = "",
		[1124] = "",
		[1135] = "",
		[3430] = "",
		[3431] = "",
		[3432] = "",
	},
	[3434] = {
		[3430] = "",
		[3435] = "",
	},
	[3435] = {
		[1201] = "Jump",
		[3434] = "",
		[3436] = "Night",
	},
	[3436] = {
		[3435] = "Night",
		[3437] = "",
	},
	[3437] = {
		[3436] = "",
		[3438] = "Night",
	},
	[3438] = {
		[3437] = "Night",
		[3439] = "",
	},
	[3439] = {
		[3438] = "",
		[3440] = "Night",
	},
	[3440] = {
		[3439] = "Night",
		[3441] = "",
	},
	[3441] = {
		[3440] = "",
		[3442] = "Night",
	},
	[3442] = {
		[3441] = "Night",
		[3443] = "",
	},
	[3443] = {
		[3442] = "",
		[3444] = "Night",
	},
	[3444] = {
		[3443] = "Night",
		[3445] = "",
	},
	[3445] = {
		[3444] = "",
		[3446] = "Night",
	},
	[3446] = {
		[3445] = "Night",
		[3447] = "",
	},
	[3447] = {
		[3446] = "",
		[3448] = "Night",
	},
	[3448] = {
		[3447] = "Night",
		[3449] = "",
	},
	[3449] = {
		[3448] = "",
		[3450] = "Night",
	},
	[3450] = {
		[3449] = "Night",
		[3451] = "",
	},
	[3451] = {
		[3450] = "",
		[3452] = "Night",
	},
	[3452] = {
		[3451] = "Night",
		[3453] = "",
	},
	[3453] = {
		[3452] = "",
		[3454] = "",
		[3456] = "",
	},
	[3454] = {
		[3453] = "",
		[3455] = "",
	},
	[3455] = {
		[3453] = "",
		[3454] = "",
	},
	[3456] = {
		[3457] = "",
	},
	[3457] = {
		[925] = "",
		[936] = "",
		[947] = "",
		[3430] = "",
		[3432] = "",
		[3458] = "",
	},
	[3458] = {
		[925] = "",
		[936] = "",
		[947] = "",
		[3430] = "",
		[3432] = "",
		[3457] = "",
		[3459] = "Jump1",
	},
	[3459] = {
		[3458] = "",
		[3460] = "",
	},
	[3460] = {
		[3459] = "",
		[3461] = "",
		[3462] = "",
		[3463] = "",
	},
	[3461] = {
		[3462] = "",
		[3463] = "",
	},
	[3462] = {
		[3461] = "",
		[3463] = "",
	},
	[3463] = {
		[3460] = "Jump",
		[3461] = "",
		[3462] = "",
	},
	[3464] = {
		[1097] = "",
		[1098] = "",
		[1110] = "",
		[1121] = "",
		[1132] = "",
		[1143] = "",
		[1152] = "",
		[1153] = "",
	},
	[3465] = {
		[2079] = "",
		[2080] = "",
		[2082] = "",
		[2085] = "",
		[2088] = "",
		[2120] = "",
	},
	[3466] = {
		[1993] = "",
		[1995] = "",
		[2841] = "",
		[2842] = "",
		[3467] = "Jump1",
	},
	[3467] = {
		[2059] = "Jump1",
		[3466] = "",
	},
	[3468] = {
		[2059] = "",
		[2100] = "",
		[2103] = "",
		[2106] = "",
		[2107] = "",
		[2148] = "CoconutJump",
	},
	[3469] = {
		[2094] = "",
		[2097] = "",
		[2100] = "",
		[2148] = "CoconutJump",
	},
	[3470] = {
		[2148] = "",
		[2157] = "",
		[2158] = "",
		[2159] = "",
		[3471] = "",
		[3604] = "Jump1",
		[3605] = "Jump1",
	},
	[3471] = {
		[2148] = "",
		[2157] = "",
		[2158] = "",
		[2159] = "",
		[3470] = "",
		[3604] = "Jump1",
		[3605] = "Jump1",
	},
	[3472] = {
		[2099] = "",
		[2100] = "",
		[2103] = "",
		[2105] = "",
		[2106] = "",
	},
	[3473] = {
		[814] = "",
		[815] = "",
		[816] = "",
		[817] = "",
		[2173] = "",
		[2176] = "",
		[3474] = "",
		[3478] = "",
		[3479] = "",
	},
	[3474] = {
		[816] = "",
		[817] = "",
		[818] = "",
		[3473] = "",
		[3475] = "",
		[3478] = "",
		[3479] = "",
		[3480] = "",
	},
	[3475] = {
		[817] = "",
		[818] = "",
		[3474] = "",
		[3476] = "",
		[3479] = "",
		[3480] = "",
		[3481] = "",
	},
	[3476] = {
		[817] = "",
		[818] = "",
		[819] = "",
		[3475] = "",
		[3477] = "",
		[3480] = "",
		[3481] = "",
		[3482] = "",
	},
	[3477] = {
		[818] = "",
		[819] = "",
		[3476] = "",
		[3481] = "",
		[3482] = "",
		[3483] = "",
	},
	[3478] = {
		[2171] = "",
		[2173] = "",
		[2174] = "",
		[2176] = "",
		[2177] = "",
		[3473] = "",
		[3474] = "",
		[3479] = "",
		[3484] = "",
		[3485] = "",
	},
	[3479] = {
		[3473] = "",
		[3474] = "",
		[3475] = "",
		[3478] = "",
		[3480] = "",
		[3484] = "",
		[3485] = "",
		[3486] = "",
	},
	[3480] = {
		[3474] = "",
		[3475] = "",
		[3476] = "",
		[3479] = "",
		[3481] = "",
		[3485] = "",
		[3486] = "",
		[3487] = "",
	},
	[3481] = {
		[3475] = "",
		[3476] = "",
		[3477] = "",
		[3480] = "",
		[3482] = "",
		[3486] = "",
		[3487] = "",
		[3488] = "",
	},
	[3482] = {
		[3476] = "",
		[3477] = "",
		[3481] = "",
		[3483] = "",
		[3487] = "",
		[3488] = "",
		[3489] = "",
	},
	[3483] = {
		[3477] = "",
		[3482] = "",
		[3488] = "",
		[3489] = "",
		[3540] = "",
	},
	[3484] = {
		[2171] = "",
		[2174] = "",
		[2177] = "",
		[3478] = "",
		[3479] = "",
		[3485] = "",
		[3490] = "",
		[3491] = "",
	},
	[3485] = {
		[3478] = "",
		[3479] = "",
		[3480] = "",
		[3484] = "",
		[3486] = "",
		[3490] = "",
		[3491] = "",
		[3492] = "",
	},
	[3486] = {
		[3479] = "",
		[3480] = "",
		[3481] = "",
		[3485] = "",
		[3487] = "",
		[3491] = "",
		[3492] = "",
		[3493] = "",
	},
	[3487] = {
		[3480] = "",
		[3481] = "",
		[3482] = "",
		[3486] = "",
		[3488] = "",
		[3492] = "",
		[3493] = "",
		[3494] = "",
	},
	[3488] = {
		[3481] = "",
		[3482] = "",
		[3483] = "",
		[3487] = "",
		[3489] = "",
		[3493] = "",
		[3494] = "",
		[3495] = "",
	},
	[3489] = {
		[3482] = "",
		[3483] = "",
		[3488] = "",
		[3494] = "",
		[3495] = "",
		[3540] = "",
	},
	[3490] = {
		[2168] = "",
		[2171] = "",
		[2173] = "",
		[2174] = "",
		[3484] = "",
		[3485] = "",
		[3491] = "",
		[3496] = "",
		[3497] = "",
	},
	[3491] = {
		[3484] = "",
		[3485] = "",
		[3486] = "",
		[3490] = "",
		[3492] = "",
		[3496] = "",
		[3497] = "",
		[3498] = "",
	},
	[3492] = {
		[3485] = "",
		[3486] = "",
		[3487] = "",
		[3491] = "",
		[3493] = "",
		[3497] = "",
		[3498] = "",
		[3499] = "",
	},
	[3493] = {
		[3486] = "",
		[3487] = "",
		[3488] = "",
		[3492] = "",
		[3494] = "",
		[3498] = "",
		[3499] = "",
		[3500] = "",
	},
	[3494] = {
		[3487] = "",
		[3488] = "",
		[3489] = "",
		[3493] = "",
		[3495] = "",
		[3499] = "",
		[3500] = "",
		[3501] = "",
	},
	[3495] = {
		[3488] = "",
		[3489] = "",
		[3494] = "",
		[3500] = "",
		[3501] = "",
		[3540] = "",
	},
	[3496] = {
		[2171] = "",
		[2173] = "",
		[3490] = "",
		[3491] = "",
		[3497] = "",
		[3502] = "",
		[3503] = "",
		[3604] = "",
	},
	[3497] = {
		[3490] = "",
		[3491] = "",
		[3492] = "",
		[3496] = "",
		[3498] = "",
		[3502] = "",
		[3503] = "",
		[3504] = "",
	},
	[3498] = {
		[3491] = "",
		[3492] = "",
		[3493] = "",
		[3497] = "",
		[3499] = "",
		[3503] = "",
		[3504] = "",
		[3505] = "",
	},
	[3499] = {
		[3492] = "",
		[3493] = "",
		[3494] = "",
		[3498] = "",
		[3500] = "",
		[3504] = "",
		[3505] = "",
		[3506] = "",
	},
	[3500] = {
		[3493] = "",
		[3494] = "",
		[3495] = "",
		[3499] = "",
		[3501] = "",
		[3505] = "",
		[3506] = "",
		[3507] = "",
	},
	[3501] = {
		[3494] = "",
		[3495] = "",
		[3500] = "",
		[3506] = "",
		[3507] = "",
		[3540] = "",
	},
	[3502] = {
		[2168] = "",
		[2171] = "",
		[3496] = "",
		[3497] = "",
		[3503] = "",
		[3508] = "",
		[3509] = "",
	},
	[3503] = {
		[3496] = "",
		[3497] = "",
		[3498] = "",
		[3502] = "",
		[3504] = "",
		[3508] = "",
		[3509] = "",
		[3510] = "",
	},
	[3504] = {
		[3497] = "",
		[3498] = "",
		[3499] = "",
		[3503] = "",
		[3505] = "",
		[3509] = "",
		[3510] = "",
		[3511] = "",
	},
	[3505] = {
		[3498] = "",
		[3499] = "",
		[3500] = "",
		[3504] = "",
		[3506] = "",
		[3510] = "",
		[3511] = "",
		[3512] = "",
	},
	[3506] = {
		[3499] = "",
		[3500] = "",
		[3501] = "",
		[3505] = "",
		[3507] = "",
		[3511] = "",
		[3512] = "",
	},
	[3507] = {
		[3500] = "",
		[3501] = "",
		[3506] = "",
		[3512] = "",
		[3517] = "",
		[3540] = "",
		[3595] = "Jump1",
	},
	[3508] = {
		[2168] = "",
		[3502] = "",
		[3503] = "",
		[3509] = "",
		[3513] = "",
		[3514] = "",
		[3604] = "",
	},
	[3509] = {
		[3502] = "",
		[3503] = "",
		[3504] = "",
		[3508] = "",
		[3510] = "",
		[3513] = "",
		[3514] = "",
		[3515] = "",
	},
	[3510] = {
		[3503] = "",
		[3504] = "",
		[3505] = "",
		[3509] = "",
		[3511] = "",
		[3514] = "",
		[3515] = "",
		[3516] = "",
	},
	[3511] = {
		[3504] = "",
		[3505] = "",
		[3506] = "",
		[3510] = "",
		[3512] = "",
		[3515] = "",
		[3516] = "",
		[3517] = "",
	},
	[3512] = {
		[3505] = "",
		[3506] = "",
		[3507] = "",
		[3511] = "",
		[3516] = "",
		[3517] = "",
	},
	[3513] = {
		[2157] = "",
		[3508] = "",
		[3509] = "",
		[3514] = "",
		[3518] = "",
		[3519] = "",
		[3604] = "",
	},
	[3514] = {
		[3508] = "",
		[3509] = "",
		[3510] = "",
		[3513] = "",
		[3515] = "",
		[3518] = "",
		[3519] = "",
		[3520] = "",
	},
	[3515] = {
		[3509] = "",
		[3510] = "",
		[3511] = "",
		[3514] = "",
		[3516] = "",
		[3519] = "",
		[3520] = "",
		[3521] = "",
	},
	[3516] = {
		[3510] = "",
		[3511] = "",
		[3512] = "",
		[3515] = "",
		[3517] = "",
		[3520] = "",
		[3521] = "",
	},
	[3517] = {
		[3507] = "",
		[3511] = "",
		[3512] = "",
		[3516] = "",
		[3521] = "",
		[3525] = "",
		[3529] = "",
		[3586] = "Jump1",
		[3592] = "Jump1",
	},
	[3518] = {
		[2158] = "",
		[3513] = "",
		[3514] = "",
		[3519] = "",
		[3522] = "",
		[3523] = "",
	},
	[3519] = {
		[3513] = "",
		[3514] = "",
		[3515] = "",
		[3518] = "",
		[3520] = "",
		[3522] = "",
		[3523] = "",
		[3524] = "",
		[3604] = "",
	},
	[3520] = {
		[3514] = "",
		[3515] = "",
		[3516] = "",
		[3519] = "",
		[3521] = "",
		[3523] = "",
		[3524] = "",
		[3525] = "",
	},
	[3521] = {
		[3515] = "",
		[3516] = "",
		[3517] = "",
		[3520] = "",
		[3524] = "",
		[3525] = "",
	},
	[3522] = {
		[2154] = "",
		[2158] = "",
		[3518] = "",
		[3519] = "",
		[3523] = "",
		[3526] = "",
		[3527] = "",
	},
	[3523] = {
		[3518] = "",
		[3519] = "",
		[3520] = "",
		[3522] = "",
		[3524] = "",
		[3526] = "",
		[3527] = "",
		[3528] = "",
	},
	[3524] = {
		[3519] = "",
		[3520] = "",
		[3521] = "",
		[3523] = "",
		[3525] = "",
		[3527] = "",
		[3528] = "",
		[3529] = "",
	},
	[3525] = {
		[3517] = "",
		[3520] = "",
		[3521] = "",
		[3524] = "",
		[3528] = "",
		[3529] = "",
	},
	[3526] = {
		[2154] = "",
		[2158] = "",
		[3522] = "",
		[3523] = "",
		[3527] = "",
		[3530] = "",
		[3531] = "",
	},
	[3527] = {
		[3522] = "",
		[3523] = "",
		[3524] = "",
		[3526] = "",
		[3528] = "",
		[3530] = "",
		[3531] = "",
		[3532] = "",
	},
	[3528] = {
		[3523] = "",
		[3524] = "",
		[3525] = "",
		[3527] = "",
		[3529] = "",
		[3531] = "",
		[3532] = "",
	},
	[3529] = {
		[3517] = "",
		[3524] = "",
		[3525] = "",
		[3528] = "",
		[3532] = "",
		[3535] = "",
		[3572] = "Jump1",
	},
	[3530] = {
		[2150] = "",
		[2154] = "",
		[2158] = "",
		[3526] = "",
		[3527] = "",
		[3531] = "",
		[3533] = "",
		[3534] = "",
	},
	[3531] = {
		[3526] = "",
		[3527] = "",
		[3528] = "",
		[3530] = "",
		[3532] = "",
		[3533] = "",
		[3534] = "",
		[3535] = "",
	},
	[3532] = {
		[3527] = "",
		[3528] = "",
		[3529] = "",
		[3531] = "",
		[3534] = "",
		[3535] = "",
	},
	[3533] = {
		[2146] = "",
		[2150] = "",
		[2154] = "",
		[3530] = "",
		[3531] = "",
		[3534] = "",
		[3536] = "",
		[3537] = "",
	},
	[3534] = {
		[3530] = "",
		[3531] = "",
		[3532] = "",
		[3533] = "",
		[3535] = "",
		[3536] = "",
		[3537] = "",
	},
	[3535] = {
		[3529] = "",
		[3531] = "",
		[3532] = "",
		[3534] = "",
		[3537] = "",
		[3539] = "",
		[3563] = "Jump1",
	},
	[3536] = {
		[2146] = "",
		[2150] = "",
		[2154] = "",
		[3533] = "",
		[3534] = "",
		[3537] = "",
		[3538] = "",
		[3539] = "",
	},
	[3537] = {
		[3533] = "",
		[3534] = "",
		[3535] = "",
		[3536] = "",
		[3538] = "",
		[3539] = "",
	},
	[3538] = {
		[2146] = "",
		[2150] = "",
		[3536] = "",
		[3537] = "",
		[3539] = "",
	},
	[3539] = {
		[3535] = "",
		[3536] = "",
		[3537] = "",
		[3538] = "",
	},
	[3540] = {
		[3483] = "",
		[3489] = "",
		[3495] = "",
		[3501] = "",
		[3507] = "",
	},
	[3541] = {
		[1398] = "Jump1",
		[3542] = "",
		[3553] = "",
		[3554] = "",
	},
	[3542] = {
		[1397] = "Jump1",
		[1398] = "Jump1",
		[3541] = "",
		[3543] = "",
		[3553] = "",
		[3554] = "",
		[3555] = "",
	},
	[3543] = {
		[1397] = "Jump1",
		[3542] = "",
		[3544] = "",
		[3554] = "",
		[3555] = "",
		[3556] = "",
	},
	[3544] = {
		[1396] = "Jump1",
		[1397] = "Jump1",
		[3543] = "",
		[3545] = "",
		[3555] = "",
		[3556] = "",
		[3557] = "",
	},
	[3545] = {
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3544] = "",
		[3546] = "",
		[3556] = "",
		[3557] = "",
		[3558] = "",
	},
	[3546] = {
		[1394] = "Jump1",
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3545] = "",
		[3547] = "",
		[3557] = "",
		[3558] = "",
		[3559] = "",
	},
	[3547] = {
		[1393] = "Jump1",
		[1394] = "Jump1",
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3546] = "",
		[3548] = "",
		[3558] = "",
		[3559] = "",
		[3560] = "",
	},
	[3548] = {
		[1393] = "Jump1",
		[1394] = "Jump1",
		[1395] = "Jump1",
		[3547] = "",
		[3549] = "",
		[3559] = "",
		[3560] = "",
		[3561] = "",
	},
	[3549] = {
		[1392] = "Jump1",
		[1393] = "Jump1",
		[1394] = "Jump1",
		[3548] = "",
		[3550] = "",
		[3560] = "",
		[3561] = "",
		[3562] = "",
	},
	[3550] = {
		[1391] = "Jump1",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3549] = "",
		[3551] = "",
		[3561] = "",
		[3562] = "",
		[3563] = "",
	},
	[3551] = {
		[1390] = "Jump1",
		[1391] = "Jump1",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3550] = "",
		[3552] = "",
		[3562] = "",
		[3563] = "",
	},
	[3552] = {
		[3534] = "",
		[3537] = "",
		[3539] = "",
		[3551] = "",
		[3563] = "",
	},
	[3553] = {
		[3541] = "",
		[3542] = "",
		[3554] = "",
		[3564] = "",
	},
	[3554] = {
		[3541] = "",
		[3542] = "",
		[3543] = "",
		[3553] = "",
		[3555] = "",
		[3564] = "",
		[3565] = "",
	},
	[3555] = {
		[3542] = "",
		[3543] = "",
		[3544] = "",
		[3554] = "",
		[3556] = "",
		[3564] = "",
		[3565] = "",
		[3566] = "",
	},
	[3556] = {
		[3543] = "",
		[3544] = "",
		[3545] = "",
		[3555] = "",
		[3557] = "",
		[3565] = "",
		[3566] = "",
	},
	[3557] = {
		[3544] = "",
		[3545] = "",
		[3546] = "",
		[3556] = "",
		[3558] = "",
		[3566] = "",
		[3568] = "",
	},
	[3558] = {
		[3545] = "",
		[3546] = "",
		[3547] = "",
		[3557] = "",
		[3559] = "",
		[3568] = "",
		[3569] = "",
	},
	[3559] = {
		[3546] = "",
		[3547] = "",
		[3548] = "",
		[3558] = "",
		[3560] = "",
		[3568] = "",
		[3569] = "",
		[3570] = "",
	},
	[3560] = {
		[3547] = "",
		[3548] = "",
		[3549] = "",
		[3559] = "",
		[3561] = "",
		[3569] = "",
		[3570] = "",
		[3571] = "",
	},
	[3561] = {
		[3548] = "",
		[3549] = "",
		[3550] = "",
		[3560] = "",
		[3562] = "",
		[3570] = "",
		[3571] = "",
		[3572] = "",
	},
	[3562] = {
		[3549] = "",
		[3550] = "",
		[3551] = "",
		[3561] = "",
		[3563] = "",
		[3571] = "",
		[3572] = "",
		[3600] = "",
	},
	[3563] = {
		[3535] = "",
		[3550] = "",
		[3551] = "",
		[3552] = "",
		[3562] = "",
		[3600] = "",
	},
	[3564] = {
		[3553] = "",
		[3554] = "",
		[3555] = "",
		[3565] = "",
		[3573] = "",
	},
	[3565] = {
		[3554] = "",
		[3555] = "",
		[3556] = "",
		[3564] = "",
		[3566] = "",
		[3573] = "",
		[3574] = "",
	},
	[3566] = {
		[3555] = "",
		[3556] = "",
		[3557] = "",
		[3565] = "",
		[3573] = "",
		[3574] = "",
	},
	[3568] = {
		[3557] = "",
		[3558] = "",
		[3559] = "",
		[3569] = "",
		[3576] = "",
		[3577] = "",
	},
	[3569] = {
		[3558] = "",
		[3559] = "",
		[3560] = "",
		[3568] = "",
		[3570] = "",
		[3576] = "",
		[3577] = "",
		[3578] = "",
	},
	[3570] = {
		[3559] = "",
		[3560] = "",
		[3561] = "",
		[3569] = "",
		[3571] = "",
		[3577] = "",
		[3578] = "",
		[3579] = "",
	},
	[3571] = {
		[3560] = "",
		[3561] = "",
		[3562] = "",
		[3570] = "",
		[3572] = "",
		[3578] = "",
		[3579] = "",
		[3580] = "",
	},
	[3572] = {
		[3529] = "",
		[3561] = "",
		[3562] = "",
		[3571] = "",
		[3579] = "",
		[3580] = "",
		[3600] = "",
	},
	[3573] = {
		[3564] = "",
		[3565] = "",
		[3566] = "",
		[3574] = "",
		[3581] = "",
	},
	[3574] = {
		[3565] = "",
		[3566] = "",
		[3573] = "",
		[3581] = "",
	},
	[3576] = {
		[3568] = "",
		[3569] = "",
		[3577] = "",
		[3583] = "",
		[3584] = "",
	},
	[3577] = {
		[3568] = "",
		[3569] = "",
		[3570] = "",
		[3576] = "",
		[3578] = "",
		[3583] = "",
		[3584] = "",
		[3585] = "",
	},
	[3578] = {
		[3569] = "",
		[3570] = "",
		[3571] = "",
		[3577] = "",
		[3579] = "",
		[3584] = "",
		[3585] = "",
		[3586] = "",
	},
	[3579] = {
		[3570] = "",
		[3571] = "",
		[3572] = "",
		[3578] = "",
		[3580] = "",
		[3585] = "",
		[3586] = "",
		[3587] = "",
	},
	[3580] = {
		[3571] = "",
		[3572] = "",
		[3579] = "",
		[3586] = "",
		[3587] = "",
		[3600] = "",
	},
	[3581] = {
		[3573] = "",
		[3574] = "",
		[3588] = "",
	},
	[3583] = {
		[3576] = "",
		[3577] = "",
		[3584] = "",
		[3588] = "",
		[3589] = "",
		[3590] = "",
	},
	[3584] = {
		[3576] = "",
		[3577] = "",
		[3578] = "",
		[3583] = "",
		[3585] = "",
		[3589] = "",
		[3590] = "",
		[3591] = "",
	},
	[3585] = {
		[3577] = "",
		[3578] = "",
		[3579] = "",
		[3584] = "",
		[3586] = "",
		[3590] = "",
		[3591] = "",
		[3592] = "",
	},
	[3586] = {
		[3517] = "",
		[3578] = "",
		[3579] = "",
		[3580] = "",
		[3585] = "",
		[3587] = "",
		[3591] = "",
		[3592] = "",
	},
	[3587] = {
		[3516] = "",
		[3520] = "",
		[3521] = "",
		[3524] = "",
		[3579] = "",
		[3580] = "",
		[3586] = "",
	},
	[3588] = {
		[3581] = "",
		[3583] = "",
		[3589] = "",
		[3593] = "",
	},
	[3589] = {
		[3583] = "",
		[3584] = "",
		[3588] = "",
		[3590] = "",
		[3593] = "",
		[3594] = "",
	},
	[3590] = {
		[3583] = "",
		[3584] = "",
		[3585] = "",
		[3589] = "",
		[3591] = "",
		[3593] = "",
		[3594] = "",
		[3595] = "",
	},
	[3591] = {
		[3584] = "",
		[3585] = "",
		[3586] = "",
		[3590] = "",
		[3592] = "",
		[3594] = "",
		[3595] = "",
		[3596] = "",
	},
	[3592] = {
		[3517] = "",
		[3585] = "",
		[3586] = "",
		[3591] = "",
		[3595] = "",
		[3596] = "",
	},
	[3593] = {
		[3588] = "",
		[3589] = "",
		[3590] = "",
		[3594] = "",
		[3597] = "",
	},
	[3594] = {
		[3589] = "",
		[3590] = "",
		[3591] = "",
		[3593] = "",
		[3595] = "",
		[3597] = "",
		[3598] = "",
	},
	[3595] = {
		[3507] = "",
		[3590] = "",
		[3591] = "",
		[3592] = "",
		[3594] = "",
		[3596] = "",
		[3598] = "",
	},
	[3596] = {
		[3500] = "",
		[3501] = "",
		[3506] = "",
		[3511] = "",
		[3516] = "",
		[3591] = "",
		[3592] = "",
		[3595] = "",
	},
	[3597] = {
		[3593] = "",
		[3594] = "",
		[3598] = "",
		[3599] = "",
	},
	[3598] = {
		[3594] = "",
		[3595] = "",
		[3597] = "",
		[3599] = "",
	},
	[3599] = {
		[3483] = "",
		[3488] = "",
		[3489] = "",
		[3494] = "",
		[3500] = "",
		[3506] = "",
		[3597] = "",
		[3598] = "",
	},
	[3600] = {
		[3523] = "",
		[3524] = "",
		[3527] = "",
		[3528] = "",
		[3531] = "",
		[3532] = "",
		[3534] = "",
		[3535] = "",
		[3537] = "",
		[3562] = "",
		[3563] = "",
		[3572] = "",
		[3580] = "",
	},
	[3601] = {
		[865] = "",
		[866] = "",
		[867] = "",
		[868] = "",
		[3602] = "",
		[3603] = "",
	},
	[3602] = {
		[866] = "",
		[867] = "",
		[868] = "",
		[3601] = "",
		[3603] = "",
	},
	[3603] = {
		[3601] = "",
		[3602] = "",
	},
	[3604] = {
		[2168] = "",
		[2169] = "",
		[3470] = "",
		[3471] = "",
		[3508] = "Jump1",
		[3513] = "Jump1",
		[3519] = "Jump1",
		[3605] = "",
	},
	[3605] = {
		[2168] = "",
		[2169] = "",
		[3470] = "",
		[3471] = "",
		[3604] = "",
		[3622] = "Jump1",
	},
	[3606] = {
		[1437] = "",
		[1438] = "",
		[1439] = "",
		[1445] = "",
		[1448] = "",
		[1453] = "",
		[1456] = "",
		[1461] = "",
		[1462] = "",
		[1463] = "",
		[1464] = "",
	},
	[3607] = {
		[1323] = "",
		[3608] = "",
	},
	[3608] = {
		[1323] = "",
		[1334] = "",
		[3607] = "",
		[3609] = "",
	},
	[3609] = {
		[1323] = "",
		[1334] = "",
		[3608] = "",
		[3610] = "",
	},
	[3610] = {
		[1334] = "",
		[1345] = "",
		[3609] = "",
		[3611] = "",
	},
	[3611] = {
		[1334] = "",
		[1345] = "",
		[1356] = "",
		[3610] = "",
		[3612] = "",
	},
	[3612] = {
		[1345] = "",
		[1356] = "",
		[1367] = "",
		[3611] = "",
		[3613] = "",
	},
	[3613] = {
		[1356] = "",
		[1367] = "",
		[3612] = "",
		[3614] = "",
	},
	[3614] = {
		[1356] = "",
		[1367] = "",
		[1378] = "",
		[3613] = "",
		[3615] = "",
	},
	[3615] = {
		[1367] = "",
		[1378] = "",
		[1389] = "",
		[3614] = "",
		[3616] = "",
	},
	[3616] = {
		[1378] = "",
		[1389] = "",
		[3615] = "",
		[3617] = "",
	},
	[3617] = {
		[1378] = "",
		[1389] = "",
		[1400] = "",
		[3616] = "",
		[3618] = "",
	},
	[3618] = {
		[1389] = "",
		[1400] = "",
		[3617] = "",
	},
	[3619] = {
		[2796] = "",
		[2797] = "",
		[2798] = "",
		[2802] = "",
		[2845] = "",
	},
	[3620] = {
		[806] = "",
		[813] = "",
		[2061] = "",
		[2065] = "",
		[2069] = "",
		[2073] = "",
		[2173] = "",
		[2176] = "",
		[2843] = "",
		[3621] = "",
	},
	[3621] = {
		[806] = "",
		[813] = "",
		[820] = "",
		[2066] = "",
		[2070] = "",
		[2840] = "",
		[2843] = "",
		[3620] = "",
	},
	[3622] = {
		[2168] = "",
		[3605] = "",
		[3623] = "",
		[3625] = "",
		[3626] = "",
		[3627] = "",
	},
	[3623] = {
		[2168] = "",
		[2170] = "",
		[2171] = "",
		[2173] = "",
		[3622] = "",
		[3624] = "",
		[3625] = "",
		[3626] = "",
		[3627] = "",
	},
	[3624] = {
		[2170] = "",
		[2173] = "",
		[2176] = "",
		[3620] = "",
		[3623] = "",
		[3625] = "",
		[3627] = "",
	},
	[3625] = {
		[2057] = "",
		[2061] = "",
		[2065] = "",
		[2069] = "",
		[3622] = "",
		[3623] = "",
		[3624] = "",
		[3626] = "",
	},
	[3626] = {
		[2061] = "",
		[2062] = "",
		[2065] = "",
		[3622] = "",
		[3623] = "",
		[3625] = "",
		[3627] = "",
	},
	[3627] = {
		[3622] = "",
		[3623] = "",
		[3624] = "",
		[3626] = "",
		[3628] = "",
	},
	[3628] = {
		[2056] = "",
		[2100] = "",
		[3627] = "Jump1",
		[3629] = "",
	},
	[3629] = {
		[3628] = "",
		[3630] = "",
	},
	[3630] = {
		[2051] = "",
		[2052] = "",
		[2055] = "",
		[3629] = "",
		[3631] = "Jump1",
	},
	[3631] = {
		[2051] = "",
		[2052] = "",
		[2096] = "",
		[2097] = "",
		[3468] = "",
		[3630] = "",
		[3632] = "Jump1",
		[3633] = "",
	},
	[3632] = {
		[1987] = "",
		[2047] = "",
		[2096] = "",
		[2097] = "",
		[2100] = "",
		[2103] = "",
		[3631] = "",
		[3634] = "",
	},
	[3633] = {
		[1987] = "",
		[3631] = "",
		[3634] = "",
	},
	[3634] = {
		[1946] = "",
		[1950] = "",
		[1954] = "",
		[1955] = "",
		[3633] = "",
	},
	[3635] = {
		[2052] = "Jump1",
	},
	[3636] = {
		[3631] = "",
		[3632] = "",
	},
	[3637] = {
		[2487] = "",
		[2488] = "",
		[2489] = "",
		[3638] = "",
		[3639] = "",
		[3641] = "",
		[3642] = "",
		[3643] = "",
		[3663] = "",
	},
	[3638] = {
		[3637] = "",
		[3640] = "",
		[3641] = "",
	},
	[3639] = {
		[2488] = "",
		[2489] = "",
		[2490] = "",
		[2491] = "",
		[3637] = "",
		[3642] = "",
		[3643] = "",
		[3663] = "",
	},
	[3640] = {
		[668] = "",
		[678] = "",
		[688] = "",
		[698] = "",
		[708] = "",
		[2488] = "",
		[2489] = "",
		[3638] = "",
		[3641] = "",
	},
	[3641] = {
		[648] = "",
		[658] = "",
		[668] = "",
		[678] = "",
		[688] = "",
		[2386] = "",
		[2487] = "",
		[2488] = "",
		[2489] = "",
		[3637] = "",
		[3638] = "",
		[3640] = "",
	},
	[3642] = {
		[3637] = "",
		[3639] = "",
		[3643] = "",
		[3644] = "",
		[3645] = "",
		[3646] = "",
		[3647] = "",
		[3663] = "",
	},
	[3643] = {
		[3637] = "",
		[3639] = "",
		[3642] = "",
		[3644] = "",
		[3645] = "",
		[3646] = "",
		[3647] = "",
		[3663] = "",
	},
	[3644] = {
		[3642] = "",
		[3643] = "",
		[3645] = "",
		[3646] = "",
		[3647] = "",
	},
	[3645] = {
		[3642] = "",
		[3643] = "",
		[3644] = "",
		[3646] = "",
		[3647] = "",
	},
	[3646] = {
		[3642] = "",
		[3643] = "",
		[3644] = "",
		[3645] = "",
		[3647] = "",
		[3649] = "Jump1",
	},
	[3647] = {
		[3642] = "",
		[3643] = "",
		[3644] = "",
		[3645] = "",
		[3646] = "",
		[3648] = "Jump1",
	},
	[3648] = {
		[3647] = "",
		[3649] = "",
		[3650] = "",
		[3651] = "",
	},
	[3649] = {
		[3646] = "",
		[3648] = "",
		[3650] = "",
		[3651] = "",
	},
	[3650] = {
		[3648] = "",
		[3649] = "",
		[3651] = "",
		[3652] = "Jump1",
	},
	[3651] = {
		[3648] = "",
		[3649] = "",
		[3650] = "",
		[3653] = "Jump1",
	},
	[3652] = {
		[3650] = "",
		[3653] = "",
		[3654] = "",
		[3655] = "",
	},
	[3653] = {
		[3651] = "",
		[3652] = "",
		[3654] = "",
		[3655] = "",
	},
	[3654] = {
		[3652] = "",
		[3653] = "",
		[3655] = "",
		[3657] = "Jump1",
	},
	[3655] = {
		[3652] = "",
		[3653] = "",
		[3654] = "",
		[3656] = "Jump1",
	},
	[3656] = {
		[3655] = "",
		[3657] = "",
		[3658] = "",
		[3659] = "",
	},
	[3657] = {
		[3654] = "",
		[3656] = "",
		[3658] = "",
		[3659] = "",
	},
	[3658] = {
		[3656] = "",
		[3657] = "",
		[3659] = "",
		[3660] = "Jump1",
	},
	[3659] = {
		[3656] = "",
		[3657] = "",
		[3658] = "",
		[3661] = "Jump1",
	},
	[3660] = {
		[3658] = "",
		[3661] = "",
		[3662] = "",
	},
	[3661] = {
		[3659] = "",
		[3660] = "",
		[3662] = "",
	},
	[3662] = {
		[3660] = "",
		[3661] = "",
		[3663] = "",
	},
	[3663] = {
		[2488] = "",
		[3637] = "",
		[3639] = "",
		[3642] = "",
		[3643] = "",
	},
	[3664] = {
		[3665] = "",
	},
	[3665] = {
		[3664] = "",
		[3666] = "",
		[3671] = "",
	},
	[3666] = {
		[3665] = "",
		[3667] = "",
		[3668] = "",
		[3671] = "",
	},
	[3667] = {
		[3666] = "",
		[3668] = "",
		[3671] = "",
	},
	[3668] = {
		[3666] = "",
		[3667] = "",
		[3669] = "",
		[3671] = "",
	},
	[3669] = {
		[3668] = "",
		[3670] = "",
		[3671] = "",
	},
	[3670] = {
		[3669] = "",
	},
	[3671] = {
		[3665] = "",
		[3666] = "",
		[3667] = "",
		[3668] = "",
		[3669] = "",
		[3672] = "Jump1",
		[3673] = "",
		[3675] = "",
	},
	[3672] = {
		[3671] = "",
		[3674] = "",
		[3676] = "",
		[3679] = "",
	},
	[3673] = {
		[3671] = "",
		[3674] = "Jump1",
		[3678] = "",
	},
	[3674] = {
		[3672] = "",
		[3673] = "",
		[3679] = "",
	},
	[3675] = {
		[3671] = "",
		[3676] = "Jump1",
		[3677] = "",
	},
	[3676] = {
		[3672] = "",
		[3675] = "",
		[3679] = "",
	},
	[3677] = {
		[3675] = "",
		[3679] = "",
	},
	[3678] = {
		[3673] = "",
		[3679] = "",
	},
	[3679] = {
		[3672] = "",
		[3674] = "",
		[3676] = "",
		[3677] = "",
		[3678] = "",
	},
	[3681] = {
		[1785] = "",
		[1790] = "",
		[2996] = "",
		[2997] = "",
	},
	[3682] = {
		[127] = "",
		[136] = "",
		[137] = "",
	},
	[3686] = {
		[1965] = "",
		[1969] = "",
		[2031] = "",
		[2039] = "",
		[3292] = "",
	},
	[3689] = {
		[2649] = "",
		[2664] = "",
		[2805] = "",
		[2807] = "",
	},
}
end a.bL=function()local ab=a.cache.bL if not ab then ab={c=aa()}a.cache.bL=ab end return ab.c end end do local function aa()
return {
	Requires35Bees = {
		{
			From = 2048,
			To = 2105,
		},
		{
			From = 2054,
			To = 2050,
		},
		{
			From = 2053,
			To = 2050,
		},
		{
			From = 2049,
			To = 2106,
		},
		{
			From = 2049,
			To = 2050,
		},
		{
			From = 2049,
			To = 2105,
		},
		{
			From = 2059,
			To = 3468,
		},
	},
	RequiresDecorationsDestroyed = {
		{
			From = 1301,
			To = 2441,
		},
		{
			From = 1301,
			To = 2432,
		},
		{
			From = 1301,
			To = 2423,
		},
		{
			From = 1290,
			To = 2432,
		},
		{
			From = 1290,
			To = 2423,
		},
		{
			From = 1290,
			To = 2414,
		},
	},
}
end a.bM=function()local ab=a.cache.bM if not ab then ab={c=aa()}a.cache.bM=ab end return ab.c end end do local function aa()
return {
	RequiresDecorationsDestroyed = {
		3263,
		3264,
		3265,
	},
}
end a.bN=function()local ab=a.cache.bN if not ab then ab={c=aa()}a.cache.bN=ab end return ab.c end end do local function aa()
return {
	[382] = {
		[2725] = "BluePortal",
	},
	[1916] = {
		[2726] = "RedPortal",
	},
	[2798] = {
		[70] = "Bamboo Field",
		[326] = "Blue Flower Field",
		[361] = "Blue HQ",
		[411] = "Badge Guild",
		[438] = "Pine Tree Forest",
		[570] = "Pumpkin Patch",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[777] = "Brown Bear",
		[973] = "Mountain Top Field",
		[1617] = "Honey Bee",
		[1737] = "Pineapple Patch",
		[1792] = "Treat Dispenser",
		[1876] = "Rose Field",
		[2426] = "Spider Field",
		[2489] = "Star Hall",
		[2524] = "Strawberry Field",
		[2584] = "Stump Field",
		[2743] = "20BeeGate",
		[3176] = "Polar Bear",
		[3367] = "Mythic Meteor Shower",
	},
	[2799] = {
		[70] = "Bamboo Field",
		[326] = "Blue Flower Field",
		[361] = "Blue HQ",
		[411] = "Badge Guild",
		[438] = "Pine Tree Forest",
		[570] = "Pumpkin Patch",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[777] = "Brown Bear",
		[973] = "Mountain Top Field",
		[1617] = "Honey Bee",
		[1737] = "Pineapple Patch",
		[1792] = "Treat Dispenser",
		[1876] = "Rose Field",
		[2426] = "Spider Field",
		[2489] = "Star Hall",
		[2524] = "Strawberry Field",
		[2584] = "Stump Field",
		[2743] = "20BeeGate",
		[3176] = "Polar Bear",
		[3367] = "Mythic Meteor Shower",
	},
	[2800] = {
		[70] = "Bamboo Field",
		[326] = "Blue Flower Field",
		[361] = "Blue HQ",
		[411] = "Badge Guild",
		[438] = "Pine Tree Forest",
		[570] = "Pumpkin Patch",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[777] = "Brown Bear",
		[973] = "Mountain Top Field",
		[1617] = "Honey Bee",
		[1737] = "Pineapple Patch",
		[1792] = "Treat Dispenser",
		[1876] = "Rose Field",
		[2426] = "Spider Field",
		[2489] = "Star Hall",
		[2524] = "Strawberry Field",
		[2584] = "Stump Field",
		[2743] = "20BeeGate",
		[3176] = "Polar Bear",
		[3367] = "Mythic Meteor Shower",
	},
	[2801] = {
		[70] = "Bamboo Field",
		[326] = "Blue Flower Field",
		[361] = "Blue HQ",
		[411] = "Badge Guild",
		[438] = "Pine Tree Forest",
		[570] = "Pumpkin Patch",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[777] = "Brown Bear",
		[973] = "Mountain Top Field",
		[1617] = "Honey Bee",
		[1737] = "Pineapple Patch",
		[1792] = "Treat Dispenser",
		[1876] = "Rose Field",
		[2426] = "Spider Field",
		[2489] = "Star Hall",
		[2524] = "Strawberry Field",
		[2584] = "Stump Field",
		[2743] = "20BeeGate",
		[3176] = "Polar Bear",
		[3367] = "Mythic Meteor Shower",
	},
	[2861] = {
		[1782] = "Slingshot",
	},
	[3075] = {
		[2252] = "YellowCannon",
	},
	[3288] = {
		[714] = "BlueCannon",
	},
}
end a.bO=function()local ab=a.cache.bO if not ab then ab={c=aa()}a.cache.bO=ab end return ab.c end end do local function aa()
return {
	[334] = {
		[166] = "Jump1",
	},
	[344] = {
		[174] = "Jump1",
	},
	[1213] = {
		[152] = "Jump1",
	},
	[1224] = {
		[152] = "Jump1",
		[157] = "Jump1",
	},
	[1235] = {
		[152] = "Jump1",
		[157] = "Jump1",
		[162] = "Jump1",
	},
	[1246] = {
		[157] = "Jump1",
		[162] = "Jump1",
		[2903] = "Jump1",
	},
	[1257] = {
		[162] = "Jump1",
		[2902] = "Jump1",
		[2903] = "Jump1",
	},
	[1268] = {
		[2902] = "Jump1",
		[2903] = "Jump1",
	},
	[1279] = {
		[2902] = "Jump1",
	},
	[1290] = {
		[2414] = "Jump1",
		[2423] = "Jump1",
		[2432] = "Jump1",
	},
	[1301] = {
		[2423] = "Jump1",
		[2432] = "Jump1",
		[2441] = "Jump1",
	},
	[2200] = {
		[2367] = "Jump1",
		[2368] = "Jump1",
	},
	[2201] = {
		[2368] = "Jump1",
		[2369] = "Jump1",
	},
	[2381] = {
		[642] = "Jump1",
		[643] = "Jump1",
	},
	[2383] = {
		[644] = "Jump1",
		[645] = "Jump1",
	},
	[2628] = {
		[3242] = "Jump1",
	},
	[2629] = {
		[3244] = "Jump1",
	},
	[2630] = {
		[3244] = "Jump1",
		[3246] = "Jump1",
	},
	[2631] = {
		[3246] = "Jump1",
		[3248] = "Jump1",
	},
	[2632] = {
		[3248] = "Jump1",
		[3250] = "Jump1",
	},
	[2633] = {
		[3250] = "Jump1",
	},
	[2737] = {
		[2792] = "Jump1",
	},
	[2792] = {
		[2743] = "Jump",
	},
}
end a.bP=function()local ab=a.cache.bP if not ab then ab={c=aa()}a.cache.bP=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.i().State

const ae = a.by()
const af = a.bz()
const ag = a.bH()
const ah = a.bD().GetRoute

const ai = a.bK()
const aj = ai.Find
const ak = ai.HasObstacle

const al = a.n()
const am = al.HorizontalDistanceSquared
const an = al.Stopped
const ao = al.InAir
const b = al.Jump
const c = al.WalkRoute

const d = a.a()
const e = d.WaitWhile
const f = d.LocalPlayer

const g= a.bJ()
const h = (a.bL() )
const i = (a.bM() )
const j = (a.bN() )
const k = (a.bO() )
const l = (a.bP() )

local m = false
local n = false

const function o(p, q)
	for r, s in p do
		const t = h[r]

for u, v in s do
			t[u] = if q then v else nil
		end
	end
end

const function p(
	q,
	r,
	s,
	t,
	u,
	v
)
if not v then
		const w = s == true
		if m ~= w then
			m = w
			o(k, w)
		end

const x = t == true
		if n ~= x then
			n = x
			o(l, x)
		end
	end

const w = u or g
	const x = v or h
	const y = if not v then af(i, j) else nil

const z, A = aj(q, r, w, y and y.Nodes)
	if not z or not A then return nil end

const B = if s and not v then k else nil
	const C = if not v
		then function(C)
return ak(q, C)
		end
		else nil

return ae(w, x, z, A, q, r, B, y, C)
end

const function q(r, s, t)
const u = ac.Character
	const v = ac.Humanoid
	const w = ac.Root

const x = nil

for y = 0, if t then 0 else 2 do

al.WaitUntilLanded(u, v)
		if an(v) then return false end

const z = t or p(w.Position, r, ad.cannon, ad.jump_shortcuts)
		if not z then
			if y == 0 then
				const A = ac.Notify
A("未找到路径", s or "<未命名>", { Type = "error" })

if am(w.Position, f.SpawnPos.Value.Position) > 81 then
					v.Health = 0
					f.CharacterAdded:Wait()

ac.Context.Cancelled = nil
				end

task.wait(1)
			end

return false
		end

const A = if ad.glider then ah(w.Position, z) else z
		const B = if x then x.Draw(w.Position, A) else nil
		local C = true

for D, E in A do
			if an(v) then
				C = false
				break
			end

const F = E.Label
			const G = F == "Jump" or F == "Jump1"

if F ~= "" and not G then
				if ag(F, E.Position) == false then
					C = false
					break
				end
			else
				const H = E.Position
				const I = w.Position.Y

if G then
					if F == "Jump1" and v.WalkSpeed > 55 then
						task.wait(0.1)
					end

local J

e(function()
						J = am(w.Position, H)
						return J > 16 and not an(v) and ao(u, v)
					end, 4)

if an(v) then
						C = false
						break
					end

if J > 16 or math.abs(I - H.Y) > 2 then
						b()
					end
				end

const J = A[D + 1]
				const K = J ~= nil and J.Label == "Night"
				const L = if J and not K then J.Position else nil
				const M = if K then 1.2 else nil

if not c(v, w, H, L, I, M) then
					C = false
					break
				end
			end
		end

v:Move(Vector3.zero, false)

if x then
			x.Clear(B)
		end

if C or an(v) then
			return C
		end
	end

return false
end

return {
	GetPath = p,
	Pathfind = q,
}
end a.bQ=function()local ab=a.cache.bQ if not ab then ab={c=aa()}a.cache.bQ=ab end return ab.c end end do local function aa()a.b()

const ac = a.F().Items

const ad = a.f()
const ae = ad.Context

const af = a.a()
const ag = af.RunService
const ah = af.LocalPlayer
const ai = af.WaitWhile

const aj = a.d()
const ak = a.bw()

const al = a.bQ().Pathfind
const am = a.n()
const an = am.Stopped

const ao = a.g()
const b = ao.Run

const c = 500
const d = Vector3.new(-2, 0, 8)

const e = RaycastParams.new()
e.IncludeInstances = { workspace.Cave }

local f
local g

const function h(i, j, k, l)
if j == "Glue Dispenser" or j == "Gummy Mask" or j == "Gummyballer" then
		return g(i)
	end

if not l and (ad.Root.Position - i).Magnitude > 9 and not f() then
		return false
	end

const m = ad.Root
	if (m.Position - i).Magnitude > 9 then
		if not al(i, j, k) then
			return false
		end

ai(function()
			return m.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

if (m.Position - i).Magnitude > 9 then
			return false
		end
	end
	return true
end

g = function(i)
const j = ad.Character
	const k = ad.Humanoid
	const l = ad.Root

if (l.Position - i).Magnitude > c then
		const m = workspace.Toys:FindFirstChild"Gummy Bee Claimer"
const n = if m then m:FindFirstChild"Platform"else nil

if
			not n
			or not n:IsA"BasePart"
or not h(n.Position + d, "Gummy Bee Claimer", nil, true)
		then
			return false
		end

const o = workspace:GetServerTimeNow()
		const p = aj.Cache().PlayerActiveTimes.Gumdrops
		local q = if type(p) == "number" then math.clamp(2 - (o - p), 0, 2) else 0

while q > 0 and not an(k) do
			q -= ag.Heartbeat:Wait()
		end

if not am.WaitUntilLanded(j, k) then
			return false
		end

am.Jump()
		const r = os.clock() + 4

while not ac.GummyBee and os.clock() < r and ag.Heartbeat:Wait() do
			if an(k) then
				return false
			end
		end

aj.Event.PlayerActivesCommand{
			Name = "Gumdrops",
		}

if
			not ai(function()
				return not an(k) and (l.Position - i).Magnitude > c
			end, 4) or an(k)
		then
			return false
		end

if not am.WaitUntilLanded(j, k) then
			return false
		end
	end

return am.WalkTo(k, l, i, 8, true)
end

f = function()
if (ad.Root.Position - ak.GummyBearShop).Magnitude >= c then
		return true
	end

if table.find(aj.Cache().Accessories, "Gummy Mask") then
		const i = workspace.NPCs["Gummy Bear"]
		if not h(i.Platform.Position, "Gummy Bear", nil, true) then
			return false
		end

aj.Button("NPCs", nil, ah, i)
		const j = ai(function() return not ao.Gui.Visible end, 4)

if not j then
			return false
		end

const k = ad.Root
		const l = b()

if not l then
			return false
		end

if
			not ai(function()
				return (k.Position - i.Platform.Position).Magnitude < c
			end, 4)
		then
			return false
		end
	else
		ad.Humanoid.Health = 0
		ah.CharacterAdded:Wait()
		task.wait(1)
	end

return not ae.Cancelled
end

const i = {
	"Cloud Boost",
	"Cloud Boost+",
}

const function j(
	k,
	l,
	m,
	n,
	o,
	p,
	q,
	r
)
const s = ad.Root
	const t = ad.Humanoid

const u = l * l
	const v = os.clock()

local w, x = s.Position
local y = 0

while true do
		if ae.Cancelled or ae.Cancelled2 or m and n and not m[n] then
			return false
		end

const z = s.Position
		const A = if q then k.Position else k

const B = A.X - z.X
		const C = A.Z - z.Z
		const D = B * B + C * C

if D < u then
			if r then
				const E = workspace:GetServerTimeNow()
				for F, G in i do
					const H = aj.GetBuffInfo(G)
					if H and E - H < 1 then
						r = nil
						break
					end
				end

if not (x and D > 9) then
					x = nil
					ag.Heartbeat:Wait()
					continue
				end
			else
				if p and n then
					ac.PreciseCollected[n] = true
				elseif o and m and n then
					m[n] = nil
				end

return true
			end
		end

x = true
		t:Move(Vector3.new(B, 0, C).Unit, false)
		const E = ag.PreRender:Wait()

if os.clock() - v > 0.2 and (s.Position - w).Magnitude < 0.1 then
			y += E
			if y > 0.1 then
				return false
			end
		else
			w = s.Position
			y = 0
		end
	end
end

return {
	Move = h,
	GummyLeave = f,
	FarmParticle = j,
}
end a.bR=function()local ab=a.cache.bR if not ab then ab={c=aa()}a.cache.bR=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()

const ad = ac.RunService
const ae = ac.LocalPlayer

const af = ac.WaitWhile
const ag = a.d()
.Button
const ah = a.bR().Move

const function ai(aj)
const ak = (workspace.Honeycombs:FindFirstChild(`Hive{aj}`) )

if ak and not ak.Owner.Value then
		for al = 1, 4 do
			if ae:FindFirstChild"Honeycomb"then
				return true
			end
			if ak.Owner.Value then
				break
			end

while ab.Active and ab.Humanoid.Health == 0 do
				task.wait(1)
			end

if not ab.Active then
				return false
			end

table.clear(ab.Context)
			const am = ak.Platform.Value

if am and ah(ak.patharrow.Base.Position, `Hive{aj}`) then
				const an, ao = ag("Hives", true, ae, am)

if an == "Claim Hive" and ao ~= "Red" then
					ag("Hives", nil, ae, am)

af(function()
						return not ae:FindFirstChild"Honeycomb"
end, 4)

if ae:FindFirstChild"Honeycomb"then
						return true
					end
				end
			end
		end
	end
	return false
end

return function()
	if _G.disable_hive then
		return
	end

const aj = _G.hive
	local ak, al, am = 6, 1, -1

if aj then
		ak, al, am = 1, 6, 1
	end

while ab.Active and not ae:FindFirstChild"Honeycomb"and ad.Heartbeat:Wait() do
		if aj and ai(aj) then
			break
		end

for an = ak, al, am do
			if ae:FindFirstChild"Honeycomb"or ai(an) then
				break
			end
		end

if ae:FindFirstChild"Honeycomb"then
			break
		end
	end

af(function()
		return ae.SpawnPos.Value.Position.Y < 0
	end, 4)
end
end a.bS=function()local ab=a.cache.bS if not ab then ab={c=aa()}a.cache.bS=ab end return ab.c end end do local function aa()
const ab = a.F().Items
const ac = a.e()
const ad = a.m()

const ae = a.a()
const af = ae.LocalPlayer

const ag = {
	ab.Shower,
	ab.Bubble,
	ab.CrabCoconut,
	ab.ComboCoconut,
	ab.Coconut,
	ab.Lob,
	ab.PuffshroomSpore,
}

ac.Add("antiafk", af.Idled:Connect(function()
	ae.VirtualUser:ClickButton2(Vector2.new())
end))

ad.Add("items", function()
	const ah = os.clock
	const ai = task.wait
	const aj = math.min
	const ak = math.clamp

const al = ab.DupedIdMap
	const am = ab.TokensIdMap
	const an = ab.Field

const ao = ab.Precise
	const b = ab.PreciseGroup
	const c = ab.PreciseCollected

const d = ab.Flame
	const e = ab.CogSaw

while true do
		const f = ah()
		local g = 1

for h, i in d do
			const j = i.End - f

if j <= 0 then
				d[h] = nil
			elseif j <= 1 then
				i.Active = false
				g = aj(g, j)
			else
				g = aj(g, j - 1)
			end
		end

for h, i in am do
			const j = i.End - f

if j <= 0 then
				am[h] = nil
				i.Bucket1[h] = nil

const k = i.Bucket2
				if k then
					k[h] = nil
				end
			else
				g = aj(g, j)
			end
		end

for h, i in ao do
			const j = i.End - f

if j <= 0 then
				ao[h] = nil
				b[h] = nil
				c[h] = nil
			else
				g = aj(g, j)
			end
		end

for h, i in al do
			const j = i.End - f

if j <= 0 then
				al[h] = nil
				i.Bucket[h] = nil
			else
				g = aj(g, j)
			end
		end

for h, i in ag do
			for j, k in i do
				const l = k.End - f

if l <= 0 then
					i[j] = nil
				else
					g = aj(g, l)
				end
			end
		end

for h in e do
			const i = h.End - f

if i <= 0 then
				e[h] = nil
			else
				g = aj(g, i)
			end
		end

for h, i in an do
			const j = i.Petal
			for k, l in j do
				const m = l.End - f

if m <= 0 then
					j[k] = nil
				else
					g = aj(g, m)
				end
			end
		end

ai(ak(g, 0.05, 1))
	end
end)
return nil
end a.bT=function()local ab=a.cache.bT if not ab then ab={c=aa()}a.cache.bT=ab end return ab.c end end do local function aa()
const ab = a.e()
const ac = a.m()

const ad = a.i()
const ae = ad.State
const af = ad.OnChange

const ag = a.f()
const ah = ag.Context

const ai = a.ac()
.GetUrl
const aj = a.bg()

const ak = a.a()
const al = ak.GuiService const am = ak.TeleportService
const an = ak.ExperienceService

const ao = ak.LocalPlayer
const b = ak.WaitWhile

const c = 3
const d = 5
const e = 60

const f = 15
const g = 30

local h = false
local i = false

const function j(k)
for l, m in ipairs(k) do
		local n = getgenv()[m]

if type(n) == "function" then
			return n
		end
	end

return nil
end

const k = j{
	"clear_teleport_queue",
	"clearteleportqueue",
	"clearqueueonteleport",
}

const l = j{
	"queue_on_teleport",
	"queueonteleport",
	"queueteleport",
}

const m = "const ExperienceService = game:GetService(\"ExperienceService\") :: any\
const GuiService = game:GetService(\"GuiService\") :: any\
const source, loader, atlas, retries, place_id, link = ...\
\
const env = getgenv()\
const queue = env.queue_on_teleport or env.queueonteleport or env.queueteleport\
\
while not game:IsLoaded() do\
	task.wait(1)\
	const ok, code = pcall(function()\
		return GuiService:GetErrorCode().Value\
	end)\
\
	if ok and code >= 512 and code < 768 then\
		task.wait(5)\
		queue(atlas)\
\
		const params = {\
			placeId = place_id,\
		}\
\
		--524 =	PlacelaunchUnauthorized\
		if retries > 1 and code ~= 524 then\
			params.linkCode = link\
			queue(loader:format(source, loader, atlas, retries - 1, place_id, link))\
		end\
\
		ExperienceService:LaunchExperience(params)\
		return\
	end\
end\
"
const n = "const source = %q loadstring(source)(source, %q, %q, %d, %d, %q)"

const function o(p)
return p:match"[?&]privateServerLinkCode=([%w_%-]+)"
or p:match"[?&]linkCode=([%w_%-]+)"
or p:match"^%s*(%d+)%s*$"
end

const function p()
const q = o(ae.private_server_link)

if not q then
		return false
	end

if ae.auto_rejoin_public_fallback then
		if k then
			k()
		end

if l then
			const r = ai"script.lua"
l(r)
			l(n:format(m, n, r, d, game.PlaceId, q))
		end
	end

const r, s = pcall(an.LaunchExperience, an, {
		placeId = game.PlaceId,
		linkCode = q,
	})

if not r then
		const t = ag.Notify
t("私服", `加入私服失败：{s}`, { Type = "error" })
	end

return r
end

const function q(r, s)
	local t = 5

for u = 1, r do
		task.wait(t)
		t = math.min(t * 2, e)

if not ae.auto_rejoin then
			return
		end

am:TeleportCancel()
		h = false

const v, w = pcall(s)
		if v then
			b(function()
				return not h
			end, f)
		else
			warn("Rejoin failed:", w)
		end
	end
end

const function r()
	h = false
	const s = game.PlaceId
	const t = game.JobId

if ae.auto_rejoin and p() then
		b(function()
			return not h
		end, g)
	end

q(c, function()
		am:TeleportToPlaceInstance(s, t, ao)
	end)

if ae.auto_rejoin and ae.auto_rejoin_public_fallback then
		q(d, function()
			am:Teleport(s, ao)
		end)
	end

if ae.auto_rejoin then
		i = true
		am:TeleportCancel()
		ak.StarterGui:SetCore("DevConsoleVisible", true)
	end
end

const function s(t)
	if not t or t == "" then
		return
	end

if i or ac.Get"rejoin"then
		return
	end

if
		t ~= "DisconnectClientRequest"
		and ag.Active
		and (
			ae.webhook and ae.webhook_disconnect and ae.webhook_url ~= ""
			or ae.dashboard and ae.dashboard_key ~= ""
		)
	then
		task.spawn(function()
			if ae.webhook and ae.webhook_disconnect and ae.webhook_url ~= "" then
				const u = ae.webhook_disconnect_id
				const v = if u ~= "" then `<@{u}> {t}` else t
				aj.Post(nil, nil, v)
			end

end)
	end

ag.Active = false
	ah.Cancelled = true

if ae.auto_rejoin then
		if k then
			k()
		end

if l then
			l(ai"script.lua")
		end

ac.Add("rejoin", r)
	end
end

af("private_server_link", function(t)
	if type(t) ~= "string" or t == "" then
		return
	end

if o(t) then
		return
	end

const u = if t:find"share"and t:find"code="
then "Open this link in a browser first and copy the address that has privateServerLinkCode in it"
		else "The link needs to have privateServerLinkCode in it"

const v = ag.Notify
v("私服", u, { Type = "error" })
end)

af("private_server_join", function()
	if ae.private_server_link == "" then
		const t = ag.Notify
t("私服", "请先填写私服链接", { Type = "error" })
		return
	end

p()
end)

ab.Add("teleport_failed", am.TeleportInitFailed:Connect(function(t)
	if t == ao then
		h = true
	end
end))

ab.Add("disconnect", al.ErrorMessageChanged:Connect(s))
return nil
end a.bU=function()local ab=a.cache.bU if not ab then ab={c=aa()}a.cache.bU=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State
const ad = a.F().Items

const ae = a.f()
const af = ae.Context

const ag = a.l()
const ah = ag.EnabledTasks

const ai = a.a()
.LocalPlayer
const aj = a.e()
const ak = a.q().Find

const al = ad.Mob
const am= {}

const an= {
	["Coconut Crab (Lvl 12)"] = "CocoCrab",
	["King Beetle (Lvl 7)"] = "KingBeetle",
	["Stump Snail (Lvl 6)"] = "StumpSnail",
	["Tunnel Bear (Lvl 9)"] = "TunnelBear",
}
const ao= {
	Stick = ad.StickBug,
	Snowbear = ad.Snowbear,
	["Windy Bee"] = ad.WindyMob,
	["Commando Chick"] = ad.Commando,
}

const function b(c)
for d, e in ao do
		if string.find(c, d, 1, true) then
			return e
		end
	end

return nil
end

const function c(d, e)
	ad[d] = e

if d == "StumpSnail" then
		ah.avoid_snail = if e then true else nil
	end
end

const function d(e)
	if not e:IsA"Model"then
		return
	end

const f = e.Name
	if f == "Mondo Chick (Lvl 8)" then
		ad.Mondo = e
		ah.avoid_mondo = true

if ae.Task1 and ah.mondo then
			af.Cancelled = true
		elseif ae.Task2 then
			af.Cancelled2 = true
		end

return
	end

const g = an[f]
	if g then
		const h = e:WaitForChild("Target", 2)
		if not h or not h:IsA"ObjectValue"or not e.Parent or not aj.Get"monsters1"then
			return
		end

if h.Value == ai then
			am[e] = g
			c(g, e)
		end

return
	end

const h = b(f)
	if h then
		h[e] = true
		return
	end

const i = string.find(f, "Vicious", 1, true) ~= nil
	const j = not i and string.find(f, "Aphid", 1, true) ~= nil

if i or j then
		if j and not ac.aphid then
			return
		end

const k = e:WaitForChild("HumanoidRootPart", 2)
		if not k or not k:IsA"BasePart"or not e.Parent or not aj.Get"monsters1"then
			return
		end

const l = ak(k.Position)
		if not l then
			return
		end

if i then
			ad.Vicious = {
				Instance = e,
				Gifted = string.find(f, "Gifted Vicious", 1, true) ~= nil,
				Lvl = tonumber(string.match(f, "%d+")) or 1,
				Field = l,
				Root = k,
			}

ah.vicious = ac.vicious
			ah.avoid_vicious = true
		else
			ad.Aphid[e] = { Field = l, Root = k }
			ah.avoid_aphid = true
		end
	else
		al[e] = true
		const k = ae.Task1

if k and k.Name == "ant_challenge" then
			af.Cancelled = true
		end

if
			ac.avoid_mobs
			and (
				string.find(f, "Ladybug", 1, true)
				or string.find(f, "Rhino", 1, true)
				or f == "Spider (Lvl 4)"
				or string.find(f, "Mantis", 1, true)
				or string.find(f, "Scorpion", 1, true)
				or f == "Werewolf (Lvl 7)"
			)
		then
			const l = e:WaitForChild("Target", 2)
			if l and l:IsA"ObjectValue"and e.Parent and aj.Get"monsters1"then
				const m = l.Value

if m and m.Name == ai.Name then
					ag.Cancel("avoid_mobs", true, ae.Task2, "Cancelled2", true)
				end
			end
		end
	end
end

const function e(f)
	const g = am[f]
	const h = ad.Vicious

if g then
		am[f] = nil
		c(g, nil)
	elseif ad.Mondo == f then
		ad.Mondo = nil
		ah.avoid_mondo = nil
	elseif h and h.Instance == f then
		ad.Vicious = nil
		ah.avoid_vicious = nil
		ah.vicious = nil
	elseif ad.Aphid[f] then
		ad.Aphid[f] = nil
		if not next(ad.Aphid) then
			ah.avoid_aphid = nil
		end
	elseif al[f] then
		al[f] = nil
	elseif f:IsA"Model"then
		const i = b(f.Name)

if i then
			i[f] = nil
		end
	end
end

const f = workspace.Monsters
aj.Add("monsters1", f.ChildAdded:Connect(d))
aj.Add("monsters2", f.ChildRemoved:Connect(e))

for g, h in f:GetChildren() do
	task.spawn(d, h)
end

return nil
end a.bV=function()local ab=a.cache.bV if not ab then ab={c=aa()}a.cache.bV=ab end return ab.c end end do local function aa()
const ab = a.i().State
const ac = a.F().Items
const ad = a.e()

const ae = a.f()
const af = ae.Context

const ag = a.l()
const ah = ag.EnabledTasks
const ai = ag.Cancel
const aj = ag.CancelTask2

const ak = ac.Avoid
const al = ac.Guiding
const am = ac.Fuzzbomb

const an = os.clock
const ao = task.delay
local b = an() - 10

const function c(d)
	if not d:IsA"BasePart"and not d:IsA"Folder"then
		return
	end

const e = d.Name
	if e == "WarningDisk" then
		if d.Size.X == 10 then
			ak[d.Position] = 8

if ae.Status == "farm" then
				const f = an()
				if f - b > 1 then
					b = f
					af.Cancelled2 = true
				end
			end
		end
	elseif e == "Guiding Star" then
		al[d] = {}
		ai("guiding", ab.guiding, ae.Task1, "Cancelled", true)
	elseif e == "DustBunnyInstance" and ab.fuzz_bombs and d:IsA"BasePart"then
		const f = d:WaitForChild("Plane", 2)

if f and f:IsA"BasePart"and d.Parent and ad.Get"particles1"then
			am[d] = {
				Plane = f,
			}

ah.fuzz_bombs = true
			aj"fuzz_bombs"
end
	end
end

const function d(e)
	if not e:IsA"BasePart"and not e:IsA"Folder"then
		return
	end

const f = e.Name
	if f == "WarningDisk" then
		if e.Size.X == 10 then
			const g = e.Position
			ao(2, function()
				ak[g] = nil
			end)
		end
	elseif f == "Guiding Star" then
		al[e] = nil
	elseif f == "DustBunnyInstance" then
		am[e] = nil
	end
end

const e = workspace.Particles
ad.Add("particles1", e.ChildAdded:Connect(c))
ad.Add("particles2", e.ChildRemoved:Connect(d))
return nil
end a.bW=function()local ab=a.cache.bW if not ab then ab={c=aa()}a.cache.bW=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.d()
.Events

const ad = a.F()const ae = ad.List
const af = ad.Items

const ag = getconnections(ac.ReceiveAlert.OnClientEvent)[1].Function
local ah

const function ai(aj, ...)
if aj == "The Gummy Bee wants Gumdrops" then
		af.GummyBee = os.clock()

task.spawn(function()
			const ak = workspace.Toys:FindFirstChild"Gummy Bee Claimer"
const al = if ak then ak:FindFirstChild"Platform"else nil

if al and al:IsA"BasePart"then
				while (ab.Root.Position - al.Position).Magnitude < 50 do
					task.wait(1)
				end
			end

af.GummyBee = nil
		end)
	end

return ah(aj, ...)
end

if ag then
	ah = hookfunction(ag, newcclosure(ai))
	ae[ag] = true
end
return nil
end a.bX=function()local ab=a.cache.bX if not ab then ab={c=aa()}a.cache.bX=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State

const ad = a.F()
const ae = ad.List
const af = ad.Items.KillTime

const ag = a.d()
.Events
const ah = getconnections(ag.ServerMonsterEvent.OnClientEvent)[1].Function
local ai
const function aj(ak, ...)
const al = ak.Action

if al == "Kill" then

const am = ak.Spawner
		const an = ak.KillTime

if am and an then
			af[am] = an
		end
	elseif al == "Damage" and ac.hide_main then
		return
	end

return ai(ak, ...)
end

if ah then
	ai = hookfunction(ah, newcclosure(aj))
	ae[ah] = true
end
return nil
end a.bY=function()local ab=a.cache.bY if not ab then ab={c=aa()}a.cache.bY=ab end return ab.c end end do local function aa()
const ab = a.f()
.Context
const ac = a.F().List

const ad = a.d()
.CameraTools.DisablePlayerMovement
local ae
const function af()
	ab.Cancelled = true
	return ae()
end

if ad then
	ae = hookfunction(ad, newcclosure(af))
	ac[ad] = true
end
return nil
end a.bZ=function()local ab=a.cache.bZ if not ab then ab={c=aa()}a.cache.bZ=ab end return ab.c end end do local function aa()a.b()
const ac = a.l()
const ad = a.i().State
const ae = a.a()
.LocalPlayer

const af = a.f()
const ag = af.Context

const ah = a.q()const ai = ah.FieldNames
const aj = ah.Find

const ak = a.F()
const al = ak.List
const am = ak.Items

const an = a.O()
const ao = ac.EnabledTasks
const b = ac.CancelTask1
const c = ac.CancelTask2

const d = am.Shower
const e = am.Lob
const f = am.Bubble
const g = am.CogSaw
const h = am.Flame

const i = am.CrabCoconut
const j = am.ComboCoconut
const k = am.Coconut

const l = am.Precise
const m = am.PreciseGroup

const n = am.Field
const o = workspace.ServerTime
const p = os.clock

const q = a.d()
.Events
const r = getconnections(q.LocalFX.OnClientEvent)[1].Function
local s
const t = {
	AquaWave = true,
	BeamShot = true,
	BubbleBloatCollect = true,
	CCRocket = true,
	CCRocketCrosshairs = true,
	CCRocketCrosshairsOld = true,
	DiamondDrain = true,
	EggShield = true,
	FallingCoal = true,
	FallingSnowflake = true,
	FieldRectPulses = true,
	GoldenRake = true,
	Gummyball = true,
	GummyStar = true,
	HoneyHammer = true,
	InspireStar = true,
	JellyBeanToss = true,
	KickableCoconut = true,
	KickedComboCoconut = true,
	MechsquitoShot = true,
	OrbExplode = true,
	PartyPopper = true,
	PetalShuriken = true,
	PopStar = true,
	PorcelainDipperAbility = true,
	["Precise Shot"] = true,
	RectPulse = true,
	RingPulse = true,
	ScorchingStar = true,
	SnowballThrow = true,
	SnowflakeBreeze = true,
	SpitBubble = true,
	SpotlightBeam = true,
	StarShowerGuide = true,
	StickerTokenBeam = true,
	SweepArch = true,
	WaterRipple = true,
}

const function u(v)
return ad.hide_particles and not ad.hide_particles_bl[v]
end

const function v(w, x)
if w == "FallingStar" or w == "BeesmasLightsFallingStar" then
		const y = x

if y.Target == ae and ad.showers then
			const z = p()
			d[y.Pos] = {
				Start = z,
				End = z + 2,
			}

ao.showers = true
			c"showers"
end

if u"Showers"then
			return
		end
	elseif w == "PluckedPetal" then
		const y = x

if (ad.petals or ad.quest_petals) and ai[y.ZoneName] then
			local z = n[y.ZoneName]
z.Petal[y.GoalPos] = {
				End = p() + y.Duration,
				Color = y.Color,
			}

ao.petals = true
			c"petals"
end

if u"Petals"then
			return
		end
	elseif w == "Lob" then
		const y = x

if y.Caught then
			e[y.Caught] = nil
		elseif ad.lobs and not y.Bounce and y.ID and y.Start and y.Goal and y.Icon then
			const z = workspace:GetServerTimeNow()
			const A = y.StartTime or z

e[y.ID] = {
				End = p() + (A + (y.FlightTime or 2) - z),
				Icon = y.Icon,
				Pos = y.Goal,
			}

ao.lobs = true
			c"lobs"
end

if u"Lobs"then
			return
		end
	elseif w == "Bubble" then
		const y = x
const z = y.Action or "Spawn"

if z == "Pop" then
			f[y.ID] = nil
		elseif z == "TurnGold" then
			const A = f[y.ID]
			if A then
				A.Gold = true
			end
		elseif
			z == "Spawn"
			and (ad.bubbles or ad.pop_star or ad.face_bubbles or ad.face_gbubbles)
		then
			f[y.ID] = {
				Position = y.Pos,
				Gold = y.Gold,
				End = p() + (y.Dur or 4),
			}

ao.bubbles = true
			c"bubbles"
end

if u"Bubbles"then
			return
		end
	elseif w == "CogSawProjectile" then
		const y = x

const z = {
			Start = y.Pos1,
			EndPos = y.Pos2,
			End = p() + (y.EndTime - o.Value),
		}

g[z] = true
		const A = af.Task1

if af.Status == "farm" and A and A.Name == "rbc" then
			ag.Cancelled2 = true
		end
	elseif w == "FallingCoconut" then
		const y = x
const z = y.Radius

if y.Target == ae or y.Combo then
			if z == 20 then
				i[y.Pos] = {
					Start = p(),
					End = p() + y.FallDuration,
				}

if af.Status == "farm" then
					ag.Cancelled2 = true
				end
			elseif z == 13 and y.Friendly then
				if y.Points and ad.combo then
					j[y.Pos] = {
						End = p() + y.Dur,
						Points = y.Points,
					}

ao.combo = true
					if ad.combo_field then
						ao.combo_field = true
						b"combo_field"
else
						c"combo"
end
				elseif ad.coconuts or ad.convert_coconut_stand then
					k[y.Pos] = {
						Start = p(),
						End = p() + y.Dur,
					}

ao.coconuts = true
					c"coconuts"
end
			end
		end

if z ~= 20 and u(y.Combo and "Combo Coconuts" or "Coconuts") then
			return
		end
	elseif w == "PrecisionPopUp" then
		const y = x

if y.Player ~= ae or u"Precise Targets"then
			return
		end
	elseif w == "LocalTargetPracticeBeam" then
		const y = x
const z = y.Action

if z == "Make" then
			if
				y.Player == ae
				and (
					ad.precise
					or ad.precise_mark
					or ad.convert_precise_stand
					or ad.xflame
				)
			then
				local A = y.Pos
				local B = aj(A)

if B then
					local C = y.ID
					m[C] = y.FEID

l[C] = {
						Field = B,
						Position = A,
						End = p() + 2.5,
						Mark = y.Mark,
					}

ao.precise = true
					ao.precise_avoid = true
					ao.precise_maintain = true
					c"precise_avoid"
end
			end

if y.Player ~= ae or u"Precise Targets"then
				return
			end
		elseif z == "Touch" then
			const A = l[y.ID]
			if A then
				A.Touched = true
			end

if u"Precise Targets"then
				return
			end
		elseif z == "TurnPurple" and u"Precise Targets"then
			return
		end
	elseif w == "LocalFlames" then
		const y = x

if y.PID == ae.UserId and (ad.flames or ad.scorching or ad.face_fires) then
			const z = y.P
			const A = h[z]
			const B = p() + math.min(y.T, 12)

if not A then
				h[z] = {
					Active = true,
					Position = z,

Dark = y.D,
					End = B,
				}

ao.flames = true
				if ad.scorching then
					c"xflame"
end
				c"flames"
else
				A.Active = true
				A.Dark = y.D
				A.End = B
			end
		end

if u"Flames"then
			return
		end
	elseif
		w == "PuffshroomSporeThrow"
		and (ad.puffs_enabled or ad.quest_enabled and ad.quest_puffs)
	then
		const y = x
const z, A = y.Start, y.End

for B, C in am.Puffshroom do
			if C.Pos.X ~= z.X or C.Pos.Z ~= z.Z then
				continue
			end

const D = aj(A)
			if D and an.IsAllowed(C) and an.IsFieldAllowed(D) then

const E = math.pow((A - z).Magnitude, 0.7) / 6 + 0.2

am.PuffshroomSpore[A] = {
					End = p() + E,
					Field = D,
				}

ao.puffshrooms = true
				b"puffshrooms"
end

break
		end
	elseif w == "MythicMeteor" then

elseif w == "Triangulate" then

if u"Triangulate"then
			return
		end
	elseif w == "StarSaw" then
		if u"Star Saw"then
			return
		end
	elseif t[w] and ad.hide_particles then
		return
	end

return s(w, x)
end

if r then
	s = hookfunction(r, newcclosure(v))
	al[r] = true
end
return nil
end a.b_=function()local ab=a.cache.b_ if not ab then ab={c=aa()}a.cache.b_=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State

const ad = a.q().Find
const ae = a.T()

const af = a.S()
const ag = a.aC()

const ah = a.F()
const ai = ah.List
const aj = ah.Items

const ak = aj.Field
const al = aj.TokensIdMap
const am = aj.TaskPrioTokens

const an= {}
for ao, b in { af, ag.Ability, ag.Loot, ag.Treats } do
	for c, d in b do
		an[`rbxassetid://{d.Icon}`] = d.Name
		an[`http://www.roblox.com/asset/?id={d.Icon}`] = d.Name
	end
end

const ao= {}
for b, c in ae do
	ao[c] = true
end

const b= {}
for c, d in a.a()
.ReplicatedStorage.EggTypes:GetChildren() do
	if d:IsA"Decal"then
		b[d.Texture] = true
	end
end

const c= {
	["rbxassetid://1629649299"] = "Focus",
	["rbxassetid://1472256444"] = "Baby Love",
	["rbxassetid://4097473201"] = "Dark Heat",
	["http://www.roblox.com/asset/?id=253828517"] = "Melody",
	["http://www.roblox.com/asset/?id=4528208186"] = "Flame Fuel",
	["rbxassetid://8173559749"] = "Precision",
	["rbxassetid://1442859163"] = "Red Boost",
	["rbxassetid://1442863423"] = "Blue Boost",
}

const d = "rbxassetid://1472135114"
const e = "rbxassetid://2028574353"
const f = "rbxassetid://1629547638"

const g = a.d()
.Events
const h = getconnections(g.CollectibleEvent.OnClientEvent)[1].Function
local i
const function j(k, l)	if k == "Spawn" then
		const m = l
const n, o, p, q = m.Dur, m.Pos, m.ID, m.Icon
		const r = m.Rainbow

if not n or not o or not p or not q then
			return i(k, m)
		end

const s = ad(o) or "None"
		const t = ak[s]

if t then
			local u= t.Token
			local v
local w= o

if q == d or q == e then
				u = t.TreatToken
			elseif q == f then
				u = t.TokenLink
			elseif r then
				u = t.PriorityToken
				v = t.Sticker
			elseif ao[q] then
				u = t.PriorityToken
			else
				const x = c[q]
				local y = an[q]

if y and (ac.priority_tokens[y] or am[y]) then
					u = t.PriorityToken
				elseif x then
					u = t.BuffToken
					w = { Pos = o, Name = x }
				end

if b[q] then
					v = t.ItemToken
				end
			end

u[p] = w
			if v then
				v[p] = o
			end

al[p] = {
				End = os.clock() + n,
				Bucket1 = u,
				Bucket2 = v,
			}
		end

if not ac.hide_tokens or ac.hide_honey_tokens and q ~= d then
			return i(k, m)
		end
	elseif k == "Collect" then
		const m = l
const n = m.ID
		const o = al[n]

if o then
			al[n] = nil
			o.Bucket1[n] = nil

const p = o.Bucket2
			if p then
				p[n] = nil
			end
		end
	end

if k ~= "Spawn" then
		return i(k, l)
	end
end

if h then
	i = hookfunction(h, newcclosure(j))
	ai[h] = true
end
return nil
end a.b0=function()local ab=a.cache.b0 if not ab then ab={c=aa()}a.cache.b0=ab end return ab.c end end do local function aa()a.bT()
a.bU()
a.bV()
a.bW()

const ab = a.J()
ab()

const ac = a.L()
ac()
a.bX()
a.bY()
a.bZ()
a.b_()
a.b0()

const ad = a.V()
ad()

const ae = a.U()
ae()

const af = a.ad()
af.Connect()
return nil
end a.b1=function()local ab=a.cache.b1 if not ab then ab={c=aa()}a.cache.b1=ab end return ab.c end end do local function aa()a.b()

const ac = a.d()

const ad= {
	Start = os.clock(),
	Honey = 0,
	Inventory = {},
}

const function ae()
const af= {}

for ag, ah in ac.Cache().Eggs do
		const ai = ac.EggTypes[ag ]

if
			not ai.Hidden
			and not ai.System
			and not ai.HideRow
			and not ai.PlanterTypeDef
			and ai.DisplayName
			and ah > 0
		then
			af[ai.DisplayName] = ah
		end
	end

return af
end

const function af()
	ad.Start = os.clock()
	ad.Honey = 0
	ad.Inventory = ae()
end

return {
	State = ad,
	GetInventory = ae,
	Reset = af,
}
end a.b2=function()local ab=a.cache.b2 if not ab then ab={c=aa()}a.cache.b2=ab end return ab.c end end do local function aa()
const ab = { "k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N" }

const function ac(ad)
ad = math.round(ad)

if ad == 0 then
		return "0"
	end

const ae = math.abs(ad)
	if ae < 1000 then
		return tostring(ad)
	end

local af = 1
	local ag = 1000

while ae >= ag * 1000 do
		af += 1
		ag *= 1000
	end

const ah = if ad < 0 then "-" else ""
	const ai = math.floor(ae / (ag / 100)) / 100
	return `{ah}{ai}{ab[af] or "?"}`
end

const function ad(ae)
return string.format("%02i:%02i:%02i", ae // 3600, (ae // 60) % 60, math.floor(ae) % 60)
end

return {
	FormatNum = ac,
	FormatTime = ad,
}
end a.b3=function()local ab=a.cache.b3 if not ab then ab={c=aa()}a.cache.b3=ab end return ab.c end end do local function aa()
const ab = a.a()
.LocalPlayer
const ac = a.m()

const ad = a.i()const ae = ad.GetUpdateEvent
const af = ad.OnChange

const ag = a.b2()
const ah = ag.State

const ai = a.b3()
const aj = ai.FormatNum
const ak = ai.FormatTime

const al = ae"uptime"
const am = ae"server_uptime"
const an = ae"total_honey"
const ao = ae"session_honey"
const b = ae"honey_per_hour"
const c = ae"honey_last_hour"

if
	not al
	or not am
	or not an
	or not ao
	or not b
	or not c
then
	return nil
end

const d = ab.CoreStats.Honey
const e = workspace.ServerTime

const f = 3600
const g= {}
const h= {}

local i = 1
local j = 0

local k = 0
local l = d.Value
ag.Reset()

ac.Add("home", function()
	while true do
		const m = os.clock()
		const n = m - ah.Start

const o = d.Value
		const p = o - l
		l = o

if p > 0 then
			j += 1
			g[j] = m
			h[j] = p
			k += p
			ah.Honey += p
		end

const q = m - f
		while i <= j and g[i] <= q do
			k -= h[i]
			g[i] = nil
			h[i] = nil
			i += 1
		end

if i > j then
			i = 1
			j = 0
			k = 0
		end

const r = ah.Honey
		al(`运行时间：{ak(n)}`)
		am(`服务器运行时间：{ak(e.Value)}`)
		an(`总蜂蜜：{aj(o)}`)
		ao(`本次会话蜂蜜：{aj(r)}`)
		b(`每小时蜂蜜：{aj(r / math.max(n, 1) * 3600)}`)
		c(`最近一小时蜂蜜：{aj(math.max(0, k))}`)
		task.wait(1)
	end
end)

af("reset_stats", function()
	ag.Reset()
	k = 0
	l = d.Value

table.clear(g)
	table.clear(h)

i = 1
	j = 0
end)
return nil
end a.b4=function()local ab=a.cache.b4 if not ab then ab={c=aa()}a.cache.b4=ab end return ab.c end end do local function aa()a.b()

const ac = a.m()
const ad = a.l()

const ae = a.i()
const af = ae.State

const ag = a.f()
const ah = ag.Context

const ai = a.d()
const aj = ai.SecureCall

const ak = ai.LocalCollect
const al = a.a()
.ReplicatedStorage.ClickManager

const function am(an)
	ah.Cancelled = true

if type(an) == "boolean" then
		ad.Cancel("sprinklers", an, ag.Task2, "Cancelled2", true)
	end

if not an then
		ac.Cancel"autodig"		return
	end

if not ac.Get"autodig"then
		ac.Add("autodig", function()
			while true do
				if ag.StopDig then
					task.wait(0.1)
					continue
				end

aj(ak.Run, al)
				const ao = aj(ak.GetCollectorCooldown, al)
				task.wait(ao)
			end
		end)
	end
end

ae.OnChange("autofarm", am)
am(af.autofarm)
return nil
end a.b5=function()local ab=a.cache.b5 if not ab then ab={c=aa()}a.cache.b5=ab end return ab.c end end do local function aa()
const ab = a.m()
const ac = a.i().GetUpdateEvent
const ad = a.au()

const ae = a.d()
.GetMobCooldown
const af = a.b3()
.FormatTime

const ag = {
	{ Name = "Commando Chick", Spawner = "Commando Chick", Update = ac"boss_timer_commando"},
	{ Name = "Coconut Crab", Spawner = "CoconutCrab", Update = ac"boss_timer_crab"},
	{ Name = "Tunnel Bear", Spawner = "TunnelBear", Update = ac"boss_timer_tunnel"},
	{ Name = "King Beetle", Spawner = "King Beetle Cave", Update = ac"boss_timer_kb"},
	{ Name = "Stump Snail", Spawner = "StumpSnail", Update = ac"boss_timer_snail"},
}

const function ah(ai)	if not ai then
		return "?"
	end

return if ai > 0 then af(ai) else "✅"
end

ab.Add("boss_timers", function()
	while true do
		for ai, aj in ag do
			const ak = aj.Update
			if ak then
				ak(`{ad.Option(aj.Name)}：{ah(ae(aj.Spawner))}`)
			end
		end

task.wait(1)
	end
end)
return nil
end a.b6=function()local ab=a.cache.b6 if not ab then ab={c=aa()}a.cache.b6=ab end return ab.c end end do local function aa()const ab= {
	Comforting = { "Pine Tree Forest", "Bamboo Field", "Dandelion Field" },
	Motivating = { "Rose Field", "Spider Field", "Stump Field", "Mushroom Field" },
	Satisfying = { "Pumpkin Patch", "Pineapple Patch", "Sunflower Field" },
	Refreshing = { "Coconut Field", "Strawberry Field", "Blue Flower Field" },
	Invigorating = { "Pepper Patch", "Mountain Top Field", "Cactus Field", "Clover Field" },
}

return ab
end a.b7=function()local ab=a.cache.b7 if not ab then ab={c=aa()}a.cache.b7=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.b7()

const ae = a.a()
const af = ae.LocalPlayer
const ag = ae.HttpService

const ah = a.d()
const ai = ah.PlanterTypes

const aj = a.q()
const ak = aj.FieldNames
const al = aj.FieldColors

const am= {
	LastFields = {},
	QuestFields = {},
}

const an= {}
const ao = `atlas/_planters_{af.UserId}.json`

if isfile(ao) then
	const b, c = pcall(function()
		return ag:JSONDecode(readfile(ao))
	end)

if b and type(c) == "table" then
		const d = c.Cycle
		const e = c.CycleStarted
		const f = c.LastFields

if type(d) == "number" and type(e) == "number" then
			am.Cycle = d
			am.CycleStarted = e
		end

if type(f) == "table" then
			for g, h in f do
				if type(g) == "string" and type(h) == "string" then
					am.LastFields[g] = h
				end
			end
		end

if type(c.QuestFields) == "table" then
			for g, h in c.QuestFields do
				if type(g) == "string" and type(h) == "string" then
					am.QuestFields[g] = h
				end
			end
		end
	end
end

const function b()
	const c, d = pcall(function()
		writefile(ao, ag:JSONEncode(am))
	end)

if not c then
		const e = ac.Notify
e("保存种植器设置失败", tostring(d), { Type = "error" })
	end
end

const function c(d)
for e, f in ad do
		if table.find(f, d) then
			return e
		end
	end

return nil
end

const function d(e)
const f = ah.GetBuffTile(`{e} Nectar`)
	if not f then
		return 0
	end

const g = f.TimerDur - (workspace:GetServerTimeNow() - f.TimerStart)
	return math.max(g, 0) / 3600
end

const function e(f, g)
const h = f.GrowthMultipliers
	const i = h.Zones[g]

if i then
		return i
	end

const j = al[g]
	const k = if j then h.Colors[j] else nil

return k or 1
end

const function f(g)
const h = ah.Cache().Eggs
	const i= {}

for j, k in ai do
		if g[k.DisplayName] and (h[`{j}Planter` ] or 0) > 0 then
			i[j] = k
		end
	end

for j, k in ah.GetPlanters() do
		i[k.Type] = nil
	end

return i
end

const function g(h)
if os.clock() < (an[h] or 0) then
		return false
	end

for i, j in ah.GetPlanters() do
		if aj.Find(j.Pos) == h then
			return false
		end
	end

return true
end

const function h(
	i,
	j,
	k
)
local l, m
	local n, o = 0, false

for p, q in j do
		if not ak[q] or not g(q) then
			continue
		end

for r, s in i do
			local t = e(s, q)
			if k then
				t *= s.NectarMultipliers[k] or 1
			end

if t > n or t == n and s.Reusable and not o then
				l = r
				m = q
				n = t
				o = s.Reusable
			end
		end
	end

return l, m
end

const function i(j, k)
return h(f{ [j] = true }, { k })
end

return {
	State = am,
	SaveState = b,

GetNectar = c,
	GetNectarHours = d,

RetryAt = an,
	GetAvailable = f,

FindBest = h,
	FindSpecific = i,
}
end a.b8=function()local ab=a.cache.b8 if not ab then ab={c=aa()}a.cache.b8=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State

const ad = a.f()
const ae = ad.Context

const af = a.l()
const ag = af.EnabledTasks
const ah = af.Queue
const ai = af.Fallback

const aj = a.m()
const ak = a.d()
.IsPlayerFrozen
const al = a.a()
.RunService

const am = 1
const an= {}

const function ao(b)	for c, d in b do
		if ae[d] then
			return true
		end
	end

return false
end

const function b()	return ad.Active and ac.autofarm and ad.Humanoid.Health > 0
end

const function c(d, e)
ae.Cancelled = nil
	ae.Cancelled2 = nil

if e then
		ad.Task2 = d
		const f = af.Priorities.move_to_field

if f and d.Priority > f then
			ad.Status = "farm"
		end
	else
		ad.Task1 = d
		ad.Task2 = nil
	end

const f = getthreadidentity()

const g, h = xpcall(d.FN, function(g)
		return debug.traceback(tostring(g), 2)
	end, ae)

setthreadidentity(f)
	ad.Status = nil

if e then
		ad.Task2 = nil
		ae.Priority = nil
	end

if g then
		return h
	end

const i = os.clock()
	const j = an[d.Name]

if not j or i - j >= am then
		an[d.Name] = i

const k, l = pcall(function()
			const k = ad.Notify
k(`任务错误：{d.Name}`, tostring(h), { Type = "error", Persistent = true })
		end)

if not k then
			warn("任务错误:", d.Name, h, "(not shown:", l, ")")
		end
	end

return nil
end

const function d()
for e, f in ai do
		if not b() or ae.Cancelled then
			return false
		end

if
			ag[f.Name]
			and not (f.SkipConditions and ao(f.SkipConditions))
			and not c(f, true)
		then
			return false
		end
	end
	return true
end

const function e(f)
table.clear(ae)

if f then
		for g, h in f do
			ae[g] = h
		end
	end

return d()
end

const function f()
	aj.Add("farm", function()
		while al.Heartbeat:Wait() do
			if ad.Humanoid.Health == 0 then
				task.wait(1)
				continue
			end

if b() then
				table.clear(ae)

for g, h in ah do
					if not b() then
						break
					end

if
						ag[h.Name]
						and (h.Name == "menus" or not ak())
						and not (h.SkipConditions and ao(h.SkipConditions))
					then

const i = c(h, false)
						if i == "farm" then d() end
						ad.Task1 = nil

if not i or i == "farm" or ae.Cancelled then
							break
						end
					end
				end
			else
				task.wait(0.05)
			end
		end
	end)
end

return {
	Farm = e,
	Start = f,
}
end a.b9=function()local ab=a.cache.b9 if not ab then ab={c=aa()}a.cache.b9=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().Values
const ad = a.F().Items

const ae = a.f()
const af = ae.Context

const ag = a.b8()
const ah = ag.State
const ai = ag.RetryAt

const aj = a.a()
const ak = aj.RunService.Heartbeat
const al = aj.WaitWhile

const am = a.d()
const an = am.PlanterTypes

const ao = a.q()
const b = a.bR().Move
const c = a.b9().Farm

const d= {
	Ticket = true,
	Sticker = true,
	Festive = true,
}

const function e(f)
const g = an[f.Type]
	return if g then g.DisplayName else f.Type
end

const function f(g)
return {
		AtPercentage = ac[g .. "harvest_at_percentage"] == true,
		Percentage = ac[g .. "harvest_at"] ,
		AfterTime = ac[g .. "harvest_after_time"] == true,
		Hours = ac[g .. "time_to_harvest"] ,
		IgnoreSmoking = ac[g .. "ignore_smoking"] == true,
	}
end

const function g(h)
return h.Puffshroom or h.BulbPart.PuffshroomSpores.Enabled
end

const function h(i, j)
const k = i.GrowthPercent
	if k >= 1 then
		return true
	end

if j.AtPercentage and k * 100 >= j.Percentage then
		return true
	end

if j.AfterTime then
		const l = an[i.Type]

if l then
			const m = k * l.MaxGrowth / 3600
			return m >= j.Hours
		end
	end

return false
end

const function i(j, k)
if k.IgnoreSmoking and g(j) then
		return false
	end

if d[j.Type] then
		return j.GrowthPercent >= 1
	end

return true
end

const function j(k)
if af.Cancelled or os.clock() < (ai[k.ActorID] or 0) then
		return false
	end

const l = e(k)
	const m = ao.Find(k.Pos)

if not m then
		const n = ae.Console
n.Warn("未找到", l, "对应的田地")

ai[k.ActorID] = os.clock() + 60
		return false
	end

const n = ae.Console
n.Status(nil, "正在收获", l, "，田地：", m)

if not b(k.Pos, l) then
		if not af.Cancelled then
			ai[k.ActorID] = os.clock() + 60
			n.Warn("未能到达", l, "，田地：", m)
		end

return false
	end

if k.Active then
		k.Collected = true
		am.Event.PlanterModelCollect(k.ActorID)

al(function()
			return not af.Cancelled and k.Active == true
		end, 10)
	end

if k.Active then
		if not af.Cancelled then
			ai[k.ActorID] = os.clock() + 60
			n.Warn("收获", l, "失败，田地：", m)
		end

k.Collected = nil
		return false
	end

ah.LastFields[l] = m
	ah.QuestFields[k.Type] = nil
	const o = ag.GetNectar(m)

if o then
		ah.LastFields[o] = m
	end

ag.SaveState()
	ao.Set(m)

const p= {
		NoFarm = true,
		LootOnly = true,
		LootTreats = true,
		IgnorePrioBuff = true,

SkipFlower = true,
		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipStatus = true,
	}

const q = ad.Field[m]
local r = os.clock() + 8

while not af.Cancelled and os.clock() < r do
		if next(q.Sticker) or next(q.ItemToken) then
			r = os.clock() + 2
		end

c(p)
		ak:Wait()
	end

return true
end

return {
	GetName = e,
	GetConfig = f,

IsSmoking = g,
	IsGrown = h,
	FullyGrownOnly = d,

CanHarvest = i,
	Harvest = j,
}
end a.ca=function()local ab=a.cache.ca if not ab then ab={c=aa()}a.cache.ca=ab end return ab.c end end do local function aa()a.b()

const ac = a.a()
.WaitWhile
const ad = a.bR().Move

const ae = a.f()
const af = ae.Context

const ag = a.d()
const ah = ag.PlanterTypes

const ai = a.b8().RetryAt
const aj = a.q()
const function ak()
return not af.Cancelled and #ag.GetPlanters() < 3 and os.clock() >= (ai.Plant or 0)
end

const function al(am)
for an, ao in ag.GetPlanters() do
		if ao.Type == am then
			return true
		end
	end

return false
end

const function am(an, ao, b)
const c = (workspace.FlowerZones:FindFirstChild(ao) )
local d = c.Position

if ao == "Coconut Field" then
		d += Vector3.new(0, 0, -10)
	end

const e = ae.Console
const f = ah[an].DisplayName
	e.Status(nil, "正在种植", f, "，田地：", ao, if b then `（{b}）` else "")
	ad(d, ao)

if not af.Cancelled and aj.Find(ae.Root.Position) == ao then
		ag.Event.PlayerActivesCommand{
			Name = f,
		}

ac(function()
			return not af.Cancelled and not al(an)
		end, 10)
	end

if al(an) then
		return true
	elseif not af.Cancelled then
		ai.Plant = os.clock() + 60
		ai[ao] = os.clock() + 300
		e.Warn("种植", f, "失败，田地：", ao)
	end

return false
end

return {
	CanPlant = ak,
	Plant = am,
}
end a.cb=function()local ab=a.cache.cb if not ab then ab={c=aa()}a.cache.cb=ab end return ab.c end end do local function aa()a.b()

const ac= {
	Gumdrops = {
		{ Planter = "Candy", Fields = { "Blue Flower Field", "Strawberry Field", "Pineapple Patch" } },
		{ Planter = "Plenty" },
		{ Planter = "Candy" },
		{ Fields = { "Stump Field" } },
	},
	Blueberry = {
		{ Fields = { "Blue Flower Field", "Bamboo Field", "Stump Field", "Pine Tree Forest" } },
	},
	Strawberry = {
		{ Fields = { "Mushroom Field", "Strawberry Field", "Rose Field", "Pepper Patch" } },
	},
	Pineapple = {
		{ Fields = { "Pineapple Patch" } },
	},
	SunflowerSeed = {
		{ Planter = "Tacky" },
		{ Fields = { "Sunflower Field" } },
	},
	Honeysuckle = {
		{ Planter = "Blue Clay" },
		{ Fields = { "Sunflower Field", "Blue Flower Field", "Rose Field" } },
	},
	Stinger = {
		{ Planter = "Heat-Treated", Fields = { "Cactus Field" } },
		{ Fields = { "Cactus Field", "Rose Field" } },
	},
	Whirligig = {
		{ Fields = { "Pine Tree Forest" } },
	},
	["Micro-Converter"] = {
		{ Planter = "Plenty" },
		{ Planter = "Blue Clay", Fields = { "Spider Field" } },
	},
	JellyBeans = {
		{ Planter = "Plenty" },
		{ Planter = "Petal" },
		{ Planter = "Candy" },
	},
	BlueExtract = {
		{ Planter = "Hydroponic" },
	},
	RedExtract = {
		{ Planter = "Heat-Treated" },
		{ Planter = "Red Clay" },
	},
	Glue = {
		{ Planter = "Candy", Fields = { "Stump Field" } },
	},
	Oil = {
		{ Planter = "Hydroponic", Fields = { "Sunflower Field" } },
		{ Planter = "Hydroponic" },
		{ Fields = { "Sunflower Field" } },
	},
	Enzymes = {
		{ Planter = "Heat-Treated", Fields = { "Pineapple Patch" } },
		{ Planter = "Heat-Treated" },
		{ Fields = { "Pineapple Patch" } },
	},
	Neonberry = {
		{ Planter = "Plenty" },
		{ Planter = "Pesticide" },
	},
}

return ac
end a.cc=function()local ab=a.cache.cc if not ab then ab={c=aa()}a.cache.cc=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State
const ad = a.q()

const ae = a.d()
const af = ae.PlanterTypes
const ag = ae.GetPlanters

const ah = a.b8()
const ai = ah.State.QuestFields

const aj = a.ca()
const ak = a.cb()

const al = a.cc()
const am = a.b7()

const function an(ao, b)
const c = ad.Find(ao.Pos)

if b.Type == "Planter Items" then
		const d = if b.Item then al[b.Item] else nil

if d then
			for e, f in d do
				if
					(not f.Planter or f.Planter == ao.Type)
					and (not f.Fields or c and table.find(f.Fields, c))
				then
					return true
				end
			end
		end
	elseif b.Type == "Planter Tokens" then
		const d = b.Planter
		const e = af[ao.Type]

const f = not b.Field or b.Field == c
		const g = not d or d == "Planter" or e ~= nil and e.DisplayName == d

return f and g
	elseif b.Type == "Planter Nectar" then
		return c ~= nil and ah.GetNectar(c) == b.NectarType
	end

return false
end

const function ao(b)
return b.GrowthPercent >= 1
		and not (ac.quest_planters_ignore_smoking and aj.IsSmoking(b))
end

const function b(c, d)

return an(c, d)
		or d.Type == "Planter Tokens" and ao(c)
end

const function c(d, e)
for f, g in e do
		if b(d, g) then
			return true
		end
	end

return false
end

const function d(e)
for f, g in e do
		for h, i in ag() do
			if ao(i) and b(i, g) and aj.Harvest(i) then
				return true
			end
		end
	end

for f, g in ag() do
		const h = ai[g.Type]

if h and h == ad.Find(g.Pos) and ao(g) and aj.Harvest(g) then
			return true
		end
	end

return false
end

const function e(f, g)
const h = al[f]
	if not h then
		return nil, nil
	end

for i, j in h do
		const k = j.Planter
		const l = j.Fields or ad.AllFields
		const m = if k then { [k] = g[k] } else g

const n, o = ah.FindBest(m, l)
		if n then
			return n, o
		end
	end

return nil, nil
end

const function f(
	g,
	h
)
const i, j = g.NectarType, g.Progress
	const k = if i then am[i] else nil

if not i or not j or not k then
		return nil, nil
	end

local l = j[3] - j[2]

for m, n in ag() do
		const o = af[n.Type]

if o and an(n, g) then
			const p = o.NectarMultipliers[i] or 1
			l -= o.MaxGrowth * p
		end
	end

if l <= 0 then
		return nil, nil
	end

return ah.FindBest(h, k, i)
end

const function g(
	h,
	i
)
local j, k
	local l

if h.Type == "Planter Items" and h.Item then
		l = h.Item
		j, k = e(h.Item, ah.GetAvailable(i))
	elseif h.Type == "Planter Tokens" then
		local m = i
		const n = h.Planter

if n and n ~= "Planter" then
			m = { [n ] = i[n] }
		end

const o = ah.GetAvailable(m)
		const p = if h.Field then { h.Field } else ad.AllFields

l = "Tokens"
		j, k = ah.FindBest(o, p)
	elseif h.Type == "Planter Nectar" and h.NectarType then
		l = h.NectarType
		j, k = f(h, ah.GetAvailable(i))
	end

return j, k, l
end

const function h(i)
for j, k in i do
		for l = 1, if k.Type == "Planter Nectar" then 3 else 1 do
			if not ak.CanPlant() then
				return true
			end

const m, n, o = g(k, ac.quest_allowed_planters)
			if not m or not n then
				break
			end

if not ak.Plant(m, n, `{k.Title}: {o}`) then
				return false
			end

ai[m] = n
			ah.SaveState()
		end
	end

return true
end

return {
	IsForQuests = c,
	Harvest = d,
	Plant = h,
}
end a.cd=function()local ab=a.cache.cd if not ab then ab={c=aa()}a.cache.cd=ab end return ab.c end end do local function aa()a.b()

const ac = a.b3()
.FormatTime

const ad = a.i()const ae = ad.State
const af = ad.Values

const ag = a.d()
.PlanterTypes
const ah = a.q()
const ai = a.b8().State
const aj = a.ca()

const ak = a.M()
const al = a.cd()

const function am(an)
const ao = ae.planters_method

if ao == "Nectar" then
		return aj.GetConfig"planters_nectar_"
elseif ao == "Manual" then
		const b = aj.GetName(an)

for c = 1, 3 do
			const d = `planters_manual_planter{c}_`
			if af[d .. "harvest"] and af[d .. "planter"] == b then
				return aj.GetConfig(d)
			end
		end
	end

return nil
end

const function an(ao)
if not ae.planters_enabled then
		return nil
	end

if
		ae.quest_enabled
		and ae.quest_planters
		and al.IsForQuests(ao, ak.State.Planters)
	then
		return nil
	end

if ae.planters_method == "Cycles" then
		const b, c = ai.Cycle, ai.CycleStarted
		if not b or not c then
			return nil
		end

const d = aj.GetConfig(`planters_cycles_cycle{b}_`)
		if not d.AfterTime or d.IgnoreSmoking and aj.IsSmoking(ao) then
			return nil
		end

return math.max(d.Hours * 3600 - (os.time() - c), 0)
	end

const b = am(ao)
	const c = ag[ao.Type]

if not b or not b.AfterTime or not c then
		return nil
	end

if b.IgnoreSmoking and aj.IsSmoking(ao) then
		return nil
	end

if aj.CanHarvest(ao, b) and aj.IsGrown(ao, b) then
		return nil
	end

const d = aj.FullyGrownOnly[ao.Type] == true
	local e = if d then c.MaxGrowth else math.min(b.Hours * 3600, c.MaxGrowth)

if b.AtPercentage and not d then
		e = math.min(e, c.MaxGrowth * b.Percentage / 100)
	end

return math.max(e - ao.GrowthPercent * c.MaxGrowth, 0)
end

const function ao(b)
const c = an(b)

if c then
		return `{ac(c)} left`
	end

const d = math.floor(b.GrowthPercent * 1000) / 10
	return `{string.format("%.1f", d)}%`
end

const function b(c)
const d = aj.GetName(c)
	const e = ah.Find(c.Pos) or "Unknown Field"
	return `{d}: {ao(c)} ({e})`
end

return {
	GetTimer = ao,
	GetText = b,
}
end a.ce=function()local ab=a.cache.ce if not ab then ab={c=aa()}a.cache.ce=ab end return ab.c end end do local function aa()
const ab = a.m()
const ac = a.i().GetUpdateEvent

const ad = a.d()
.GetPlanters
const ae = a.ce().GetText

const af = {
	ac"planter_timer1",
	ac"planter_timer2",
	ac"planter_timer3",
}

ab.Add("planter_timers", function()
	while true do
		const ag = ad()

for ah, ai in af do
			const aj = ag[ah]
			ai(if aj then ae(aj) else `Planter {ah}: 0?`)
		end

task.wait(1)
	end
end)
return nil
end a.cf=function()local ab=a.cache.cf if not ab then ab={c=aa()}a.cache.cf=ab end return ab.c end end do local function aa()const ab= {
	Comforting = "<:Comforting:1281650571295719465>",
	Motivating = "<:Motivating:1281650572386107473>",
	Satisfying = "<:Satisfying:1281650573606781039>",
	Refreshing = "<:Refreshing:1281650568460242985>",
	Invigorating = "<:Invigorating:1281650569735442462>",
}

const ac= {
	["Paper Planter"] = "<:Paper:1304867679072555012>",
	["Ticket Planter"] = "<:Ticket:1277726200524963996>",
	["Sticker Planter"] = "<:Sticker:1277726199069540353>",
	["Festive Planter"] = "<:Festive:1301689282469171272>",
	["Plastic Planter"] = "<:Plastic:1276233244626522176>",
	["Candy Planter"] = "<:Candy:1276233242848133203>",
	["Red Clay Planter"] = "<:RedClay:1276233241229131927>",
	["Blue Clay Planter"] = "<:BlueClay:1276233239769387090>",
	["Tacky Planter"] = "<:Tacky:1276233237815103518>",
	["Pesticide Planter"] = "<:Pesticide:1276233235676008500>",
	["Petal Planter"] = "<:Petal:1276233230927794216>",
	["Heat-Treated Planter"] = "<:HeatTreated:1276233234224517282>",
	["Hydroponic Planter"] = "<:Hydroponic:1276233232794255463>",
	["The Planter Of Plenty"] = "<:ThePlanterOfPlenty:1276233229178896386>",
}

const ad= {
	["Bamboo Field"] = "<:Bamboo:1291117918691528704>",
	["Blue Flower Field"] = "<:BlueFlower:1291117953722486835>",
	["Cactus Field"] = "<:Cactus:1291117876631175221>",
	["Clover Field"] = "<:Clover:1291117828887285902>",
	["Coconut Field"] = "<:Coconut:1291117831596806296>",
	["Dandelion Field"] = "<:Dandelion:1291117956574478336>",
	["Mountain Top Field"] = "<:MountainTop:1291117830389108768>",
	["Mushroom Field"] = "<:Mushroom:1291117955387494400>",
	["Pepper Patch"] = "<:PepperPatch:1291117871178715318>",
	["Pine Tree Forest"] = "<:PineTreeForest:1291117872419962981>",
	["Pineapple Patch"] = "<:Pineapple:1291117915721957437>",
	["Pumpkin Patch"] = "<:PumpkinPatch:1291117875117031467>",
	["Rose Field"] = "<:Rose:1291117873724522546>",
	["Spider Field"] = "<:Spider:1291117919920722083>",
	["Strawberry Field"] = "<:Strawberry:1291117952434966580>",
	["Stump Field"] = "<:Stump:1291117917261266985>",
	["Sunflower Field"] = "<:Sunflower:1291117957660807300>",
}

const ae = {
	"<:RedDrive:1324186975573508126>",
	"<:WhiteDrive:1324187006598905876>",
	"<:BlueDrive:1324186900382351421>",
	"<:GlitchedDrive:1324186946313912381>",
}

const af= {
	["Autumn Sunhat"] = "<:AutumnSunhat:1348657007359561768>",
	Bandage = "<:Bandage:1348657008995471523>",
	["Bang Snap"] = "<:BangSnap:1348657010756816966>",
	["Bead Lizard"] = "<:BeadLizard:1348657012212502528>",
	Beret = "<:Beret:1348657013613396048>",
	["Bottle Cap"] = "<:BottleCap:1348657048434249818>",
	["Camo Bandana"] = "<:CamoBandana:1348657049910906920>",
	["Camphor Lip Balm"] = "<:CamphorLipBalm:1348657051542224916>",
	["Candy Ring"] = "<:CandyRing:1348657052917960756>",
	["Charm Bracelet"] = "<:CharmBracelet:1348657054402875523>",
	["Demon Talisman"] = "<:DemonTalisman:1348657121482248282>",
	Kazoo = "<:Kazoo:1348657122895859734>",
	Paperclip = "<:Paperclip:1348657124795875388>",
	["Pink Eraser"] = "<:PinkEraser:1348657127152943195>",
	["Rose Headband"] = "<:RoseHeadband:1348657128839188511>",
	["Smiley Sticker"] = "<:SmileySticker:1348657156324593728>",
	Sweatband = "<:Sweatband:1349055477534691420>",
	Thimble = "<:Thimble:1348657158639583352>",
	Thumbtack = "<:Thumbtack:1348657159835222037>",
	Whistle = "<:Whistle:1348657161697497200>",
}

return {
	Nectars = ab,
	Planters = ac,
	Fields = ad,
	Drives = ae,
	Beequips = af,
	PolarPower = "<:PolarPower:1290695100439072798>",
}
end a.cg=function()local ab=a.cache.cg if not ab then ab={c=aa()}a.cache.cg=ab end return ab.c end end do local function aa()
const ab = a.b2()

const ac= {
Treat="Treats",
	["Sunflower Seed"] = "Treats",
Strawberry="Treats",
Pineapple="Treats",
Blueberry="Treats",
Bitterberry="Treats",
Neonberry="Treats",
	["Moon Charm"] = "Treats",

["Gingerbread Bear"] = "Rares",
	["Tropical Drink"] = "Rares",
	["Marshmallow Bee"] = "Rares",
	["Super Smoothie"] = "Rares",
	["Purple Potion"] = "Rares",
	["Loaded Dice"] = "Rares",
	["Blue Extract"] = "Rares",
	["Red Extract"] = "Rares",
	["Atomic Treat"] = "Rares",
	["Star Treat"] = "Rares",
	["Magic Bean"] = "Rares",
Enzymes="Rares",
Glitter="Rares",
Glue="Rares",
Oil="Rares",

["Soft Wax"] = "Waxes",
	["Hard Wax"] = "Waxes",
	["Caustic Wax"] = "Waxes",
	["Debug Wax"] = "Waxes",
	["Swirled Wax"] = "Waxes",
Turpentine="Waxes",
}

const ad = {
	"Eggs",
	"Treats",
	"Waxes",
	"Rares",
	"Others",
}

const function ae(af)
const ag = ac[af]
	if ag then
		return ag
	end

if
		string.find(af, "Egg", 1, true)
		or string.find(af, "Jelly", 1, true) and not string.find(af, "Bean", 1, true)
	then
		return "Eggs"
	end

return "Others"
end

return function()
const af = ab.State.Inventory
	const ag = ab.GetInventory()

const ah= {}
	const ai= {}

const function aj(ak, al)
		if al == 0 then
			return
		end

const am = ae(ak)
		const an = ah[am] or {}
		ah[am] = an
		table.insert(an, `{ak}: {al}`)
	end

for ak, al in ag do
		aj(ak, al - (af[ak] or 0))
	end

for ak, al in af do
		if not ag[ak] then
			aj(ak, -al)
		end
	end

for ak, al in ad do
		const am = ah[al]

if am then
			table.sort(am)
			table.insert(ai, `{al}:\n{table.concat(am, "\n")}`)
		end
	end

return if #ai > 0 then table.concat(ai, "\n\n") else nil
end
end a.ch=function()local ab=a.cache.ch if not ab then ab={c=aa()}a.cache.ch=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State

const ad = a.a()
.LocalPlayer
const ae = a.d()

const af = a.b3()
const ag = af.FormatNum
const ah = af.FormatTime

const ai = a.cg()
const aj = a.a2()

const ak = a.bg()
const al = a.ad()
.GetHoneyImage

const am = a.b2()
.State
const an = a.ch()

const ao = a.q().Find
const b = a.b8()const c = a.ca()
.GetName
const d = a.ce().GetTimer

const e = 3800

const f = 1000

const function g()	const h= {}

for i, j in aj do
		const k = b.GetNectarHours(j)
		if k > 0 then
			table.insert(h, `{ai.Nectars[j] or j} {ah(k * 3600)}`)
		end
	end

return if #h > 0 then table.concat(h, "\n") else nil
end

const function h()	const i= {}

for j, k in ae.GetPlanters() do

const l = ao(k.Pos)
		if not l then continue end

const m = if ac.planters_method == "Nectar" then b.GetNectar(l) else nil
		const n = if m then ai.Nectars[m] or "" else ""

const o = c(k)
		const p = ai.Planters[o] or ` {o}`

const q = ai.Fields[l] or `{l} `
		table.insert(i, `{q}{n}{p} {d(k)}`)
	end

return if #i > 0 then table.concat(i, "\n") else nil
end

const function i(j, k)	const l = j:FindFirstChild(k, true)
	const m = if l then l:FindFirstChild"TextLabel"else nil
	return if m and m:IsA"TextLabel"then m.Text else nil
end

const function j()
const k = ad.SpawnPos.Value.Position.X

for l, m in workspace.Balloons.HiveBalloons:GetChildren() do
		const n = m:FindFirstChild"BalloonRoot"
const o = m:FindFirstChild"BalloonBody"

if n and o and n:IsA"BasePart"and math.abs(n.Position.X - k) < 1 then
			const p = string.gsub(i(o, "Bar") or "", ",", "")
			const q = string.match(i(o, "BlessingBar") or "", "%d+")
			return tonumber(p) or 0, if q then tonumber(q) else nil
		end
	end

return 0, nil
end

const function k()
const l= {}
	const m, n = j()

if m > 0 then
		const o = if n then ` (x{n})` else ""
		table.insert(l, `Balloon Pollen: {ag(m)}{o}`)
	end

const o, p = ae.GetBuffInfo"Balloon Blessing"
if p then
		const q = if o then math.max(3600 - (workspace:GetServerTimeNow() - o), 0) else nil
		const r = if q then ` ({ah(q)})` else ""
		table.insert(l, `Balloon Blessing: x{p + 1}{r}`)
	end

return if #l > 0 then table.concat(l, "\n") else nil
end

const function l()
const m = ae.Cache().MiscInfo
	const n = if m then m.DBDrives else nil

if not n then
		return nil
	end

const o= {}
	for p, q in ai.Drives do
		table.insert(o, `{q} x{math.min(n.Counts[p] or 0, 500)}`)
	end

return table.concat(o, "\n")
end

const function m(n)

return false
end

const function n()
if ac.webhook_snail_fighting and not m"Stump Snail"then
		return nil
	end

const o = ae.Cache().MonsterHPs
	const p = if o then o["Stump Snail"] else nil
	return if p then ag(p) else nil
end

const function o()
local p = ae.Cache().Totals.Kills["Commando Chick"] or 0
	if p < 2 then
		return 3
	end

local q = 3
	local r = 1

while p >= r do
		p -= r
		q += 1
		r += 0.75
	end

return math.min(q, 25)
end

const function p()
if ac.webhook_commando_fighting and not m"Commando Chick"then
		return nil
	end

const q = ae.Cache().MonsterHPs
	const r = if q then q["Commando Chick"] else nil
	const s = if r then `\nHealth: {ag(r)}` else ""
	return `Level: {o()}{s}`
end

const function q()
const r= {}

for s = 1, 6 do
		const t = ae.CyclingShop[`Dapper Bundle {s}` ]
		if not t then
			continue
		end

if s == 1 then
			table.insert(r, `Resets <t:{math.floor(t.NextUpdate)}:R>`)
		end

const u = ai.Beequips[t.DisplayName]
		const v = math.round(t.Packs[1].Quality * 50) / 10
		table.insert(r, `{if u then `{u} ` else ""}{t.DisplayName} - {v} potential`)
	end

return if #r > 0 then table.concat(r, "\n") else nil
end

const function r(s, t)
const u= {}
	local v

for w, x in string.split(s, "\n") do
		if not v then
			v = x
		elseif #v + #x + 1 > t then
			table.insert(u, v)
			v = x
		else
			v = `{v}\n{x}`
		end
	end

if v then
		table.insert(u, v)
	end
	return u
end

return function(s)
	if not ak.CanSend() then
		return
	end

const t = math.max(os.clock() - am.Start, 1)
	const u= {}

const function v(w, x)
		if x then
			table.insert(u, { name = w, value = x, inline = true })
		end
	end

v("Honey Per Hour:", ag(am.Honey / t * 3600))
	v("Session Honey:", ag(am.Honey))
	v("Uptime:", ah(t))

v("Nectars:", if ac.webhook_nectars then g() else nil)
	v("Planters:", if ac.webhook_planters then h() else nil)
	v("Balloon:", if ac.webhook_balloon then k() else nil)
	v("Drives:", if ac.webhook_drives then l() else nil)
	v("Stump Snail:", if ac.webhook_snail then n() else nil)
	v("Commando Chick:", if ac.webhook_commando then p() else nil)
	v("Dapper Shop:", if ac.webhook_dappershop then q() else nil)

if #u == 5 or #u == 8 then
		v(utf8.char(8203), utf8.char(8203))
	end

const w = if ac.webhook_items then an() else nil
	const x = w ~= nil and #w <= f

if w and x then
		table.insert(u, {
			name = "Items:",
			value = `\`\`\`{w}\`\`\``,
			inline = false,
		})
	end

const y = if s then "Webhook Test" else "Honey Update"
	const z = ak.CreateEmbed(`{y} - {identifyexecutor()}`)
	z.fields = u

const A = ad.CoreStats
	const B = ad.PlayerGui.ScreenGui.MeterHUD

const C = al{
		honey = math.floor(A.Honey.Value),
		pollen = math.floor(A.Pollen.Value),
		backpack = math.floor(A.Capacity.Value),
		honeypersec = B.HoneyMeter.Bar.PerSecLabel.Text,
		pollenpersec = B.PollenMeter.Bar.PerSecLabel.Text,
	}

local D = false
	if C then
		z.image = { url = "attachment://image.png" }
		D = ak.Post({ z }, C)
		z.image = nil
	end

if not D and not ak.Post{ z }then
		return
	end

if w and not x then
		for E, F in r(w, e) do
			ak.SendEmbed("Items", `\`\`\`{F}\`\`\``)
		end
	end
end
end a.ci=function()local ab=a.cache.ci if not ab then ab={c=aa()}a.cache.ci=ab end return ab.c end end do local function aa()a.b()

const ac = a.d()

const ad = a.bg()
const ae = a.cg()

const af= {
	["Black Bear"] = true,
	["Mother Bear"] = true,
	["Panda Bear"] = true,
	["Science Bear"] = true,
	["Dapper Bear"] = true,
	["Spirit Bear"] = true,
}

const function ag(ah)
const ai = ah.DisplayName
	return if type(ai) == "string" then ai else ah.Name
end

const function ah(ai, aj)
if af[ai] then
		for ak, al in ac.NPCData[ai ].Events do
			if al.Type == "Single Quest" and al.Quest == aj then
				return ak
			end
		end
	end

return nil
end

const function ai(aj, ak, al)

local am = ""

if ak == "Polar Bear" then
		local an, ao = ac.GetBuffInfo"Polar Power"
if not ao then
			an, ao = ac.GetBuffInfo("Polar Power", true)
		end

am = `Polar Power: {ao or 0} {ae.PolarPower}\n`
	elseif al then
		const an = string.gsub(ak, "Bear 2", "Bear")
		am = `Total {an} Quests: {al}\n`
	end

ad.SendEmbed(aj, `{am}Timestamp: <t:{os.time()}:R>`)
end

const aj= {}
const ak= {}

const function al(am)
	const an = ac.Cache()

for ao, b in an.Quests.Completed do

if aj[b] then continue end
		aj[b] = true

if not am then
			continue
		end

const c = ac.QuestData[b]
		const d = if c then c.NPC else nil

if c and d and not c.Hidden and not c.Pool then
			ai(`{d}: {ag(c)}`, d, ah(d, b))
		end
	end

for ao, b in an.Totals.QuestPoolCounts or {} do
		const c = b > (ak[ao] or 0)
		ak[ao] = b

if am and c then
			const d = an.Quests.PoolLastQuests[ao]
			const e = if d then ac.QuestData[d] else nil

const f = if e then ag(e) else ao
			ai(f, ao, b)
		end
	end
end

return function()
	al(false)

while true do
		task.wait(1)
		al(ad.CanSend())
	end
end
end a.cj=function()local ab=a.cache.cj if not ab then ab={c=aa()}a.cache.cj=ab end return ab.c end end do local function aa()a.b()

const ac = a.e()
const ad = a.i().State
const ae = a.bg()

const af = a.d()
const ag = af.Events
const ah = af.BeequipTypes
const ai = af.StickerModule

const aj = af.SecureCall
const ak = a.a()
.ReplicatedStorage.Stickers.StickerTypes

const al = 8192
const am = 1
const an= {}

const function ao(b)
const c = b.File
if not c then
		return nil
	end

const d = math.round(c.Q * 50) / 10
	return `{ah[c.T].DisplayName} - {d} potential`
end

const function b(c)
const d = (c.File or c.LastGivenFile)
if not d then
		return nil
	end

const e = (aj(ai.GetByID, ak, d[1] % al) )
return if e then `+{c.Amount or 1} {aj(ai.DisplayName, ak, e.Name)}` else nil
end

const function c(d, e)
	const f = an[d]
	if f then
		table.insert(f, e)
		return
	end

const g = { e }
	an[d] = g

task.delay(am, function()
		an[d] = nil
		const h = `Collected {d}{if #g > 1 then "s" else ""}`
		ae.SendEmbed(h, `{table.concat(g, "\n")}\nTimestamp: <t:{os.time()}:R>`)
	end)
end

const function d(e, f)
	if e ~= "Give" or not ae.CanSend() then
		return
	end

const g = f.Category or f.C
	local h

if g == "Beequip" and ad.webhook_beequips then
		h = ao(f)
	elseif g == "Sticker" and ad.webhook_stickers then
		h = b(f)
	end

if g and h then
		c(g, h)
	end
end

return function()
	const e = ad.webhook and (ad.webhook_beequips or ad.webhook_stickers)

if not e then
		ac.Disconnect"item_packs"
elseif not ac.Get"item_packs"then
		ac.Add("item_packs", ag.ServerItemPackEvent.OnClientEvent:Connect(d))
	end
end
end a.ck=function()local ab=a.cache.ck if not ab then ab={c=aa()}a.cache.ck=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.m()

const ad = a.i()
const ae = ad.State
const af = ad.OnChange

const ag = a.ci()
const ah = a.cj()
const ai = a.ck()

const function aj(ak)
	ac.Cancel"webhook"

if ae.webhook then
		ac.Add("webhook", function()
			task.wait(ak)

while true do
				ag()
				task.wait(ae.webhook_interval * 60)
			end
		end)
	end
end

const function ak()
	ai()
	const al = ae.webhook and ae.webhook_quest_done

if not al then
		ac.Cancel"webhook_quests"
return
	end

if not ac.Get"webhook_quests"then
		ac.Add("webhook_quests", ah)
	end
end

af("webhook", function()
	aj(4)
	ak()
end)

af("webhook_interval", function()
	aj(ae.webhook_interval * 60)
end)

af("webhook_beequips", ai)
af("webhook_stickers", ai)
af("webhook_quest_done", ak)

af("webhook_test", function()
	if ae.webhook_url == "" then
		const al = ab.Notify
al("Webhook", "请先填写 Webhook 地址", { Type = "error" })
		return
	end

ac.Add("webhook_test", function()
		ag(true)
	end)
end)

aj(4)
ak()
return nil
end a.cl=function()local ab=a.cache.cl if not ab then ab={c=aa()}a.cache.cl=ab end return ab.c end end do local function aa()a.b()

const ac = a.a()
.LocalPlayer
const ad = a.d()
.Events

const ae = a.i()const af = ae.State

const function ag(ah)
	if not ah then
		return
	end

const ai = ac.Honeycomb.Value
	const aj = workspace:FindFirstChild"Collectibles"	const ak = workspace.Particles
	const al = workspace.Planters
	const am = workspace.Sprouts
	const an = workspace.Toys

for ao, b in workspace:GetDescendants() do
		if b:IsA"BasePart"then
			if b.CollisionGroup == "BoostBallBarrier" then
				b:Destroy()
			else
				b.Material = Enum.Material.Plastic
				b.Reflectance = 0
			end
		elseif
			(b:IsA"Decal"or b:IsA"Texture")
			and b.Texture ~= "rbxassetid://3581259086"
			and not b:IsDescendantOf(an)
			and (not ai or not b:IsDescendantOf(ai))
			and (not aj or not b:IsDescendantOf(aj))
			and not b:IsDescendantOf(ak)
		then
			b:Destroy()
		elseif
			b.ClassName == "ParticleEmitter"
			and b.Name ~= "PuffshroomSpores"
			and not b:IsDescendantOf(ak)
			and not b:IsDescendantOf(al)
			and not b:IsDescendantOf(am)
		then
			b:Destroy()
		end
	end
end

const function ah(ai)
	if not ai then
		return
	end

for aj, ak in getconnections(ad.LocalAmuletEvent.OnClientEvent) do
		ak:Disable()
	end

for aj, ak in
		{
			"Amulets",
			"Shell Amulets",
			"Stickbug Amulets",
			"BallArrowFolder",
			"BoostBalls",
			"Campsite",
			"ClassicMinigame",
			"Cubs",
			"Faces",
			"FieldDecos",
			"Frame",
			"Frogs",
			"Goo",
			"Paths",
			"Invisible Walls",
			"Leaderboards",
			"Territories",
			"TheGamesEvent",
			"TheGames_WideBanners",
			"Bee Bear Hive",
			"Noob Bear",
			"OnettNPC",
			"Pro Bear",
			"Top Bear",
			"BuckoAtHQ",
			"RileyAtHQ",
			"Honey",
			"Lion",
		}
	do
		const al = workspace:FindFirstChild(ak)
		if al then
			al:Destroy()
		end
	end

const aj = workspace:FindFirstChild"Map"
const ak = if aj then aj:FindFirstChild"Fences"else nil

if ak then
		ak:Destroy()
	end

const al = workspace:FindFirstChild"HiveDeco"
const am = if al then al:FindFirstChild"HiveModels"else nil

if am then
		am:Destroy()
	end

const an = workspace:FindFirstChild"HivePlatforms"
if an then
		for ao, b in an:GetChildren() do
			for c, d in b:GetChildren() do
				if d.Name == "Platform" and d:IsA"Part"then
					d.CanCollide = false
				elseif d.Name ~= "Hive" and d.Name ~= "PlayerRef" then
					d:Destroy()
				end
			end
		end
	end

const ao = workspace:FindFirstChild"Decorations"
if ao then
		const b = ao:FindFirstChild"Misc"
if b then
			for c, d in b:GetChildren() do
				if
					string.find(d.Name, "Blue Flower", 1, true)
					or d.Name == "Bamboo"
					or d.Name == "Bush"
					or d.Name == "Mushroom"
				then
					d:Destroy()
				end
			end
		end

for c, d in
			{
				"35ZoneCave",
				"BubbleWandChimney",
				"TreatBooth",
				"Coconut Field",
				"Pepper Patch",
				"Pine Tree",
				"SpiderCave",
				"Petal Shop",
				"JumpGames",
				"PEggMaze",
			}
		do
			const e = ao:FindFirstChild(d)
			if e then
				e:Destroy()
			end
		end

for c, d in ao:GetChildren() do
			const e = d.Name
			if
				e == "ShopWord"
				or string.find(e, "Dandelion", 1, true)
				or string.find(e, "Clover", 1, true)
				or string.find(e, "Rose", 1, true)
				or string.find(e, "Sign", 1, true)
				or string.find(e, "Glider", 1, true)
			then
				d:Destroy()
			end
		end
	end

for b, c in workspace:GetChildren() do
		if c:IsA"Part"and c.CollisionGroup == "BoostBallBarrier" then
			c:Destroy()
		end
	end
end

ae.OnChange("hide_textures", ag)
ag(af.hide_textures)

ae.OnChange("hide_decorations", ah)
ah(af.hide_decorations)
return nil
end a.cm=function()local ab=a.cache.cm if not ab then ab={c=aa()}a.cache.cm=ab end return ab.c end end do local function aa()
const ab = a.ai()
ab()
return nil
end a.cn=function()local ab=a.cache.cn if not ab then ab={c=aa()}a.cache.cn=ab end return ab.c end end do local function aa()

return nil
end a.co=function()local ab=a.cache.co if not ab then ab={c=aa()}a.cache.co=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().Values

const ad = a.f()
const ae = ad.Context

const af = a.a()
const ag = af.WaitWhile
const ah = game:GetService"ReplicatedStorage"
const ai = ah.Gui.MemoryMatchGui.MemoryMatchGuiTile

const aj = a.d()
const ak = a.c()

task.spawn(function()
	const al = require(ah.MemoryMatchManager)
	setthreadidentity(2)
	al.InitListeners()
end)

const al = {
	Basic = "记忆配对",
	BadgeGuild = "超级记忆配对",
	Night = "夜间记忆配对",
	["35Zone"] = "极限记忆配对",
	Winter = "冬季记忆配对",
}

const am = 3
const an = 10

const function ao(b)
local c = 0
	for d in b do
		c += 1
	end
	return c
end

const function b(c)
const d = c.Grid.SlotArray
	const e = c.MatchedTiles
	const f = c.RevealedTiles

const g = ac[`memorymatch_bl_{c.GameType.Name}`]
local _=type(g) == "table"

const h = c.LastSelectedIndex
	if h and not e[h] then
		const i = f[h]

if i and not g[i] then
			for j, k in d do
				if j ~= h and not e[j] and f[j] == i and k.Tile.Flipped then
					return { k }
				end
			end
		end
	end

for i, j in d do
		if e[i] then
			continue
		end

const k = f[i]
		if not k or g[k] then
			continue
		end

for l, m in d do
			if i == l or e[l] then
				continue
			end

const n = f[l]
			if not n then
				continue
			end

if k == n then
				const o = (table.create(2) )

if j.Tile.Flipped then
					table.insert(o, j)
				end

if m.Tile.Flipped then
					table.insert(o, m)
				end

if #o > 0 then
					return o
				end
			end
		end
	end

return nil
end

const function c(
	d,
	e
)
const f = d.Tile.Button
	if not f:IsA"ImageButton"then
		const g = ad.Console
g.Error"无效的格子按钮"
return "error"
	end

const g = e.Grid
	const h = e.Chances
	const i = e.LastSelectedIndex
	const j = e.RevealedTiles[d.Index]

const k = getconnections(f.Activated)
	for l, m in k do
		const n = m.Function
		if n then
			ak(n, ai)
		end
	end

const l = ag(function()
		return not ae.Cancelled
			and (not g.InputActive or e.WaitingForResponse)
			and not e.Finished
			and g.Alive
	end, 4)

if ae.Cancelled then
		return "cancelled"
	end

if
		not l
		or e.Chances == h
			and e.LastSelectedIndex == i
			and e.RevealedTiles[d.Index] == j
			and not e.Finished
			and g.Alive
	then
		return "stalled"
	end

task.wait(0.15)
	return "ok"
end

return function()
const d = ad.Console
const e = (debug.getupvalue(aj.MemoryMatchManager, 2) )
const f = if e then e.Grid else nil

if not e or not f then
		d.Error"未找到进行中的记忆配对游戏"
return false
	end

d.Status(true, `正在{al[e.GameType.Name]}：剩余 {e.Chances} 次机会`)

const g = ag(function()
		return not ae.Cancelled
			and (not f.InputActive or e.WaitingForResponse)
			and not e.Finished
			and f.Alive
	end, 4)

if ae.Cancelled or not g or e.Finished or not f.Alive then
		if not ae.Cancelled and not g then
			d.Error"记忆配对等待输入超时"
end
		return false
	end

const h = e.NumTiles
	const i = f.SlotArray
	local j = 0

local k = e.Chances
	local l = ao(e.MatchedTiles)
	local m = ao(e.RevealedTiles)
	local n = os.clock()

const function o()
const p = e.Chances
		const q = ao(e.MatchedTiles)
		const r = ao(e.RevealedTiles)

if p ~= k or q ~= l or r ~= m then
			k, l, m = p, q, r
			n = os.clock()
			return false
		end

if os.clock() - n >= an then
			d.Error"记忆配对长时间无进展"
return true
		end

return false
	end

while not ae.Cancelled and e.Chances > 0 and f.Alive and not e.Finished do
		if o() then
			return false
		end

d.Status(true, `正在{al[e.GameType.Name]}：剩余 {e.Chances} 次机会`)
		const p = b(e)

if p then
			for q, r in p do
				const s = c(r, e)

if s == "cancelled" or s == "error" then
					return false
				end

if o() then
					return false
				end

if s == "stalled" then
					j += 1
					if j >= am then
						d.Error"记忆配对陷入停滞"
return false
					end
					break
				end

j = 0
			end
		else
			const q = e.MatchedTiles
			const r = e.RevealedTiles
			const s = (table.create(h) )

for t = 1, h do
				if not q[t] and not r[t] then
					table.insert(s, t)
				end
			end

if #s == 0 then
				for t = 1, h do
					if not q[t] and i[t].Tile.Flipped then
						table.insert(s, t)
					end
				end
			end

if #s == 0 then
				if ao(q) == h then
					break
				end

task.wait(0.15)
				continue
			end

const t = s[math.random(#s)]
			const u = c(i[t], e)

if u == "cancelled" or u == "error" then
				return false
			end

if o() then
				return false
			end

if u == "stalled" then
				j += 1
				if j >= am then
					d.Error"记忆配对陷入停滞"
return false
				end
			else
				j = 0
			end
		end
	end

if ae.Cancelled then
		return false
	end

const p = {}
	const q = table.create(#e.MatchedTiles / 2)

for r in e.MatchedTiles do
		const s = e.RevealedTiles[r]
		p[s] = true
	end

for r in p do
		table.insert(q, r)
	end

d.Status(true, `{al[e.GameType.Name]}奖励：{table.concat(q, ", ")}`)
	return true
end
end a.cp=function()local ab=a.cache.cp if not ab then ab={c=aa()}a.cache.cp=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.M()

const ad = a.f()
const ae = ad.Context

const af = a.a()
const ag = af.LocalPlayer

const ah = a.cp()
const ai = ag.PlayerGui.ScreenGui.MinigameLayer

const aj = ag.PlayerGui.ScreenGui.NPC
const ak = a.g().Run

const al = 15
local am, an = 0, 0

ab.Add("menus", function(ao)

if aj.Visible then
		if os.clock() >= am then
			ac.Reset()
			const b = ak()

if ae.Cancelled then
				return false
			end

task.wait(0.25)
			if not b then
				am = os.clock() + al
			end
		end
	else
		am = 0
	end

if ai.Visible then
		local b = false

for c, d in ai:GetChildren() do
			if not d:IsA"ImageLabel"then
				continue
			end

const e = d:FindFirstChild"GuiGrid"
const f = d:FindFirstChild"ChancesFrame"
const g = if f then f:FindFirstChild"CountLabel"else nil

if
				e
				and g
				and d.Position.Y.Scale ~= 1
				and g:IsA"TextLabel"
and g.Text ~= "0"
			then
				for h, i in e:GetChildren() do
					if i:FindFirstChild"MemoryMatchGuiSlot"then
						b = true

if os.clock() >= an then
							const j = ah()

if not j then
								if not ae.Cancelled then
									an = os.clock() + al
								end
								break
							end

return false
						end
					end
				end
			end
		end

if not b then
			an = 0
		end
	else
		an = 0
	end

return true
end)

ab.EnabledTasks.menus = true
return nil
end a.cq=function()local ab=a.cache.cq if not ab then ab={c=aa()}a.cache.cq=ab end return ab.c end end do local function aa()
return nil
end a.cr=function()local ab=a.cache.cr if not ab then ab={c=aa()}a.cache.cr=ab end return ab.c end end do local function aa()
return nil
end a.cs=function()local ab=a.cache.cs if not ab then ab={c=aa()}a.cache.cs=ab end return ab.c end end do local function aa()
return nil
end a.ct=function()local ab=a.cache.ct if not ab then ab={c=aa()}a.cache.ct=ab end return ab.c end end do local function aa()
return nil
end a.cu=function()local ab=a.cache.cu if not ab then ab={c=aa()}a.cache.cu=ab end return ab.c end end do local function aa()
return nil
end a.cv=function()local ab=a.cache.cv if not ab then ab={c=aa()}a.cache.cv=ab end return ab.c end end do local function aa()
return nil
end a.cw=function()local ab=a.cache.cw if not ab then ab={c=aa()}a.cache.cw=ab end return ab.c end end do local function aa()
return nil
end a.cx=function()local ab=a.cache.cx if not ab then ab={c=aa()}a.cache.cx=ab end return ab.c end end do local function aa()
return nil
end a.cy=function()local ab=a.cache.cy if not ab then ab={c=aa()}a.cache.cy=ab end return ab.c end end do local function aa()
return nil
end a.cz=function()local ab=a.cache.cz if not ab then ab={c=aa()}a.cache.cz=ab end return ab.c end end do local function aa()
return nil
end a.cA=function()local ab=a.cache.cA if not ab then ab={c=aa()}a.cache.cA=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()

const ad = a.i().State

const ae = a.f()
const af = ae.Context

const ag = a.F().Items
const ah = ag.Sprout

const ai = a.a()
const aj = ai.Lighting
const ak = ai.RunService
const al = ai.WaitWhile

const am = a.d()
const an = am.Cache

const ao = a.q()
const b = ao.Find
const c = ao.Set

const d = a.bR()
const e = a.bQ().Pathfind

const f = a.b9().Farm
const g = a.N()
const h = a.i()

local i = 0
local j

const function k()
	const l = h.GetUpdateEvent"sprouts_left"
if l then
		l(`剩余数量：{i}`)
	end
end

h.OnChange("sprouts_amount", function(l)
	if type(l) == "number" and l >= 0 and l % 1 == 0 then
		i = l
		k()

if l > 0 and ad.sprouts_plant then
			ac.EnabledTasks.sprouts = true
		end
	end
end)

const function l(m)
for n, o in ah do
		if o.Field == m then
			return n, o
		end
	end
	return nil, nil
end

const function m()
if not ad.sprouts_plant or i <= 0 or not g(ad.field) then
		return false
	end

if (an().Eggs.MagicBean or 0) <= 0 then
		return false
	end

const n = ad.sprouts_plant_day
	const o = ad.sprouts_plant_night
	const p = aj.ClockTime < 19 and aj.ClockTime > 5

return not n and not o
		or o and not p
		or n and p
end

const function n(o, p)
c(p.Field, true)

while o.Parent and ak.Heartbeat:Wait() and not af.Cancelled do
		f()
	end

if af.Cancelled then
		return false
	end

ag.SproutLooting = true
	af.Priority = 0

const q = ag.Field[p.Field]
const r = o ~= j or ad.sprouts_collect

local s = os.clock()
	local t, u

const v= {
		NoFarm = true,
	}

while os.clock() - s < 20 and ak.Heartbeat:Wait() do
		if ae.Humanoid.Health == 0 then
			task.wait(1)
			af.Cancelled = nil
			s = os.clock()
			continue
		end

if af.Cancelled then
			break
		end

if r then
			const w = next(q.Sticker) ~= nil or next(q.ItemToken) ~= nil
			v.SkipFlower = w

v.LootOnly = w
			v.IgnorePrioBuff = w
			v.IgnoreTokenLink = w

if w then
				t = os.clock()
			elseif t and os.clock() - t > 2 then
				break
			end

f(v)

if af.Cancelled then
				continue
			end
		end

if u then
			const w, x = l(p.Field)
			if w and x then
				ag.SproutLooting = nil
				ag.SproutCurrent = w
				j = w

const y = ae.Console
y.Status(nil, "采集", x.RarityName, "幼苗，田地：", x.Field)
				return n(w, x)
			end
		elseif ad.field ~= p.Field or l(p.Field) or not m() then
			if not r then
				break
			end
		else
			const w = an().PlayerActiveTimes["Magic Bean"]

if not w or workspace:GetServerTimeNow() - w > 5 then
				i -= 1
				k()

am.Event.PlayerActivesCommand{
					Name = "Magic Bean",
				}

const x = ae.Console
x.Log("正在种植幼苗，田地：", p.Field)

s = os.clock()
				t = nil
				u = true
			end
		end
	end

ag.SproutLooting = nil
	return true
end

const function o()
const p = an()
	const q = p.Eggs.MagicBean

if q and q > 0 then
		const r = ae.Console
r.Status(nil, "正在种植幼苗，田地：", ad.field)
		c(ad.field)

if b(ae.Root.Position) ~= ad.field then
			if not d.GummyLeave() then
				return false
			end

if not e(ae.FieldPosition, ad.field) then
				return false
			end
		end

const s = p.PlayerActiveTimes["Magic Bean"]
		if s and workspace:GetServerTimeNow() - s < 5 then
			al(function()
				return not af.Cancelled and not l(ad.field)
			end, 5)

j = l(ad.field)
			if j or af.Cancelled then
				return not af.Cancelled
			end
		end

i -= 1
		k()

am.Event.PlayerActivesCommand{
			Name = "Magic Bean",
		}

al(function()
			return not af.Cancelled and not l(ad.field)
		end, 5)

j = l(ad.field)
	end

return not af.Cancelled
end

const function p()
local q
	local r, s
	const t = ae.Root.Position

for u, v in ah do
		const w = v.Field
		const x = v.Rarity

if
			(
				w == ad.field
				or ad.sprouts_enabled and not ad.sprouts_rarity_bl[v.RarityName]
			)
			and not (w ~= ad.field and ad.sprouts_fields_bl[w] or not g(w))
		then
			const y = v.Pos
			const z = y.X - t.X
			const A = y.Z - t.Z
			const B = z * z + A * A

if
				not r
				or not s
				or x > r.Rarity
				or x == r.Rarity and B < s
			then
				q = u
				r = v
				s = B
			end
		end
	end

return q, r
end

ac.Add("sprouts", function(q)
	if not next(ah) and not (ad.sprouts_plant and i > 0) then
		ac.EnabledTasks.sprouts = nil
		return true
	end

local r = ag.SproutCurrent
	local s = if r then ah[r] else nil
	const t = s == nil

if not s then
		r, s = p()
		ag.SproutCurrent = r
	end

if r and s then
		if t then

const u = ae.Console
u.Status(nil, "采集", s.RarityName, "幼苗，田地：", s.Field)
		end

return n(r, s)
	end

return if m() then o() else true
end)
return nil
end a.cB=function()local ab=a.cache.cB if not ab then ab={c=aa()}a.cache.cB=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()

const ad = a.f()
const ae = ad.Context

const af = a.i().State
const ag = a.a()
.RunService

const ah = a.M()const ai = a.O()

const aj = a.q().Set
const ak = a.b9().Farm

const al = a.F().Items
const am = al.Puffshroom
const an = al.PuffshroomSpore

const function ao(b)
const c = ad.Root.Position
	const d = b.X - c.X
	const e = b.Z - c.Z
	return d * d + e * e
end

const function b(c, d)
if c.Rarity ~= d.Rarity then
		return c.Rarity > d.Rarity
	end

const e = ai.IsPriorityField(c.Field)
	const f = ai.IsPriorityField(d.Field)

if e ~= f then
		return e
	end

if af.puffs_high_lvl_priority and c.Level ~= d.Level then
		return c.Level > d.Level
	end

return ao(c.Pos) < ao(d.Pos)
end

const function c()
local d
	local e

for f, g in am do
		if ai.IsAllowed(g) and (not e or b(g, e)) then
			d = f
			e = g
		end
	end

return d, e
end

const function d()
local e
local f

for g, h in an do
		const i = ao(g)

if (not f or i < f) and ai.IsFieldAllowed(h.Field) then
			e = h.Field
			f = i
		end
	end

return e
end

const function e(f)
	const g= {
		Origin = f.Pos,
		SkipFlower = true,

NoFarm = true,
		LootOnly = true,
		IgnorePrioBuff = true,
		IgnoreTokenLink = true,
	}

const h = al.Field[f.Field]
local i = os.clock() + 4

while not ae.Cancelled and os.clock() < i and ag.Heartbeat:Wait() do
		const j = next(h.Sticker) ~= nil
		g.Range = if j then nil else 25

if j or next(h.ItemToken) then
			i = os.clock() + 2
		end

ak(g)
	end
end

const function f(g, h)
	const i = ad.Console
i.Status(nil, `正在刷取 {h.Level} 级 {string.lower(h.RarityName)} 泡芙菇，田地：{h.Field}`)
	aj(h.Field, true)

const j= {
		OneSprinkler = h.Pos,
		Origin = h.Pos,
		Range = 25,
	}

while g.Parent and not ae.Cancelled and ag.Heartbeat:Wait() do
		ak(j)
	end

if ae.Cancelled then
		return
	end

al.PuffshroomLooting = true
	e(h)
	al.PuffshroomLooting = nil
end

ac.Add("puffshrooms", function()
	if not next(am) and not next(an) then
		ac.EnabledTasks.puffshrooms = nil
		return true
	end

if af.quest_enabled and af.quest_puffs then
		ah.Refresh()
	end

local g = al.PuffshroomCurrent
	local h = if g then am[g] else nil

if not h then
		g, h = c()
		al.PuffshroomCurrent = g
	end

if g and h then
		f(g, h)
		return false
	end

const i = d()

if i then
		aj(i, true)
		return "farm"
	end

return true
end)
return nil
end a.cC=function()local ab=a.cache.cC if not ab then ab={c=aa()}a.cache.cC=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.i().State
const ae = a.F().Items
const af = a.d()
.GetBuffInfo

ab.Add("interrupt", function(ag)
	const ah = ac.FarmingField
	const ai = ac.Root

if not ah or (ai.Position - ah.Position).Magnitude > 200 then
		return true
	end

if
		ad.scorching and (ae.Scorching and ae.Scorching >= 26 or af"Scorching Star Aura")
		or ad.pop_star and af"Pop Star Aura"		or ad.gummy_star and af"Gummy Star Aura"
then
		ag.Passive = true
		return true
	end

return true
end)

ab.EnabledTasks.interrupt = ad.scorching or ad.pop_star or ad.gummy_star or nil
return nil
end a.cD=function()local ab=a.cache.cD if not ab then ab={c=aa()}a.cache.cD=ab end return ab.c end end do local function aa()
return nil
end a.cE=function()local ab=a.cache.cE if not ab then ab={c=aa()}a.cache.cE=ab end return ab.c end end do local function aa()

const ab= {
	Blue = {
		{ Name = "Comforting", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Satisfying", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 15 },
		{ Name = "Invigorating", Minimum = 10 },
	},
	Red = {
		{ Name = "Invigorating", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Satisfying", Minimum = 15 },
		{ Name = "Comforting", Minimum = 10 },
	},
	White = {
		{ Name = "Satisfying", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 18 },
		{ Name = "Comforting", Minimum = 15 },
		{ Name = "Invigorating", Minimum = 10 },
	},
}

return ab
end a.cF=function()local ab=a.cache.cF if not ab then ab={c=aa()}a.cache.cF=ab end return ab.c end end do local function aa()a.b()

const ac = a.q()
const ad = a.d()
.GetPlanters

const ae = a.i()const af = ae.State
const ag = ae.Values

const ah = a.b8()
const ai = ah.State

const aj = a.ca()
const ak = a.cb()

const al = a.b7()
const am = a.a2()

const function an()
if not next(af.planters_nectar_allowed_planters) then
		return "You must select at least one planter"
	end

if not af.planters_nectar_harvest_at_percentage and not af.planters_nectar_harvest_after_time then
		return "You must select a harvest condition"
	end

for ao, b in am do
		if ag[`planters_nectar_{string.lower(b)}`] then
			return nil
		end
	end

return "You must select at least one nectar type"
end

const function ao(b)
const c = {
		AtPercentage = af.planters_nectar_harvest_at_percentage,
		Percentage = af.planters_nectar_harvest_at,
		AfterTime = af.planters_nectar_harvest_after_time,
		Hours = af.planters_nectar_time_to_harvest,
		IgnoreSmoking = af.planters_nectar_ignore_smoking,
	}

for d, e in b do
		if
			aj.CanHarvest(e, c)
			and aj.IsGrown(e, c)
			and aj.Harvest(e)
		then
			return true
		end
	end

return false
end

const function b()
const c= {}

for d, e in am do

const f = `planters_nectar_{string.lower(e)}`
		if not ag[f] then continue end

local g = 0
		for h, i in ad() do
			const j = ac.Find(i.Pos)

if j and ah.GetNectar(j) == e then
				g += 1
			end
		end

const h = ah.GetNectarHours(e)
		const i = h < (ag[f .. "_min"] )

if g == 0 or g == 1 and i then
			table.insert(c, {
				Name = e,
				Hours = h,
				Low = i,
				Priority = ag[f .. "_p"] ,
			})
		end
	end

table.sort(c, function(d, e)
		if d.Low ~= e.Low then
			return d.Low
		elseif d.Low and d.Priority ~= e.Priority then
			return d.Priority < e.Priority
		end

return d.Hours < e.Hours
	end)

const d = ah.GetAvailable(af.planters_nectar_allowed_planters)

for e, f in c do
		const g = f.Name
		const h = {}

for i, j in al[g] or {} do
			if
				not af.planters_nectar_fields_bl[j]
				and (af.planters_nectar_ignore_field_degradation or ai.LastFields[g] ~= j)
			then
				table.insert(h, j)
			end
		end

const i, j = ah.FindBest(d, h, g)
		if i and j then
			return i, j, g
		end
	end

return nil, nil, nil
end

const function c()
while ak.CanPlant() do
		const d, e, f = b()
		if not d or not e then
			break
		end

if not ak.Plant(d, e, f) then
			return false
		end
	end

return true
end

return {
	Check = an,
	Harvest = ao,
	Plant = c,
}
end a.cG=function()local ab=a.cache.cG if not ab then ab={c=aa()}a.cache.cG=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().Values

const ad = a.b8()
const ae = ad.State

const af = a.ca()
const ag = a.cb()

const ah = 5
local ai

const function aj(ak, al)
const am = ac[`planters_cycles_cycle{ak}_planter{al}`]
	return if type(am) == "string" and am ~= "None" then am else nil
end

const function ak(al)
for am = 1, 3 do
		if aj(al, am) then
			return true
		end
	end

return false
end

const function al(am)
local an = am

for ao = 1, ah do
		an = an % ah + 1

if ak(an) then
			return an
		end
	end

return nil
end

const function am(an, ao)
const b = af.GetConfig(`planters_cycles_cycle{an}_`)

if b.AfterTime and os.time() - (ae.CycleStarted or 0) > b.Hours * 3600 then
		return true
	elseif not b.AtPercentage then
		return false
	end

for c, d in ao do
		if d.GrowthPercent * 100 < b.Percentage then
			return false
		end
	end

return true
end

const function an()
if not al(0) then
		return "You must select at least one planter"
	end

for ao = 1, ah do
		const b = af.GetConfig(`planters_cycles_cycle{ao}_`)

if ak(ao) and not b.AtPercentage and not b.AfterTime then
			return `You must select a harvest condition for cycle {ao}`
		end
	end

return nil
end

const function ao(b)
const c = ae.Cycle
	const d = if c and ak(c) then c else nil

const e = not d or am(d, b)
	ai = if e then al(c or 0) else d

const f = d or ai
	if not e or not f then
		return false
	end

const g = af.GetConfig(`planters_cycles_cycle{f}_`)
	for h, i in b do
		if
			af.CanHarvest(i, g)
			and (d or af.IsGrown(i, g))
			and af.Harvest(i)
		then
			return true
		end
	end

return false
end

const function b()
const c = ai
	if not c then
		return true
	end

for d = 1, 3 do
		if not ag.CanPlant() then
			break
		end

const e = aj(c, d)
		const f = ac[`planters_cycles_cycle{c}_field{d}`]

if not e or type(f) ~= "string" then
			continue
		end

const g, h = ad.FindSpecific(e, f)
		if not g or not h then
			continue
		end

if not ag.Plant(g, h, `Cycle {c}`) then
			return false
		end

ae.Cycle = c
		ae.CycleStarted = os.time()
		ad.SaveState()
	end

return true
end

return {
	Check = an,
	Harvest = ao,
	Plant = b,
}
end a.cH=function()local ab=a.cache.cH if not ab then ab={c=aa()}a.cache.cH=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().Values

const ad = a.b8()
const ae = ad.State

const af = a.ca()
const ag = a.cb()

const function ah()
local ai, aj = false, false

for ak = 1, 3 do
		const al = `planters_manual_planter{ak}_`
		aj = aj or ac[al .. "plant"] == true

if ac[al .. "harvest"] then
			const am = af.GetConfig(al)
			if not am.AtPercentage and not am.AfterTime then
				return `You must select a harvest condition for planter {ak}`
			end
			ai = true
		end
	end

if not ai then
		return "You must enable at least one planter to harvest"
	elseif not aj then
		return "You must enable at least one planter to plant"
	end
	return nil
end

const function ai(aj)
for ak = 1, 3 do
		const al = `planters_manual_planter{ak}_`
		if not ac[al .. "harvest"] then
			continue
		end

const am = ac[al .. "planter"]
		const an = af.GetConfig(al)

for ao, b in aj do
			if
				af.GetName(b) == am
				and af.CanHarvest(b, an)
				and af.IsGrown(b, an)
				and af.Harvest(b)
			then
				return true
			end
		end
	end

return false
end

const function aj()
for ak = 1, 3 do
		if not ag.CanPlant() then
			break
		end

const al = `planters_manual_planter{ak}_`
		const am = ac[al .. "planter"]

if not ac[al .. "plant"] or type(am) ~= "string" then
			continue
		end

const an= {}
		for ao = 1, 4 do
			const b = ac[`{al}field{ao}`]
			if type(b) == "string" and b ~= "None" then
				table.insert(an, b)
			end
		end

const ao = ae.LastFields[am]
		const b = if ao then table.find(an, ao) else nil

const c = an[(b or 0) + 1] or an[1]
		if not c then continue end

const d, e = ad.FindSpecific(am, c)
		if d and e and not ag.Plant(d, e) then
			return false
		end
	end

return true
end

return {
	Check = ah,
	Harvest = ai,
	Plant = aj,
}
end a.cI=function()local ab=a.cache.cI if not ab then ab={c=aa()}a.cache.cI=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()

const ad = a.f()
const ae = ad.Context

const af = a.i()
const ag = af.State

const ah = a.d()
.GetPlanters
const ai = a.b8().RetryAt

const aj = a.M()const ak = a.cd()

const al = a.a2()
const am = a.cF()

const an= {
	Nectar = a.cG(),
	Cycles = a.cH(),
	Manual = a.cI(),
}

const ao = 1
local b = 0

const function c(d, e, f)
	af.Set(d, false)
	const g = ad.Notify
g(e, f)
end

ac.Add("planters", function()
	if os.clock() < b then
		return true
	end

const d = if ag.planters_enabled then an[ag.planters_method] else nil
	const e = ag.quest_enabled and ag.quest_planters

const f = if d then d.Check() else nil

if f then
		c("planters_enabled", "Auto Planters", f)
		return false
	end

if e and not next(ag.quest_allowed_planters) then
		c("quest_planters", "Auto Quest Planters", "You must select at least one planter")
		return false
	end

local g= {}
	if e then
		aj.Refresh()
		g = aj.State.Planters
	end

if ak.Harvest(g) then
		return false
	end

if d then
		const h= {}
		for i, j in ah() do
			if not ak.IsForQuests(j, g) then
				table.insert(h, j)
			end
		end

if d.Harvest(h) then
			return false
		end
	end

if not ak.Plant(g) or d and not d.Plant() or ae.Cancelled then
		return false
	end

b = os.clock() + ao
	return true
end, { "Passive" })

const function d()
	b = 0
	table.clear(ai)

const e = ag.planters_enabled
	const f = ag.planters_method

const g = f == "Nectar" and ag.planters_nectar_farm_field
		or f == "Manual" and ag.planters_manual_farm_field

const h = ad.Task1
	ac.Cancel("planters", e or ag.quest_planters, h, "Cancelled", true)
	ac.Cancel("planter_field", e and g, h, "Cancelled", true)
end

af.OnChange("quest_planters", d)
af.OnChange("quest_allowed_planters", d)

for e in af.Defaults do
	if
		e == "planters_enabled"
		or e == "planters_method"
		or e:find"planters_manual_"
or e:find"planters_cycles_"
or e:find"planters_nectar_"
then
		af.OnChange(e, d)
	end
end

af.OnChange("planters_nectar_preset", function(e, f, g)
	if not g then
		const h = if type(e) == "string" then am[e] else nil

if h then
			for i, j in h do
				const k = `planters_nectar_{string.lower(j.Name)}`
				af.Set(k, true, true)
				af.Set(k .. "_p", i, true)
				af.Set(k .. "_min", j.Minimum, true)
			end
		end
	end

d()
end)

const function e(f, g, h)
	if not h then
		af.Set("planters_nectar_preset", "Custom", true)
	end

d()
end

for f, g in al do
	const h = `planters_nectar_{string.lower(g)}`
	af.OnChange(h, e)
	af.OnChange(h .. "_p", e)
	af.OnChange(h .. "_min", e)
end

d()
return nil
end a.cJ=function()local ab=a.cache.cJ if not ab then ab={c=aa()}a.cache.cJ=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()

const ad = a.f()
const ae = ad.Context

const af = a.i()
const ag = af.State

const ah = a.a()
const ai = ah.LocalPlayer
const aj = ah.WaitWhile

const ak = a.g().Gui
const al = ai.PlayerGui.ScreenGui.QuestionBox

const am = a.bR().Move
const an = a.d()

const ao = a.c()
const b = ai.PlayerGui.Camera.Controllers.NPC

const c = 1
const d = 60

local e = 0
const f= {}

const g= {
	["Panda Bear"] = { Bees = 5 },
	["Science Bear"] = { Bees = 10 },
	["Dapper Bear"] = { Bees = 10, Gate = "Dapper Shop" },
	["Polar Bear"] = { Bees = 15 },
	["Honey Bee"] = { Bees = 15 },
	["Riley Bee"] = { Bees = 15, Gate = "Red HQ" },
	["Bucko Bee"] = { Gate = "Blue HQ" },
	Onett = { Bees = 30 },
	["Spirit Bear"] = { Bees = 35 },
}

const function h(i, j)
const k = g[i]
	if not k then
		return true
	end

if k.Bees and ad.Bees < k.Bees then
		return false
	end

return not k.Gate or an.IsGateOpen(k.Gate, j)
end

const function i(j)
if j ~= "Bee Bear" then
		return an.NPCData[j ]
	end

for k, l in an.NPCData do
		if l.DisplayName == "Bee Bear" and l.Model then
			return l
		end
	end

return nil
end

const function j(k)
const l = an.QuestData[k]
	const m = if l then l.DisplayName else nil
	return if type(m) == "string" then m else k
end

const function k(l, m)
for n, o in m.Quests.Active do
		const p = an.QuestData[o.Name]
		if p and p.Pool == l then
			return o.Name
		end
	end

return nil
end

const function l(m, n)
const o, p = an.GetNextEventPhase(m.Name, n)
	const q = if o then m.Events[o] else nil

if q and (p == "Start" or p == "Finish") then
		if q.Type == "Single Quest" then
			return p, q.Quest
		elseif q.Type == "Repeat Quest" then
			return p, k(q.QuestPool, n)
		end
	end

const r, s = an.ResolveOverrideEvent(m.Name)
	if r and r.Type == "Single Quest" and (s == "Start" or s == "Finish") then
		return s, r.Quest
	end

return nil, nil
end

const function m()
return al.Visible and al.Box:FindFirstChild"StickerRow"~= nil
end

const function n(o)
const p = an.Cache()
	const q = (ao(an.StickersTaken, b, { CompleteQuest = o }, p) )

if not q then
		return "stickers"
	end

const r= {}
	for s, t in q do
		table.insert(r, `{t.Amount}x {t.Type}`)
	end

return table.concat(r, ", ")
end

const function o(p, q, r, s)
const t = q.Model
	const u = if t then t:FindFirstChild"Platform"else nil

if not t or not u or not u:IsA"BasePart"then
		return false
	end

const v = ad.Console
const w = if s then j(s) else "任务"
	v.Status(nil, if r == "Start" then "开始执行" else "领取中", w, "——来自", p)

if not am(u.Position, p) then
		return false
	end

an.Button("NPCs", nil, ai, t)
	aj(function()
		return not ae.Cancelled and not ak.Visible and not m()
	end, 4)

if m() then
		v.Log("发放：", p, n(s), "→", w)
		const x = al.Box.YesButton

aj(function()
			const y = getconnections(x.MouseButton1Click)
			for z, A in y do
				const B = A.Function
				if B then
					ao(B, b)
				end
			end

return m()
		end)

aj(function()
			return not ae.Cancelled and not ak.Visible
		end)
	end

if ae.Cancelled then
		return false
	end

if not ak.Visible then
		v.Error("打开", p, "对话框失败")
		return false
	end

task.wait(0.2)
	return true
end

ac.Add("claim_quests", function(p)
	if os.clock() < e then
		return true
	end

const q = an.Cache()

for r in ag.quest_claim do
		if os.clock() < (f[r] or 0) or not h(r, q) then
			continue
		end

const s = i(r)
		if not s then
			continue
		end

const t, u = l(s, q)
		if t then
			if not o(r, s, t, u) and not ae.Cancelled then
				f[r] = os.clock() + d
			end

return false
		end
	end

e = os.clock() + c
	return true
end, { "Passive" })

const function p()
	table.clear(f)
	e = 0
	ac.Cancel("claim_quests", next(ag.quest_claim) ~= nil, ad.Task1, "Cancelled", true)
end

p()
af.OnChange("quest_claim", p)

return nil
end a.cK=function()local ab=a.cache.cK if not ab then ab={c=aa()}a.cache.cK=ab end return ab.c end end do local function aa()
return nil
end a.cL=function()local ab=a.cache.cL if not ab then ab={c=aa()}a.cache.cL=ab end return ab.c end end do local function aa()
return nil
end a.cM=function()local ab=a.cache.cM if not ab then ab={c=aa()}a.cache.cM=ab end return ab.c end end do local function aa()
return nil
end a.cN=function()local ab=a.cache.cN if not ab then ab={c=aa()}a.cache.cN=ab end return ab.c end end do local function aa()
return nil
end a.cO=function()local ab=a.cache.cO if not ab then ab={c=aa()}a.cache.cO=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State

const ad = a.f()
const ae = ad.Context

const af = a.d()
const ag = a.a()
.WaitWhile
const ah = a.b3()
.FormatNum

const function ai(aj)	return (string.gsub(string.lower(aj), "%s", ""))
end

const function aj()	const ak = ai(ac.windshrine_item)

for al, am in af.EggTypes do
		if
			am.DonatableToWindShrine
			and (
				ai(al) == ak
				or ai(am.DisplayName) == ak
				or ai(am.PluralDisplayName) == ak
			)
		then
			return al, am.DisplayName
		end
	end

return nil, nil
end

const function ak(al)
const am = al.SystemTimes.WindShrine
	return if am then math.max(3600 - (workspace:GetServerTimeNow() - am), 0) else 0
end

const function al(am)
const an = ak(am)
	if an > 0 then
		return an
	end

const ao = aj()
	const b = math.floor(ac.windshrine_amount)

const c = ao and b >= 1 and (am.Eggs[ao] or 0) >= b
	return if c then 0 else 30
end

const function am()
const an, ao = aj()
	const b = math.floor(ac.windshrine_amount)

const c = ad.Console
c.Status(nil, `正在向风之神殿捐赠 {b}x {ao}`)

af.Event.WindShrineDonation(an, b)
	af.Event.WindShrineTrigger()

return ag(function()
		return not ae.Cancelled and ak(af.Cache()) <= 0
	end, 4) and not ae.Cancelled
end

const function an()
	const ao = af.Cache().WindShrine
	const b = ad.Notify
b("风之神殿", `恩惠：{ah(if ao then ao.WindyFavor or 0 else 0)}`)
end

return {
	FindItem = aj,
	GetCooldown = al,
	Donate = am,
	CheckFavour = an,
}
end a.cP=function()local ab=a.cache.cP if not ab then ab={c=aa()}a.cache.cP=ab end return ab.c end end do local function aa()a.b()

const ac = a.F().Items.Sprout

const ad = a.f()
const ae = ad.Context
const af = a.i().State

const ag = a.d()
const ah = a.cP()

const ai = a.F().Items
const aj = a.b9().Farm

const ak = a.bR()
const al = a.q()

const am = a.a()
const an = am.LocalPlayer
const ao = am.Lighting
const b = am.RunService.Heartbeat
const c = am.WaitWhile

const d= {}
const e= {}

const f= {
	Samovar = 10,
	["Snow Machine"] = 10,
	["Treat Dispenser"] = 10,
	["Memory Match"] = 10,
	["Instant Converter B"] = 10,

["Sprout Summoner"] = 15,
	["Mythic Meteor Shower"] = 15,
	["Mega Memory Match"] = 15,
	["Beesmas Feast"] = 15,
	["Strawberry Dispenser"] = 15,
	["Honeyday Candles"] = 15,

["Glue Dispenser"] = 20,
	["Free Ant Pass Dispenser"] = 20,

["Sticker Printer"] = 25,
	["Instant Converter C"] = 25,
	["Onett's Lid Art"] = 30,
	["Night Memory Match"] = 30,
	["Free Robo Pass Dispenser"] = 30,

["Wind Shrine"] = 35,
	["Extreme Memory Match"] = 35,
	["Coconut Dispenser"] = 35,
}

const g= {
	["Honey Wreath"] = true,
	["Beesmas Feast"] = true,
	["Honeyday Candles"] = true,
	Samovar = true,
	Stockings = true,
	["Onett's Lid Art"] = true,
}

const function h(i, j)
const k = f[i]
	if k and ad.Bees < k then
		return false
	elseif i == "Coconut Dispenser" and ag.IsMobReady"CoconutCrab"then
		return false
	elseif
		i == "Night Memory Match"
		and (
			ao.ClockTime < 19 and ao.ClockTime > 5
			or ad.Humanoid.WalkSpeed < 29
			or ad.Humanoid.WalkSpeed > 50
		)
	then
		return false
	elseif
		(i == "Mythic Meteor Shower" or i == "Free Royal Jelly Dispenser" or i == "Gummy Beacon")
		and not af.cannon
	then
		return false
	end

local l
if i == "Strawberry Dispenser" or i == "Honeyday Candles" then
		l = "Red HQ"
	elseif i == "Blueberry Dispenser" then
		l = "Blue HQ"
	end
	if l and not ag.IsGateOpen(l, j) then
		return false
	end

return true
end

const function i(j)
for k in af.printer_eggs do
		const l = (k:gsub(" Egg", ""):gsub(" ", "") )
const m = j.Eggs[l] or 0

if m > 0 then
			return k
		end
	end
	return nil
end

const function j(k, l, m)
if not h(k, m) or k == "Glue Dispenser" and (m.Eggs.Gumdrops or 0) <= 0 then
		return 30
	end

if k == "Wind Shrine" then
		return ah.GetCooldown(m)
	end

const n = workspace:GetServerTimeNow()
	if k == "Sticker Printer" then
		const o = m.SystemTimes.StickerPrinter
		if o and n - o < 3600 then
			return 3600 - (n - o)
		end

if not i(m) then
			return 30
		end
	else
		local o = d[k]
		local p = if not o then e[k] else nil

if not o and not p then
			const q = l:FindFirstChild"Cooldown"
const r = if not o then l:FindFirstChild"PlaytimeCooldown"else nil

if q and q:IsA"NumberValue"then
				const s = q.Value
				o = s
				d[k] = s
			elseif r and r:IsA"NumberValue"then
				const s = r.Value
				p = s
				e[k] = s
			else
				return 300
			end
		end

if not o and not p then
			return 300
		end

const q = m.ToyTimes[k]
		if o and q and math.floor(n) - q < o then
			return o - (math.floor(n) - q)
		end

if p then
			const r = ag.StatTools.GetTotalPlaytime(m, true)
			if not r then
				return 30
			end

const s = m.ToyPlaytimes
			const t = r - (s and s[k] or 0)

if t < p then
				return p - t
			end
		end
	end

const o, p = ag.Button("Toys", true, an, l)
	return if o and p ~= "Red" then 0 else 30
end

const function k(l, m)

const n = if l == "Snow Machine" then "Blue Flower Field"
		elseif l == "Honeystorm" then "Clover Field"
		else nil

if n then
		al.Set(n)
	end

const o= {
		NoFarm = true,
		LootOnly = l ~= "Wind Shrine",
		LootTreats = l ~= "Snow Machine" and l ~= "Honeystorm",

SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipStatus = true,
	}

if not n then
		o.SkipFlower = true
		o.Origin = m
		o.Range = if l == "Wind Shrine" then 50 else 25

o.NoField = true
		o.IgnorePrio = true
		o.IgnoreTokenLink = true

if l == "Onett's Lid Art" then
			o.IgnoreHeight = true
		end
	end

const p = if l == "Snow Machine" then "Snowflake" else nil
	if p then
		ai.TaskPrioTokens[p] = true
	end

const q = table.clone(ae)
	const r = os.clock() + (if n then 35 else 8)

const s = ai.Field[n or "None"]
local t

while not ae.Cancelled and os.clock() < r do
		if next(s.Sticker) or next(s.ItemToken) then
			t = os.clock()
		elseif t and os.clock() - t > 2 then
			break
		end

aj(o)
		b:Wait()
	end

if p then
		ai.TaskPrioTokens[p] = nil
	end

if ae.Cancelled then
		return false
	end

table.clear(ae)

for u, v in q do
		ae[u] = v
	end

return true
end

const function l(m)
	if m == "Stockings" then
		return
	end

const n = tick()
	local o

c(function()
		const p = debug.getupvalue(ag.CameraCutScenes, 3)
		const q = if type(p) == "table" then p[1] else nil

if q and not q.Completed and q.StartTick >= n - 1 then
			if m ~= "Beesmas Feast" or q.ShowDur == 0.41 then
				o = q
				return false
			end
		end

return not ae.Cancelled
	end, if m == "Beesmas Feast" then 10 else 5)

if o then
		c(function()
			return not ae.Cancelled and not o.Completed
		end, 5)
	end
end

const function m(n, o, p)
const q = ad.Console
q.Status(true, "正在执行：", n)

if not ak.Move(o.Position, n, p, true) then
		return false
	end

const r = ag.Cache()
	const s = o.Instance

if j(n, s, r) > 0 then
		return true
	end

if n == "Wind Shrine" then
		return ah.Donate() and k(n, o.Position)
	elseif n == "Sticker Printer" then
		const t = i(r)
		const u = ag.StickerPrinterAnimator

if t and not u.IsAnimating then
			q.Status(nil, "正在执行：", n, `（{t}）`)
			ag.Event.StickerPrinterActivate(t)

c(function()
				return not ae.Cancelled and not u.IsAnimating
			end, 5)
		end

return not ae.Cancelled
	end

const t = n == "Sprout Summoner" and af.sprouts_enabled
	const u= {}

if t then
		for v in ac do
			u[v] = true
		end
	end

q.Status(nil, "正在执行：", n)
	ag.Button("Toys", false, an, s)

const v = c(function()
		if ae.Cancelled then
			return false
		end
local
v, w =ag.Button("Toys", true, an, s)
		return w ~= "Red"
	end, 5)

if ae.Cancelled then
		return false
	end

if not v then
		return true
	end

if g[n] then
		l(n)
		return not ae.Cancelled and k(n, o.Position)
	elseif n == "Snow Machine" or n == "Honeystorm" then
		return k(n, o.Position)
	elseif n:find("Memory Match", 1, true) then
		c(function()
			return not ae.Cancelled
		end, 4)

return false
	elseif t then
		const w = c(function()
			if ae.Cancelled then
				return false
			end

for w in ac do
				if not u[w] then
					return false
				end
			end

return true
		end, 4)

return w and not ae.Cancelled
	end

return true
end

return {
	DoToy = m,
	GetCooldown = j,
}
end a.cQ=function()local ab=a.cache.cQ if not ab then ab={c=aa()}a.cache.cQ=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.d()
const ae = a.b3()
.FormatTime

const af = "Gingerbread House"

return function()
	const ag = ad.Cache()
	const ah = ad.StatTools.GetTotalPlaytime(ag, true)
	const ai = ac.Notify
	const aj = workspace.Toys:FindFirstChild(af)
	const ak = if aj then aj:FindFirstChild"PlaytimeCooldown"else nil
	const al = if aj then aj:FindFirstChild"Requirements"else nil

if not ak or not ak:IsA"NumberValue"or not al or not ah then
		ai(af, "无法检查", { Type = "error" })
		return
	end

if not ad.StatTools.CheckReqs(ag, (require(al) )) then
		ai(af, "尚未建造完成")
		return
	end

const am = ah - (if ag.ToyPlaytimes then ag.ToyPlaytimes[af] or 0 else 0)
	if am < ak.Value then
		ai(af, `还需 {ae(ak.Value - am)}`)
		return
	end

const an = ag.SystemTimes.GingerbreadPlaytime or ah
	const ao = (ah - an + 10) / ak.Value + (ag.Totals.GBCRem or 0)

const b = math.max(ao // 1, 1)
	const c = ae((b + 1 - ao) * ak.Value)
	ai(af, `Gingerbread Bears ready: {b}\nNext one in {c}`)
end
end a.cR=function()local ab=a.cache.cR if not ab then ab={c=aa()}a.cache.cR=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()
const ad = a.f()

const ae = a.i()
const af = ae.State

const ag = a.bR()
const ah = a.bQ().GetPath
const ai = a.bw()

const aj = a.d()
const ak = a.cQ()
const al = a.cP()

local am, an = 0, 0
local ao

const b= {}
const c= {}

const function d(e)
	const f = (b[e] or 0) + 1
	b[e] = f
	c[e] = os.clock() + math.min(60 * 2 ^ (f - 1), 1800)
end

const e= {
	["Wealth Clock"] = "wealth_clock",
	Honeystorm = "honeystorm",
	["Sprout Summoner"] = "sprout_summoner",
	["Mythic Meteor Shower"] = "meteor",

["Beesmas Feast"] = "beesmas_feast",
	["Honeyday Candles"] = "candles",
	["Gingerbread House"] = "gingerbread_house",
	["Onett's Lid Art"] = "onett_lid_art",
	Samovar = "samovar",
	Stockings = "stockings",
	["Snow Machine"] = "snow_machine",

["Blueberry Dispenser"] = "dispenser_blueberry",
	["Honey Dispenser"] = "dispenser_honey",
	["Strawberry Dispenser"] = "dispenser_strawberry",
	["Treat Dispenser"] = "dispenser_treat",
	["Coconut Dispenser"] = "dispenser_coconut",
	["Free Ant Pass Dispenser"] = "dispenser_antpass",
	["Free Robo Pass Dispenser"] = "dispenser_robopass",
	["Free Royal Jelly Dispenser"] = "dispenser_royaljelly",
	["Glue Dispenser"] = "dispenser_glue",

["Memory Match"] = "memorymatch_basic",
	["Mega Memory Match"] = "memorymatch_mega",
	["Night Memory Match"] = "memorymatch_night",
	["Extreme Memory Match"] = "memorymatch_extreme",
	["Winter Memory Match"] = "memorymatch_winter",

["Sticker Printer"] = "printer",
	["Wind Shrine"] = "windshrine",

}

const f = {
	["Wealth Clock"] = e["Wealth Clock"],
}

const function g(h, i)
const j = {}
	local k = 300
	const l = if i then f else e

for m, n in l do
		if not ae.Values[n] then
			continue
		end

const o = if m == "Wind Shrine"
			then workspace.NPCs:FindFirstChild(m)
			else workspace.Toys:FindFirstChild(m)

const p = if o then o:FindFirstChild"Platform"else nil
		const q = if p and p:IsA"BasePart"then p else nil

if o and q then
			const r = (c[m] or 0) - os.clock()
			const s = math.max(ak.GetCooldown(m, o, h), r)

if s > 0 then
				k = math.min(k, s)
			else
				j[m] = {
					Instance = o,
					Position = q.Position,
				}
			end
		end
	end

return j, k
end

const function h(i)
const j = ad.Root.Position
	local k
local l = math.huge

for m, n in i do
		const o = m == "Glue Dispenser"
		const p = o and (j - n.Position).Magnitude > 500

if p and not ao then
			const q = workspace.Toys:FindFirstChild"Gummy Bee Claimer"
const r = if q then q:FindFirstChild"Platform"else nil

if r and r:IsA"BasePart"then
				ao = r
			else
				continue
			end
		end

const q = if p and ao then assert(ao).Position else n.Position
		const r = (j - q).Magnitude

local s
local t = r

if r > 9 and not (o and q == n.Position) then
			s = ah(j, q, af.cannon, af.jump_shortcuts)

if not s then
				d(m)
				i[m] = nil
				continue
			end

t = 0
			local u = j

for v, w in s do
				t += (w.Position - u).Magnitude
				u = w.Position
			end
		end

if m == "Night Memory Match" then
			return {
				Name = m,
				Waypoints = s,
			}
		end

if t < l then
			const u= {
				Name = m,
				Waypoints = if o then nil else s,
			}

l = t
			k = u
		end
	end

return k
end

ac.Add("toys", function(i, j)
	const k = j == true
	const l = if k then an else am

if os.clock() < l then
		return true
	end

const m = aj.Cache()
	const n, o = g(m, k)

while next(n) and not i.Cancelled do
		const p = (ad.Root.Position - ai.GummyBearShop).Magnitude < 500
		if p and not n["Glue Dispenser"] and not ag.GummyLeave() then
			return false
		end

const q= if p and n["Glue Dispenser"]
			then { Name = "Glue Dispenser" }
			else h(n)

if not q then
			break
		end

const r = n[q.Name]
		const s = q.Name
		n[s] = nil

if not ak.DoToy(s, r, q.Waypoints) then
			if not i.Cancelled then
				d(s)
			end
			return false
		end
		b[s] = nil
	end

if i.Cancelled then
		return false
	end

if k then
		an = os.clock() + o
	else
		am = os.clock() + o
	end

return true
end, { "Passive" })

const function i(j, k, l)
	if j == true and not l then
		ae.Set("toys_enabled", true, true)
	end

table.clear(b)
	table.clear(c)

am, an = 0, 0
	ac.Cancel("toys", af.toys_enabled, ad.Task1, "Cancelled", true)
end

i()
ae.OnChange("toys_enabled", i)

for j, k in e do
	ae.OnChange(k, i)
end

ae.OnChange("printer_eggs", i)
ae.OnChange("windshrine_amount", i)

ae.OnChange("windshrine_item", function(j, k, l)
	if not l and not al.FindItem() then
		const m = ad.Notify
m("风之神殿", `"{j}" can't be donated`, { Type = "error" })
	end

i()
end)

ae.OnChange("windshrine_check_favour", al.CheckFavour)
ae.OnChange("check_gingerbread_house", a.cR())

return nil
end a.cS=function()local ab=a.cache.cS if not ab then ab={c=aa()}a.cache.cS=ab end return ab.c end end do local function aa()
return nil
end a.cT=function()local ab=a.cache.cT if not ab then ab={c=aa()}a.cache.cT=ab end return ab.c end end do local function aa()
return nil
end a.cU=function()local ab=a.cache.cU if not ab then ab={c=aa()}a.cache.cU=ab end return ab.c end end do local function aa()
return nil
end a.cV=function()local ab=a.cache.cV if not ab then ab={c=aa()}a.cache.cV=ab end return ab.c end end do local function aa()
return nil
end a.cW=function()local ab=a.cache.cW if not ab then ab={c=aa()}a.cache.cW=ab end return ab.c end end do local function aa()
return nil
end a.cX=function()local ab=a.cache.cX if not ab then ab={c=aa()}a.cache.cX=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.l()
const ad = a.q()

const ae = a.i()
const af = ae.State

const ag = a.a()
.Players
const ah = a.p()
const ai = a.ad()

ac.Add("follow", function(aj)
	if not ah.Field or not ah.Following then
		const ak = ag:FindFirstChild(af.follow)
		const al = if ak and ak:IsA"Player"then ak.Character else nil
		const am = if al then al:FindFirstChild"HumanoidRootPart"else nil
		const an = if am and am:IsA"BasePart"then ad.Find(am.Position) else nil

if an and an ~= ah.Field and not af.follow_fields_bl[an] then
			ah.Field = an
		end
	end

const ak = ah.Field
	if ak then
		if not af.follow_sprinkler_only or ab.SprinklersField ~= ak then
			if ak ~= ab.FieldName then
				ad.Set(ak, true)
			end

const al = ab.Console			al.Status(true, "正在跟随玩家，位于：", ak)

return "farm"
		elseif af.follow_sprinkler_only then
			aj.SkipSprinklers = true
		end
	end

return true
end)

const function aj()
	ac.Cancel("follow", af.follow ~= "None", ab.Task1, "Cancelled", true)
end

aj()
ae.OnChange("follow", function()
	ah.Field = nil
	ah.Following = nil

aj()
	ai.FollowPlayer()
end)

return nil
end a.cY=function()local ab=a.cache.cY if not ab then ab={c=aa()}a.cache.cY=ab end return ab.c end end do local function aa()
return nil
end a.cZ=function()local ab=a.cache.cZ if not ab then ab={c=aa()}a.cache.cZ=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.i()
const ae = ad.State

const af = a.q()
const ag = af.FieldNames

const ah = a.N()
const ai = a.d()
.GetBuffTile

const aj = 60

ab.Add("field_winds", function(ak)
	const al = workspace:GetServerTimeNow()
	const am = ae.winds_fields_bl
	const an = ae.field

local ao, b = 0, 0
	local c

for d in ag do
		if am[d] then
			continue
		end

const e = ai(`{d} Winds`)
		if not e then
			continue
		end

const f = e.Combo
		const g = e.TimerDur - (al - e.TimerStart)

if g <= 0 then
			continue
		end

const h = if d == an then math.huge else g

if
			f < ao
			or f == ao and h <= b
			or g < aj and d ~= ac.FieldName
			or not ah(d)
		then
			continue
		end

c = d
		ao = f
		b = h
	end

if not c then
		return true
	end

if c ~= ac.FieldName then
		af.Set(c, true, true)
	end

const d = ac.Console	d.Status(true, `正在刷取 {c}（风 x{ao}）`)
	return "farm"
end)

const function ak()
	ab.Cancel("field_winds", ae.winds_farm, ac.Task1, "Cancelled", true)
end

ak()
ad.OnChange("winds_farm", ak)
return nil
end a.c_=function()local ab=a.cache.c_ if not ab then ab={c=aa()}a.cache.c_=ab end return ab.c end end do local function aa()
return nil
end a.c0=function()local ab=a.cache.c0 if not ab then ab={c=aa()}a.cache.c0=ab end return ab.c end end do local function aa()
return nil
end a.c1=function()local ab=a.cache.c1 if not ab then ab={c=aa()}a.cache.c1=ab end return ab.c end end do local function aa()
return nil
end a.c2=function()local ab=a.cache.c2 if not ab then ab={c=aa()}a.cache.c2=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()
const ad = a.i().State

const ae = a.d()
const af = a.q()

ab.Add("planter_field", function()
	const ag = ad.planters_method == "Nectar"
	const ah = ad.planters_manual_planter1_planter

for ai, aj in ae.GetPlanters() do
		const ak = ae.PlanterTypes[aj.Type]

if aj.GrowthPercent < 1 and ak and (ag or ak.DisplayName == ah) then
			const al = af.Find(aj.Pos)

if al then
				if al ~= ac.FieldName then
					af.Set(al, true, true)
				end

const am = ac.Console
am.Status(true, `正在刷取 {al}（{ak.DisplayName}）`)
				return "farm"
			end
		end
	end

return true
end)

return nil
end a.c3=function()local ab=a.cache.c3 if not ab then ab={c=aa()}a.cache.c3=ab end return ab.c end end do local function aa()
const ab= {

White = { "Dandelion Field", "Spider Field", "Coconut Field" },
	Red = { "Pepper Patch", "Mushroom Field", "Strawberry Field", "Rose Field" },
	Blue = { "Pine Tree Forest", "Bamboo Field", "Blue Flower Field", "Stump Field" },
	Green = { "Cactus Field", "Clover Field" },
	Pink = { "Strawberry Field" },
	Black = { "Cactus Field" },
	Yellow = { "Sunflower Field", "Pineapple Patch" },
	Grey = { "Dandelion Field", "Rose Field", "Pumpkin Patch" },
	Cyan = { "Stump Field", "Pumpkin Patch", "Pineapple Patch", "Blue Flower Field" },
	Scarlet = { "Pepper Patch", "Mountain Top Field", "Rose Field" },
	Violet = { "Rose Field", "Clover Field" },
	Merigold = { "Sunflower Field", "Mountain Top Field" },
}

return ab
end a.c4=function()local ab=a.cache.c4 if not ab then ab={c=aa()}a.cache.c4=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()
const ad = a.f()

const ae = a.i()
const af = ae.State

const ag = a.M()
const ah = ag.State
const ai = ah.Tasks

const aj = a.q()
const ak = aj.FieldNames

const al = a.N()
const am = a.c4()

const an= {
	["Stump Field"] = { "Pine Tree Forest", "Bamboo Field" },
	["Coconut Field"] = { "Spider Field" },
}

const function ao(b)
if b then
		for c, d in b do
			if al(d) then
				return d
			end
		end
	end

return nil
end

const function b(c)
local d
local e

if c == "Blue" then
		d, e = af.quest_best_blue_field, aj.ListBlue()
	elseif c == "Red" then
		d, e = af.quest_best_red_field, aj.ListRed()
	elseif c == "White" then
		d, e = af.quest_best_white_field, aj.ListWhite()
	else
		return nil
	end

if not ak[d] then
		d = e[#e]
	end

if not d then
		return nil
	end

return if al(d) then d else ao(an[d])
end

const function c(d)
const e = d.Field
	if e then
		return if al(e) then e else nil
	end

const f = d.Color
	if not f then
		return nil
	end

if d.Type ~= "Petals" then
		return b(f)
	end

return if f == "Any" then af.field else ao(am[f])
end

const function d(e)
if e.Type == "Duped" then
		return "duped tokens"
	elseif e.Type == "Goo" then
		return "goo"
	end

const f = if e.Type == "Petals" then "petals" else "pollen"
	return if e.Color then `{string.lower(e.Color)} {f}` else f
end

ac.Add("quests", function(e)
	ag.Refresh()
	table.clear(ai)

for f, g in ah.List do
		const h = c(g)
		if not h then
			continue
		end

if h ~= ad.FieldName then
			aj.Set(h, true, true)
		end

if g.Type == "Duped" then
			ai.DupedTokens = true
		elseif g.Type == "Petals" then
			ai.Petals = true
			ai.Blooms = af.quest_near_blooms or nil
		elseif g.Type == "Goo" and af.quest_goo_method == "Gumdrops" then
			e.Gumdrops = true
			ac.EnabledTasks.materials = true
		end

ah.Current = g
		const i = ad.Console
i.Status(true, `自动任务：正在收集 {d(g)}，田地：{h}（{g.Title}）`)
		return "farm"
	end

ah.Current = nil
	return true
end)

const e = a.K()
ae.OnChange("quest_ants", e)
e()

const f = a.R()
ae.OnChange("quest_near_blooms", f)
f()

const g = a.P()
ae.OnChange("quest_puffs", g)
g()

const function h()
	ag.Reset()
	ac.Cancel("quests", af.quest_enabled, ad.Task1, "Cancelled", true)
end

for i, j in
	{
		"quest_best_blue_field",
		"quest_best_red_field",
		"quest_best_white_field",
		"quest_goo_method",
		"quest_xmas",
		"quest_xmas_prio",
		"quest_pollen",
		"quest_goo",
		"quest_petals",
	}
do
	ae.OnChange(j, h)
end

ae.OnChange("quest_enabled", function()
	h()
	g()
end)

h()
return nil
end a.c5=function()local ab=a.cache.c5 if not ab then ab={c=aa()}a.cache.c5=ab end return ab.c end end do local function aa()
return nil
end a.c6=function()local ab=a.cache.c6 if not ab then ab={c=aa()}a.cache.c6=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.i().State
const ad = a.q()
const ae = a.f()

ab.Add("set_field", function()
	const af = ac.field

if af ~= ae.FieldName then
		ad.Set(af, true, true)
	end

const ag = ae.Console
ag.Status(true, `正在刷取 {af}`)
	return "farm"
end)

ab.EnabledTasks.set_field = true
return nil
end a.c7=function()local ab=a.cache.c7 if not ab then ab={c=aa()}a.cache.c7=ab end return ab.c end end do local function aa()a.b()
local _=a.i()
.State

const ad = a.f()
const ae = ad.Context

const af = a.d()
const ag = a.bw()
const ah = a.bR().Move

const ai = {
	["Gummy Mask"] = ag.GummyBearShop,
Gummyballer=ag.GummyBearShop,
	["Bubble Mask"] = ag.BlueHQ,
	["Tide Popper"] = ag.BlueHQ,
	["Fire Mask"] = ag.RedHQ,
	["Dark Scythe"] = ag.RedHQ,
	["Diamond Mask"] = ag.DiamondMaskShop,
	["Demon Mask"] = ag.LavaShop,
	["Honey Mask"] = ag.MasterRoomShop,
	["Petal Wand"] = ag["Petal Shop"],
}

const aj

= {}

const function ak(al, am)
const an = aj[al]
	if an then
		if os.clock() < an then
			return true
		end

aj[al] = nil
	end

const ao = ai[al]
	local b

if not ao then
		return true
	end

const c = af.Cache()
	const d = string.find(al, "Mask") ~= nil
	const e = if d then c.Accessories else c.Collectors

for f, g in e do
		if g == al then
			b = true
			break
		end
	end

if not b then
		return true
	end

if not am then
		const f = ad.Console
f.Status(nil, "正在装备：", al)
	end

for f = 1, 4 do
		if ah(ai[al], al) then
			task.wait(0.25)
			break
		end

if ae.Cancelled or ae.Cancelled2 then
			return false
		end

if f == 4 then
			aj[al] = os.clock() + 60
			return true
		end
	end

const f= {
		Type = al,
		Category = if d then "Accessory" else "Collector",
	}

if af.Event.ItemPackageEvent("Equip", f) then
		task.wait(0.25)
		return true
	else
		const g = ad.Console
g.Error("装备失败：", al)

aj[al] = os.clock() + 60
		return true
	end
end

return {
	Equip = ak,

}
end a.c8=function()local ab=a.cache.c8 if not ab then ab={c=aa()}a.cache.c8=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State

const ad = a.f()
const ae = ad.Context

const af = a.d()
const ag = a.cQ()
const ah = a.c8().Equip

const ai = a.q().Find
const aj = a.bR().GummyLeave

const ak = a.a()
const al = ak.LocalPlayer
const am = ak.WaitWhile

const an = 60
const ao= {}

const function b()
const c = al.CoreStats
	return c.Pollen.Value / c.Capacity.Value * 100
end

const function c()
const d = ad.FieldName
	return d ~= nil and ai(ad.Root.Position) == d
end

const function d(e)
const f = workspace.Toys:FindFirstChild(e)
	const g = if f then f:FindFirstChild"Platform"else nil

if f and g and g:IsA"BasePart"then
		return {
			Instance = f,
			Position = g.Position,
		}
	end

return nil
end

const function e(f, g, h)
if os.clock() < (ao[f] or 0) then
		return false
	end

if ac.convert_field and not c() and (ad.Root.Position - g.Position).Magnitude >= 20 then
		return false
	end

return ag.GetCooldown(f, g.Instance, h) <= 0
end

const function f(g, h)
	if
		g == "Honey Wreath"
		and ac.convert_honey_mask_wreath
		and not ad.Character:FindFirstChild"Honey Mask"
and not ah"Honey Mask"
then
		return
	end

const i = ad.Task2
	const j = aj() and ag.DoToy(g, h)
	ad.Task2 = i

const k = j and am(function()
		return not ae.Cancelled and b() >= ac.convert_honey_at
	end, 2)

if not k and not ae.Cancelled then
		ao[g] = os.clock() + an
	end
end

const function g(h, i)
const j = ac.convert_allowed_instants
	const k = not ae.Passive
	const l = h.Eggs

const m = d"Honey Wreath"
if j["Honey Wreath"] and k and m and e("Honey Wreath", m, h) then
		f("Honey Wreath", m)
		return "restart"
	end

if j["Micro Converter"] and (l["Micro-Converter"] or 0) > 0 and c() then
		af.Event.PlayerActivesCommand{ Name = "Micro-Converter" }
h.PlayerActiveTimes["Micro-Converter"] = i
		return "used"
	end

if j["Ticket Converters"] and k and (l.Ticket or 0) > 0 then
		local n, o
		local p = math.huge

for q, r in { "Instant Converter", "Instant Converter B", "Instant Converter C" } do
			const s = d(r)
			const t = if s then (ad.Root.Position - s.Position).Magnitude else math.huge

if s and t < p and e(r, s, h) then
				n, o, p = r, s, t
			end
		end

if n and o then
			f(n, o)
			return "restart"
		end
	end

return nil
end

return {
	Run = g,
	GetBagPercentage = b,
}
end a.c9=function()local ab=a.cache.c9 if not ab then ab={c=aa()}a.cache.c9=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()

const ad = a.i()
const ae = ad.State

const af = a.d()
const ag = af.Cache

const ah = a.bw()
const ai = a.q().Find
const aj = a.bR().Move

const ak = a.c9()
const al = a.aG()
.Run
const am = a.c8().Equip

const an = a.f()
const ao = an.Context

const b = a.a()
const c = b.WaitWhile
const d = b.RunService
const e = b.LocalPlayer

local f const function g()
	f = nil
end

ad.Subscribe("convert_wait", g)
ad.Subscribe("convert_honey_at", g)

const function h()
const i = ak.GetBagPercentage()

if ae.convert_wait then
		const j = math.min(ae.convert_honey_at, 95)

if not f and i >= j then
			f = os.clock()
		elseif i < j then
			f = nil
		end
	end

return i
end

const function i()
	an.Humanoid.Health = 0
	e.CharacterAdded:Wait()
	ao.Cancelled = nil
	task.wait(1)
end

const function j(k)
const l = e.SpawnPos.Value.Position
	const m = an.Root

const n = workspace:GetServerTimeNow()
	const o = k.Whirligig

if (not o or n - o > 180) and (l - m.Position).Magnitude > 9 then
		af.Event.PlayerActivesCommand{
			Name = "Whirligig",
		}

const function p()
			if ao.Cancelled or ao.Cancelled2 then
				return false
			end

const q = l.X - m.Position.X
			const r = l.Z - m.Position.Z
			const s = q * q + r * r
			return s >= 81
		end

if not c(p, 4) or ao.Cancelled or ao.Cancelled2 then
			return false
		end
	end

return true
end

const function k()
if not ae.convert_balloon_bag then
		return false
	elseif not ae.convert_balloon_bloat then
		return true
	end

const l = af.GetBuffTile"Bubble Bloat"
const m = if l then l.Obj:FindFirstChild"BG"else nil
	const n = if m then m:FindFirstChild"Bar"else nil
	return n ~= nil and n:IsA"Frame"and n.Size.Y.Scale > 0.8
end

const function l(
	m,
	n,
	o,
	p,
	q
)
const r = an.FieldName
	if not r or af.GetBuffInfo"Festive Blessing"then
		return false
	end

const s = m.Eggs

const t = ae.convert_snowflake
		and o >= ae.convert_snowflake_at
		and (s.Snowflake or 0) > 0
		and (not n.Snowflake or p - n.Snowflake> 3)
		and not af.GetBuffInfo"Cool Breeze"

const u = ae.convert_coconut_stand
		and ae.convert_coconut_use
		and o >= ae.convert_coconut_use_at
		and (s.Coconut or 0) > 0
		and (not n.Coconut or p - n.Coconut> 10)

if not (t or u) or ai(q.Position) ~= r then
		return false
	end

if t then
		af.Event.PlayerActivesCommand{ Name = "Snowflake" }
n.Snowflake= p
		return true
	end

if u then
		af.Event.PlayerActivesCommand{ Name = "Coconut" }
n.Coconut= p
		return true
	end

return false
end

const function m(n, o, p)
if
		n
		and ae.convert_honey_mask
		and not o:FindFirstChild"Honey Mask"
and not am"Honey Mask"
then
		return "restart"
	end

if n and ae.convert_reset then
		i()
	elseif n and ae.convert_instant and ae.convert_allowed_instants.Whirligig then
		j(p or ag().PlayerActiveTimes)
	end

return "balloon"
end

const function n(
	o,
	p,
	q
)
if ao.Cancelled or ao.Cancelled2 then
		return nil
	end

const r = h()
	const s = if o then ag() else nil
	const t = if s then s.PlayerActiveTimes else nil
	const u = workspace:GetServerTimeNow()

if t then
		const v = t["Micro-Converter"]
		const w = t.Coconut

if v and u - v < 5 or w and u - w < 10 then
			return nil
		end
	end

const v = an.Character
	const w = an.Root

if s and t and l(s, t, r, u, w) then
		return nil
	end

if
		o
		and (
			ae.pop_star and (af.GetBuffInfo"Pop Star Aura"or af.GetBuffInfo"Tidal Surge")
			or ae.scorching and af.GetBuffInfo"Scorching Star Aura"
or ae.gummy_star and af.GetBuffInfo"Gummy Star Aura"
or af.GetBuffInfo"Festive Blessing"
)
	then
		return nil
	end

if
		s
		and not q
		and not p
		and ae.convert_honey
		and ae.convert_instant
		and r >= ae.convert_honey_at
	then
		const x = ak.Run(s, u)
		if x then
			return if x == "restart" then "restart" else nil
		end
	end

if p and r > 0 then
		return "honey"
	end

const x = if ae.convert_balloon then ag().HiveBalloon else nil

if p and x and k() then
		return "balloon"
	end

if x then
		const y = af.GetBuffInfo"Balloon Blessing"
if not y or 3600 - (u - y) <= ae.convert_balloon_at * 60 then
			return m(o, v, t)
		end
	end

if ae.convert_wait and (not f or os.clock() - f < ae.convert_wait_time) then
		return nil
	end

if
		(x or ae.convert_honey)
		and r >= ae.convert_honey_at
		and (
			not ae.convert_field
			or f == 0
			or an.FieldName and ai(w.Position) == an.FieldName
			or (w.Position - ah.MasterRoomShop).Magnitude < 20
		)
	then
		if x and k() then
			return m(o, v, t)
		end

if ae.convert_honey and not af.GetBuffInfo"Festive Blessing"then
			if ae.convert_reset then
				i()
			end

return "honey"
		end
	end

return nil
end

local o

ac.Add("convert", function(p, q)
	if not o then
		o = e.Honeycomb.Value
	end

if not o or (not q and not ae.convert_honey and not ae.convert_balloon) then
		return true
	end

const r = o.Phase
	const s = o.Platform.Value
	const t = n(true, r.Value ~= "Idle", q)

if not t and not q then
		return true
	elseif t == "restart" then
		return false
	end

const u = an.Console
if q then
		u.Status(true, "正在为 Robo Bear 挑战 转换蜂蜜")
	else
		u.Status(true, "正在转换：", t)
	end

while n(nil, true) and d.Heartbeat:Wait() do
		if not aj(e.SpawnPos.Value.Position, "Hive") then
			return false
		end

if ae.convert_balloon and ae.convert_enzymes and ag().HiveBalloon then
			al(p, { Skip = true, Enzymes = true })
		end

if ae.convert_cool_breeze and not af.GetBuffInfo"Cool Breeze"then
			const v = ag()
			const w = v.PlayerActiveTimes
			const x = workspace:GetServerTimeNow()

if (v.Eggs.Snowflake or 0) > 0 and (not w.Snowflake or x - w.Snowflake> 3) then
				af.Event.PlayerActivesCommand{ Name = "Snowflake" }
w.Snowflake= x
			end
		end

if s and r.Value == "Idle" then
			af.Button("Hives", nil, e, s)

c(function()
				return r.Value == "Idle"
			end, 2)

if r.Value == "Idle" then
				u.Error"按下转换按钮失败"
end
		end

if ae.convert_festive_gift then

end

c(function()
			return not ao.Cancelled
		end, 1)
	end

c(function()
		return not ao.Cancelled
	end, 5)

return not ao.Cancelled
end, { "ComboField", "NoField", "SkipConvert" })

ac.EnabledTasks.convert = true
return nil
end a.da=function()local ab=a.cache.da if not ab then ab={c=aa()}a.cache.da=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.c8().Equip

const ad = a.f()
const ae = a.i()
const af = ae.State

ab.Add("mask", function(ag)
	const ah = af.convert_default_mask
	const ai = ad.Character

const aj = not ai:FindFirstChild(ah) and not ac(ah)
	return not aj
end, { "ComboField", "SkipMask" })

const function ag()
	const ah = af.convert_honey_mask or af.convert_honey_mask_wreath
	ab.Cancel("mask", ah, ad.Task2, "Cancelled2", true)
end

ag()
ae.OnChange("convert_honey_mask", ag)
ae.OnChange("convert_honey_mask_wreath", ag)
return nil
end a.db=function()local ab=a.cache.db if not ab then ab={c=aa()}a.cache.db=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.bR()
const ae = a.bQ().Pathfind
const af = a.q()

ab.Add("move_to_field", function(ag)
	const ah = ac.Root
	const ai = ah.Position

const aj = ac.FieldName
	local ak = ac.FieldPosition

if not aj or not ak then
		return false
	end

if af.Find(ai) == aj then
		return true
	end

if not ad.GummyLeave() then
		return false
	end

const al = ag.Origin
	if al and af.Find(al) == aj then
		ak = al
	elseif aj == "Coconut Field" then
		ak += Vector3.new(0, 0, -10)
	end

if not ae(ak, aj) then
		return false
	end

return af.Find(ah.Position) == aj
end, { "NoField" })

ab.EnabledTasks.move_to_field = true
return nil
end a.dc=function()local ab=a.cache.dc if not ab then ab={c=aa()}a.cache.dc=ab end return ab.c end end do local function aa()a.b()

return function(ac)
const ad = ac.Avoid or {}
	ac.Avoid = ad

ac.SkipMask = true
	ac.SkipMats = true
	ac.SkipConvert = true
	ac.SkipSprinklers = true
	ac.SkipAvoidMobs = true
	ac.SkipStatus = true

return ad
end
end a.dd=function()local ab=a.cache.dd if not ab then ab={c=aa()}a.cache.dd=ab end return ab.c end end do local function aa()a.b()

const ac = a.i().State
const ad = a.aG()
.Run

return function(ae, af)
	const ag = if ac.stingers then ac.stingers_wl[af] else nil
	const ah = if ac.starsaw then ac.starsaw_wl[af] else nil

if ag or ah then
		ad(ae, {
			Skip = true,
			Stingers = ag,
			StarSaw = ah,
		})
	end
end
end a.de=function()local ab=a.cache.de if not ab then ab={c=aa()}a.cache.de=ab end return ab.c end end do local function aa()const ab = a.l()
const ac = a.f()

const ad = a.F().Items

const ae = a.dd()
const af = a.de()

local ag

ab.Add("avoid_mondo", function(ah)
	if ac.FieldName ~= "Mountain Top Field" then
		ag = nil
		return true
	end

const ai = ad.Mondo
	if not ai then
		ab.EnabledTasks.avoid_mondo = nil
		ag = nil
		return true
	end

if not ag or not ag.Parent then
		const aj = ai:FindFirstChild"HumanoidRootPart"
ag = if aj and aj:IsA"BasePart"then aj else nil
	end

if not ag then
		return true
	end

af(ah, "Mondo Chick")

const aj = ae(ah)
	aj[ag] = 40

ah.Range = nil
	return true
end, { "NoField" })
return nil
end a.df=function()local ab=a.cache.df if not ab then ab={c=aa()}a.cache.df=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()
const ad = a.F().Items
const ae = a.a()
.LocalPlayer

const af = a.dd()
const ag = a.de()

local ah
ab.Add("avoid_snail", function(ai)
	const aj = ad.StumpSnail

if not aj then
		ab.EnabledTasks.avoid_snail = nil
		ah = nil
		return true
	end

if ac.FieldName ~= "Stump Field" then
		ah = nil
		return true
	end

if ah and not ah.Parent then
		ah = nil
	end

if not ah then
		const ak = aj:FindFirstChild"Target"
const al = aj:FindFirstChild"HumanoidRootPart"

if al and al:IsA"BasePart"and ak and ak:IsA"ObjectValue"then
			const am = ak.Value

if am and am.Name == ae.Name then
				ah = al
			end
		end
	end

if not ah then
		return true
	end

ag(ai, "Stump Snail")

const ak = af(ai)
	ak[ah] = 25

ai.Range = nil
	return true
end, { "NoField" })
return nil
end a.dg=function()local ab=a.cache.dg if not ab then ab={c=aa()}a.cache.dg=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.F().Items
const ae = a.dd()

ab.Add("avoid_vicious", function(af)
	const ag = ad.Vicious

if not ag then
		ab.EnabledTasks.avoid_vicious = nil
		return true
	end

if ag.Field ~= ac.FieldName then
		return true
	end

const ah = ae(af)
	for ai, aj in ad.Avoid do
		ah[ai] = aj
	end

af.Origin = ag.Root.Position
	af.Range = 30

local ai = workspace.Particles.WTs:FindFirstChild"WaitingThorn"
if ai and ai:IsA"BasePart"then
		af.NoFarm = true
		af.Origin = ai.Position + Vector3.new(0, 0, 5)
		af.Range = 6
	end

return true
end, { "NoField" })
return nil
end a.dh=function()local ab=a.cache.dh if not ab then ab={c=aa()}a.cache.dh=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()
const ad = a.f()

const ae = a.dd()
const af = a.F().Items.Aphid

local ag
local ah

ac.Add("avoid_aphid", function(ai)
	if ag and ah and (not ag.Parent or ah.Field ~= ad.FieldName) then
		ag = nil
		ah = nil
	end

if not ag then
		for aj, ak in af do
			if ak.Field == ad.FieldName then
				ag = aj
				ah = ak
				break
			end
		end
	end

const aj = ag
	const ak = ah

if not aj or not ak then
		return true
	end

const al = ae(ai)
	al[ak.Root] = 20

ai.Origin = ak.Root.Position
	ai.Range = 60

return true
end, { "NoField" })
return nil
end a.di=function()local ab=a.cache.di if not ab then ab={c=aa()}a.cache.di=ab end return ab.c end end do local function aa()
return nil
end a.dj=function()local ab=a.cache.dj if not ab then ab={c=aa()}a.cache.dj=ab end return ab.c end end do local function aa()a.b()

return function(ac, ad, ae)
const af, ag, ah = ad.X, ad.Y, ad.Z
	const ai = ae.X - af
	const aj = ae.Y - ag
	const ak = ae.Z - ah

const al = ai * ai + aj * aj + ak * ak

for am, an in ac do
		const ao = if typeof(am) == "Vector3" then am else am.Position
		const b = an * an

const c, d, e = ao.X - af, ao.Y - ag, ao.Z - ah

const f, g, h = c - ai, d - aj, e - ak
		if f * f + g * g + h * h < b then return true end

const i = c * c + d * d + e * e
		if i <= b then continue end

const j = c * ai + d * aj + e * ak

if j > 0 and j < al then
			const k = j / al

const l = c - ai * k
			const m = d - aj * k
			const n = e - ak * k

if l * l + m * m + n * n < b then
				return true
			end
		end
	end

return false
end
end a.dk=function()local ab=a.cache.dk if not ab then ab={c=aa()}a.cache.dk=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.a()
.RunService

return function(
	ae,
	af,
	ag,
	ah,
	ai,
	aj)
const ak, al = ac.Root, ac.Humanoid
	local am = ak.Position

const an = os.clock()
	local ao = 0

while true do
		if ae.Cancelled or ae.Cancelled2 or not af[ag] then
			return false
		end

const b = ak.Position
		const c = ah.X - b.X
		const d = ah.Z - b.Z
		const e = c * c + d * d

if e < ai then
			break
		end

al:Move(Vector3.new(c, 0, d).Unit, false)
		const f = ad.PreRender:Wait()

const g = ak.Position
		const h = g - am

if os.clock() - an > 0.2 and h:Dot(h) < 0.01 then
			ao += f
			if ao > 0.1 then
				return true
			end
		else
			am = g
			ao = 0
		end
	end

while not ae.Cancelled and not ae.Cancelled2 and af[ag] do
		if aj then
			al:Move(Vector3.zero, false)
			ad.PreRender:Wait()
		else
			ad.Heartbeat:Wait()
		end
	end

return true
end
end a.dl=function()local ab=a.cache.dl if not ab then ab={c=aa()}a.cache.dl=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.i().State
const ae = a.F().Items.ComboCoconut

const af = a.r()
const ag = a.dk()

const ah = a.d()
.GetBuffInfo
const ai = a.dl()

ab.Add("combo", function(aj, ak)
	if not next(ae) then
		ab.EnabledTasks.combo = nil
		return true
	end

const al = ac.FieldName
	if not al then return false end

if ad.combo_amount < 100 then
		const am, an = ah"Coconut Combo"
		if am and an and workspace:GetServerTimeNow() - am < 10 and an >= ad.combo_amount then
			return true
		end
	end

const am = ac.Humanoid.WalkSpeed
	const an = ac.Root.Position

const ao = os.clock()
	local b

for c, d in ae do
		if af(c, d, ae, c) ~= al then
			continue
		end

if ak then
			const e = c.X - an.X
			const f = c.Z - an.Z
			const g = e * e + f * f

const h = math.sqrt(g) / am
			const i = ao + h

if d.End - i > 1 then
				continue
			end
		end

if aj.Avoid and ag(aj.Avoid, an, c) then
			continue
		end

b = c
		break
	end

if not b then
		return true
	end

return ai(aj, ae, b, b, 64, ak)
end, { "NoFarm", "NoWait" })
return nil
end a.dm=function()local ab=a.cache.dm if not ab then ab={c=aa()}a.cache.dm=ab end return ab.c end end do local function aa()

return nil
end a.dn=function()local ab=a.cache.dn if not ab then ab={c=aa()}a.cache.dn=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()
const ad = a.i().State
const ae = a.p()

const af = a.n()
const ag = a.bR().FarmParticle
const ah = a.dk()

const ai = a.d()
const aj = ai.Event
const ak = ai.Cache

const al= {
	["Silver Soakers"] = {
		Vector3.new(-12, 0, -12),
		Vector3.new(12, 0, 12),
	},
	["Golden Gushers"] = {
		Vector3.new(12, 0, -12),
		Vector3.new(-16, 0, -12),
		Vector3.new(0, 0, 12),
	},
	["Diamond Drenchers"] = {
		Vector3.new(-16, 0, 0),
		Vector3.new(16, 0, 0),
		Vector3.new(0, 0, 16),
		Vector3.new(0, 0, -16),
	},
}

ab.Add("sprinklers", function(am)
	const an = ac.FieldName
	const ao = ac.FieldPosition

if not an or not ao then
		return true
	end

const b = am.OneSprinkler
	const c = if b then ac.SprinklersSpot == b else ac.SprinklersField == an

const d = ad.follow ~= "None" and ad.follow_sprinkler_only
	if c or d and ae.Field ~= an then
		return true
	end

const e = ak().EquippedSprinkler
	local f

if b then
		f = { b }
	elseif e == "The Supreme Saturator" or e == "Basic Sprinkler" then
		f = { ao }
	else

const g = if e then al[e] else nil
		if not g then return true end

f = {}
		for h, i in g do
			f[h] = ao + i
		end
	end

if am.Avoid then
		for g, h in f do
			if ah(am.Avoid, ac.Root.Position, h) then
				return true
			end
		end
	end

const g = #f
	for h, i in f do
		if am.Cancelled or am.Cancelled2 or not ag(i, 4) then
			return false
		end

task.wait(0.1)
		if h > 1 then
			af.Jump()
			task.wait(0.2)
		end

const j = af.WaitUntilLanded(ac.Character, ac.Humanoid)
		if not j or am.Cancelled or am.Cancelled2 then
			return false
		end

aj.PlayerActivesCommand{
			Name = "Sprinkler Builder",
		}

if h < g then
			task.wait(0.8)
		end
	end

ac.SprinklersField = if b then nil else an
	ac.SprinklersSpot = b
	return true
end, { "ComboField", "NoFarm", "SkipSprinklers" })
return nil
end a.dp=function()local ab=a.cache.dp if not ab then ab={c=aa()}a.cache.dp=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.aG()
.Run

const ad = a.f()
const ae = a.i()const af = ae.State

ab.Add("materials", function(ag)
	if not af.materials and not ag.Gumdrops then
		ab.EnabledTasks.materials = nil
		return true
	end

return ac(ag, {
		Gumdrops = ag.Gumdrops,
	})
end, { "SkipMats" })

const function ag()
	ab.Cancel("materials", af.materials, ad.Task2, "Cancelled2", true)
end

ag()
ae.OnChange("materials", ag)
return nil
end a.dq=function()local ab=a.cache.dq if not ab then ab={c=aa()}a.cache.dq=ab end return ab.c end end do local function aa()
return function(ab, ac, ad)
	if ac and ad then
		const ae = ab.X - ac.X
		const af = ab.Z - ac.Z
		const ag = ae * ae + af * af

if ag > ad * ad then
			return false
		end
	end

return true
end
end a.dr=function()local ab=a.cache.dr if not ab then ab={c=aa()}a.cache.dr=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.F().Items
const ae = ad.Flame

const af = a.r()
const ag = a.dr()
const ah = a.dk()

const ai = a.i().State
const aj = a.d()
.GetBuffInfo
const ak = a.bR().FarmParticle

const al = 15
const am = al * al

ab.Add("xflame", function(an)
	const ao = ac.FieldName
	const b = ac.FieldPosition
	const c = ac.FieldSize

if not ao or not b or not c then
		return false
	end
local d, e =aj"Scorching Star Aura"
if not e or ai.scorching_score ~= 0 and e > ai.scorching_score then
		return true
	end

const f, g = aj"Precision"
const h = f and ai.precise and g == 10 and workspace:GetServerTimeNow() - f > 40

if h then

if ab.EnabledTasks.precise then
			const i = ad.Precise
			const j = ad.PreciseCollected

if not next(i) then
				ab.EnabledTasks.precise_avoid = nil
				ab.EnabledTasks.precise_maintain = nil
				ab.EnabledTasks.precise = nil
			else
				const k = ac.Humanoid.WalkSpeed
				const l = ac.Root.Position

local m
				local n, o

for p, q in i do
					if q.Touched or q.Field ~= ao or j[p] then
						continue
					end

const r = q.Position
					const s = r.X - l.X
					const t = r.Z - l.Z
					const u = s * s + t * t

if q.End - os.clock() - 0.5 < math.sqrt(u) / k then
						continue
					end

if o and u >= o or an.Avoid and ah(an.Avoid, l, r) then
						continue
					end

m = p
					n = r
					o = u
				end

if n then
					ak(n, 6, i, m, nil, true)
					return false
				end
			end
		end

const i = ad.Field[ao]
		if not i then
			return false
		end

const j = i.BuffToken
		const k = ac.Root.Position

local l
		local m, n

for o, p in j do
			const q = p.Pos
			if p.Name ~= "Precision" or not an.IgnoreHeight and math.abs(q.Y - k.Y) > 6 then
				continue
			end

const r = q.X - k.X
			const s = q.Z - k.Z
			const t = r * r + s * s

if n and t >= n or an.Avoid and ah(an.Avoid, k, q) then
				continue
			end

l = o
			m = q
			n = t
		end

if m and not ak(m, 4, j, l, true) then
			return true
		end
	end

const i = {}

for j, k in ae do

if af(j, k, ae, j) ~= ao
			or not ag(j, an.Origin, an.Range)
		then
			continue
		end

i[j] = true
	end

const j = ac.Root.Position
	const k = j.Y

const l = c.X * 0.5
	const m = c.Z * 0.5

local n = 0
	local o, p

for q = b.X - l, b.X + l, 3 do
		for r = b.Z - m, b.Z + m, 3 do
			local s = 0
			local t = 0

for u in i do
				const v = u.X - q
				const w = u.Z - r
				const x = v * v + w * w

if x <= am then
					s += 1
					t += x
				end
			end

if
				(s > n or p and s == n and s > 0 and t < p)
				and not (an.Avoid and ah(an.Avoid, j, Vector3.new(q, k, r)))
			then
				p = t
				n = s
				o = Vector3.new(q, 0, r)
			end
		end
	end

return if o then ak(o, 5) else true
end, { "NoFarm" })
return nil
end a.ds=function()local ab=a.cache.ds if not ab then ab={c=aa()}a.cache.ds=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.F().Items
const ae = ad.Precise

const af = a.i().State
const ag = a.dk()

const ah = a.bR().FarmParticle
const ai = a.d()
.GetBuffInfo
const aj = a.a()
.WaitWhile

ab.Add("xflame_lineup", function(ak)
	const al = ac.FieldName
	const am = ac.FieldPosition

if not al or not am then
		return false
	end

const an = ad.XFlame
	const ao = ad.Scorching

if
		not an or an < 18
		or not ai"Scorching Star Aura"and (not ao or ao < af.xflame_tokens)
	then
		return true
	end

const b = if an >= 22 then 30 else 40
	ak.Range = b

ak.Origin = am
	ak.XFlame = true

if not ab.EnabledTasks.precise then
		return true
	end

if not next(ae) then
		ab.EnabledTasks.precise_avoid = nil
		ab.EnabledTasks.precise_maintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

const c = ac.Humanoid.WalkSpeed
	const d = ac.Root.Position

local e
	local f, g

for h, i in ae do
		if i.Field ~= al then
			continue
		end

const j = i.Position
		const k = j.X - am.X
		const l = j.Z - am.Z
		const m = k * k + l * l

const n = Vector3.new(j.X - d.X, 0, j.Z - d.Z).Magnitude

if i.End - os.clock() - 0.5 < n / c then
			continue
		end

if
			g and m >= g
			or m > b * b
			or ak.Avoid and ag(ak.Avoid, d, j)
		then
			continue
		end

e = h
		f = j
		g = m
	end

if not f or not ah(f, 6, ae, e, nil, true) then
		return true
	end

aj(function()
		return not ak.Cancelled and not ak.Cancelled2 and e ~= nil and ae[e] ~= nil
	end, 4)

return true
end, { "Avoid", "NoFarm", "Range", "Origin" })
return nil
end a.dt=function()local ab=a.cache.dt if not ab then ab={c=aa()}a.cache.dt=ab end return ab.c end end do local function aa()const ab = a.l()
const ac = a.f()

const ad = a.i().State
const ae = a.d()
.GetBuffInfo

const af = a.F().Items
const ag = af.PreciseCollected
const ah = af.PreciseGroup
const ai = af.Precise

const aj = a.dr()
const ak = a.dk()

const al = a.a()
const am = al.LocalPlayer.CoreStats
const an = am.Capacity
const ao = am.Pollen

ab.Add("precise_avoid", function(b)
	if not next(ai) then
		ab.EnabledTasks.precise_avoid = nil
		ab.EnabledTasks.precise_maintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

const c = ac.FieldName
	if not c then return false end

const d = ad.convert_precise_stand
		and ao.Value / an.Value * 100 >= ad.convert_precise_stand_at

if not ad.precise and not d then
		return true
	end

const e, f = ae"Precision"

local g = if ad.scorching then ae"Scorching Star Aura"else nil

if g then
		local h = 0
		for i in af.PreciseMark do
			h += 1
		end

if h < 3 then
			g = false
		end
	end

const h = e
		and not g
		and ad.precise_mark
		and f == 10
		and workspace:GetServerTimeNow() - e < 30

const i = ac.Humanoid.WalkSpeed
	const j = ac.Root.Position

local k, l
	local m, n

for o, p in ai do
		if p.Touched or p.Field ~= c or ag[o] then
			continue
		end

local q = "Collect"
		if h then
			q = nil
			local r = 0
			const s = ah[o]

for t, u in ah do
				if s == u then
					r += 1
					const v = ai[t]

if v and not v.Mark and v.Touched then
						q = "Collect"
					end
				end
			end

if not q then
				if r == 3 and p.Mark then
					q = "Purple"
				else
					const t = b.Avoid or {}
					b.Avoid = t

t[p.Position] = 8
				end
			end
		end

if q then
			const r = p.Position
			const s = r.X - j.X
			const t = r.Z - j.Z
			const u = s * s + t * t

if p.End - os.clock() - 0.5 < math.sqrt(u) / i then
				continue
			end

if
				n and u >= n
				or b.XFlame and not aj(r, b.Origin, b.Range)
				or b.Avoid and ak(b.Avoid, j, r)
			then
				continue
			end

k = o
			m = r
			n = u
			l = q
		end
	end

if k and l and m then
		b.Precise = {
			ID = k,
			Action = l,
			Pos = m,
		}
	end

return true
end, { "NoFarm" })
return nil
end a.du=function()local ab=a.cache.du if not ab then ab={c=aa()}a.cache.du=ab end return ab.c end end do local function aa()const ab = a.l()
const ac = a.f()
const ad = a.d()
.GetBuffInfo

ab.Add("precise_maintain", function(ae)
	if not ae.Precise then
		return true
	end

const af, ag = ad"Precision"	if af and ag and ag >= 10 and workspace:GetServerTimeNow() - af <= 40 then
		return true
	end

for ah, ai in ab.Fallback do
		if ai.Name == "precise" then
			ac.Task2 = ai
			return ai.FN(ae)
		end
	end

return true
end, { "NoFarm" })
return nil
end a.dv=function()local ab=a.cache.dv if not ab then ab={c=aa()}a.cache.dv=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()

const ad = a.dl()
const ae = a.r()
const af = a.dr()
const ag = a.dk()

const function ah(ai, aj)
const ak, al = aj.X - ai.X, aj.Z - ai.Z
	return math.sqrt(ak * ak + al * al)
end

const function ai(aj, ak, al)
return ak < aj.ArriveTime and (not al or aj.EndTime - ak <= 1)
end

const function aj(ak, al, am, an)
return ak > am or (ak == am and al < an)
end

return function(
	ak,
	al,
	am,
	an,
	ao,
	b,
	c,
	d
)
const e = math.sqrt(ao)

while not ak.Cancelled and not ak.Cancelled2 do
		const f = ac.Root.Position
		const g = ac.Humanoid.WalkSpeed

const h = os.clock()
		const i = ak.Avoid
		const j= {}

for k, l in al do
			const m, n, o = an(k, l)

if
				not m
				or n <= h
				or (b and not af(m, ak.Origin, ak.Range))
			then
				continue
			end

if ae(m, l, al, k) == am then
				j[#j + 1] = {
					Id = k,
					Pos = m,
					Weight = o,
					ArriveTime = n,
					EndTime = (l ).End,
				}
			end
		end

table.sort(j, function(k, l)
			return k.EndTime < l.EndTime
		end)

const k = #j
		local l, m, n = 0, math.huge, math.huge

const o = table.create(k, 0)
		const p = table.create(k, 0)
		local q

for r = k, 1, -1 do
			const s = j[r]
			const t = s.Pos

local u = s.EndTime
			local v = s.Weight

if g > 0 then
				for w = r + 1, k do
					const x = j[w]
					if x.ArriveTime <= s.EndTime then
						continue
					end

const y = s.Weight + o[w]
					const z = p[w]

if not aj(y, z, v, u) then
						continue
					end

const A = ah(t, x.Pos)
					const B = s.EndTime + A / g

if
						not ai(x, B, c)
						or i and ag(i, t, x.Pos)
					then
						continue
					end

v = y
					u = z
				end
			end

o[r] = v
			p[r] = u

if aj(l, m, v, u) then
				continue
			end

const w = l == v and m == u
			const x = ah(f, t)

const y = if x < e
				then h
				elseif g > 0 then h + (x - e + 0.1) / g
				else math.huge

if
				not ai(s, y, c)
				or (w and y >= n)
				or i and ag(i, f, t)
			then
				continue
			end

q = s
			l = v
			m = u
			n = y
		end

if not q then
			return true
		end

if d then
			ak.Priority = d
		end

if not ad(ak, al, q.Id, q.Pos, ao, c) then
			return false
		end
	end

return true
end
end a.dw=function()local ab=a.cache.dw if not ab then ab={c=aa()}a.cache.dw=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()
const ad = a.f()

const ae = a.F().Items.Shower
const af = a.dw()

const function ag(ah, ai)
return ah, math.min(ai.Start + 1.75, ai.End), 1
end

ac.Add("showers", function(ah, ai)
	if not next(ae) then
		ac.EnabledTasks.showers = nil
		return true
	end

const aj = ad.FieldName
	if not aj then return false end

return af(ah, ae, aj, ag, 25, true, ai)
end, { "NoFarm", "NoWait" })
return nil
end a.dx=function()local ab=a.cache.dx if not ab then ab={c=aa()}a.cache.dx=ab end return ab.c end end do local function aa()a.b()

const ac = 3
const ad = (ac * 2) ^ 2
const ae = 1

const function af(ag, ah, ai)
	ag[ah][ai] = ""
	ag[ai][ah] = ""
end

const function ag(ah, ai)
const aj = if ai > ac then ai - ac else ai
	const ak = aj // ac
	const al = ah - (ak * ac) * 0.5
	return al, ak + 1
end

const function ah(ai, aj)
const ak, al, am = aj.X, aj.Y, aj.Z

for an, ao in ai do
		const b = ao.X - ak
		const c = ao.Y - al
		const d = ao.Z - am

if b * b + c * c + d * d < ao.RadiusSquared then
			return true
		end
	end

return false
end

return function(ai, aj, ak)
	const al, am = ag(ai.X, aj.X)
	const an, ao = ag(ai.Z, aj.Z)
	const b = math.floor(ai.Y - aj.Y * 0.5 + ae)

const c= {}
	const d= {}

const e= {}
	const f= {}

if ak then
		for g, h in ak do
			const i = if typeof(g) == "Vector3" then g else g.Position

table.insert(f, {
				X = i.X,
				Y = i.Y,
				Z = i.Z,
				RadiusSquared = h * h,
			})
		end
	end

const g = #f > 0
	local h = 1

for i = 1, am do
		const j = math.floor(al + ac * (i - 1))
		const k= {}

for l = 1, ao do
			const m = math.floor(an + ac * (l - 1))
			const n = Vector3.new(j, b, m)

if not g or not ah(f, n) then
				const o = h
				h += 1

c[o] = n
				d[o] = {}
				k[l] = o
			end
		end

e[i] = k
	end

for i = 1, am do
		const j = e[i - 1]
		const k = e[i]
		const l = e[i + 1]

for m = 1, ao do

const n = k[m]
			if not n then continue end

const o = k[m + 1]
			if o then
				af(d, n, o)
			end

if l then
				const p = l[m]
				if p then
					af(d, n, p)
				end

const q = l[m + 1]
				if q then
					af(d, n, q)
				end
			end

if j then
				const p = j[m + 1]
				if p then
					af(d, n, p)
				end
			end
		end
	end

const i= {}
	local j = 0

for k = 1, am do
		const l = e[k]
		const m = k == 1 or k == am

for n = 1, ao do

const o = l[n]
			if not o then continue end

if not next(d[o]) then
				c[o] = nil
				d[o] = nil
			elseif m or n == 1 or n == ao then
				j += 1
				i[j] = o
			end
		end
	end

for k = 1, j - 1 do
		const l = i[k]
		const m = d[l]
		const n = c[l]
		const o, p, q = n.X, n.Y, n.Z

for r = k + 1, j do
			const s = i[r]

if not m[s] then
				const t = c[s]
				const u = t.X - o
				const v = t.Y - p
				const w = t.Z - q

if u * u + v * v + w * w < ad then
					af(d, l, s)
				end
			end
		end
	end

return c, d
end
end a.dy=function()local ab=a.cache.dy if not ab then ab={c=aa()}a.cache.dy=ab end return ab.c end end do local function aa()a.b()

const ac = a.dy()

local ad

const function ae(af, ag, ah, ai)
if af.FieldPosition ~= ag or af.FieldSize ~= ah then
		return false
	end

local aj = 0

if ai then
		for ak, al in ai do
			aj += 1

if
				af.Avoid[ak] ~= al
				or typeof(ak) ~= "Vector3" and af.Positions[ak] ~= ak.Position
			then
				return false
			end
		end
	end

return aj == af.AvoidCount
end

return function(af, ag, ah)
const ai = ad
	if ai and ae(ai, af, ag, ah) then
		return ai
	end

const aj= {}
	local ak = 0

if ah then
		for al in ah do
			ak += 1
			if typeof(al) ~= "Vector3" then
				aj[al] = al.Position
			end
		end
	end

const al, am = ac(af, ag, ah)
	const an = {}

for ao in al do
		table.insert(an, ao)
	end

const ao= {
		FieldPosition = af,
		FieldSize = ag,
		Avoid = if ah then table.clone(ah) else {},
		Positions = aj,
		AvoidCount = ak,
		Waypoints = al,
		Connections = am,
		PointIds = an,
	}

ad = ao
	return ao
end
end a.dz=function()local ab=a.cache.dz if not ab then ab={c=aa()}a.cache.dz=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.i().State
const ae = a.bR().FarmParticle
const af = a.dk()

const ag = a.F().Items
const ah = ag.Precise
const ai = ag.PreciseCollected

const aj = a.dz()
const ak = a.bQ().GetPath
const al = a.d()
.GetBuffInfo

const am = a.a()
const an = am.RunService
const ao = am.WaitWhile

const b = am.LocalPlayer.CoreStats
const c = b.Capacity
const d = b.Pollen

ab.Add("precise", function(e)
	const f = e.Precise
	if not f then
		return true
	end

local g = ad.convert_precise_stand
		and d.Value / c.Value * 100 >= ad.convert_precise_stand_at

local h = f.ID
	local i = f.Pos

if f.Action == "Purple" then
		const j = ac.FieldPosition
		const k = ac.FieldSize

if not j or not k then
			return true
		end

const l = aj(j, k, e.Avoid)
		const m = ak(ac.Root.Position, i, nil, nil, l.Waypoints, l.Connections)

if e.Cancelled or e.Cancelled2 then
			return false
		elseif not m then
			const n = ac.Console			n.Warn"未找到精确路线"

ai[h] = true
			return false
		else
			for n, o in m do
				if not ae(o.Position, 4, ah, h) then
					return false
				end
			end

g = ad.convert_precise_stand
				and d.Value / c.Value * 100 >= ad.convert_precise_stand_at

ai[h] = true

if g or ad.convert_precise_stand and not al"Scorching Star Aura"then
				e.Priority = ab.Priorities.precise_avoid
				const n = os.clock() + 4

while not e.Cancelled and not e.Cancelled2 and ah[h] and os.clock() < n do
					an.Heartbeat:Wait()
				end
			end

return true
		end
	elseif g then

const j = ac.FieldName
		if not j then return false end

const k = ac.Root
		const l = ac.Humanoid.WalkSpeed
		const m = os.clock() + 4

while i and os.clock() < m and an.Heartbeat:Wait() do
			if not ae(i, 6, ah, h, nil, true) then
				return false
			end

local n, o = 0, 0
			local p, q, r

for s, t in ah do
				o += 1

if
					not t.Touched
					and t.Field == j
					and not ai[s]
					and not (e.Avoid and af(e.Avoid, k.Position, t.Position))
				then
					const u = t.Position.X - k.Position.X
					const v = t.Position.Z - k.Position.Z
					const w = u * u + v * v

if t.End - os.clock() - 0.5 < math.sqrt(w) / l then
						continue
					end

n += 1
					if not r or w < r then
						q = t.Position
						r = w
						p = s
					end
				end
			end

if o > 2 and n == 0 then
				e.Priority = ab.Priorities.precise_avoid

ao(function()
					return not e.Cancelled and not e.Cancelled2 and h ~= nil and ah[h] ~= nil
				end, 4)

return true
			else
				i = q
				h = p
			end
		end
	elseif not ae(i, 6, ah, h, nil, true) then
		return true
	end

return true
end, { "NoFarm" })
return nil
end a.dA=function()local ab=a.cache.dA if not ab then ab={c=aa()}a.cache.dA=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.bR().FarmParticle

const ae = a.r()
const af = a.dr()
const ag = a.dk()

const ah = a.a()
const ai = ah.RunService
const aj = ah.WaitWhile

return function(
	ak,
	al,
	am
)

const an = ac.FieldName
	if not an then return false end

const ao = ac.Root.Position

local b
	local c, d

for e, f in al do
		if am(e, f) then
			continue
		end

const g = f.Position
		if ae(g, f, al, e) ~= an then
			continue
		end

const h = g.X - ao.X
		const i = g.Z - ao.Z
		const j = h * h + i * i

if
			d and j >= d
			or ak.XFlame and not af(g, ak.Origin, ak.Range)
			or ak.Avoid and ag(ak.Avoid, ao, g)
		then
			continue
		end

b = e
		c = f
		d = j
	end

if not c or not b then
		return true
	end

if not ad(c.Position, 4, al, b) then
		return false
	end

aj(function()
		return not ak.Cancelled
			and not ak.Cancelled2
			and c ~= nil
			and not c.ChargeStart
			and b ~= nil
			and al[b] ~= nil
	end, 1.5)

while
		not ak.Cancelled
		and not ak.Cancelled2
		and c.ChargeStart
		and os.clock() - c.ChargeStart < 1
	do
		ai.Heartbeat:Wait()
	end

return not ak.Cancelled and not ak.Cancelled2
end
end a.dB=function()local ab=a.cache.dB if not ab then ab={c=aa()}a.cache.dB=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.i()

const ad = a.F().Items
const ae = ad.DupedSmiley

const af = a.aO()
const ag = a.T()

const ah = a.d()
.GetBuffInfo

const ai = a.dB()

const aj = {
	scorching = "Scorching Star Aura",
	inspire = "Inspire",
	focus = "Focus",
	red = "Red Boost",
	blue = "Blue Boost",
}

ab.Add("duped_smiley", function(ak)
	if not next(ae) then
		ab.EnabledTasks.duped_smiley = nil
		return true
	end

local al = true
	if ac.State.smiley then
		for am, an in af do
			const ao = an.value
			if not ac.Values[`smiley_{ao}`] then
				continue
			end

if ao == "morph" then
				for b in ag do
					if ah(b) then
						al = false
						break
					end
				end

if not al then
					break
				end
			elseif ao == "love" and not ah"Baby Love"then
				al = false
				break
			elseif aj[ao] then
				const b = ac.Values[`smiley_{ao}_min`]
				if type(b) ~= "number" then
					continue
				end
local c, d =ah(aj[ao])
				if not d or d < b then
					al = false
					break
				end
			elseif ao == "duped" then
				local b = 0

for c in ad.DupedIdMap do
					b += 1
				end

if b < ac.State.smiley_duped_min then
					al = false
					break
				end
			elseif ao == "marks" then
				local b = 0

for c in ad.Mark do
					b += 1
				end

if b < ac.State.smiley_marks_min then
					al = false
					break
				end
			end
		end
	end

return ai(ak, ae, function(am, an)
		return not al and an.End - os.clock() > 6
	end)
end, { "NoFarm" })
return nil
end a.dC=function()local ab=a.cache.dC if not ab then ab={c=aa()}a.cache.dC=ab end return ab.c end end do local function aa()
const ab = a.l()

const ac = a.i().State
const ad = a.M().State.Tasks

const ae = a.F().Items.DupedBear
const af = a.T()

const ag = a.d()
.GetBuffInfo

const ah = a.dB()

const ai = {}
for aj, ak in af do
	ai[ak] = aj
end

ab.Add("duped_bear", function(aj)
	if not next(ae) then
		ab.EnabledTasks.duped_bear = nil
		return true
	end

if not ac.duped_tokens and not ad.DupedTokens then
		return true
	end

return ah(aj, ae, function(ak, al)
		return al.End - os.clock() > 6 and ag(ai[al.Icon]) ~= nil
	end)
end, { "NoFarm" })
return nil
end a.dD=function()local ab=a.cache.dD if not ab then ab={c=aa()}a.cache.dD=ab end return ab.c end end do local function aa()const ab = a.l()
const ac = a.i().Values
const ad = a.f()

const ae = a.M().State.Tasks
const af = a.F().Items.Field
const ag = a.bR().FarmParticle

const ah = a.dr()
const ai = a.dk()

ab.Add("petals", function(aj)
	const ak = ae.Petals
	if not ac.petals and not ak then
		return true
	end

const al = ad.FieldName
	const am = if al then af[al] else nil
	const an = if am then am.Petal else nil

if not an then
		return false
	end

const ao = ad.Root
	const b = ao.Position

local c
	local d, e
	local f = -1

for g, h in an do
		const i = if h.Color then string.lower(h.Color) else nil
		if i and not ak and not ac[`petals_{i}`] then
			continue
		end

const j = if i then ac[`petals_{i}_prio`] else nil
		const k = if type(j) == "number" then j else 0

const l = g.X - b.X
		const m = g.Z - b.Z
		const n = l * l + m * m

if
			k < f
			or (k == f and e and n >= e)
			or not ah(g, aj.Origin, aj.Range)
			or aj.Avoid and ai(aj.Avoid, b, g)
		then
			continue
		end

c = g
		d = g
		f = k
		e = n
	end

return if d and c then ag(d, 5, an, c, true) else true
end, { "NoFarm" })
return nil
end a.dE=function()local ab=a.cache.dE if not ab then ab={c=aa()}a.cache.dE=ab end return ab.c end end do local function aa()
const ab = a.l()

const ac = a.M().State.Tasks
const ad = a.F().Items.DupedTokens

const ae = a.i().State

const af = a.dB()

ab.Add("duped_tokens", function(ag)
	if not next(ad) then
		ab.EnabledTasks.duped_tokens = nil
		return true
	end

if not ae.duped_tokens and not ac.DupedTokens then
		return true
	end

return af(ag, ad, function(ah, ai)
		if not ac.DupedTokens then
			const aj = ai.Name
			if not aj or not ae.duped_tokens_wl[aj] then
				ad[ah] = nil
				return true
			end
		end

return false
	end)
end, { "NoFarm" })
return nil
end a.dF=function()local ab=a.cache.dF if not ab then ab={c=aa()}a.cache.dF=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()
const ad = a.f()

const ae = a.i().State
const af = a.F().Items.Coconut

const ag = a.dw()

const ah = a.a()
const ai = ah.LocalPlayer.CoreStats
const aj = ai.Capacity
const ak = ai.Pollen

const function al(am, an)
return am, math.min(an.Start + 2.5, an.End), 1
end

ac.Add("coconuts", function(am)
	if not next(af) then
		ac.EnabledTasks.coconuts = nil
		return false
	end

const an = ad.FieldName
	if not an then return false end

const ao = ae.convert_coconut_stand
		and ak.Value / aj.Value * 100 >= ae.convert_coconut_stand_at

if not ao and not ae.coconuts then
		return true
	end

return ag(
		am,
		af,
		an,
		al,
		64,
		am.XFlame == true,
		nil,
		if ao then ac.Priorities.precise_avoid else nil
	)
end, { "NoFarm", "NoWait" })
return nil
end a.dG=function()local ab=a.cache.dG if not ab then ab={c=aa()}a.cache.dG=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()
const ad = a.f()

const ae = a.F().Items.Lob
const af = a.aM()

const ag = a.i().Values
const ah = a.dw()

const ai= {}
for aj, ak in af do
	ai[ak.Icon] = ak.Name:gsub(" ", "_"):lower()
end

const function aj(ak, al)
const am = ai[al.Icon]
	if not am or not ag[`lobs_{am}`] then
		ae[ak] = nil
		return nil, 0, 0
	end

const an = ag[`lobs_{am}_prio`]
	return al.Pos, al.End, if type(an) == "number" then an else 1
end

ac.Add("lobs", function(ak)
	if not next(ae) then
		ac.EnabledTasks.lobs = nil
		return true
	end

const al = ad.FieldName
	if not al then return false end

return ah(ak, ae, al, aj, 16, true)
end, { "NoFarm" })
return nil
end a.dH=function()local ab=a.cache.dH if not ab then ab={c=aa()}a.cache.dH=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.bR().FarmParticle
const ae = a.dr()
const af = a.dk()

const ag = a.F().Items
const ah = ag.Field
const ai = ag.TokensIdMap

ab.Add("token_link", function(aj)
	const ak = ac.FieldName
	const al = if ak then ah[ak] else nil
	const am = if al then al.TokenLink else nil

if not am then
		return false
	end

const an = ac.Root
	const ao = an.Position

const b = ac.Humanoid.WalkSpeed
	const c = os.clock()

local d, e
	local f

for g, h in am do
		if not aj.IgnoreHeight and math.abs(h.Y - ao.Y) > 6 then
			continue
		end

const i = h.X - ao.X
		const j = h.Z - ao.Z
		const k = i * i + j * j

if
			f and k >= f
			or aj.XFlame and not ae(h, aj.Origin, aj.Range)
			or aj.Avoid and af(aj.Avoid, ao, h)
		then
			continue
		end

const l = ai[g]
		if l and l.End - c - 0.5 < math.sqrt(k) / b then
			continue
		end

d = g
		e = h
		f = k
	end

return if e and d then ad(e, 4, am, d, true) else true
end, { "IgnoreTokenLink" })

ab.EnabledTasks.token_link = true
return nil
end a.dI=function()local ab=a.cache.dI if not ab then ab={c=aa()}a.cache.dI=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.bR().FarmParticle
const ae = a.dr()
const af = a.dk()
const ag = a.d()
.GetBuffTile

const ah = a.F().Items
const ai = ah.Field
const aj = ah.TokensIdMap

ab.Add("prio_token", function(ak)
	const al = ac.FieldName
	const am = if al then ai[al] else nil

if not am then
		return false
	end

const an = ac.Root
	const ao = an.Position

const b = ac.Humanoid.WalkSpeed
	const c = os.clock()

local d
	local e, f, g

const h = ak.LootOnly
	const i = am.PriorityToken
	const j = am.ItemToken

for k, l in { am.Sticker, i } do
		for m, n in l do
			if h and l == i and not j[m] then
				continue
			end

if not ak.IgnoreHeight and math.abs(n.Y - ao.Y) > 6 then
				continue
			end

const o = n.X - ao.X
			const p = n.Z - ao.Z
			const q = o * o + p * p

if
				g and q >= g
				or ak.XFlame and not ae(n, ak.Origin, ak.Range)
				or ak.Avoid and af(ak.Avoid, ao, n)
			then
				continue
			end

const r = aj[m]
			if r and r.End - c - 0.5 < math.sqrt(q) / b then
				continue
			end

d = l
			e = m
			f = n
			g = q
		end
	end

if not ak.IgnorePrioBuff then
		const k = am.BuffToken
		local l, m

const n = workspace:GetServerTimeNow()
		const o = g

for p, q in k do
			const r = q.Pos
			if not ak.IgnoreHeight and math.abs(r.Y - ao.Y) > 6 then
				continue
			end

const s = r.X - ao.X
			const t = r.Z - ao.Z
			const u = s * s + t * t

if o and u >= o then
				continue
			end

const v = ag(q.Name)
			const w = if v then (v.TimerDur - (n - v.TimerStart)) else 0
			const x = if v then (w / v.TimerDur) else 0

if
				w > 4
				or l and x > l
				or l and x == l and m and u >= m
				or not ae(r, ak.Origin, ak.Range)
				or ak.Avoid and af(ak.Avoid, ao, r)
			then
				continue
			end

const y = aj[p]
			if y and y.End - c - 0.5 < math.sqrt(u) / b then
				continue
			end

l = x
			m = u

d = k
			e = p
			f = r
			g = u
		end
	end

return if f and e then ad(f, 4, d, e, true) else true
end, { "IgnorePrio" })

ab.EnabledTasks.prio_token = true
return nil
end a.dJ=function()local ab=a.cache.dJ if not ab then ab={c=aa()}a.cache.dJ=ab end return ab.c end end do local function aa()const ab = a.l()
const ac = a.f()

const ad = a.F().Items.Cloud
const ae = a.r()
const af = a.dr()
const ag = a.dk()

const ah = a.bR().FarmParticle
const ai = a.d()
.GetBuffInfo

const function aj()	const ak = workspace:GetServerTimeNow()
	const al = ai"Cloud Boost"

if al and ak - al < 3 then
		return true
	end

const am = ai"Cloud Boost+"
return am ~= nil and ak - am < 3
end

ab.Add("clouds", function(ak)
	if not next(ad) then
		ab.EnabledTasks.clouds = nil
		return true
	end

const al = ac.FieldName
	if not al or aj() then return true end

const am = ac.Root
	const an = am.Position

local ao
	local b, c

for d, e in ad do
		const f = e.Plane.Position

if ae(f, e, ad, d) ~= al then
			continue
		end

const g = f.X - an.X
		const h = f.Z - an.Z
		const i = g * g + h * h

if
			c and i >= c
			or not af(f, ak.Origin, ak.Range)
			or ak.Avoid and ag(ak.Avoid, an, f)
		then
			continue
		end

ao = d
		b = e.Plane
		c = i
	end

return if b and ao then ah(b, 8, ad, ao, nil, nil, true, true) else true
end, { "NoFarm" })
return nil
end a.dK=function()local ab=a.cache.dK if not ab then ab={c=aa()}a.cache.dK=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.M().State.Tasks
const ae = a.F().Items.Bloom
const af = a.i().Values

const ag = a.r()
const ah = a.dk()

const function ai(aj)
if not aj or #aj == 0 then
		return 0
	end

local ak
for al, am in aj do
		const an = string.lower(am)
		if not af[`blooms_{an}`] then
			continue
		end

const ao = af[`blooms_{an}_prio`]
		const b = if type(ao) == "number" then ao else 1

if not ak or b > ak then
			ak = b
		end
	end

return ak
end

ab.Add("blooms", function(aj)
	if not next(ae) then
		ab.EnabledTasks.blooms = nil
		return true
	end

if not af.blooms and not ad.Blooms then
		return true
	end

const ak = ac.FieldName
	if not ak then return false end

const al = ac.Root
	const am = al.Position
	local an, ao
	local b = -1

for c, d in ae do
		const e = d.Position

if ag(e, d, ae, c) ~= ak then
			continue
		end

const f = ai(d.Petals)
		if not f then
			continue
		end

const g = e.X - am.X
		const h = e.Z - am.Z
		const i = g * g + h * h

if
			f < b
			or (f == b and ao and i >= ao)
			or aj.Avoid and ah(aj.Avoid, am, e)
		then
			continue
		end

an = e
		b = f
		ao = i
	end

if an then
		aj.Origin = an
		aj.Range = 25
	end

return true
end, { "Avoid", "NoFarm", "Range", "Origin", "Passive" })
return nil
end a.dL=function()local ab=a.cache.dL if not ab then ab={c=aa()}a.cache.dL=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.r()
const ae = a.dr()
const af = a.dk()

const ag = a.F().Items.Fuzzbomb
const ah = a.bR().FarmParticle

ab.Add("fuzz_bombs", function(ai)
	if not next(ag) then
		ab.EnabledTasks.fuzz_bombs = nil
		return true
	end

const aj = ac.Root
	const ak = aj.Position

const al = ac.FieldName
	if not al then return false end

local am
	local an, ao

for b, c in ag do
		const d = c.Plane.Position

if ad(d, c, ag, b) ~= al then
			continue
		end

const e = d.X - ak.X
		const f = d.Z - ak.Z
		const g = e * e + f * f

if
			ao and g >= ao
			or not ae(d, ai.Origin, ai.Range)
			or ai.Avoid and af(ai.Avoid, ak, d)
		then
			continue
		end

am = b
		an = c.Plane
		ao = g
	end

return if an and am then ah(an, 2, ag, am, true, nil, true) else true
end, { "NoFarm" })
return nil
end a.dM=function()local ab=a.cache.dM if not ab then ab={c=aa()}a.cache.dM=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.F().Items.Bubble
const ae = a.i().State

const af = a.bR().FarmParticle
const ag = a.d()
.GetBuffInfo

const ah = a.r()
const ai = a.dr()
const aj = a.dk()

const ak = 8.5

ab.Add("bubbles", function(al)
	if not next(ad) then
		ab.EnabledTasks.bubbles = nil
		return true
	end

const am = ac.FieldName
	if not am then return false end

if
		not ae.bubbles
		and not (ae.pop_star and (ag"Pop Star Aura"or ag"Tidal Surge"))
	then
		return true
	end

const an = ac.Root
	const ao = an.Position

const b = ac.Humanoid.WalkSpeed
	const c = os.clock()

local d
	local e, f

for g, h in ad do
		const i = h.Position

if ah(i, h, ad, g) ~= am then
			continue
		end

const j = i.X - ao.X
		const k = i.Z - ao.Z
		const l = j * j + k * k

if
			f and l >= f
			or h.End - c < (math.sqrt(l) - ak) / b
			or not ai(i, al.Origin, al.Range)
			or al.Avoid and aj(al.Avoid, ao, i)
		then
			continue
		end

d = g
		e = i
		f = l
	end

return if e and d then af(e, ak, ad, d, true) else true
end, { "NoFarm" })
return nil
end a.dN=function()local ab=a.cache.dN if not ab then ab={c=aa()}a.cache.dN=ab end return ab.c end end do local function aa()const ab = a.l()
const ac = a.f()

const ad = a.F().Items.Flame
const ae = a.i().State

const af = a.r()
const ag = a.dr()
const ah = a.dk()

const ai = a.d()
.GetBuffInfo
const aj = a.bR().FarmParticle

const ak = 15
const al = ak * ak

ab.Add("flames", function(am)
	if not next(ad) then
		ab.EnabledTasks.flames = nil
		return true
	end

const an = ac.FieldName
	const ao = ac.FieldPosition
	const b = ac.FieldSize

if not an or not ao or not b then
		return false
	end

const c = if ae.flames then ai"Flame Heat"else nil
	local d, e

if ae.scorching then
		d, e = ai"Scorching Star Aura"	end

if
		(not ae.flames or c and workspace:GetServerTimeNow() - c <= 4)
		and (not e or ae.scorching_score ~= 0 and e >= ae.scorching_score)
	then
		return true
	end

const f = {}

for g, h in ad do

if af(g, h, ad, g) ~= an
			or not ag(g, am.Origin, am.Range)
		then
			continue
		end

f[g] = true
	end

const g = ac.Root.Position
	const h = g.Y

const i = b.X * 0.5
	const j = b.Z * 0.5

local k = 0
	local l, m

for n = ao.X - i, ao.X + i, 3 do
		for o = ao.Z - j, ao.Z + j, 3 do
			local p = 0
			local q = 0

for r in f do
				const s = r.X - n
				const t = r.Z - o
				const u = s * s + t * t

if u <= al then
					p += 1
					q += u
				end
			end

if
				(p > k or m and p == k and p > 0 and q < m)
				and not (am.Avoid and ah(am.Avoid, g, Vector3.new(n, h, o)))
			then
				m = q
				k = p
				l = Vector3.new(n, 0, o)
			end
		end
	end

return if l then aj(l, 5) else true
end, { "NoFarm" })
return nil
end a.dO=function()local ab=a.cache.dO if not ab then ab={c=aa()}a.cache.dO=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.i().State
const ae = a.r()

const af = a.F().Items
const ag = af.Balloon
const ah = af.Mark

const ai = 10
const aj = 0.25

local ak
local al
local am = 0

const function an(ao, b)
local c = math.huge
	const d = ao.X
	const e = ao.Z

for f, g in b do
		const h = g.x - d
		const i = g.z - e
		const j = h * h + i * i

if j < c then
			c = j
		end
	end

return c
end

const function ao(b, c, d)
	const e = b.count + 1
	b.count = e
	b.x[e] = c.X
	b.z[e] = c.Z
	b.r[e] = d
	b.counts[e] = 1
end

const function b(c)
const d = {
		x = {},
		z = {},
		r = {},
		counts = {},
		count = 0,
	}

if ad.balloons then
		for e, f in ag do
			const g = f.Body.Position
			if ae(g, f, ag, e) == c then
				ao(d, g, ai)
			end
		end
	end

if ad.marks then
		for e, f in ah do
			const g = f.Position
			if ae(g, f, ah, e) == c then
				ao(d, g, f.Radius)
			end
		end
	end

return d
end

const function c(d, e, f)
const g, h, i = d.x, d.z, d.r
	const j = g[e]
	const k = h[e]
	const l = i[e]

const m = {
		{ x = j, z = k, radius_sq = l * l },
	}

if f <= 1 then
		return m
	end

local n = 1
	for o = 1, d.count do
		if o == e then
			continue
		end

const p = j - g[o]
		const q = k - h[o]
		const r = p * p + q * q

const s = i[o]
		const t = l + s

if r < t * t then
			n += 1
			m[n] = { x = g[o], z = h[o], radius_sq = s * s }
		end
	end

return m
end

const function d(e)
const f = e.count
	if f == 0 then
		return nil
	end

const g = e.x
	const h = e.z
	const i = e.r
	const j = e.counts

if f == 1 then
		const k = i[1]
		return { { x = g[1], z = h[1], radius_sq = k * k } }
	end

local k = 0
	local l = 1
	local m = 0

for n = 1, f do
		const o = g[n]
		const p = h[n]
		const q = i[n]
		local r = j[n]

for s = n + 1, f do
			const t = o - g[s]
			const u = p - h[s]
			const v = t * t + u * u
			const w = q + i[s]

if v < w * w then
				r += 1
				j[s] += 1
			end
		end

j[n] = r

if r > k then
			k = r
			l = n
			m = 1
		elseif r == k then
			m += 1
		end
	end

if m == 1 then
		return c(e, l, k)
	end

const n = ac.Root.Position
	local o = math.huge
	local p

for q = 1, f do
		if j[q] ~= k then
			continue
		end

const r = c(e, q, k)
		const s = an(n, r)

if not p or s < o then
			o = s
			p = r
		end
	end

return p
end

const function e(f)
if not ak then
		return true
	end

const g = f.X
	const h = f.Z

for i, j in ak do
		const k = g - j.x
		const l = h - j.z

if k * k + l * l < j.radius_sq then
			return true
		end
	end

return false
end

ab.Add("overlap", function()
const f = ac.FieldName
	if not f then
		al = nil
		ak = nil
		return false
	end

const g = os.clock()
	if al == f and g < am then
		return true
	end

ak = d(b(f))
	al = f

am = g + aj
	return true
end, { "NoFarm" })

return e
end a.dP=function()local ab=a.cache.dP if not ab then ab={c=aa()}a.cache.dP=ab end return ab.c end end do local function aa()a.b()

const ac = a.l()
const ad = a.f()

const ae = a.i().State
const af = a.dP()
const ag = a.dr()
const ah = a.bR().FarmParticle
const ai = a.dk()

const aj = a.F().Items
const ak = aj.Field
const al = aj.TokensIdMap

const function am(
	an,
	ao,
	b,
	c,
	d,
	e
)
local f
local g, h

const i = an.NoFarm or an.Avoid
		or not ae.balloons and not ae.marks

const j= {
		if an.LootOnly then ao.ItemToken else ao.Token,
	}

if an.LootTreats or ae.honey_tokens then
		table.insert(j, ao.TreatToken)
	end

for k, l in j do
		for m, n in l do
			const o = if typeof(n) == "Vector3" then n else n.Pos

if not an.IgnoreHeight and math.abs(o.Y - c.Y) > 6 then
				continue
			end

const p = o.X - c.X
			const q = o.Z - c.Z
			const r = p * p + q * q

if
				b and r >= b
				or not ag(o, an.Origin, an.Range)
				or an.Avoid and ai(an.Avoid, c, o)
			then
				continue
			end

if i or af(o) then
				const s = al[m]
				if s and s.End - e - 0.5 < math.sqrt(r) / d then
					continue
				end

f = l
				g = m
				h = o
				b = r
			end
		end
	end

if an.IgnorePrio or an.IgnorePrioBuff or an.IgnoreTokenLink then

const k= {}

if not an.LootOnly then
			if an.IgnorePrio then
				table.insert(k, ao.PriorityToken)
				table.insert(k, ao.Sticker)
			end

if an.IgnorePrio or an.IgnorePrioBuff then
				table.insert(k, ao.BuffToken)
			end

if an.IgnorePrio or an.IgnoreTokenLink then
				table.insert(k, ao.TokenLink)
			end
		elseif an.IgnorePrio then
			table.insert(k, ao.Sticker)
		end

for l, m in k do
			for n, o in m do
				const p = if typeof(o) == "Vector3" then o else o.Pos

if not an.IgnoreHeight and math.abs(p.Y - c.Y) > 6 then
					continue
				end

const q = p.X - c.X
				const r = p.Z - c.Z
				const s = q * q + r * r

if
					b and s >= b
					or not ag(p, an.Origin, an.Range)
					or an.Avoid and ai(an.Avoid, c, p)
				then
					continue
				end

const t = al[n]
				if t and t.End - e - 0.5 < math.sqrt(s) / d then
					continue
				end

f = m
				g = n
				h = p
				b = s
			end
		end
	end

return f, g, h, b
end

ac.Add("token", function(an)
	const ao = ad.Root
	const b = ao.Position

const c = ad.Humanoid.WalkSpeed
	const d = os.clock()

local e
	local f, g, h

if an.NoField then
		for i, j in ak do
			const k, l, m, n = am(an, j, h, b, c, d)

if m then
				e, f, g, h = k, l, m, n
			end
		end
	else
		const i = ad.FieldName
		const j = if i then ak[i] else nil

if not j then
			return false
		end

e, f, g, h = am(an, j, h, b, c, d)
	end

return if g and f then ah(g, 4, e, f, true) else true
end)

ac.EnabledTasks.token = true
return nil
end a.dQ=function()local ab=a.cache.dQ if not ab then ab={c=aa()}a.cache.dQ=ab end return ab.c end end do local function aa()
const ab = a.l()
const ac = a.f()

const ad = a.F().Items.Leaves
const ae = a.i().State

const af = a.bR().FarmParticle
const ag = a.a()
.RunService

const ah = a.dP()
const ai = a.dr()

const aj = a.r()
const ak = a.dk()

ab.Add("leaves", function(al)
	if not next(ad) then
		ab.EnabledTasks.leaves = nil
		return true
	end

const am = ac.FieldName
	if not am then return false end

const an = ac.Root
	const ao = an.Position

local b
	local c, d

const e = al.NoFarm or al.Avoid
		or not ae.balloons and not ae.marks

for f, g in ad do
		const h = f.Position

if aj(h, g, ad, f) ~= am then
			continue
		end

const i = h.X - ao.X
		const j = h.Z - ao.Z
		const k = i * i + j * j

if
			d and k >= d
			or not ai(h, al.Origin, al.Range)
			or al.Avoid and ak(al.Avoid, ao, h)
		then
			continue
		end

if e or ah(h) then
			b = f
			c = h
			d = k
		end
	end

if not c then
		return true
	end

if not af(c, 4, ad, b) then
		return false
	end

while not al.Cancelled and not al.Cancelled2 and b and ad[b] do
		ag.Heartbeat:Wait()
	end

return true
end, { "NoFarm" })
return nil
end a.dR=function()local ab=a.cache.dR if not ab then ab={c=aa()}a.cache.dR=ab end return ab.c end end do local function aa()const ab = a.l()
const ac = a.f()

const ad = a.dP()
const ae = a.dr()
const af = a.a()
.WaitWhile

const ag = a.dz()
const ah = a.bQ().GetPath
const ai = a.bR().FarmParticle

const aj = a.i().State
const ak = 100

ab.Add("flower", function(al)
	const am = ac.FieldName
	const an = ac.FieldPosition
	const ao = ac.FieldSize

if not am or not an or not ao then
		return false
	end

const b = ac.Root.Position
	const c, d = ao.X, ao.Z

if al.Avoid then
		const e = ag(an, ao, al.Avoid)
		const f = e.PointIds
		const g = #f

if g > 0 then
			for h = 1, ak do
				const i = e.Waypoints[f[math.random(1, g)] ]
				const j = i.X - b.X
				const k = i.Z - b.Z
				const l = j * j + k * k

if l < 36 or not ae(i, al.Origin, al.Range) then
					continue
				end

const m = ah(b, i, nil, nil, e.Waypoints, e.Connections)

if al.Cancelled or al.Cancelled2 then
					return false
				end

if not m then
					continue
				end

for n, o in m do
					if not ai(o.Position, 4) then
						return false
					end
				end

return true
			end
		end
	else
		const e = if al.Origin then al.Range else nil
		const f = if e then e * e else math.huge

const g = if e then al.Origin or b else b
		const h = al.NoFarm or not aj.balloons and not aj.marks
		const i, j = c / 2, d / 2

for k = 1, ak do
			const l = an.X + math.random(-i, i)
			const m = an.Z + math.random(-j, j)

const n = l - g.X
			const o = m - g.Z
			const p = n * n + o * o

if p > 36 and p < f then
				const q = Vector3.new(l, 0, m)
				if h or ad(q) then
					return ai(q, 4)
				end
			end
		end
	end

al.Priority = ab.Priorities.precise_avoid
	af(function()
		return not al.Cancelled and not al.Cancelled2
	end, 0.25)

return true
end, { "SkipFlower" })

ab.EnabledTasks.flower = true
return nil
end a.dS=function()local ab=a.cache.dS if not ab then ab={c=aa()}a.cache.dS=ab end return ab.c end end do local function aa()a.b()
const ac = a.i()
const ad = a.l()

const ae = a.f()
const af = a.aE()
.Parse

const ag= {
	token = true,
	leaves = true,
	flower = true,
}

const function ah(ai)
	if type(ai) ~= "string" then
		return
	end

const aj= {}
	local ak = false

for al, am in af(ai) do
		if not ak and ag[am] then
			table.insert(aj, "overlap")
			ak = true
		end

table.insert(aj, am)
	end

ad.SetOrder(aj)

const al = ae.Task2
	if al and table.find(aj, al.Name) then
		ae.Context.Cancelled2 = true
	end
end

ac.OnChange("farm_priorities", ah)
ah(ac.State.farm_priorities)

return nil
end a.dT=function()local ab=a.cache.dT if not ab then ab={c=aa()}a.cache.dT=ab end return ab.c end end do local function aa()a.b4()
a.b5()
a.b6()
a.cf()
a.cl()
a.cm()
a.cn()
a.co()
a.cq()
a.cr()
a.cs()
a.ct()
a.cu()
a.cv()
a.cw()
a.cx()
a.cy()
a.cz()
a.cA()
a.cB()
a.cC()
a.cD()
a.cE()
a.cJ()
a.cK()
a.cL()
a.cM()
a.cN()
a.cO()
a.cS()
a.cT()
a.cU()
a.cV()
a.cW()
a.cX()
a.cY()
a.cZ()
a.c_()
a.c0()
a.c1()
a.c2()
a.c3()
a.c5()
a.c6()
a.c7()
a.da()
a.db()
a.dc()
a.df()
a.dg()
a.dh()
a.di()
a.dj()
a.dm()
a.dn()
a.dp()
a.dq()
a.ds()
a.dt()
a.du()
a.dv()
a.dx()
a.dA()
a.dC()
a.dD()
a.dE()
a.dF()
a.dG()
a.dH()
a.dI()
a.dJ()
a.dK()
a.dL()
a.dM()
a.dN()
a.dO()
a.dP()
a.dQ()
a.dR()
a.dS()
a.dT()

return nil
end a.dU=function()local ab=a.cache.dU if not ab then ab={c=aa()}a.cache.dU=ab end return ab.c end end end

while not game:IsLoaded() do
	task.wait()
end

const aa = a.a()
const ab = aa.LocalPlayer

aa.WaitWhile(function()
	const ac = ab.PlayerGui:FindFirstChild"LoadingScreenGui"
const ad = if ac then ac:FindFirstChild"LoadingMessage"else nil
	return not ad or ad:IsA"GuiObject"and ad.Visible
end, 10)

if _G.loading then return end
_G.loading = true

local ac
const ad, ae = xpcall(function()
	if not a.h()() then
		return false
	end

const ad = a.aX()
a.q().Load()

const ae = a.bb()
	const af = a.i()
af.GenerateDefaults(ae)
	af.GenerateDefaults(a.aV()
.Schemas)

const ag = a.ah()
.LoadConfig
	ac = a.ag()
.LoadPlayerConfig(ag)

const ah = a.bc()
	const ai = a.bt()(ah)

const aj = a.bu()
	ai.Screen.Destroying:Connect(function()
		aj(ai.Screen)
	end)

ai:Load(ae)
	ad(ai)
a.bv()(ai)

return true
end, function(ad)
	return debug.traceback(tostring(ad), 2)
end)
_G.loading = nil

if not ad then
	error(ae, 0)
elseif not ae then
	return
end

if ac then
	const af = a.f()
.Notify	af("自动刷取未启动", `{ac}\n请加载一个配置并将其设为自动加载。`, {
		Type = "error",
		Persistent = true,
	})
end

const af = a.bS()
af()

if not a.f()
.Active then
	return
end
a.b1()
a.dU()
a.b9().Start()
