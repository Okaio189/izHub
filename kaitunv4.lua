-- iz | Build: 1.0 beta | Direct No-ACK 3-Acc V3 + 2-Helper Reset + Bone/Katakuri Combat + AncientClock ColorGear Fix
-- Based on the uploaded V4(10), retaining the previous ConsoleFix.
-- Run this same file on the configured Main and both Help accounts.
-- One shared server deadline; reject late plans; confirm local PvP arena entry.
-- Discord: https://discord.gg/bwZ5H67KSv

-- Preserve this corrected build through the existing Auto Load cache.
--skid from Lootora Kaitun V4
--just a beta versioin,unverified,not tested bro
local __lootora_source = [====[
-- iz | Build: 1.0 beta | Direct No-ACK 3-Acc V3 + 2-Helper Reset + Bone/Katakuri Combat + AncientClock ColorGear Fix
-- Based on the uploaded V4(10), retaining the previous ConsoleFix.
-- Run this same file on the configured Main and both Help accounts.
-- One shared server deadline; reject late plans; confirm local PvP arena entry.
-- Discord: https://discord.gg/bwZ5H67KSv

local Qs=(type(getgenv)==("function")and getgenv())or _G 
local jx=(Qs.__LootoraFromTeleport==true)Qs.__LootoraFromTeleport=nil 
local JW=(not jx)and(type(Qs.config)==("table"))Qs.config=Qs.config or{Language=("vi"),Enabled=true,[("Auto Load")]=true,FPS=(60),TweenSpeed=(200),Team=("Marines"),AutoTrial=true,AutoUpgradeRace=true,AutoStopFullGear=true,UpgradeColorGear=false,FastTP=true,HelpGhoulV3=false,Main={Account={("")},Tier=(6),Gear=("A-B-A"),},Help={Account={(""),("")},Reset=true},Fruit={Random=false,Store=false},Webhook={Enabled=false,Url=(""),PingMode=("Kh\195\180ng ping"),UserId=("")},trainingAreas=("Bone"),HopNear=false,HopFullMoon=true,}if not game:IsLoaded()then
 game.Loaded:Wait()
end
local C3=game:GetService(("Players"))
local zs=game:GetService(("ReplicatedStorage"))
local ii=game:GetService(("RunService"))
local uO=game:GetService(("TeleportService"))
local kQ=game:GetService(("HttpService"))
local WF=game:GetService(("Lighting"))
local Wu=game:GetService(("CollectionService"))
local D6=game:GetService(("TweenService"))
local sY=game:GetService(("UserInputService"))
local th=C3 .LocalPlayer while not th do
 C3 .PlayerAdded:Wait()th=C3 .LocalPlayer 
end
local Mo=(type(getgenv)==("function")and getgenv())or _G 
local Bh=(type(shared)==("table")and shared)or _G 
local 
function Z5(tG)
local jQ={}if type(gethui)==("function")then
local Sz,yw=pcall(gethui)if Sz and yw then
 table.insert(jQ,yw)
end
end
local Wr,a2=pcall(game.GetService,game,("CoreGui"))if Wr and a2 then
 table.insert(jQ,a2)
end
local oY=th:FindFirstChildOfClass(("PlayerGui"))if oY then
 table.insert(jQ,oY)
end
 for XA,fZ in ipairs(jQ)do
 pcall(
function()for Zs,BS in ipairs(fZ:GetChildren())do
 if BS~=tG and BS.Name==("LootoraKaitunV4_UI")then
 pcall(BS.Destroy,BS)
end
end
end
)
end
end
 for lN,sf in ipairs({Mo,_G,Bh})do
 if type(sf)==("table")and type(sf.__LootoraKaitunV4Cleanup)==("function")then
 pcall(sf.__LootoraKaitunV4Cleanup)
end
end
 Z5(nil)
local bj=tostring(os.clock())..("_")..tostring(math.random((100000),(999999)))Mo.__LootoraKaitunV4Token=bj _G.__LootoraKaitunV4Token=bj Bh.__LootoraKaitunV4Token=bj 
local ve={}
local lQ 
local 
function YR(y5)if y5 then
 table.insert(ve,y5)
end
 return y5 
end
local 
function fg()return Mo.__LootoraKaitunV4Token==bj and _G.__LootoraKaitunV4Token==bj and Bh.__LootoraKaitunV4Token==bj 
end
local ms=("https://raw.githubusercontent.com/ntduong16042009-oss/Lootora/refs/heads/main/LootoraKaitunV4.lua")
local S1=("LootoraKaitunV4")
local OG=S1 ..("/sync_state.json")
local sF=S1 ..("/done_mains.json")
local q4=S1 ..("/joined_servers_")..tostring(th.Name)..(".json")
local HS=S1 ..("/lever_")..tostring(th.Name)..(".json")
local aE=S1 ..("/config_")..tostring(th.Name)..(".json")
local HA=S1 ..("/vm_boot_cache.lua")
local Bt=S1 ..("/loader_url.txt")
local PY=S1 ..("/v3_")..tostring(th.Name)..(".json")
local iQ=S1 ..("/force_fm_")..tostring(th.Name)..(".json")
local 
function pX(sc)
local RG={Language=("vi"),Enabled=true,[("Auto Load")]=true,FPS=(60),TweenSpeed=(200),Team=("Marines"),AutoTrial=true,AutoUpgradeRace=true,AutoStopFullGear=true,UpgradeColorGear=false,FastTP=true,HelpGhoulV3=false,Main={Account={("")},Tier=(6),Gear=("A-B-A")},Help={Account={(""),("")},Reset=true},Fruit={Random=false,Store=false},Webhook={Enabled=false,Url=(""),PingMode=("Kh\195\180ng ping"),UserId=("")},trainingAreas=("Bone"),HopNear=false,HopFullMoon=true,}if type(sc)~=("table")then
 return RG 
end
 for UO,z0 in pairs(sc)do
 if type(z0)==("table")and type(RG[UO])==("table")then
 for CO,KJ in pairs(z0)do
 RG[UO][CO]=KJ 
end
else
 RG[UO]=z0 
end
end
 RG.TweenSpeed=math.clamp(tonumber(RG.TweenSpeed)or (200),(50),(200))RG.FPS=tonumber(RG.FPS)or (60)if RG.Team~=("Pirates")and RG.Team~=("Marines")then
 RG.Team=("Marines")
end
 RG.AutoStopFullGear=(RG.AutoStopFullGear~=false)RG.UpgradeColorGear=(RG.UpgradeColorGear==true)RG.FastTP=(RG.FastTP~=false)RG.Help=type(RG.Help)==("table")and RG.Help or{Account={(""),("")},Reset=true}RG.Help.Reset=(RG.Help.Reset~=false)local taLow=string.lower(tostring(RG.trainingAreas or ("Bone")))RG.trainingAreas=(string.find(taLow,("cake"),(1),true)or string.find(taLow,("kata"),(1),true)or string.find(taLow,("dough"),(1),true))and ("Katakuri")or ("Bone")RG.Main.Tier=math.clamp(tonumber(RG.Main.Tier)or (6),(1),(6))RG.Main.Gear=tostring(RG.Main.Gear or ("A-B-A"))return RG 
end
local 
function RJ()if type(isfolder)==("function")and type(makefolder)==("function")then
 if not isfolder(S1)then
 pcall(makefolder,S1)
end
end
end
 RJ()
local 
function o6(zu)if type(isfile)==("function")and type(readfile)==("function")and isfile(zu)then
local b3,J1=pcall(readfile,zu)if b3 and type(J1)==("string")and J1~=("")then
local SY,P1=pcall(kQ.JSONDecode,kQ,J1)if SY and type(P1)==("table")then
 return P1 
end
end
end
 return nil 
end
local 
function Qy(f4,es)if type(writefile)==("function")then
 RJ()
local Ne,OY=pcall(kQ.JSONEncode,kQ,es)if Ne and type(OY)==("string")then
 pcall(writefile,f4,OY)return true 
end
end
 return false 
end
 if not JW or type(Mo.config)~=("table")then
local xA=o6(aE)if type(xA)==("table")then
 Mo.config=xA 
end
end
local l3=pX(Mo.config)Mo.config=l3 Qy(aE,l3)if type(setfpscap)==("function")and l3 .FPS and l3 .FPS>(0)then
 pcall(setfpscap,l3 .FPS)
end
local 
function le()return string.lower(tostring(l3 .Language or ("vi")))~=("en")
end
local 
function VL(p6,Lb)return le()and p6 or Lb 
end
local pJ do
local Of=nil 
local 
function Qr()
local Qv=false pcall(
function()
local xP=game:GetService(("VirtualUser"))if xP then
 xP:CaptureController()
local Ee=workspace.CurrentCamera 
local Mp=(Ee and Ee.CFrame)or CFrame.identity pcall(xP.ClickButton2,xP,Vector2 .zero,Mp)pcall(xP.Button2Down,xP,Vector2 .zero,Mp)task.wait(0.1)
local Uu=workspace.CurrentCamera pcall(xP.Button2Up,xP,Vector2 .zero,(Uu and Uu.CFrame)or Mp)Qv=true 
end
end
)if not Qv then
 pcall(
function()
local EP=game:GetService(("VirtualInputManager"))if EP and EP.SendMouseMoveEvent then
 EP:SendMouseMoveEvent((1),(1),game)
end
end
)
end
end
local 
function pB()if type(getconnections)~=("function")then
 return 
end
 pcall(
function()for jS,L1 in ipairs(getconnections(th.Idled))do
 if L1~=Of then
local QY=false if type(isexecutorclosure)==("function")and type(L1 .Function)==("function")then
local pb,PS=pcall(isexecutorclosure,L1 .Function)QY=(pb and PS==true)
end
 if not QY then
 if type(L1 .Disable)==("function")then
 pcall(L1 .Disable,L1)
elseif type(L1 .Disconnect)==("function")then
 pcall(L1 .Disconnect,L1)
end
end
end
end
end
)
end
 pB()Of=YR(th.Idled:Connect(
function()pB()task.spawn(Qr)
end
))task.spawn(
function()while fg()and th.Parent do
 task.wait((180))if not fg()or not th.Parent then
 break 
end
 pB()Qr()
end
end
)
local v3=(0)pJ=
function()
local ry=os.clock()if ry-v3<(3.2)then
 return 
end
 v3=ry if type(sethiddenproperty)==("function")then
 pcall(sethiddenproperty,th,("SimulationRadius"),math.huge)
 pcall(sethiddenproperty,th,("MaxSimulationRadius"),math.huge)
elseif type(setsimulationradius)==("function")then
 pcall(setsimulationradius,(10000000),(10000000))
end
end
end
local 
function cp(DO,Zi)Zi=Zi or (0)
local Pz=type(DO)if Pz==("string")then
 return string.format(("%q"),DO)
elseif Pz==("number")or Pz==("boolean")then
 return tostring(DO)
elseif Pz==("table")and Zi<(5)then
local t7={}
local LR=true 
local og=(0)for Hs in pairs(DO)do
 og=og+(1)if type(Hs)~=("number")or Hs<(1)or Hs%(1)~=(0)then
 LR=false 
end
end
 if LR and og==#DO then
 for jT=(1),og do
 table.insert(t7,cp(DO[jT],Zi+(1)))
end
else
 for cv,ZK in pairs(DO)do
local kf if type(cv)==("string")and string.match(cv,("^[%a_][%w_]*$"))then
 kf=cv 
else
 kf=("[")..cp(cv,Zi+(1))..("]")
end
 table.insert(t7,kf..("=")..cp(ZK,Zi+(1)))
end
end
 return ("{")..table.concat(t7,(","))..("}")
end
 return ("nil")
end
local JS,kU,k3 do
local rX={Armed=false,LastPayload=nil,Teleporting=false,TeleportStartedAt=(0),}k3=
function()if not rX.Teleporting then
 return false 
end
 if(os.clock()-rX.TeleportStartedAt)>(11)then
 rX.Teleporting=false return false 
end
 return true 
end
local 
function Kk(AL)
local IV=(tostring(AL or ("")):gsub(("^%s+"),("")):gsub(("%s+$"),("")))if IV==("")then
 return ("")
end
 IV=IV:gsub(("([%?&])v=[%w_%-]+&"),("%1"))IV=IV:gsub(("[%?&]v=[%w_%-]+$"),(""))return IV 
end
local 
function P6()
local Qe=Kk(Mo.LootoraKaitunV4Url)if Qe~=("")and string.find(Qe,("^https?://"))then
 if type(writefile)==("function")then
 RJ()pcall(writefile,Bt,Qe)
end
 Mo.LootoraKaitunV4Url=Qe return Qe 
end
 if type(isfile)==("function")and type(readfile)==("function")and isfile(Bt)then
local kX,CU=pcall(readfile,Bt)
local Ln=kX and Kk(CU)or ("")if Ln~=("")and string.find(Ln,("^https?://"))then
 Mo.LootoraKaitunV4Url=Ln return Ln 
end
end
 Mo.LootoraKaitunV4Url=ms return ms 
end
local 
function ge()
local it=(type(getgenv)==("function")and getgenv())or _G return queue_on_teleport or queueonteleport or request_queue_on_teleport or queue_on_tp or(syn and syn.queue_on_teleport)or(fluxus and fluxus.queue_on_teleport)or(delta and delta.queue_on_teleport)or(codex and codex.queue_on_teleport)or(arceus and arceus.queue_on_teleport)or(hydrogen and hydrogen.queue_on_teleport)or(vegax and vegax.queue_on_teleport)or it.queue_on_teleport or it.queueonteleport or it.request_queue_on_teleport 
end
local 
function l6()
local ae=(type(getgenv)==("function")and getgenv())or _G return clearqueueonteleport or clear_teleport_queue or clearteleportqueue or(syn and syn.clear_queue_on_teleport)or(fluxus and fluxus.clear_queue_on_teleport)or(delta and delta.clear_queue_on_teleport)or(codex and codex.clear_queue_on_teleport)or ae.clearqueueonteleport or ae.clear_teleport_queue 
end
local B3=table.concat({("-- __LootoraKaitunV4Boot"),("repeat task.wait(0.2) until game:IsLoaded() and game:GetService('Players') and game:GetService('Players').LocalPlayer"),("local _env = (type(getgenv) == 'function' and getgenv()) or _G"),("local _lk = tostring(game.PlaceId) .. ':' .. tostring(game.JobId)"),("if _env.__LootoraKaitunBootKey == _lk and type(_env.__LootoraKaitunBootAt) == 'number' and (os.time() - _env.__LootoraKaitunBootAt) < 8 then return end"),("_env.__LootoraKaitunBootKey = _lk"),("_env.__LootoraKaitunBootAt = os.time()"),("_env.__LootoraFromTeleport = true"),("_env.config = %s"),("_env.LootoraKaitunV4Url = %q"),("local _ld = loadstring or load"),("local function _comp(s)"),("    if type(s) ~= 'string' or #s < 1000 then return nil, 0 end"),("    local ok, fn = pcall(_ld, s)"),("    if ok and type(fn) == 'function' then"),("        return fn, tonumber(string.match(s, 'Build:%%s*(%%d+)')) or 0"),("    end"),("    return nil, 0"),("end"),("local _cFn, _cBuild = nil, 0"),("if type(isfile) == 'function' and type(readfile) == 'function' and isfile(%q) then"),("    local okR, raw = pcall(readfile, %q)"),("    if okR then _cFn, _cBuild = _comp(raw) end"),("end"),("local _u = _env.LootoraKaitunV4Url"),("local _sep = string.find(_u, '?', 1, true) and '&' or '?'"),("local _req = (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request) or http_request or request"),("local _maxT = _cFn and 2 or 6"),("for _t = 1, _maxT do"),("    local _fu = _u .. _sep .. 'v=' .. tostring(os.time()) .. '_' .. tostring(_t)"),("    local _ok, _src = pcall(game.HttpGet, game, _fu)"),("    if not (_ok and type(_src) == 'string' and #_src > 1000) and type(_req) == 'function' then"),("        local rok, res = pcall(_req, { Url = _fu, Method = 'GET' })"),("        if rok and type(res) == 'table' and type(res.Body) == 'string' then _ok, _src = true, res.Body end"),("    end"),("    if not (_ok and type(_src) == 'string' and #_src > 1000) then"),("        _ok, _src = pcall(game.HttpGet, game, _u)"),("    end"),("    if _ok then"),("        local _rFn, _rBuild = _comp(_src)"),("        if _rFn and (not _cFn or _rBuild >= _cBuild) then _rFn(); return elseif _rFn and _cFn and _rBuild < _cBuild then _cFn(); return end"),("    end"),("    if _cFn and _t >= _maxT then _cFn(); return end"),("    task.wait(1.2)"),("end"),("if _cFn then _cFn() end"),},("\010"))
local 
function nv()
local nm=P6()
local pZ=string.format(B3,cp(l3),nm,HA,HA)Mo.__LootoraKaitunLoader=pZ return pZ 
end
 JS=
function(uI)Qy(aE,l3)
local x1=l6()if l3[("Auto Load")]==false then
 if type(x1)==("function")then
 pcall(x1)
end
 rX.Armed=false rX.LastPayload=nil return false 
end
local kI=ge()if type(kI)~=("function")then
 return false 
end
local fJ=nv()if rX.Armed then
 if fJ==rX.LastPayload and not uI then
 return true 
end
 if type(x1)~=("function")then
 return true 
end
 pcall(x1)
elseif type(x1)==("function")then
 pcall(x1)
end
local hJ=pcall(kI,fJ)if hJ then
 rX.Armed=true rX.LastPayload=fJ return true 
end
 return false 
end
 kU=
function()Mo.__LootoraKaitunBootKey=nil Mo.__LootoraKaitunBootAt=nil JS(false)
end
local 
function YF()rX.Teleporting=false rX.Armed=false rX.LastPayload=nil task.delay(0.35,
function()if fg()then
 JS(true)
end
end
)
end
 Mo.__LootoraClearTpLock=YF Mo.__LootoraQueueKaitunTeleport=JS task.defer(
function()if fg()then
 JS(true)
end
end
)YR(th.OnTeleport:Connect(
function(h4)if h4==Enum.TeleportState.Started or h4==Enum.TeleportState.InProgress then
 Mo.__LootoraKaitunBootKey=nil Mo.__LootoraKaitunBootAt=nil rX.Teleporting=true rX.TeleportStartedAt=os.clock()Qy(aE,l3)if not rX.Armed then
 JS(true)
end
elseif h4==Enum.TeleportState.Failed then
 YF()
end
end
))YR(uO.TeleportInitFailed:Connect(
function()YF()
end
))
end
local 
function al(Z2)return string.lower((tostring(Z2 or ("")):gsub(("^%s+"),("")):gsub(("%s+$"),(""))))
end
local foldVi do
 local viMap={["\195\160"]="a",["\195\161"]="a",["\225\186\163"]="a",["\195\163"]="a",["\225\186\161"]="a",["\196\131"]="a",["\225\186\177"]="a",["\225\186\175"]="a",["\225\186\179"]="a",["\225\186\181"]="a",["\225\186\183"]="a",["\195\162"]="a",["\225\186\167"]="a",["\225\186\165"]="a",["\225\186\169"]="a",["\225\186\171"]="a",["\225\186\173"]="a",["\195\128"]="a",["\195\129"]="a",["\225\186\162"]="a",["\195\131"]="a",["\225\186\160"]="a",["\196\130"]="a",["\225\186\176"]="a",["\225\186\174"]="a",["\225\186\178"]="a",["\225\186\180"]="a",["\225\186\182"]="a",["\195\130"]="a",["\225\186\166"]="a",["\225\186\164"]="a",["\225\186\168"]="a",["\225\186\170"]="a",["\225\186\172"]="a",["\195\168"]="e",["\195\169"]="e",["\225\186\187"]="e",["\225\186\189"]="e",["\225\186\185"]="e",["\195\170"]="e",["\225\187\129"]="e",["\225\186\191"]="e",["\225\187\131"]="e",["\225\187\133"]="e",["\225\187\135"]="e",["\195\136"]="e",["\195\137"]="e",["\225\186\186"]="e",["\225\186\188"]="e",["\225\186\184"]="e",["\195\138"]="e",["\225\187\128"]="e",["\225\186\190"]="e",["\225\187\130"]="e",["\225\187\132"]="e",["\225\187\134"]="e",["\195\172"]="i",["\195\173"]="i",["\225\187\137"]="i",["\196\169"]="i",["\225\187\139"]="i",["\195\140"]="i",["\195\141"]="i",["\225\187\136"]="i",["\196\168"]="i",["\225\187\138"]="i",["\195\178"]="o",["\195\179"]="o",["\225\187\143"]="o",["\195\181"]="o",["\225\187\141"]="o",["\195\180"]="o",["\225\187\147"]="o",["\225\187\145"]="o",["\225\187\149"]="o",["\225\187\151"]="o",["\225\187\153"]="o",["\198\161"]="o",["\225\187\157"]="o",["\225\187\155"]="o",["\225\187\159"]="o",["\225\187\161"]="o",["\225\187\163"]="o",["\195\146"]="o",["\195\147"]="o",["\225\187\142"]="o",["\195\149"]="o",["\225\187\140"]="o",["\195\148"]="o",["\225\187\146"]="o",["\225\187\144"]="o",["\225\187\148"]="o",["\225\187\150"]="o",["\225\187\152"]="o",["\198\160"]="o",["\225\187\156"]="o",["\225\187\154"]="o",["\225\187\158"]="o",["\225\187\160"]="o",["\225\187\162"]="o",["\195\185"]="u",["\195\186"]="u",["\225\187\167"]="u",["\197\169"]="u",["\225\187\165"]="u",["\198\176"]="u",["\225\187\171"]="u",["\225\187\169"]="u",["\225\187\173"]="u",["\225\187\175"]="u",["\225\187\177"]="u",["\195\153"]="u",["\195\154"]="u",["\225\187\166"]="u",["\197\168"]="u",["\225\187\164"]="u",["\198\175"]="u",["\225\187\170"]="u",["\225\187\168"]="u",["\225\187\172"]="u",["\225\187\174"]="u",["\225\187\176"]="u",["\225\187\179"]="y",["\195\189"]="y",["\225\187\183"]="y",["\225\187\185"]="y",["\225\187\181"]="y",["\225\187\178"]="y",["\195\157"]="y",["\225\187\182"]="y",["\225\187\184"]="y",["\225\187\180"]="y",["\196\145"]="d",["\196\144"]="d"}
 foldVi=function(s)
  s=string.lower(tostring(s or ("")))
  return (s:gsub("([\194-\244][\128-\191]*)",function(c)return viMap[c]or c end))
 end
end

local 
function kE(xs)
local kF={}if type(xs)==("table")then
 for CH,ED in ipairs(xs)do
local Gd=(tostring(ED or ("")):gsub(("^%s+"),("")):gsub(("%s+$"),("")))if Gd~=("")then
 table.insert(kF,Gd)
end
end
elseif type(xs)==("string")and xs~=("")then
 table.insert(kF,xs)
end
 return kF 
end
local Iz=kE(l3 .Main and l3 .Main.Account)
local LO=kE(l3 .Help and l3 .Help.Account)
local 
function SV(FV,kD,Dl)
local jg=al(kD)
local vu=al(Dl)for dx,HK in ipairs(FV)do
local UH=al(HK)if UH~=("")and(UH==jg or(vu~=("")and UH==vu))then
 return true,dx,HK 
end
end
 return false,nil,nil 
end
local nt,v1=SV(LO,th.Name,th.DisplayName)
local jA,QF=SV(Iz,th.Name,th.DisplayName)
local 
function hQ(s5)if#s5==(0)then
 return true 
end
 if#s5==(1)then
local DS=al(s5[(1)])if DS==("")or DS==("tenaccmain")then
 return true 
end
end
 return false 
end
local MB=("IDLE")if nt then
 MB=("HELP")
elseif jA then
 MB=("MAIN")
elseif hQ(Iz)then
 MB=("MAIN")QF=(1)
end
local 
function lI(_Y)if not _Y or _Y==th then
 return true 
end
 if SV(Iz,_Y.Name,_Y.DisplayName)then
 return true 
end
 if SV(LO,_Y.Name,_Y.DisplayName)then
 return true 
end
 return false 
end
local 
function wE(qw)
local x9={}
local P7={}for x4,SG in ipairs(C3:GetPlayers())do
 if SG~=th then
local DF,Yk=SV(LO,SG.Name,SG.DisplayName)if DF and(not qw or(Yk and Yk<=qw))and not P7[SG]then
 P7[SG]=true table.insert(x9,SG)
end
end
end
 return x9 
end
-- Client-safe private-server hints. Unknown keeps the previous client fallback.
-- The script cannot infer an unreplicated server property when no server hint exists.
local VD
do
    local cachedJob, cachedPlace, nextCheck, cachedValue
    local function classify(info)
        if type(info) ~= "table" then return nil end
        if info.IsPrivateServer == true or info.isPrivateServer == true
            or info.IsVipServer == true or info.IsVIPServer == true
            or info.IsReservedServer == true then
            return true
        end
        for _, key in ipairs({"PrivateServerId", "VIPServerId"}) do
            local id = info[key]
            if type(id) == "string" and id ~= "" and id ~= "0" then
                return true
            end
        end
        for _, key in ipairs({"PrivateServerOwnerId", "VIPServerOwnerId"}) do
            local owner = info[key]
            if (type(owner) == "number" or type(owner) == "string")
                and (tonumber(owner) or 0) > 0 then
                return true
            end
        end
        if type(info.ServerType) == "string" then
            local kind = string.lower(info.ServerType)
            if kind == "private" or kind == "vip" or kind == "reserved" then
                return true
            elseif kind == "public" then
                return false
            end
        end
        if info.IsPrivateServer == false or info.isPrivateServer == false then return false end
        return nil
    end

    local function sameJob(info, jobId, placeId)
        return type(info) == "table" and jobId ~= ""
            and type(info.JobId) == "string" and info.JobId == jobId
            and (info.PlaceId == nil or tonumber(info.PlaceId) == placeId)
    end

    VD = function()
        local jobId = tostring(game.JobId or "")
        local placeId = tonumber(game.PlaceId) or 0
        if cachedJob ~= jobId or cachedPlace ~= placeId then
            cachedJob, cachedPlace = jobId, placeId
            nextCheck, cachedValue = 0, false
        end

        -- A caller may supply a hint for this exact job; no persisted boolean.
        local explicit = Mo.__LootoraServerInfo
        if sameJob(explicit, jobId, placeId) then
            local value = classify(explicit)
            if value ~= nil then return value end
        end

        local now = os.clock()
        if now < nextCheck then return cachedValue end
        nextCheck, cachedValue = now + 3, false

        -- GetAttributes reads replicated attributes, never DataModel properties.
        for _, object in ipairs({game, workspace, zs}) do
            local ok, attributes = pcall(function()
                return object:GetAttributes()
            end)
            if ok and classify(attributes) == true then
                cachedValue = true
                return true
            end
        end
        return cachedValue
    end
end
local 
function a7(ck)
local A4={}for PM in string.gmatch(string.upper(tostring(ck or ("A-B-A"))),("[AB]"))do
 table.insert(A4,PM==("A")and ("Alpha")or ("Omega"))
end
local ua={Gear1=("Omega"),Gear2=("Alpha"),Gear3=("Omega"),Gear4=("Alpha"),}if#A4>=(4)then
 ua.Gear1=A4[(1)]ua.Gear2=A4[(2)]ua.Gear3=A4[(3)]ua.Gear4=A4[(4)]
elseif#A4>=(1)then
 ua.Gear1=("Omega")ua.Gear2=A4[(1)]or ("Alpha")ua.Gear3=A4[(2)]or ("Omega")ua.Gear4=A4[(3)]or ua.Gear2 
end
 return ua 
end
local bT=a7(l3 .Main and l3 .Main.Gear)
local kS,c2,DN,Le,Ik,fo,J4 
local ec={}do
local Qi=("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")
local To=S1 ..("/lootora_logo_v2.png")
local 
function Pd(CX)
local iq=("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/")
local rx={}for If=(1),#iq do
 rx[string.byte(iq,If)]=If-(1)
end
local hs,yT={},(0)
local Cf,r1=(0),(0)for Py=(1),#CX do
local fb=string.byte(CX,Py)if fb==(61)then
 break 
end
local WO=rx[fb]if WO~=nil then
 Cf=Cf*(64)+WO r1=r1+(6)if r1>=(8)then
 r1=r1-(8)
local E6=(2)^r1 
local dG=math.floor(Cf/E6)%(256)Cf=Cf%E6 yT=yT+(1)hs[yT]=string.char(dG)
end
end
end
 return table.concat(hs)
end
local 
function ND()
local EA=getcustomasset or getsynasset if type(EA)==("function")and type(writefile)==("function")then
 RJ()
local TO=true if type(isfile)==("function")and isfile(To)and type(readfile)==("function")then
local vY,SU=pcall(readfile,To)if vY and type(SU)==("string")and#SU>(1000)then
 TO=false 
end
end
 if TO then
 pcall(
function()writefile(To,Pd(Qi))
end
)
end
local Vv,Tm=pcall(EA,To)if Vv and type(Tm)==("string")and Tm~=("")then
 return Tm 
end
end
 return nil 
end
local eX=ND()J4=os.clock()kS={Status=VL(("\196\144ang kh\225\187\159i t\225\186\161o..."),("Initializing...")),Phase=("INIT"),CurrentTier=(0),GearCount=(0),RaceLevel=(0),LeverPulled=(o6(HS)or{}).Done==true,TempleDoorOpen=false,JustCollectedBlueGear=false,LeverVerifiedInTemple=(o6(HS)or{}).Done==true,StatusSynced=false,UpgradeCode=nil,UpgradeCount=(0),UpgradePrice=(0),TrialStarted=false,ResetDone=false,DoneAt=nil,FailAt=nil,CountAt=(0),MoonEndAt=nil,BlackScreen=false,LastWebhookAt=(0),WebhookStatus=(l3 .Webhook and l3 .Webhook.Enabled and l3 .Webhook.Url~=(""))and VL(("\196\144ang b\225\186\173t (ch\225\187\137 b\195\161o khi xong m\225\187\145c)"),("Enabled (reports completed milestones only)"))or VL(("Ch\198\176a g\225\187\173i th\195\180ng b\195\161o"),("No notification sent yet")),RerollTarget=(""),AutoReroll=false,InputJobId=(""),}c2={JoinJobId=
function(SR)
end
,Rejoin=
function()
end
,HopFullMoonNow=
function()
end
,RandomFruitNow=
function()
end
,BuyGhoul=
function()
end
,BuyCyborg=
function()
end
,}Z5(nil)DN=Instance.new(("ScreenGui"))DN.Name=("LootoraKaitunV4_UI")DN.ResetOnSpawn=false DN.IgnoreGuiInset=true DN.ZIndexBehavior=Enum.ZIndexBehavior.Sibling pcall(DN.SetAttribute,DN,("LootoraRunToken"),bj)lQ=
function()for kh,Pb in ipairs(ve)do
 pcall(
function()Pb:Disconnect()
end
)
end
 table.clear(ve)if DN then
 pcall(DN.Destroy,DN)
end
end
 Mo.__LootoraKaitunV4Cleanup=lQ _G.__LootoraKaitunV4Cleanup=lQ Bh.__LootoraKaitunV4Cleanup=lQ do
local xw=false 
local 
function gK(wq)if not wq then
 return false 
end
local bP=pcall(
function()DN.Parent=wq 
end
)return bP and DN.Parent==wq 
end
 if type(gethui)==("function")then
local AW,xS=pcall(gethui)if AW and xS then
 xw=gK(xS)
end
end
 if not xw then
local KP,RK=pcall(game.GetService,game,("CoreGui"))if KP and RK then
 xw=gK(RK)
end
end
 if not xw then
local cV=th:FindFirstChildOfClass(("PlayerGui"))or th:WaitForChild(("PlayerGui"),(20))gK(cV)
end
 Z5(DN)
end
 task.spawn(
function()while fg()do
 Z5(DN)task.wait(0.6)
end
 pcall(lQ)
end
)
local 
function tJ(Sl,U1,Mt)
local yG=Instance.new(Sl)for tI,Fq in pairs(U1 or{})do
 yG[tI]=Fq 
end
 if Mt then
 yG.Parent=Mt 
end
 return yG 
end
local 
function Hu(cW,hH)return tJ(("UICorner"),{CornerRadius=UDim.new((0),hH or (8))},cW)
end
local 
function fF(As,fG,O6,Wv)return tJ(("UIStroke"),{Color=fG or Color3 .fromRGB((72),(78),(94)),Thickness=O6 or (1),Transparency=Wv or 0.45,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,},As)
end
local 
function Fu(LX,K7,CV)if eX then
local eq=tJ(("ImageLabel"),{Size=UDim2 .fromScale((1),(1)),BackgroundTransparency=(1),Image=eX,ScaleType=Enum.ScaleType.Fit,ZIndex=K7,},LX)Hu(eq,CV or (10))return eq 
else
local In=tJ(("TextLabel"),{Size=UDim2 .fromScale((1),(1)),BackgroundTransparency=(1),Font=Enum.Font.GothamBlack,Text=("L"),TextSize=(20),TextColor3=Color3 .fromRGB((235),(242),(255)),ZIndex=K7,},LX)
local DI=tJ(("TextLabel"),{Size=UDim2 .fromOffset((14),(14)),Position=UDim2 .new((1),-(15),(0),(2)),BackgroundTransparency=(1),Font=Enum.Font.GothamBold,Text=("\226\156\166"),TextSize=(11),TextColor3=Color3 .fromRGB((167),(139),(250)),ZIndex=K7+(1),},LX)return In,DI 
end
end
local 
function z6(Qc,K_,r6)
local gN=false 
local Dv=nil 
local ty=nil 
local Et=nil 
local Iv=(0)YR(Qc.InputBegan:Connect(
function(ID)if not fg()then
 pcall(lQ)return 
end
 if ID.UserInputType==Enum.UserInputType.MouseButton1 or ID.UserInputType==Enum.UserInputType.Touch then
 if gN then
 return 
end
 gN=true ty=ID.Position Et=K_.Position Iv=(0)
local WA=nil WA=YR(ID.Changed:Connect(
function()if ID.UserInputState==Enum.UserInputState.End then
 if WA then
 pcall(
function()WA:Disconnect()
end
)WA=nil 
end
local jD=gN gN=false if not fg()then
 pcall(lQ)return 
end
 if jD and r6 and ty and Iv<(10)and(ID.Position-ty).Magnitude<(10)then
 r6()
end
end
end
))
end
end
))YR(Qc.InputChanged:Connect(
function(GJ)if GJ.UserInputType==Enum.UserInputType.MouseMovement or GJ.UserInputType==Enum.UserInputType.Touch then
 Dv=GJ 
end
end
))YR(sY.InputChanged:Connect(
function(V3)if gN and V3==Dv and ty and Et then
local Rz=V3 .Position-ty if Rz.Magnitude>Iv then
 Iv=Rz.Magnitude 
end
 K_.Position=UDim2 .new(Et.X.Scale,Et.X.Offset+Rz.X,Et.Y.Scale,Et.Y.Offset+Rz.Y)
end
end
))
end
local Zw=tJ(("Frame"),{Name=("LootoraStatusBanner"),AnchorPoint=Vector2 .new(0.5,(0)),Position=UDim2 .new(0.5,(0),(0),(9)),Size=UDim2 .fromOffset((304),(62)),BackgroundColor3=Color3 .fromRGB((9),(13),(22)),BackgroundTransparency=0.08,BorderSizePixel=(0),ZIndex=(30),},DN)Hu(Zw,(12))fF(Zw,Color3 .fromRGB((56),(172),(255)),1.4,0.15)
local R2=tJ(("TextLabel"),{Position=UDim2 .fromOffset((14),(7)),Size=UDim2 .new((1),-(72),(0),(16)),BackgroundTransparency=(1),Font=Enum.Font.GothamBold,TextSize=(13),TextColor3=Color3 .fromRGB((76),(194),(255)),TextXAlignment=Enum.TextXAlignment.Left,Text=("iz"),ZIndex=(31),},Zw)
local VH=tJ(("TextButton"),{Position=UDim2 .fromOffset((14),(23)),Size=UDim2 .new((1),-(72),(0),(14)),BackgroundTransparency=(1),BorderSizePixel=(0),AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize=(10),TextColor3=Color3 .fromRGB((115),(162),(220)),TextXAlignment=Enum.TextXAlignment.Left,Text=("https://discord.gg/bwZ5H67KSv"),ZIndex=(32),},Zw)YR(VH.MouseButton1Click:Connect(
function()
local m8=setclipboard or toclipboard if type(m8)==("function")then
 pcall(m8,("https://discord.gg/bwZ5H67KSv"))
end
end
))
local YK=tJ(("TextLabel"),{Position=UDim2 .fromOffset((14),(38)),Size=UDim2 .new((1),-(72),(0),(17)),BackgroundTransparency=(1),Font=Enum.Font.GothamBold,TextSize=(12),TextColor3=Color3 .fromRGB((244),(247),(255)),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=VL(("Tr\225\186\161ng th\195\161i : "),("Status : "))..kS.Status,ZIndex=(31),},Zw)
local T9=tJ(("Frame"),{AnchorPoint=Vector2 .new((1),0.5),Position=UDim2 .new((1),-(11),0.5,(0)),Size=UDim2 .fromOffset((40),(40)),BackgroundColor3=Color3 .fromRGB((13),(18),(32)),BorderSizePixel=(0),ZIndex=(31),},Zw)Hu(T9,(9))fF(T9,Color3 .fromRGB((76),(194),(255)),1.3,0.15)Fu(T9,(32),(9))z6(Zw,Zw,nil)
local UE=Color3 .fromRGB((76),(194),(255))
local Cg=Vector2 .new((576),(344))
local gw=Vector2 .new((650),(392))
local IC=false 
local Mn=tJ(("Frame"),{Name=("LootoraMainWindow"),AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5,(0),0.53,(0)),Size=UDim2 .fromOffset(Cg.X,Cg.Y),BackgroundColor3=Color3 .fromRGB((23),(25),(31)),BackgroundTransparency=0.08,BorderSizePixel=(0),ZIndex=(15),},DN)Hu(Mn,(9))fF(Mn,Color3 .fromRGB((75),(82),(98)),(1),0.35)
local DM=tJ(("UIScale"),{Scale=(1)},Mn)
local rj=tJ(("UIScale"),{Scale=(1)},Zw)
local 
function V9()
local Po=workspace.CurrentCamera 
local UI=(Po and Po.ViewportSize)or Vector2 .new((1280),(720))
local CE=IC and gw.X or Cg.X 
local DC=IC and gw.Y or Cg.Y 
local ix=(UI.X-(32))/math.max(CE,(1))
local VK=(UI.Y-(76))/math.max(DC,(1))DM.Scale=math.clamp(math.min(ix,VK,(1)),0.65,(1))rj.Scale=math.clamp(UI.X/(800),0.78,(1))
end
 do
local _b=nil 
local 
function mP()if _b then
 pcall(
function()_b:Disconnect()
end
)_b=nil 
end
local Jl=workspace.CurrentCamera if Jl then
 _b=YR(Jl:GetPropertyChangedSignal(("ViewportSize")):Connect(V9))
end
 V9()
end
 mP()YR(workspace:GetPropertyChangedSignal(("CurrentCamera")):Connect(mP))
end
local aN=tJ(("Frame"),{Size=UDim2 .new((1),(0),(0),(38)),BackgroundTransparency=(1),ZIndex=(16),},Mn)
local lY=tJ(("Frame"),{Position=UDim2 .fromOffset((12),(9)),Size=UDim2 .fromOffset((18),(18)),BackgroundColor3=Color3 .fromRGB((14),(18),(30)),BorderSizePixel=(0),ZIndex=(17),},aN)Hu(lY,(5))Fu(lY,(18),(5))
local hi=tJ(("TextLabel"),{Position=UDim2 .fromOffset((36),(0)),Size=UDim2 .new((1),-(150),(1),(0)),BackgroundTransparency=(1),Font=Enum.Font.GothamMedium,RichText=true,TextSize=(13),TextColor3=Color3 .fromRGB((242),(245),(250)),TextXAlignment=Enum.TextXAlignment.Left,Text=("iz  <font color=\"#8C95A8\">by Lootora</font>"),ZIndex=(17),},aN)z6(aN,Mn,nil)
local 
function sC(NK,gy,VV,oC)
local ZM=tJ(("TextButton"),{AnchorPoint=Vector2 .new((1),0.5),Position=UDim2 .new((1),-gy,0.5,(0)),Size=UDim2 .fromOffset((30),(26)),BackgroundColor3=Color3 .fromRGB((45),(49),(60)),BackgroundTransparency=(1),BorderSizePixel=(0),Font=Enum.Font.GothamMedium,TextSize=VV or (13),TextColor3=Color3 .fromRGB((205),(212),(226)),Text=NK,ZIndex=(18),},aN)Hu(ZM,(6))YR(ZM.MouseEnter:Connect(
function()ZM.BackgroundTransparency=0.35 
end
))YR(ZM.MouseLeave:Connect(
function()ZM.BackgroundTransparency=(1)
end
))YR(ZM.MouseButton1Click:Connect(oC))return ZM 
end
 sC(("\226\128\148"),(72),(13),
function()Mn.Visible=false 
end
)sC(("\226\150\161"),(40),(13),
function()IC=not IC 
local sH=IC and gw or Cg D6:Create(Mn,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2 .fromOffset(sH.X,sH.Y),}):Play()V9()
end
)sC(("\226\156\149"),(8),(13),
function()Mn.Visible=false 
end
)
local BJ=tJ(("TextButton"),{Name=("LootoraMenuToggleIcon"),Position=UDim2 .fromOffset((16),(76)),Size=UDim2 .fromOffset((48),(48)),BackgroundColor3=Color3 .fromRGB((10),(13),(24)),BorderSizePixel=(0),Text=(""),AutoButtonColor=true,ZIndex=(40),},DN)Hu(BJ,(12))
local yk=fF(BJ,Color3 .fromRGB((112),(128),(255)),1.7,0.12)Fu(BJ,(41),(12))
local wS=(0)
local 
function Ev()if not fg()then
 pcall(lQ)return 
end
local AH=os.clock()if(AH-wS)<0.22 then
 return 
end
 wS=AH Z5(DN)Mn.Visible=not Mn.Visible yk.Color=Mn.Visible and Color3 .fromRGB((76),(194),(255))or Color3 .fromRGB((138),(92),(255))
end
 z6(BJ,BJ,Ev)
local T8=tJ(("Frame"),{Position=UDim2 .fromOffset((8),(42)),Size=UDim2 .new((0),(156),(1),-(50)),BackgroundTransparency=(1),ZIndex=(16),},Mn)tJ(("UIListLayout"),{Padding=UDim.new((0),(4)),SortOrder=Enum.SortOrder.LayoutOrder,},T8)
local mO=tJ(("Frame"),{Position=UDim2 .fromOffset((174),(40)),Size=UDim2 .new((1),-(186),(1),-(48)),BackgroundTransparency=(1),ZIndex=(16),},Mn)
local vB=tJ(("TextLabel"),{Position=UDim2 .fromOffset((2),(0)),Size=UDim2 .new((1),-(4),(0),(28)),BackgroundTransparency=(1),Font=Enum.Font.GothamBold,TextSize=(20),TextColor3=Color3 .fromRGB((245),(247),(252)),TextXAlignment=Enum.TextXAlignment.Left,Text=(""),ZIndex=(17),},mO)
local 
function Vb(bX,P5)
local JR=tJ(("Frame"),{AnchorPoint=Vector2 .new((0),0.5),Position=UDim2 .new((0),(11),0.5,(0)),Size=UDim2 .fromOffset((16),(16)),BackgroundTransparency=(1),ZIndex=(18),},P5)
local mZ=Color3 .fromRGB((215),(222),(236))if bX==("pulse")then
 for gb,oI in ipairs({{(0),(8),(4),(2),(0)},{(3),(5),(6),(2),-(55)},{(6),(8),(7),(2),(60)},{(10),(6),(5),(2),-(50)},{(12),(8),(4),(2),(0)},})do
local pa=tJ(("Frame"),{Position=UDim2 .fromOffset(oI[(1)],oI[(2)]),Size=UDim2 .fromOffset(oI[(3)],oI[(4)]),Rotation=oI[(5)],BackgroundColor3=mZ,BorderSizePixel=(0),ZIndex=(19),},JR)Hu(pa,(1))
end
elseif bX==("server")then
 for wD,Di in ipairs({(2),(9)})do
local mc=tJ(("Frame"),{Position=UDim2 .fromOffset((1),Di),Size=UDim2 .fromOffset((14),(5)),BackgroundTransparency=(1),ZIndex=(19),},JR)Hu(mc,(2))fF(mc,mZ,1.3,0.05)
local Sm=tJ(("Frame"),{Position=UDim2 .fromOffset((3),(2)),Size=UDim2 .fromOffset((2),(2)),BackgroundColor3=(wD==(1))and UE or mZ,BorderSizePixel=(0),ZIndex=(20),},mc)Hu(Sm,(1))
end
elseif bX==("bell")then
local Li=tJ(("Frame"),{Position=UDim2 .fromOffset((3),(2)),Size=UDim2 .fromOffset((10),(9)),BackgroundTransparency=(1),ZIndex=(19),},JR)Hu(Li,(5))fF(Li,mZ,1.3,0.05)tJ(("Frame"),{Position=UDim2 .fromOffset((1),(9)),Size=UDim2 .fromOffset((14),1.5),BackgroundColor3=mZ,BorderSizePixel=(0),ZIndex=(19),},JR)
local Se=tJ(("Frame"),{Position=UDim2 .fromOffset((6),(13)),Size=UDim2 .fromOffset((4),(2)),BackgroundColor3=mZ,BorderSizePixel=(0),ZIndex=(19),},JR)Hu(Se,(1))
elseif bX==("fruit")then
local nV=tJ(("Frame"),{Position=UDim2 .fromOffset((2),(4)),Size=UDim2 .fromOffset((12),(9)),BackgroundTransparency=(1),ZIndex=(19),},JR)Hu(nV,(5))fF(nV,mZ,1.3,0.05)
local ct=tJ(("Frame"),{Position=UDim2 .fromOffset((8),(1)),Size=UDim2 .fromOffset((4),(3)),Rotation=-(28),BackgroundColor3=mZ,BorderSizePixel=(0),ZIndex=(19),},JR)Hu(ct,(2))
end
 return JR 
end
local uz={}
local VA={}
local PH=nil 
local 
function eP(os,Xp,tk)table.insert(VA,{Label=os,Vi=Xp,En=tk})os.Text=le()and Xp or tk 
end
local 
function UT(y7,Vx,EK,su,_D)
local mg=tJ(("TextButton"),{LayoutOrder=Vx,Size=UDim2 .new((1),(0),(0),(34)),BackgroundColor3=Color3 .fromRGB((45),(50),(62)),BackgroundTransparency=(1),BorderSizePixel=(0),Text=(""),AutoButtonColor=false,ZIndex=(17),},T8)Hu(mg,(7))
local vS=tJ(("Frame"),{AnchorPoint=Vector2 .new((0),0.5),Position=UDim2 .new((0),(2),0.5,(0)),Size=UDim2 .fromOffset((3),(16)),BackgroundColor3=UE,BorderSizePixel=(0),Visible=false,ZIndex=(19),},mg)Hu(vS,(2))Vb(EK,mg)
local kJ=tJ(("TextLabel"),{Position=UDim2 .fromOffset((34),(0)),Size=UDim2 .new((1),-(38),(1),(0)),BackgroundTransparency=(1),Font=Enum.Font.GothamMedium,TextSize=(12),TextColor3=Color3 .fromRGB((186),(194),(210)),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=(18),},mg)eP(kJ,su,_D)
local YI=tJ(("ScrollingFrame"),{Position=UDim2 .fromOffset((0),(34)),Size=UDim2 .new((1),(0),(1),-(34)),BackgroundTransparency=(1),BorderSizePixel=(0),ScrollBarThickness=(3),ScrollBarImageColor3=Color3 .fromRGB((92),(102),(124)),CanvasSize=UDim2 .fromOffset((0),(0)),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false,ZIndex=(17),},mO)tJ(("UIListLayout"),{Padding=UDim.new((0),(6)),SortOrder=Enum.SortOrder.LayoutOrder,},YI)tJ(("UIPadding"),{PaddingTop=UDim.new((0),(2)),PaddingBottom=UDim.new((0),(9)),PaddingLeft=UDim.new((0),(2)),PaddingRight=UDim.new((0),(6)),},YI)
local DU={Key=y7,Vi=su,En=_D,Btn=mg,Bar=vS,Label=kJ,Page=YI,NextOrder=(0),}uz[y7]=DU YR(mg.MouseButton1Click:Connect(
function()PH=y7 for bu,cd in pairs(uz)do
local q0=(bu==y7)cd.Page.Visible=q0 cd.Bar.Visible=q0 cd.Btn.BackgroundTransparency=q0 and 0.28 or (1)cd.Label.TextColor3=q0 and Color3 .fromRGB((246),(248),(255))or Color3 .fromRGB((182),(190),(206))
end
 vB.Text=le()and DU.Vi or DU.En 
end
))return DU 
end
local 
function s9(zb,rd)zb.NextOrder=zb.NextOrder+(1)
local tP=tJ(("Frame"),{LayoutOrder=zb.NextOrder,Size=UDim2 .new((1),(0),(0),rd or (46)),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=Color3 .fromRGB((37),(40),(49)),BackgroundTransparency=0.16,BorderSizePixel=(0),ZIndex=(18),},zb.Page)Hu(tP,(7))fF(tP,Color3 .fromRGB((78),(85),(102)),(1),0.55)tJ(("UIPadding"),{PaddingTop=UDim.new((0),(9)),PaddingBottom=UDim.new((0),(9)),PaddingLeft=UDim.new((0),(14)),PaddingRight=UDim.new((0),(14)),},tP)return tP 
end
local 
function Nn(zm,UX,jU,oO)
local uW=s9(zm,(54))
local Si=tJ(("TextLabel"),{Size=UDim2 .new((1),(0),(0),(17)),BackgroundTransparency=(1),Font=Enum.Font.GothamMedium,TextSize=(13),TextColor3=Color3 .fromRGB((242),(245),(250)),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=(19),},uW)eP(Si,UX,jU)
local WI=tJ(("TextLabel"),{Position=UDim2 .fromOffset((0),(20)),Size=UDim2 .new((1),(0),(0),(16)),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=(1),Font=Enum.Font.Gotham,TextSize=(12),LineHeight=1.18,TextColor3=Color3 .fromRGB((164),(172),(188)),TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text=tostring(oO or ("...")),ZIndex=(19),},uW)return{Card=uW,SetValue=
function(WZ)WI.Text=tostring(WZ or (""))
end
,}
end
local 
function F2(P_,xq,jL,we,NR)
local LI=s9(P_,(44))
local RF=tJ(("TextLabel"),{AnchorPoint=Vector2 .new((0),0.5),Position=UDim2 .new((0),(0),0.5,(0)),Size=UDim2 .new((1),-(64),(0),(20)),BackgroundTransparency=(1),Font=Enum.Font.GothamMedium,TextSize=(13),TextColor3=Color3 .fromRGB((242),(245),(250)),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=(19),},LI)eP(RF,xq,jL)
local HW=(we==true)
local GI=tJ(("TextButton"),{AnchorPoint=Vector2 .new((1),0.5),Position=UDim2 .new((1),(0),0.5,(0)),Size=UDim2 .fromOffset((42),(21)),BackgroundColor3=HW and UE or Color3 .fromRGB((30),(33),(41)),BorderSizePixel=(0),Text=(""),AutoButtonColor=false,ZIndex=(19),},LI)Hu(GI,(9))
local e0=fF(GI,Color3 .fromRGB((142),(150),(168)),1.2,HW and (1)or 0.25)
local Ro=tJ(("Frame"),{AnchorPoint=Vector2 .new((0),0.5),Position=HW and UDim2 .new((1),-(18),0.5,(0))or UDim2 .new((0),(3),0.5,(0)),Size=UDim2 .fromOffset((15),(15)),BackgroundColor3=HW and Color3 .fromRGB((14),(18),(26))or Color3 .fromRGB((190),(197),(212)),BorderSizePixel=(0),ZIndex=(20),},GI)Hu(Ro,(8))
local 
function PA(Ub,xk)HW=(Ub==true)D6:Create(GI,TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundColor3=HW and UE or Color3 .fromRGB((30),(33),(41)),}):Play()e0 .Transparency=HW and (1)or 0.25 D6:Create(Ro,TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=HW and UDim2 .new((1),-(18),0.5,(0))or UDim2 .new((0),(3),0.5,(0)),BackgroundColor3=HW and Color3 .fromRGB((14),(18),(26))or Color3 .fromRGB((190),(197),(212)),}):Play()if xk and NR then
 task.spawn(NR,HW)
end
end
 YR(GI.MouseButton1Click:Connect(
function()PA(not HW,true)
end
))return{Set=
function(lE,ok)PA(lE,ok)
end
,Get=
function()return HW 
end
,}
end
local 
function ZL(eW,xW,G6,dt)
local hy=s9(eW,(44))
local KL=tJ(("TextButton"),{Position=UDim2 .fromOffset(-(14),-(10)),Size=UDim2 .new((1),(28),(1),(20)),BackgroundTransparency=(1),Text=(""),ZIndex=(21),},hy)
local bW=tJ(("TextLabel"),{AnchorPoint=Vector2 .new((0),0.5),Position=UDim2 .new((0),(0),0.5,(0)),Size=UDim2 .new((1),-(34),(0),(20)),BackgroundTransparency=(1),Font=Enum.Font.GothamMedium,TextSize=(13),TextColor3=Color3 .fromRGB((242),(245),(250)),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=(19),},hy)eP(bW,xW,G6)tJ(("TextLabel"),{AnchorPoint=Vector2 .new((1),0.5),Position=UDim2 .new((1),(0),0.5,(0)),Size=UDim2 .fromOffset((20),(20)),BackgroundTransparency=(1),Font=Enum.Font.GothamBold,TextSize=(15),TextColor3=Color3 .fromRGB((195),(202),(218)),Text=("\226\128\186"),ZIndex=(19),},hy)YR(KL.MouseButton1Click:Connect(
function()D6:Create(hy,TweenInfo.new(0.1),{BackgroundColor3=Color3 .fromRGB((54),(60),(74))}):Play()task.delay(0.14,
function()if hy and hy.Parent then
 D6:Create(hy,TweenInfo.new(0.15),{BackgroundColor3=Color3 .fromRGB((37),(40),(49))}):Play()
end
end
)if dt then
 task.spawn(dt)
end
end
))return hy 
end
local 
function uN(F7,Ri,om,_J,lJ,dB,Yv)
local kA=s9(F7,(46))
local Bu=tJ(("TextLabel"),{AnchorPoint=Vector2 .new((0),0.5),Position=UDim2 .new((0),(0),0.5,(0)),Size=UDim2 .new(0.45,-(8),(0),(20)),BackgroundTransparency=(1),Font=Enum.Font.GothamMedium,TextSize=(13),TextColor3=Color3 .fromRGB((242),(245),(250)),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=(19),},kA)eP(Bu,Ri,om)
local Fz=tJ(("Frame"),{AnchorPoint=Vector2 .new((1),0.5),Position=UDim2 .new((1),(0),0.5,(0)),Size=UDim2 .new(0.55,(0),(0),(28)),BackgroundColor3=Color3 .fromRGB((48),(52),(64)),BorderSizePixel=(0),ZIndex=(19),},kA)Hu(Fz,(6))fF(Fz,Color3 .fromRGB((88),(96),(114)),(1),0.45)
local Zz=tJ(("TextBox"),{Position=UDim2 .fromOffset((9),(0)),Size=UDim2 .new((1),-(18),(1),(0)),BackgroundTransparency=(1),ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize=(12),TextColor3=Color3 .fromRGB((238),(242),(250)),PlaceholderColor3=Color3 .fromRGB((134),(142),(158)),PlaceholderText=le()and(lJ or (""))or(dB or ("")),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=tostring(_J or ("")),ZIndex=(20),},Fz)YR(Zz.FocusLost:Connect(
function()if Yv then
 Yv(Zz.Text)
end
end
))return{Box=Zz,Set=
function(Xf)Zz.Text=tostring(Xf or (""))
end
,}
end
local 
function Yl(W5,qs,Ph,at,Zo,CQ,xa,NC)
local J7=s9(W5,(46))
local _9=tJ(("Frame"),{Size=UDim2 .new((1),(0),(0),(28)),BackgroundTransparency=(1),ZIndex=(19),},J7)
local qC=tJ(("TextLabel"),{AnchorPoint=Vector2 .new((0),0.5),Position=UDim2 .new((0),(0),0.5,(0)),Size=UDim2 .new(0.46,-(8),(0),(20)),BackgroundTransparency=(1),Font=Enum.Font.GothamMedium,TextSize=(13),TextColor3=Color3 .fromRGB((242),(245),(250)),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=(20),},_9)eP(qC,qs,Ph)
local ZV=tJ(("TextButton"),{AnchorPoint=Vector2 .new((1),0.5),Position=UDim2 .new((1),(0),0.5,(0)),Size=UDim2 .new(0.54,(0),(0),(28)),BackgroundColor3=Color3 .fromRGB((48),(52),(64)),BorderSizePixel=(0),Text=(""),AutoButtonColor=false,ZIndex=(20),},_9)Hu(ZV,(6))fF(ZV,Color3 .fromRGB((88),(96),(114)),(1),0.45)
local K2=tostring(Zo or (""))
local K8=tJ(("TextLabel"),{Position=UDim2 .fromOffset((10),(0)),Size=UDim2 .new((1),-(28),(1),(0)),BackgroundTransparency=(1),Font=Enum.Font.Gotham,TextSize=(12),TextColor3=(K2~=(""))and Color3 .fromRGB((238),(242),(250))or Color3 .fromRGB((160),(168),(184)),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=(K2~=(""))and K2 or(le()and(CQ or ("Ch\225\187\141n..."))or(xa or ("Select..."))),ZIndex=(21),},ZV)
local i2=tJ(("TextLabel"),{AnchorPoint=Vector2 .new((1),0.5),Position=UDim2 .new((1),-(8),0.5,(0)),Size=UDim2 .fromOffset((16),(16)),BackgroundTransparency=(1),Font=Enum.Font.GothamBold,TextSize=(11),TextColor3=Color3 .fromRGB((185),(192),(208)),Text=("\226\140\132"),ZIndex=(21),},ZV)
local Uc=tJ(("Frame"),{Position=UDim2 .fromOffset((0),(34)),Size=UDim2 .new((1),(0),(0),(0)),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=Color3 .fromRGB((29),(32),(40)),BorderSizePixel=(0),Visible=false,ZIndex=(22),},J7)Hu(Uc,(6))fF(Uc,Color3 .fromRGB((78),(86),(104)),(1),0.4)tJ(("UIListLayout"),{Padding=UDim.new((0),(2)),SortOrder=Enum.SortOrder.LayoutOrder,},Uc)tJ(("UIPadding"),{PaddingTop=UDim.new((0),(4)),PaddingBottom=UDim.new((0),(4)),PaddingLeft=UDim.new((0),(4)),PaddingRight=UDim.new((0),(4)),},Uc)
local RO=false 
local er={}
local 
function Kd(mK,gB)K2=tostring(mK or (""))K8 .Text=(K2~=(""))and K2 or(le()and(CQ or ("Ch\225\187\141n..."))or(xa or ("Select...")))K8 .TextColor3=(K2~=(""))and Color3 .fromRGB((238),(242),(250))or Color3 .fromRGB((160),(168),(184))for vh,hA in pairs(er)do
 hA.BackgroundTransparency=(vh==K2)and 0.35 or (1)hA.TextColor3=(vh==K2)and UE or Color3 .fromRGB((224),(230),(242))
end
 RO=false Uc.Visible=false i2 .Text=("\226\140\132")if gB and NC then
 task.spawn(NC,K2)
end
end
 for AD,qF in ipairs(at)do
local Xe=tJ(("TextButton"),{LayoutOrder=AD,Size=UDim2 .new((1),(0),(0),(26)),BackgroundColor3=Color3 .fromRGB((52),(58),(74)),BackgroundTransparency=(qF==K2)and 0.35 or (1),BorderSizePixel=(0),Font=Enum.Font.GothamMedium,TextSize=(12),TextColor3=(qF==K2)and UE or Color3 .fromRGB((224),(230),(242)),TextXAlignment=Enum.TextXAlignment.Left,Text=("   ")..tostring(qF),ZIndex=(23),},Uc)Hu(Xe,(5))er[qF]=Xe YR(Xe.MouseButton1Click:Connect(
function()Kd(qF,true)
end
))
end
 YR(ZV.MouseButton1Click:Connect(
function()RO=not RO Uc.Visible=RO i2 .Text=RO and ("\226\140\131")or ("\226\140\132")
end
))return{Set=Kd,RefreshPlaceholder=
function()if K2==("")then
 K8 .Text=le()and(CQ or ("Ch\225\187\141n..."))or(xa or ("Select..."))
end
end
,}
end
local wt=UT(("V4"),(1),("pulse"),("Tr\225\186\161ng th\195\161i n\195\162ng V4"),("V4 Upgrade Status"))
local iW=UT(("Server"),(2),("server"),("M\195\161y ch\225\187\167"),("Server"))
local za=UT(("Webhook"),(3),("bell"),("Webhook Discord"),("Discord Webhook"))
local Ff=UT(("Fruit"),(4),("fruit"),("Tr\195\161i \195\161c qu\225\187\183"),("Devil Fruit"))
local Ls 
local K9=Nn(wt,("Tr\225\186\161ng th\195\161i"),("Status"),kS.Status)
local dn=Nn(wt,("T\195\160i kho\225\186\163n"),("Account"),(MB==("HELP")and(("Acc ph\225\187\165 #")..tostring(v1 or (1)))or ("Acc ch\195\173nh"))..(" - ")..th.Name..("\010T\225\187\153c: ... | Tier: V4 0\01000h 00m 00s"))
local hV=Nn(wt,("Tr\225\186\161ng th\195\161i n\195\162ng t\225\187\153c"),("Race Trainer Status"),VL(("\196\144ang ki\225\187\131m tra ti\225\186\191n \196\145\225\187\153..."),("Checking trainer progress...")))
local m5=F2(wt,("T\225\187\177 \196\145\225\187\153ng ch\225\186\161y Kaitun V4"),("Enable Auto Kaitun V4"),l3 .Enabled,
function(Hi)
 l3 .Enabled=Hi
 kS.AutoStoppedByFullGear=false
 kS.AutoStoppedAtRace=nil
 l3 ._AutoStoppedHelp=nil
 l3 ._AutoStoppedMain=nil
 if Hi then
  kS.CompletedStopMsg=nil
  if type(kS._WakeMainFromUi)==("function")then
   pcall(kS._WakeMainFromUi,false)
  end
 end
 JS(false)
end
)
F2(wt,("T\225\187\177 d\225\187\171ng khi \196\145\195\163 Full Gear"),("Auto Stop When Full Gear"),l3 .AutoStopFullGear~=false,
function(vStop)l3 .AutoStopFullGear=(vStop==true)JS(false)
end
)
F2(wt,("Up s\225\186\181n Gear \196\145\225\187\149i m\195\160u (Trial 5)"),("Also Unlock Color-Swap Gear (Trial 5)"),l3 .UpgradeColorGear==true,
function(vColor)
 l3 .UpgradeColorGear=(vColor==true)
 JS(false)
 if vColor and type(kS._WakeMainFromUi)==("function")then
  pcall(kS._WakeMainFromUi,true)
 end
end
)
F2(wt,("TP nhanh (C\225\187\149ng d\225\187\139ch chuy\225\187\131n / C Portal)"),("Fast TP (Portals / C Portal)"),l3 .FastTP~=false,
function(vTp)l3 .FastTP=(vTp==true)JS(false)
end
)
local trAreaDd=Yl(wt,("Khu v\225\187\177c Train V4"),("V4 Training Area"),{("Bone"),("Katakuri")},(string.find(string.lower(tostring(l3 .trainingAreas or ("Bone"))),("kata"),(1),true)or string.find(string.lower(tostring(l3 .trainingAreas or ("Bone"))),("cake"),(1),true))and ("Katakuri")or ("Bone"),("Ch\225\187\141n b\195\163i Train"),("Select area"),
function(selArea)
 l3 .trainingAreas=(selArea==("Katakuri"))and ("Katakuri")or ("Bone")
 JS(false)
end
)
local HL=Yl(wt,("Ng\195\180n ng\225\187\175"),("Language"),{("Ti\225\186\191ng Vi\225\187\135t"),("English")},le()and ("Ti\225\186\191ng Vi\225\187\135t")or ("English"),("Ch\225\187\141n ng\195\180n ng\225\187\175"),("Select language"),
function(CF)l3 .Language=(CF==("English"))and ("en")or ("vi")JS(false)if Ls then
 Ls()
end
end
)
local Hb=Yl(wt,("T\225\187\153c mu\225\187\145n \196\145\225\187\149i"),("Target Race"),{("Human"),("Mink"),("Fishman"),("Skypiea")},(""),("Ch\225\187\141n t\225\187\153c mu\225\187\145n \196\145\225\187\149i"),("Select target race"),
function(Fg)kS.RerollTarget=Fg 
end
)
local XO=F2(wt,("T\225\187\177 \196\145\225\187\149i t\225\187\153c"),("Auto Reroll Race"),false,
function(o0)kS.AutoReroll=o0 
end
)ZL(wt,("Mua t\225\187\153c Qu\225\187\183"),("Buy / Switch Ghoul Race"),
function()c2 .BuyGhoul()
end
)ZL(wt,("Mua t\225\187\153c Cyborg (2.500 fragment)"),("Buy / Switch Cyborg Race (2,500 Frag)"),
function()c2 .BuyCyborg()
end
)
local yA=Nn(iW,("M\195\161y ch\225\187\167"),("Current Server"),tostring(game.JobId))uN(iW,("JobId"),("JobId"),(""),("Nh\225\186\173p JobId..."),("Paste JobId..."),
function(Px)kS.InputJobId=(tostring(Px or ("")):gsub(("^%s+"),("")):gsub(("%s+$"),("")))
end
)ZL(iW,("V\195\160o m\195\161y ch\225\187\167"),("Join Server"),
function()c2 .JoinJobId(kS.InputJobId)
end
)ZL(iW,("Sao ch\195\169p JobId"),("Copy JobId"),
function()
local q1=setclipboard or toclipboard if type(q1)==("function")then
 pcall(q1,tostring(game.JobId))
end
end
)ZL(iW,("\196\144\225\187\149i sang server Full Moon (\226\137\16410 ng\198\176\225\187\157i)"),("Hop Full Moon Server (<=10 Players)"),
function()c2 .HopFullMoonNow()
end
)ZL(iW,("V\195\160o l\225\186\161i m\195\161y ch\225\187\167"),("Rejoin Server"),
function()c2 .Rejoin()
end
)F2(iW,("T\225\187\177 t\225\186\163i l\225\186\161i script khi \196\145\225\187\149i server"),("Auto Load Script on Server Hop"),l3[("Auto Load")]~=false,
function(wJ)l3[("Auto Load")]=wJ JS(true)
end
)
local Dm=Nn(za,("Tr\225\186\161ng th\195\161i webhook"),("Webhook Status"),kS.WebhookStatus)
local 
function R_(DD)
local kC=al(DD)if string.find(kC,("everyone"),(1),true)then
 return ("Everyone")
elseif string.find(kC,("id"),(1),true)or string.find(kC,("user"),(1),true)then
 return ("ID Discord")
end
 return ("Kh\195\180ng ping")
end
 uN(za,("URL webhook"),("Webhook URL"),(l3 .Webhook and l3 .Webhook.Url)or (""),("https://discord.com/api/webhooks/..."),("https://discord.com/api/webhooks/..."),
function(ag)l3 .Webhook=l3 .Webhook or{}l3 .Webhook.Url=(tostring(ag or ("")):gsub(("^%s+"),("")):gsub(("%s+$"),("")))JS(false)
end
)Yl(za,("Ch\225\186\191 \196\145\225\187\153 ping Discord"),("Discord Ping Mode"),{("Kh\195\180ng ping"),("ID Discord"),("Everyone")},R_(l3 .Webhook and l3 .Webhook.PingMode),("Ch\225\187\141n ch\225\186\191 \196\145\225\187\153 ping"),("Select ping mode"),
function(hM)l3 .Webhook=l3 .Webhook or{}l3 .Webhook.PingMode=hM JS(false)
end
)uN(za,("ID ng\198\176\225\187\157i d\195\185ng Discord"),("Discord User ID"),(l3 .Webhook and l3 .Webhook.UserId)or (""),("Nh\225\186\173p ID Discord..."),("Enter Discord User ID..."),
function(z4)l3 .Webhook=l3 .Webhook or{}l3 .Webhook.UserId=(tostring(z4 or ("")):gsub(("%D"),("")))JS(false)
end
)F2(za,("B\195\161o ti\225\186\191n \196\145\225\187\153 n\195\162ng t\225\187\153c"),("Report Race Upgrade Progress"),l3 .Webhook and l3 .Webhook.Enabled==true,
function(G3)l3 .Webhook=l3 .Webhook or{}l3 .Webhook.Enabled=G3 JS(false)if G3 and type(l3 .Webhook.Url)==("string")and l3 .Webhook.Url~=("")then
 kS.WebhookStatus=VL(("\196\144ang b\225\186\173t (ch\225\187\137 b\195\161o khi xong m\225\187\145c)"),("Enabled (reports completed milestones only)"))
else
 kS.WebhookStatus=G3 and VL(("Thi\225\186\191u URL webhook"),("Missing Webhook URL"))or VL(("\196\144\195\163 t\225\186\175t b\195\161o c\195\161o"),("Webhook disabled"))
end
 Dm.SetValue(kS.WebhookStatus)
end
)ZL(Ff,("Random tr\195\161i ngay"),("Random Fruit Now"),
function()c2 .RandomFruitNow()
end
)F2(Ff,("T\225\187\177 random tr\195\161i"),("Auto Random Fruit"),l3 .Fruit and l3 .Fruit.Random==true,
function(VE)l3 .Fruit=l3 .Fruit or{}l3 .Fruit.Random=VE JS(false)
end
)F2(Ff,("T\225\187\177 l\198\176u tr\195\161i"),("Auto Store Fruit"),l3 .Fruit and l3 .Fruit.Store==true,
function(pQ)l3 .Fruit=l3 .Fruit or{}l3 .Fruit.Store=pQ JS(false)
end
)do
 PH=("V4")wt.Page.Visible=true wt.Bar.Visible=true wt.Btn.BackgroundTransparency=0.28 wt.Label.TextColor3=Color3 .fromRGB((246),(248),(255))vB.Text=le()and wt.Vi or wt.En 
end
 Ls=
function()for c3,X_ in ipairs(VA)do
 X_.Label.Text=le()and X_.Vi or X_.En 
end
 if PH and uz[PH]then
local js=uz[PH]vB.Text=le()and js.Vi or js.En 
end
 Hb.RefreshPlaceholder()HL.RefreshPlaceholder()if trAreaDd then trAreaDd.RefreshPlaceholder()end YK.Text=VL(("Tr\225\186\161ng th\195\161i : "),("Status : "))..kS.Status 
end
 Le=
function(aS)aS=tostring(aS or (""))if kS.Status~=aS then
 kS.Status=aS K9 .SetValue(aS)YK.Text=VL(("Tr\225\186\161ng th\195\161i : "),("Status : "))..aS 
end
end
 fo=
function()for wC,qe in ipairs({request,http_request,syn and syn.request,http and http.request,fluxus and fluxus.request,})do
 if type(qe)==("function")then
 return qe 
end
end
 return nil 
end
local dr=S1 ..("/webhook_sent_")..tostring(th.Name)..(".json")
local ME=o6(dr)or{}
local m2={}Ik=
function(Lf,eB,gi,aM)
local Bv=l3 .Webhook if type(Bv)~=("table")or not Bv.Enabled or type(Bv.Url)~=("string")or Bv.Url==("")then
 return 
end
local A6=(type(aM)==("string")and aM~=(""))and aM or nil if A6 then
 if ME[A6]==true or m2[A6]==true then
 return 
end
 m2[A6]=true 
end
local gc=fo()if not gc then
 if A6 then
 m2[A6]=nil 
end
 kS.WebhookStatus=VL(("Executor kh\195\180ng h\225\187\151 tr\225\187\163 HTTP"),("Executor lacks HTTP"))Dm.SetValue(kS.WebhookStatus)return 
end
local W8=("")
local g0=al(Bv.PingMode)if g0==("everyone")or g0==("@everyone")or string.find(g0,("everyone"),(1),true)then
 W8=("@everyone")
elseif Bv.UserId and tostring(Bv.UserId)~=("")and(string.find(g0,("id"),(1),true)or string.find(g0,("user"),(1),true)or(g0~=("kh\195\180ng ping")and g0~=("khong ping")and g0~=("none")))then
local lt=tostring(Bv.UserId):gsub(("%D"),(""))if lt~=("")then
 W8=("<@")..lt..(">")
end
end
local dV=th:FindFirstChild(("Data"))and th.Data:FindFirstChild(("Race"))and th.Data.Race.Value or ("?")
local Ld=th:FindFirstChild(("Data"))and th.Data:FindFirstChild(("Fragments"))and th.Data.Fragments.Value or (0)
local Gc={content=W8,username=("iz"),embeds={{title=Lf,description=eB,color=gi or (5030655),fields={{name=("T\195\160i kho\225\186\163n"),value=("`")..th.Name..("` (")..MB..(")"),inline=true},{name=("T\225\187\153c / Tier"),value=tostring(dV)..(" \226\128\162 Tier `V4 ")..tostring(kS.CurrentTier)..("/")..tostring(l3 .Main.Tier)..("`"),inline=true},{name=("Gears / Fragment"),value=("`")..tostring(kS.GearCount)..("/4` (`")..tostring(kS.GearDetailText or l3 .Main.Gear)..("`) \226\128\162 `")..tostring(Ld)..("` Frag"),inline=true},},footer={text=("iz \226\128\162 https://discord.gg/bwZ5H67KSv \226\128\162 ")..os.date(("%H:%M:%S"))},}},}task.spawn(
function()
local qQ=kQ:JSONEncode(Gc)
local yC=false for Zt=(1),(3)do
local Mr,_U=pcall(gc,{Url=Bv.Url,Method=("POST"),Headers={[("Content-Type")]=("application/json")},Body=qQ,})
local KB=(type(_U)==("table")and(tonumber(_U.StatusCode)or tonumber(_U.Status)))or nil if Mr and(KB==nil or(KB>=(200)and KB<(300)))then
 yC=true break 
end
 if KB and KB>=(400)and KB<(500)and KB~=(429)then
 break 
end
 if Zt<(3)then
 task.wait(2.2*Zt)
end
end
 if A6 then
 m2[A6]=nil 
end
 if yC then
 if A6 then
 ME[A6]=true Qy(dr,ME)
end
 kS.WebhookStatus=VL(("\196\144\195\163 g\225\187\173i m\225\187\145c: "),("Sent milestone: "))..tostring(Lf)
else
 kS.WebhookStatus=VL(("L\225\187\151i g\225\187\173i th\195\180ng b\195\161o (ki\225\187\131m tra URL)"),("Send failed (check URL)"))
end
 Dm.SetValue(kS.WebhookStatus)
end
)
end
 ec.PillTitleLbl=R2 ec.PillStatusLbl=YK ec.AccountInfoCard=dn ec.TrainerInfoCard=hV ec.ServerJobCard=yA ec.StatusInfoCard=K9 ec.EnableKaitunToggle=m5 ec.AutoRerollToggle=XO 
end
local 
function Zc(Xx,...)
local Kj=Xx for ln,OW in ipairs({...})do
 Kj=Kj and Kj:FindFirstChild(OW)
end
 return Kj 
end
local 
function MT(BP)if not BP then
 return nil 
end
local p2=nil if type(getrenv)==("function")then
local sZ,F6=pcall(getrenv)if sZ and type(F6)==("table")and type(F6 .require)==("function")then
 p2=F6 .require 
end
end
 if p2 then
local Lr,PZ=pcall(p2,BP)if Lr and PZ~=nil then
 return PZ 
end
end
local Vl,rf=pcall(require,BP)if Vl and rf~=nil then
 return rf 
end
local iK=(type(setthreadidentity)==("function")and setthreadidentity)or(type(set_thread_identity)==("function")and set_thread_identity)or(type(syn)==("table")and type(syn.set_thread_identity)==("function")and syn.set_thread_identity)or nil 
local I6=(type(getthreadidentity)==("function")and getthreadidentity)or(type(get_thread_identity)==("function")and get_thread_identity)or(type(syn)==("table")and type(syn.get_thread_identity)==("function")and syn.get_thread_identity)or nil if iK then
local cs,mt=false,(7)if I6 then
 cs,mt=pcall(I6)if not cs or type(mt)~=("number")then
 mt=(7)
end
end
 pcall(iK,(2))
local by,ug=false,nil if p2 then
 by,ug=pcall(p2,BP)
end
 if not by or ug==nil then
 by,ug=pcall(require,BP)
end
 pcall(iK,mt)if by and ug~=nil then
 return ug 
end
end
 return nil 
end
local 
function Te(...)
local a0=zs:FindFirstChild(("Remotes"))
local GM=a0 and a0:FindFirstChild(("CommF_"))if not GM then
 return nil 
end
local Jc=table.pack(...)
local DP=nil 
local w3=os.clock()task.spawn(
function()DP=table.pack(pcall(GM.InvokeServer,GM,table.unpack(Jc,(1),Jc.n)))
end
)while not DP and os.clock()-w3<(10)do
 task.wait(0.05)
end
 -- A successful remote may return no values. Preserve an explicit nil then.
 if DP and DP[(1)] and DP.n >= 2 then
 return table.unpack(DP,(2),DP.n)
end
 return nil 
end
local 
function _g()
local Dk=game.PlaceId if Dk==(2753915549)or Dk==85211729168715 then
 return ("Sea1")
elseif Dk==4442272183 or Dk==79091703265657 then
 return ("Sea2")
elseif Dk==7449423635 or Dk==100117331123089 then
 return ("Sea3")
end
local zh=tonumber(string.match(tostring(workspace:GetAttribute(("MAP"))),("%d")))if zh==(1)then
 return ("Sea1")
elseif zh==(2)then
 return ("Sea2")
elseif zh==(3)then
 return ("Sea3")
end
local gW,sv=pcall(
function()
local iC=MT(Zc(zs,("Util"),("Realm")))return iC and iC.getCurrentSeaAsync()
end
)if gW and(sv==("Sea1")or sv==("Sea2")or sv==("Sea3"))then
 return sv 
end
local ui=Zc(workspace,("_WorldOrigin"),("Locations"))if ui then
 if ui:FindFirstChild(("Castle on the Sea"))or ui:FindFirstChild(("Mansion"))or ui:FindFirstChild(("Great Tree"))or ui:FindFirstChild(("Tiki Outpost"))then
 return ("Sea3")
elseif ui:FindFirstChild(("Kingdom of Rose"))or ui:FindFirstChild(("Cafe"))or ui:FindFirstChild(("Green Zone"))then
 return ("Sea2")
elseif ui:FindFirstChild(("Marine Starter"))or ui:FindFirstChild(("Middle Town"))or ui:FindFirstChild(("Jungle"))then
 return ("Sea1")
end
end
 return ("Sea3")
end
local dD={Sea1=("TravelMain"),Sea2=("TravelDressrosa"),Sea3=("TravelZou"),}
local 
function xK()
local IY=th.Character if not IY then
 return nil,nil,nil 
end
local jB=IY:FindFirstChildOfClass(("Humanoid"))
local g_=IY:FindFirstChild(("HumanoidRootPart"))if jB and g_ and jB.Health>(0)then
 return IY,jB,g_ 
end
 return nil,nil,nil 
end
local 
function rq(Bq)if typeof(Bq)~=("Instance")or not Bq.Parent then
 return false,nil,nil 
end
local mj=Bq:FindFirstChildOfClass(("Humanoid"))
local bq=Bq:FindFirstChild(("HumanoidRootPart"))if mj and bq and mj.Health>(0)then
 return true,mj,bq 
end
 return false,nil,nil 
end
local 
function tb(AV)
local VW=th:FindFirstChild(("Data"))
local Xa=VW and VW:FindFirstChild(AV)return Xa and Xa.Value or nil 
end
local n1={At=(0),Map={}}
local 
function pO(Ko)if not Ko and os.clock()-n1 .At<(5)then
 return n1 .Map 
end
local oi={}
local d2=false pcall(
function()
local Pf=MT(zs:FindFirstChild(("ItemReplicationService")))
local Lt=MT(zs:FindFirstChild(("ItemConfig")))if type(Pf)==("table")and type(Lt)==("table")and type(Pf.GetItems)==("function")and type(Pf.KEYS)==("table")then
local qB={}for tT,_I in pairs(Pf:GetItems(Pf.KEYS.IS_OWNED))do
 if type(_I)==("table")and _I.Value then
local jH,tc=pcall(
function()return Lt.match(_I.ItemId):unwrap()
end
)
local i1=jH and type(tc)==("table")and tc.Index if type(i1)==("table")and type(i1 .StorageKey)==("string")then
local Kf={Name=i1 .StorageKey,Type=i1 .IdType,Count=(1)}oi[i1 .StorageKey]=Kf qB[_I.ItemId]=Kf d2=true 
end
end
end
 if Pf.KEYS.QUANTITY then
 for Iu,kG in pairs(Pf:GetItems(Pf.KEYS.QUANTITY))do
 if type(kG)==("table")and qB[kG.ItemId]then
 qB[kG.ItemId].Count=tonumber(kG.Value)or qB[kG.ItemId].Count 
end
end
end
end
end
)
local O2=Te(("getInventory"))if type(O2)==("table")then
 for PL,LE in pairs(O2)do
 if type(LE)==("table")and type(LE.Name)==("string")then
 oi[LE.Name]=oi[LE.Name]or LE d2=true 
end
end
end
 if d2 then
 n1 .Map=oi n1 .At=os.clock()
end
 return n1 .Map 
end
local 
function jI(ZR)if pO()[ZR]~=nil then
 return true 
end
local Vm=th:FindFirstChildOfClass(("Backpack"))if Vm and Vm:FindFirstChild(ZR)then
 return true 
end
local ws=th.Character if ws and ws:FindFirstChild(ZR)then
 return true 
end
 return false 
end
local 
function fM(tM)
local yY=pO()[tM]return(yY and tonumber(yY.Count))or (0)
end
local ebAliases={
 [("Awakening")]={("awakening"),("thuc tinh")},
 [("Flower 1")]={("flower 1"),("hoa 1"),("hoa xanh")},
 [("Flower 2")]={("flower 2"),("hoa 2"),("hoa do")},
 [("Flower 3")]={("flower 3"),("hoa 3"),("hoa vang")},
}
local 
function Eb(tx,Sp)
local txFold=foldVi(tx)
local alList=ebAliases[tx]
local Wh={th.Character,th:FindFirstChildOfClass(("Backpack"))}for yu,UA in ipairs(Wh)do
 if UA then
 for wz,U_ in ipairs(UA:GetChildren())do
 if U_:IsA(("Tool"))then
 local oAttr=U_:GetAttribute(("OriginalName"))
 local oSv=U_:FindFirstChild(("OriginalName"))
 local oName=(type(oAttr)==("string")and oAttr~=(""))and oAttr or((oSv and oSv:IsA(("ValueBase"))and tostring(oSv.Value or (""))~=(""))and tostring(oSv.Value)or (""))
 if Sp then
  if U_:FindFirstChild(("EatRemote"),true)==nil then
   local DT=tostring(U_:GetAttribute(("WeaponType"))or (""))
   local mJ=foldVi(U_.ToolTip)
   if DT==tx or U_.ToolTip==tx or(tx==("Blox Fruit")and(DT==("Demon Fruit")or string.find(mJ,("trai"),(1),true)~=nil))then
    return U_ 
   end
  end
 else
  if U_.Name==tx or oName==tx or foldVi(U_.Name)==txFold or(oName~="" and foldVi(oName)==txFold)then
   return U_
  end
  if alList then
   local fNm=foldVi(U_.Name)
   for _,a in ipairs(alList)do
    if fNm==a then return U_ end
   end
  end
 end
end
end
end
end
 return nil 
end
local 
function GE(S9)
local Cq,yP=xK()if not Cq or not yP or not S9 then
 return false 
end
 if S9 .Parent==Cq then
 return true 
end
local st=Cq:FindFirstChild(("Stun"))if st and st:IsA(("NumberValue"))and st.Value~=(0)then st.Value=(0)end
local bs=Cq:FindFirstChild(("Busy"))if bs and bs:IsA(("BoolValue"))and bs.Value then bs.Value=false end
if yP.Sit then yP.Sit=false end
pcall(function()
 local hs=yP:GetState()
 if hs==Enum.HumanoidStateType.Ragdoll or hs==Enum.HumanoidStateType.FallingDown then
  yP:ChangeState(Enum.HumanoidStateType.GettingUp)
 end
end)
 pcall(yP.EquipTool,yP,S9)if S9 .Parent~=Cq then
local W6=os.clock()while S9 .Parent~=Cq and(os.clock()-W6)<0.12 do
 task.wait(0.03)
end
end
 if S9 .Parent~=Cq and S9 .Parent~=nil then
 pcall(function()S9 .Parent=Cq end)
end
 return S9 .Parent==Cq 
end
local 
function BT(CS)CS=CS or l3 .Team if th.Team and th.Team.Name==CS then
 return true 
end
 if th:GetAttribute(("LoadComplete"))==true or not th.Team then
 Te(("SetTeam2"),CS)if not th.Team or th.Team.Name~=CS then
 Te(("SetTeam"),CS)
end
end
 return th.Team~=nil and th.Team.Name==CS 
end
 do
 Le(VL(("\196\144ang t\225\186\163i d\225\187\175 li\225\187\135u & v\195\160o \196\145\225\187\153i ")..l3 .Team..("..."),("Loading data & joining team ")..l3 .Team..("...")))
local ue=os.clock()while fg()do
 BT(l3 .Team)
local Y4=th:FindFirstChild(("Data"))~=nil 
local x8=(th:GetAttribute(("LoadComplete"))==true)or(os.clock()-ue>(14))if th.Team and xK()and Y4 and x8 then
 break 
end
 if os.clock()-ue>(28)and th.Team then
 break 
end
 task.wait(0.4)
end
end
local TL=nil 
local m1,nb,OQ,Qa do
local gH={}
local JH=nil 
local Y3=nil 
local kj=nil 
local jj=l3 .TweenSpeed 
local 
function ZO(qq)table.clear(gH)if not qq then
 return 
end
 for nL,mE in ipairs(qq:GetDescendants())do
 if mE:IsA(("BasePart"))then
 table.insert(gH,mE)
end
end
end
local 
function OP(is,F5)if not is or not is.Parent then
 return 
end
local H3=is:FindFirstChild(("LootoraHoverLV"))
local ol=is:FindFirstChild(("LootoraHoverBV"))if F5 then
 pcall(
function()
local mi=is:FindFirstChild(("LootoraHoverAtt"))if not mi then
 mi=Instance.new(("Attachment"))mi.Name=("LootoraHoverAtt")mi.Parent=is 
end
 if not H3 then
 H3=Instance.new(("LinearVelocity"))H3 .Name=("LootoraHoverLV")H3 .Attachment0=mi H3 .RelativeTo=Enum.ActuatorRelativeTo.World H3 .VelocityConstraintMode=Enum.VelocityConstraintMode.Vector H3 .ForceLimitsEnabled=true H3 .MaxForce=(100000)H3 .VectorVelocity=Vector3 .zero H3 .Parent=is 
else
 H3 .Attachment0=mi H3 .ForceLimitsEnabled=true H3 .MaxForce=(100000)H3 .VectorVelocity=Vector3 .zero H3 .Enabled=true 
end
end
)if not is:FindFirstChild(("LootoraHoverLV"))and not ol then
 pcall(
function()ol=Instance.new(("BodyVelocity"))ol.Name=("LootoraHoverBV")ol.MaxForce=Vector3 .new((100000),(100000),(100000))ol.Velocity=Vector3 .zero ol.Parent=is 
end
)
end
else
 if H3 then
 pcall(H3 .Destroy,H3)
end
 if ol then
 pcall(ol.Destroy,ol)
end
local Vf=is:FindFirstChild(("LootoraHoverAtt"))if Vf then
 pcall(Vf.Destroy,Vf)
end
end
end
local 
function CN(GU)if TL then
 pcall(
function()TL:Disconnect()
end
)TL=nil 
end
 ZO(GU)if GU then
 TL=GU.DescendantAdded:Connect(
function(od)if od:IsA(("BasePart"))then
 table.insert(gH,od)
end
end
)
end
end
 if th.Character then
 CN(th.Character)
end
 YR(th.CharacterAdded:Connect(
function(OK)task.wait(0.2)CN(OK)
end
))m1=
function()JH=nil Y3=nil kj=nil 
local x2=th.Character if x2 then
local eV=x2:FindFirstChild(("HumanoidRootPart"))if eV then
 OP(eV,false)
end
 for nz,gv in ipairs({("UpperTorso"),("LowerTorso"),("Torso"),("HumanoidRootPart")})do
local LA=x2:FindFirstChild(gv)if LA and LA:IsA(("BasePart"))then
 LA.CanCollide=true 
end
end
end
end
 nb=
function(LY)
local Sj=dD[LY]if not Sj then
 return false 
end
 m1()kU()Te(Sj)return true 
end
 YR(ii.Stepped:Connect(
function(w1,Mx)
local M6=JH or Y3 if not fg()or not l3 .Enabled or not M6 or k3()then
 return 
end
local Xt,A2,nK=xK()if not Xt or not A2 or not nK then
 return 
end
 OP(nK,true)for YG=(1),#gH do
local C2=gH[YG]if C2 and C2 .Parent and C2 .CanCollide then
 C2 .CanCollide=false 
end
end
 if A2 .Sit then
 A2 .Sit=false 
end
 if A2 .PlatformStand then
 A2 .PlatformStand=false 
end
local wk=nK.Position
 if Y3 and not JH then
  local dxT,dyT,dzT=wk.X-(28750),wk.Y-(14900),wk.Z
  if(dxT*dxT+dyT*dyT+dzT*dzT)<(1200*1200)then
   local uxT,uyT,uzT=Y3 .X-(28750),Y3 .Y-(14900),Y3 .Z
   if(uxT*uxT+uyT*uyT+uzT*uzT)>(2500*2500)then
    Y3=nil kj=nil OP(nK,false)return 
   end
  end
 end
 nK.AssemblyLinearVelocity=Vector3 .zero nK.AssemblyAngularVelocity=Vector3 .zero 
local LL=M6-wk 
local Ix=LL.Magnitude 
local _R=math.clamp(jj,(50),(200))*math.clamp(Mx,0.005,0.1)
local w_ if Ix<=math.max(_R,1.5)then
 w_=M6 
else
local cc=Vector3 .new(M6 .X-wk.X,(0),M6 .Z-wk.Z)
local EV=cc.Magnitude if EV>(320)and math.abs(M6 .Y-wk.Y)<(450)and M6 .Y<(230)and wk.Y<(230)then
local td=Vector3 .new(M6 .X,math.max(M6 .Y,(188)),M6 .Z)
local hY=td-wk 
local Ak=hY.Magnitude w_=(Ak>0.01)and(wk+(hY/Ak)*_R)or wk 
else
 w_=wk+LL.Unit*_R 
end
end
 if kj and(kj-w_).Magnitude>1.5 then
 nK.CFrame=CFrame.lookAt(w_,kj)
else
 nK.CFrame=CFrame.new(w_)
end
end
))YR(ii.Heartbeat:Connect(
function()
local M6=JH or Y3 if not fg()or not l3 .Enabled or not M6 or k3()then
 return 
end
local Xt,A2,nK=xK()if not Xt or not A2 or not nK then
 return 
end
 nK.AssemblyLinearVelocity=Vector3 .zero nK.AssemblyAngularVelocity=Vector3 .zero 
 if(nK.Position-M6).Magnitude<=2.4 then
  if kj and(kj-M6).Magnitude>1.5 then
   nK.CFrame=CFrame.lookAt(M6,kj)
  else
   nK.CFrame=CFrame.new(M6)
  end
 end
end
))kS._PauseMotionForTp=
function(keepVel)JH=nil Y3=nil kj=nil 
local _,_,hrp=xK()if hrp then
 OP(hrp,keepVel==true)hrp.AssemblyLinearVelocity=Vector3 .zero hrp.AssemblyAngularVelocity=Vector3 .zero 
end
end
 kS._HoldHoverAt=
function(holdPos,lookPos)
local _,_,hrp=xK()if not hrp then
 return 
end
 JH=nil kj=lookPos Y3=holdPos or hrp.Position OP(hrp,true)hrp.AssemblyLinearVelocity=Vector3 .zero hrp.AssemblyAngularVelocity=Vector3 .zero 
end
 OQ=
function(ko,Jf,lc,f1)if k3()then
 m1()return false 
end
 Y3=nil kj=nil lc=lc or (8)jj=math.clamp(tonumber(l3 .TweenSpeed)or (200),(50),(200))if Jf then
 Le(Jf)
end
local Bo,GZ,yI=xK()if not yI then
 m1()return false 
end
 if(yI.Position-ko).Magnitude<=lc then
 m1()return true 
end
 if l3 .FastTP~=false and(yI.Position-ko).Magnitude>(1550)and type(kS._FastTravel)==("function")then
  pcall(kS._FastTravel,ko,Jf,f1)
  if Jf then
   Le(Jf)
  end
  Bo,GZ,yI=xK()if not yI then
   m1()return false 
  end
  if(yI.Position-ko).Magnitude<=lc then
   m1()yI.AssemblyLinearVelocity=Vector3 .zero return true 
  end
 end
 JH=ko 
local ti=os.clock()+(140)while fg()and l3 .Enabled and not k3()and os.clock()<ti do
 if f1 and f1()then
 m1()return false 
end
local ow,F0,h5=xK()if not h5 then
 m1()return false 
end
 if(h5 .Position-ko).Magnitude<=lc then
 m1()h5 .AssemblyLinearVelocity=Vector3 .zero return true 
end
 task.wait(0.06)
end
 m1()return false 
end
 Qa=
function(MM,zH,MS,lA,ze,Y_)if k3()then
 m1()return false 
end
 MS=MS or (8)jj=math.clamp(tonumber(l3 .TweenSpeed)or (200),(50),(200))if zH then
 Le(zH)
end
local pD,cU,uT=xK()if not uT then
 return false 
end
 if ze and ze()then
  m1()return false 
 end
 if(not Y_)and l3 .FastTP~=false and(uT.Position-MM).Magnitude>(1750)and type(kS._FastTravel)==("function")then
  pcall(kS._FastTravel,MM,zH,ze)
  if zH then
   Le(zH)
  end
  pD,cU,uT=xK()if not uT then
   return false 
  end
  if ze and ze()then
   m1()return false 
  end
 end
 JH=nil kj=lA Y3=MM OP(uT,true)if Y_ or(uT.Position-MM).Magnitude<=MS then
 return true 
end
local HZ=os.clock()+(18)while fg()and l3 .Enabled and not k3()and os.clock()<HZ do
 if ze and ze()then
 m1()return false 
end
local AX,p9,Ut=xK()if not Ut then
 return false 
end
 Y3=MM kj=lA if(Ut.Position-MM).Magnitude<=MS then
 Ut.AssemblyLinearVelocity=Vector3 .zero return true 
end
 task.wait(0.05)
end
local yo,B2,wA=xK()return wA~=nil and(wA.Position-MM).Magnitude<=MS 
end
end
local b2,Hc,HU,L4,O7,nS,Ih,sw do
local Db={Combo=(0),CombatUtil=nil,CombatController=nil,GlobalMod=nil,MouseMod=nil,MouseMods={},HitSender=nil,RegisterAttack=nil,RegisterHit=nil,LastGcScanAt=(0),LastSenderProbeAt=(0),LastSwingAt=(0),LastCtrlAtkAt=(0),LastVuClickAt=(0),TrackMob=nil,TrackHp=(0),TrackSince=(0),}
local 
function zY(kR)if type(kR)~=("table")then
 return 
end
 for Cz,_A in ipairs(Db.MouseMods)do
 if rawequal(_A,kR)then
 return 
end
end
 table.insert(Db.MouseMods,kR)if not Db.MouseMod then
 Db.MouseMod=kR 
end
end
local 
function fl(Ni)
local yn={}if not Ni then
 return yn 
end
local 
function qm(O5)if type(O5)==("table")then
 for _t,l1 in ipairs(yn)do
 if rawequal(l1,O5)then
 return 
end
end
 table.insert(yn,O5)
end
end
local BB,ha=pcall(require,Ni)if BB then
 qm(ha)
end
local wU=nil if type(getrenv)==("function")then
local vn,e6=pcall(getrenv)if vn and type(e6)==("table")and type(e6 .require)==("function")then
 wU=e6 .require 
end
end
 if wU then
local lj,FN=pcall(wU,Ni)if lj then
 qm(FN)
end
end
 if#yn==(0)then
 qm(MT(Ni))
end
 return yn 
end
local 
function ON()
local LQ=zs:FindFirstChild(("Modules"))if LQ and not Db.CombatUtil then
 Db.CombatUtil=MT(LQ:FindFirstChild(("CombatUtil")))
end
 if not Db.CombatController then
  local ctrls=zs:FindFirstChild(("Controllers"))
  local ccMod=ctrls and ctrls:FindFirstChild(("CombatController"))
  if ccMod then
   for _,cc in ipairs(fl(ccMod))do
    if type(cc)==("table")and(type(cc.Attack)==("function")or type(cc.attack)==("function"))then
     Db.CombatController=cc break
    end
   end
  end
 end
 if not(type(Db.GlobalMod)==("table")and(type(Db.GlobalMod.casFunc)==("function")or type(Db.GlobalMod.SendHitsToServer)==("function")))then
local Js=zs:FindFirstChild(("Global"))for kL,QU in ipairs(fl(Js))do
 if not Db.GlobalMod then
 Db.GlobalMod=QU 
end
 if type(QU.SendHitsToServer)==("function")then
  Db.HitSender=QU.SendHitsToServer
 end
 if type(QU.casFunc)==("function")or type(QU.SendHitsToServer)==("function")then
 Db.GlobalMod=QU if type(QU.casFunc)==("function")then break end
end
end
end
 if type(Db.GlobalMod)==("table")and type(Db.GlobalMod.SendHitsToServer)==("function")then
  Db.HitSender=Db.GlobalMod.SendHitsToServer
 end
 if#Db.MouseMods==(0)then
local Lx=zs:FindFirstChild(("Mouse"))for oj,iH in ipairs(fl(Lx))do
 zY(iH)
end
end
 -- Never latch HitSender=false! Re-probe every 2.5s across _G, getrenv, PlayerScripts LocalScripts, and getgc
 local needSender=(type(Db.HitSender)~=("function"))
 if needSender and(os.clock()-Db.LastSenderProbeAt)>=2.2 then
  Db.LastSenderProbeAt=os.clock()
  pcall(function()
   if type(_G)==("table")and type(_G.SendHitsToServer)==("function")then
    Db.HitSender=_G.SendHitsToServer return
   end
   if type(shared)==("table")and type(shared.SendHitsToServer)==("function")then
    Db.HitSender=shared.SendHitsToServer return
   end
   if type(getrenv)==("function")then
    local okR,renv=pcall(getrenv)
    if okR and type(renv)==("table")then
     if type(renv._G)==("table")and type(renv._G.SendHitsToServer)==("function")then
      Db.HitSender=renv._G.SendHitsToServer return
     end
     if type(renv.shared)==("table")and type(renv.shared.SendHitsToServer)==("function")then
      Db.HitSender=renv.shared.SendHitsToServer return
     end
    end
   end
   local b7=getsenv or getmenv
   local ps=th:FindFirstChildOfClass(("PlayerScripts"))
   if type(b7)==("function")and ps then
    for _,scr in ipairs(ps:GetDescendants())do
     if scr:IsA(("LocalScript"))then
      local okS,env=pcall(b7,scr)
      if okS and type(env)==("table")then
       if type(rawget(env,("SendHitsToServer")))==("function")then
        Db.HitSender=rawget(env,("SendHitsToServer"))return
       end
       local eg=rawget(env,("_G"))
       if type(eg)==("table")and type(eg.SendHitsToServer)==("function")then
        Db.HitSender=eg.SendHitsToServer return
       end
      end
     end
    end
   end
  end)
 end
 local J6=not(type(Db.GlobalMod)==("table")and type(Db.GlobalMod.casFunc)==("function"))
 local En=(#Db.MouseMods<(2))
 needSender=(type(Db.HitSender)~=("function"))
 local needCtrl=(Db.CombatController==nil)
 if(J6 or En or needSender or needCtrl)and type(getgc)==("function")and(os.clock()-Db.LastGcScanAt)>=3.8 then
  Db.LastGcScanAt=os.clock()
  pcall(function()
   local dInfo=(type(debug)==("table")and type(debug.info)==("function"))and debug.info or nil
   for _,Lh in ipairs(getgc(true))do
    local tp=type(Lh)
    if tp==("table")then
     if needSender and type(rawget(Lh,("SendHitsToServer")))==("function")then
      Db.HitSender=rawget(Lh,("SendHitsToServer"))needSender=false
     end
     if J6 and type(rawget(Lh,("casFunc")))==("function")then
      Db.GlobalMod=Lh J6=false 
     end
     if needCtrl and(type(rawget(Lh,("Attack")))==("function")or type(rawget(Lh,("attack")))==("function"))and(rawget(Lh,("Combo"))~=nil or rawget(Lh,("IsAttacking"))~=nil or rawget(Lh,("CurrentWeapon"))~=nil or rawget(Lh,("attacking"))~=nil)then
      Db.CombatController=Lh needCtrl=false
     end
     if En and typeof(rawget(Lh,("Hit")))==("CFrame")and(rawget(Lh,("UnitRay"))~=nil or type(getmetatable(Lh))==("table"))then
      zY(Lh)
     end
    elseif needSender and tp==("function")and dInfo then
     local okN,fnName=pcall(dInfo,Lh,("n"))
     if okN and fnName==("SendHitsToServer")then
      Db.HitSender=Lh needSender=false
     end
    end
   end
  end)
 end
local iE=LQ and LQ:FindFirstChild(("Net"))if not iE then
 return 
end
 if Db.RegisterAttack and not Db.RegisterAttack.Parent then Db.RegisterAttack=nil end
 if Db.RegisterHit and not Db.RegisterHit.Parent then Db.RegisterHit=nil end
local u5=MT(iE)if u5 and type(u5 .RemoteEvent)==("function")then
 if not Db.RegisterAttack then
local gG,Ew=pcall(
function()return u5:RemoteEvent(("RegisterAttack"),true)
end
)if gG and Ew then
 Db.RegisterAttack=Ew 
end
end
 if not Db.RegisterHit then
local bL,i0=pcall(
function()return u5:RemoteEvent(("RegisterHit"),true)
end
)if bL and i0 then
 Db.RegisterHit=i0 
end
end
end
 Db.RegisterAttack=Db.RegisterAttack or iE:FindFirstChild(("RE/RegisterAttack"))
 Db.RegisterHit=Db.RegisterHit or iE:FindFirstChild(("RE/RegisterHit"))
end
local 
function y0(D7)if not D7 then
 return nil 
end
 return D7:FindFirstChild(("HumanoidRootPart"))or D7:FindFirstChild(("Head"))or D7:FindFirstChild(("UpperTorso"))or D7:FindFirstChildWhichIsA(("BasePart"))
end
local eC={
 [("last resort")]=true,[("phuong ke cuoi cung")]=true,[("no luc cuoi cung")]=true,[("chieu cuoi")]=true,
 [("agility")]=true,[("nhanh nhen")]=true,[("linh hoat")]=true,
 [("water body")]=true,[("co the nuoc")]=true,[("thuy the")]=true,[("minh nuoc")]=true,
 [("heavenly blood")]=true,[("dong mau thien than")]=true,[("mau thien than")]=true,[("huyet thanh")]=true,
 [("energy core")]=true,[("loi nang luong")]=true,[("hat nhan nang luong")]=true,
 [("heightened senses")]=true,[("giac quan nhay ben")]=true,[("cam giac nhay ben")]=true,[("tang cuong giac quan")]=true,
 [("primordial reign")]=true,[("trieu dai nguyen thuy")]=true,
 [("awakening")]=true,[("thuc tinh")]=true,
 [("flower 1")]=true,[("flower 2")]=true,[("flower 3")]=true,[("hoa 1")]=true,[("hoa 2")]=true,[("hoa 3")]=true,
 [("god's chalice")]=true,[("sweet chalice")]=true,[("chen thanh")]=true,[("chen ngot")]=true,
 [("fist of darkness")]=true,[("nam dam bong toi")]=true,[("hallow essence")]=true,[("fire essence")]=true,
 [("hidden key")]=true,[("library key")]=true,[("water key")]=true,[("microchip")]=true,[("core brain")]=true,
}
local knownMeleeSet={
 [("combat")]=true,[("black leg")]=true,[("dark step")]=true,[("electro")]=true,[("electric")]=true,
 [("water kung fu")]=true,[("dragon breath")]=true,[("superhuman")]=true,[("death step")]=true,
 [("sharkman karate")]=true,[("electric claw")]=true,[("dragon talon")]=true,[("godhuman")]=true,[("sanguine art")]=true,
 [("than quyen")]=true,[("huyet thuat")]=true,[("vuot rong")]=true,[("mong vuot dien")]=true,
 [("karate nguoi ca")]=true,[("cuoc tu than")]=true,[("sieu pham")]=true,[("hoi tho rong")]=true,[("kung fu nuoc")]=true,
}
local function getToolOrigName(nE)
 if not nE then return ("")end
 local attr=nE:GetAttribute(("OriginalName"))
 if type(attr)==("string")and attr~=("")then return attr end
 local sv=nE:FindFirstChild(("OriginalName"))
 if sv and sv:IsA(("ValueBase"))and tostring(sv.Value or (""))~=("")then return tostring(sv.Value)end
 return tostring(nE.Name or (""))
end
local 
function Cm(nE)if not nE or not nE:IsA(("Tool"))then
 return nil 
end
 local rawNm=foldVi(nE.Name)
 local origNm=getToolOrigName(nE)
 local lowOrig=foldVi(origNm)
 if eC[rawNm]or eC[lowOrig]or nE:FindFirstChild(("EatRemote"),true)~=nil then
 return nil 
end
 if string.find(rawNm,("thuc tinh"),(1),true)or string.find(rawNm,("giac quan"),(1),true)or string.find(rawNm,("chalice"),(1),true)or string.find(lowOrig,("chalice"),(1),true)or string.find(rawNm,("essence"),(1),true)or string.find(lowOrig,("essence"),(1),true)then
  return nil
 end
 if knownMeleeSet[rawNm]or knownMeleeSet[lowOrig]then
  return ("Melee")
 end
local V_=foldVi(nE:GetAttribute(("WeaponType")))
local M3=tostring(nE.ToolTip or (""))
local dQ=foldVi(M3)
 if V_==("melee")or dQ==("melee")or string.find(dQ,("can chien"),(1),true)then
 return ("Melee")
elseif V_==("sword")or dQ==("sword")or string.find(dQ,("kiem"),(1),true)then
 return ("Sword")
elseif V_==("demon fruit")or V_==("blox fruit")or dQ==("blox fruit")or string.find(dQ,("trai"),(1),true)or string.find(dQ,("blox fruit"),(1),true)then
 return ("Fruit")
elseif V_==("gun")or dQ==("gun")or string.find(dQ,("sung"),(1),true)then
 return ("Gun")
end
 ON()if Db.CombatUtil and type(Db.CombatUtil.GetWeaponData)==("function")then
 for _,probeName in ipairs({origNm,nE.Name})do
  if type(probeName)==("string")and probeName~=("")then
   local rJ,XR=pcall(Db.CombatUtil.GetWeaponData,Db.CombatUtil,probeName)
   local E0=rJ and type(XR)==("table")and tostring(XR.WeaponType or (""))or ("")
   if E0==("Melee")or E0==("Sword")or E0==("Gun")then
    return E0 
   elseif E0==("Demon Fruit")or E0==("Blox Fruit")then
    return ("Fruit")
   end
  end
 end
end
 if nE:FindFirstChild(("LeftClickRemote"))then
  if string.find(lowOrig,("-"),(1),true)then return ("Fruit")end
  return ("Other")
 end
 -- Strict structural guard: ONLY tools with actual combat weapon children (EquipEvent / MousePos)
 -- qualify as "Other" fallback; Race V3 tools (like Ghoul's Heightened Senses / Giác Quan Nhạy Bén)
 -- have neither and MUST return nil so they are NEVER equipped as a weapon!
 if not string.match(origNm,("%sFruit$"))and not string.match(nE.Name,("%sFruit$"))and(nE:FindFirstChild(("EquipEvent"))~=nil or nE:FindFirstChild(("MousePos"))~=nil)then
  return ("Other")
 end
 return nil 
end
 b2=
function()
local Jb=Zc(th,("Data"),("Stats"))
local rg=(Jb and Zc(Jb,("Melee"),("Level"))and tonumber(Jb.Melee.Level.Value))or (0)
local g7=(Jb and Zc(Jb,("Sword"),("Level"))and tonumber(Jb.Sword.Level.Value))or (0)
local bf=(Jb and Zc(Jb,("Demon Fruit"),("Level"))and tonumber(Jb[("Demon Fruit")].Level.Value))or (0)
local _a=(g7>rg)and ("Sword")or ("Melee")
local vQ=(_a==("Sword"))and ("Melee")or ("Sword")
local nw={}
local m1Fruit=nil
for Uv,qh in ipairs({th.Character,th:FindFirstChildOfClass(("Backpack"))})do
 if qh then
 for xb,e9 in ipairs(qh:GetChildren())do
local TK=Cm(e9)if TK then
 if not nw[TK]then nw[TK]=e9 end
 if TK==("Fruit")and e9:FindFirstChild(("LeftClickRemote"))and not m1Fruit then
  m1Fruit=e9
 end
end
end
end
end
 if bf>rg and bf>g7 and m1Fruit then
  return m1Fruit
 end
 return nw[_a]or nw[vQ]or nw[("Melee")]or nw[("Sword")]or m1Fruit or nw[("Other")]or nw[("Fruit")]
end
local k2=(0)Hc=
function()
local OA,uj=xK()if OA and uj and uj.Health>(0)and not OA:FindFirstChild(("HasBuso"))then
local wm=os.clock()if(wm-k2)>=2.2 then
 k2=wm task.spawn(Te,("Buso"))
end
end
end
 YR(th.CharacterAdded:Connect(
function()k2=(0)task.delay(0.85,
function()if fg()then
 Hc()
end
end
)task.delay(2.5,
function()if fg()then
 Hc()
end
end
)
end
))task.spawn(
function()Hc()while fg()do
 pcall(Hc)task.wait(1.6)
end
end
)HU=
function()
local Pi,JZ=xK()
local function clearCharBusy(ch,hu)
 if ch then
  local fX=ch:FindFirstChild(("Stun"))if fX and fX:IsA(("NumberValue"))and fX.Value~=(0)then fX.Value=(0)end
  local hw=ch:FindFirstChild(("Busy"))if hw and hw:IsA(("BoolValue"))and hw.Value then hw.Value=false end
 end
 if hu and hu.Sit then hu.Sit=false end
end
clearCharBusy(Pi,JZ)
local OH=zs:FindFirstChild(("Remotes"))or zs:WaitForChild(("Remotes"),(2))
local fC=OH and OH:FindFirstChild(("CommE"))if fC then
 pcall(fC.FireServer,fC,("ActivateAbility"))
 task.delay(0.14,function()
  if not fg()or th.Character~=Pi then return end
  local hasAura=false
  local wo=workspace:FindFirstChild(("_WorldOrigin"))
  if wo and Pi then
   for _,ef in ipairs(wo:GetChildren())do
    if ef.Name==("RaceAuraEffect")then
     local bd=ef:FindFirstChild(("Body"),true)
     local wd=bd and bd:FindFirstChild(("Weld"))
     if wd and wd.Part0 and wd.Part0 .Parent==Pi then hasAura=true break end
    end
   end
  end
  if not hasAura then
   local c2,h2=xK()
   if c2==Pi then
    clearCharBusy(c2,h2)
    pcall(fC.FireServer,fC,("ActivateAbility"))
   end
  end
 end)
end
end
local am=(0)L4=
function()
local fr,fHu=xK()if not fr then
 return false 
end
local g2=fr:FindFirstChild(("RaceEnergy"))
local US=fr:FindFirstChild(("RaceTransformed"))if not g2 or g2 .Value<(1)or(US and US.Value)then
 return false 
end
 if(os.clock()-am)<0.55 then
 return false 
end
 am=os.clock()
 kS._AwakenPauseUntil=os.clock()+0.36
 local function prepAwk(ch,hu)
  if ch then
   local st=ch:FindFirstChild(("Stun"))if st and st:IsA(("NumberValue"))and st.Value~=(0)then st.Value=(0)end
   local bs=ch:FindFirstChild(("Busy"))if bs and bs:IsA(("BoolValue"))and bs.Value then bs.Value=false end
  end
  if hu and hu.Sit then hu.Sit=false end
 end
 prepAwk(fr,fHu)
 local function fireAwkOnce()
  local awkTool=Eb(("Awakening"))
  local rf=awkTool and awkTool:FindFirstChild(("RemoteFunction"))
  if rf then
   task.spawn(function()pcall(rf.InvokeServer,rf,true)end)
   return true
  end
  pcall(function()
   local vim=game:GetService(("VirtualInputManager"))
   vim:SendKeyEvent(true,Enum.KeyCode.Y,false,game)
   task.wait(0.04)
   vim:SendKeyEvent(false,Enum.KeyCode.Y,false,game)
  end)
  return true
 end
 fireAwkOnce()
 task.delay(0.18,function()
  if not fg()or th.Character~=fr then return end
  local cNow,hNow=xK()
  local eNow=cNow and cNow:FindFirstChild(("RaceEnergy"))
  local tNow=cNow and cNow:FindFirstChild(("RaceTransformed"))
  if cNow and eNow and eNow.Value>=(1)and not(tNow and tNow.Value)then
   kS._AwakenPauseUntil=os.clock()+0.28
   prepAwk(cNow,hNow)
   fireAwkOnce()
   if Eb(("Awakening"))then
    pcall(function()
     local vim=game:GetService(("VirtualInputManager"))
     vim:SendKeyEvent(true,Enum.KeyCode.Y,false,game)
     task.wait(0.04)
     vim:SendKeyEvent(false,Enum.KeyCode.Y,false,game)
    end)
   end
  end
 end)
 return true 
end
 O7=
function(Ja,DE,dk)
 if kS._AwakenPauseUntil and os.clock()<kS._AwakenPauseUntil then
  return
 end
 local nowAtk=os.clock()
 if(nowAtk-Db.LastSwingAt)<0.055 then
  return
 end
 Db.LastSwingAt=nowAtk
 pJ()Hc()
local eF,Rb,myHrp=xK()if not eF or not Rb or not myHrp then
 return 
end
local st=eF:FindFirstChild(("Stun"))if st and st:IsA(("NumberValue"))and st.Value~=(0)then st.Value=(0)end
local bs=eF:FindFirstChild(("Busy"))if bs and bs:IsA(("BoolValue"))and bs.Value then bs.Value=false end
if Rb.Sit then Rb.Sit=false end
pcall(function()
 local hs=Rb:GetState()
 if hs==Enum.HumanoidStateType.Ragdoll or hs==Enum.HumanoidStateType.FallingDown then
  Rb:ChangeState(Enum.HumanoidStateType.GettingUp)
 end
end)
local Aa=eF:FindFirstChildOfClass(("Tool"))
local u1=Aa and Cm(Aa)or nil 
local jt=nil if dk and Aa and(u1==("Melee")or u1==("Sword"))then
 jt=Aa 
else
if Aa and u1==nil then
 pcall(Rb.UnequipTools,Rb)
end
local tE=b2()if not tE or not GE(tE)then
 return 
end
 Aa=eF:FindFirstChildOfClass(("Tool"))jt=(Aa and Cm(Aa)~=nil)and Aa or tE 
end
 ON()
local tm=y0(Ja)if not tm then
 return 
end
local r3=0.42 Db.Combo=(Db.Combo%(4))+(1)if jt and Db.CombatUtil then
 pcall(
function()
local Mb=Db.CombatUtil 
local Ex=Mb:GetWeaponName(jt)
local GT=Mb:GetWeaponData(Ex)
local Cr=math.clamp(#(GT.Moveset.Basic),(1),(4))Db.Combo=((Db.Combo-(1))%Cr)+(1)
local WP=Mb:GetMovesetAnimCache(Rb)or{}
local zy=WP[Mb:GetPureWeaponName(Ex)..("-basic")..tostring(Db.Combo)]if zy and zy.Length>(0)then
local D_=tonumber(zy:GetAttribute(("SpeedMult")))or (1)r3=zy.Length/((D_>(0))and D_ or (1))
end
end
)
end
 local _f={}
 local addedMob={[Ja]=true}
 local function addCleaveMob(yR)
  if not yR or addedMob[yR]or C3:GetPlayerFromCharacter(yR)then return end
  local rE,_,tf=rq(yR)
  if rE and tf and((tf.Position-tm.Position).Magnitude<(58)or(tf.Position-myHrp.Position).Magnitude<(58))then
   local Dr=y0(yR)
   if Dr then
    addedMob[yR]=true
    table.insert(_f,{yR,Dr})
   end
  end
 end
 for _,yR in ipairs(DE or{})do addCleaveMob(yR)end
 local enemFolder=workspace:FindFirstChild(("Enemies"))
 if enemFolder then
  for _,yR in ipairs(enemFolder:GetChildren())do addCleaveMob(yR)end
 end
 if Db.RegisterAttack then
  pcall(Db.RegisterAttack.FireServer,Db.RegisterAttack,r3,Db.Combo)
  pcall(Db.RegisterAttack.FireServer,Db.RegisterAttack,(0))
 end
 local sentHit=false
 if Db.GlobalMod and type(Db.GlobalMod.SendHitsToServer)==("function")then
  if pcall(Db.GlobalMod.SendHitsToServer,tm,_f)then
   sentHit=true
  end
 end
 if(not sentHit)and type(Db.HitSender)==("function")then
  if pcall(Db.HitSender,tm,_f)then
   sentHit=true
  end
 end
 if Db.RegisterHit then
  pcall(Db.RegisterHit.FireServer,Db.RegisterHit,tm,_f)
 end
 if Db.CombatController and(nowAtk-Db.LastCtrlAtkAt)>=0.13 then
  Db.LastCtrlAtkAt=nowAtk
  local atkFn=Db.CombatController.Attack or Db.CombatController.attack
  if type(atkFn)==("function")then
   pcall(atkFn,Db.CombatController)
  end
 end
 if jt then
  local lcr=jt:FindFirstChild(("LeftClickRemote"))
  if lcr and lcr:IsA(("RemoteEvent"))then
   local dir=(tm.Position-myHrp.Position)
   local uDir=(dir.Magnitude>0.05)and dir.Unit or Vector3 .new((0),-(1),(0))
   pcall(lcr.FireServer,lcr,uDir,Db.Combo)
   sentHit=true
  end
  pcall(jt.Activate,jt)
 end
 -- Track target HP: if native hit sender hasn't dropped HP within 0.85s, pulse VirtualUser M1 click too!
 local tAlive,tHum=rq(Ja)
 if tAlive and tHum then
  if Db.TrackMob~=Ja then
   Db.TrackMob=Ja Db.TrackHp=tHum.Health Db.TrackSince=nowAtk
  elseif tHum.Health<Db.TrackHp then
   Db.TrackHp=tHum.Health Db.TrackSince=nowAtk
  end
  if((not sentHit)or(nowAtk-Db.TrackSince)>=0.85)and(nowAtk-Db.LastVuClickAt)>=0.16 then
   Db.LastVuClickAt=nowAtk
   pcall(function()
    local vu=game:GetService(("VirtualUser"))
    local cam=workspace.CurrentCamera
    if vu then
     vu:CaptureController()
     vu:ClickButton1(Vector2 .zero,(cam and cam.CFrame)or CFrame.identity)
    end
   end)
  end
 end
end
local gT=(0)
local e4={}
local BX={}
local Z4={}
local ZF={}
local Qk={}
local xI=(0)
local N5=(0)
local T6=(0)
local RA=(0)
local u_=("LootoraSkillAim")
local Im={Installed=false,Active=false,CF=CFrame.new(),Part=nil,PlayerMouse=nil,OldIndex=nil,}
local 
function Sw()if Im.Installed then
 return 
end
 Im.Installed=true if type(hookmetamethod)==("function")and type(checkcaller)==("function")then
 pcall(
function()
local N9=th:GetMouse()if not N9 then
 return 
end
 Im.PlayerMouse=N9 
local eY=(type(newcclosure)==("function"))and newcclosure or 
function(z7)return z7 
end
local B0 B0=hookmetamethod(game,("__index"),eY(
function(self,cH)if Im.Active and rawequal(self,Im.PlayerMouse)and not checkcaller()then
 if cH==("Hit")then
 return Im.CF 
elseif cH==("Target")and Im.Part then
 return Im.Part 
end
end
 return B0(self,cH)
end
))Im.OldIndex=B0 
end
)
end
end
local 
function nR(wp)if not wp then
 return 
end
local l2=wp:FindFirstChild(("Stun"))if l2 and l2:IsA(("NumberValue"))and l2 .Value~=(0)then
 l2 .Value=(0)
end
local VN=wp:FindFirstChild(("Busy"))if VN and VN:IsA(("BoolValue"))and VN.Value then
 VN.Value=false 
end
end
local 
function LF(wy)if not(wy and wy:IsA(("TextLabel")))then
 return false 
end
local bm=wy.TextColor3 return(bm==Color3 .new((1),(1),(1)))or(bm.R>0.94 and bm.G>0.94 and bm.B>0.94)
end
local 
function oZ(qU,TP)if not qU or not TP then
 return ("UNKNOWN"),(0)
end
local W9=th.Character if not W9 or qU.Parent~=W9 then
 return ("UNEQUIPPED"),(0)
end
local Up=Zc(th,("PlayerGui"),("Main"),("Skills"))
local oW=Up and Up:FindFirstChild(qU.Name)if not oW then
 return ("UNKNOWN"),(0)
end
local Dc=oW:FindFirstChild(TP)if not Dc then
 return ("UNKNOWN"),(0)
end
local oo=Dc:FindFirstChild(("Title"))
local R9=Dc:FindFirstChild(("Cooldown"))
local ph=(R9 and R9:IsA(("GuiObject"))and tonumber(R9 .Size.X.Scale))or (0)if oo and oo:IsA(("TextLabel"))then
 if LF(oo)then
local Dw=qU.Name..(":")..TP ZF[Dw]=nil if ph<=0.025 then
 return ("READY"),(0)
end
 return ("COOLDOWN"),ph 
end
local n2=false for _x,XF in ipairs(oW:GetChildren())do
 if XF~=Dc and XF:IsA(("GuiObject"))then
local xo=XF:FindFirstChild(("Title"))if LF(xo)then
 n2=true break 
end
end
end
local ro=Db.GlobalMod 
local xv=ro and ro.busy~=nil and ro.busy~=false 
local uV=os.clock()-(Qk[qU]or (0))if n2 and not xv and uV>=0.32 then
 return ("UNLEARNED_NOW"),(1)
end
end
 if R9 and R9:IsA(("GuiObject"))then
 if ph<=0.025 then
 return ("READY"),(0)
end
 return ("COOLDOWN"),ph 
end
 return ("UNKNOWN"),(0)
end
local 
function sQ(Vc,lk,Ot)
local Tw=e4[Vc]if Tw and lk>0.05 and lk<0.95 then
local ER=(Ot-Tw)/math.max((1)-lk,0.05)if ER>=1.5 and ER<=(45)then
 BX[Vc]=ER 
end
end
local Df=BX[Vc]or 8.0 Z4[Vc]=Ot+math.clamp(lk*Df,0.35,14.0)
end
local 
function Zu(jb,zV)if not jb or not zV then
 return nil 
end
local OV=Zc(th,("PlayerGui"),("Main"),("Skills"),jb.Name,zV)if not OV then
 return nil 
end
 for Kr,Q1 in ipairs(OV:GetDescendants())do
 if Q1:IsA(("GuiButton"))then
local Gg=string.lower(tostring(Q1 .Name or ("")))
local xF=Q1:IsA(("TextButton"))and string.lower(tostring(Q1 .Text or ("")))or ("")if Gg==("use")or xF==("use")or string.find(xF,("use"),(1),true)or string.find(xF,("d\195\185ng"),(1),true)then
 return Q1 
end
end
end
 if OV:IsA(("GuiButton"))then
 return OV 
end
local Ch=OV:FindFirstChildWhichIsA(("GuiButton"),true)if Ch then
 return Ch 
end
 if OV.Parent and OV.Parent:IsA(("GuiButton"))then
 return OV.Parent 
end
 return nil 
end
local 
function Nt(Oa,Su)if not Oa then
 return false 
end
local Tc=false if type(firesignal)==("function")then
 if not Su then
 pcall(firesignal,Oa.MouseButton1Down)pcall(firesignal,Oa.Activated)
else
 pcall(firesignal,Oa.MouseButton1Up)pcall(firesignal,Oa.MouseButton1Click)
end
 Tc=true 
end
 if type(getconnections)==("function")then
local eu=(not Su)and{Oa.MouseButton1Down,Oa.Activated,Oa.TouchTap}or{Oa.MouseButton1Up,Oa.MouseButton1Click}for IA,_o in ipairs(eu)do
 if _o then
local SN,SI=pcall(getconnections,_o)if SN and type(SI)==("table")then
 for qG,Lp in ipairs(SI)do
 if type(Lp.Fire)==("function")then
 pcall(Lp.Fire,Lp)Tc=true 
elseif type(Lp.Function)==("function")then
 task.spawn(pcall,Lp.Function)Tc=true 
end
end
end
end
end
local Ob=(not Su)and Oa.InputBegan or Oa.InputEnded if Ob then
local Ry,JC=pcall(getconnections,Ob)if Ry and type(JC)==("table")and#JC>(0)then
local DR=Oa.AbsolutePosition+(Oa.AbsoluteSize*0.5)
local wM={UserInputType=Enum.UserInputType.Touch,UserInputState=(not Su)and Enum.UserInputState.Begin or Enum.UserInputState.End,Position=Vector3 .new(DR.X,DR.Y,(0)),KeyCode=Enum.KeyCode.Unknown,}for Fi,wB in ipairs(JC)do
 if type(wB.Function)==("function")then
 task.spawn(pcall,wB.Function,wM,false)Tc=true 
end
end
end
end
end
 return Tc 
end
local 
function P2(CK,fP)if not CK or not CK.Parent or not CK.Visible then
 return false,(0),(0)
end
local JM=CK.AbsoluteSize if JM.X<=(4)or JM.Y<=(4)then
 return false,(0),(0)
end
local r0,Wj,Ms=pcall(
function()
local GD=game:GetService(("GuiService")):GetGuiInset()
local aw=CK.AbsolutePosition 
local HO=aw.X+JM.X*0.5 
local Wy=aw.Y+JM.Y*0.5+GD.Y 
local Ky=game:GetService(("VirtualInputManager"))Ky:SendMouseButtonEvent(HO,Wy,(0),fP,game,(1))return HO,Wy 
end
)if r0 then
 return true,Wj,Ms 
end
 return false,(0),(0)
end
local 
function No(kT,s4,lb,yd,Fw)ON()Sw()
local XC={}Im.CF=kT Im.Part=lb Im.Active=true for Ss,Ao in ipairs(Db.MouseMods)do
 if type(Ao)==("table")then
 pcall(
function()Ao.Hit=kT if lb then
 Ao.Target=lb 
end
 if Fw and(s4-Fw).Magnitude>0.5 then
 Ao.UnitRay=Ray.new(Fw,(s4-Fw).Unit)
end
end
)
local Oe,YW=pcall(getmetatable,Ao)if Oe and type(YW)==("table")and type(YW.__index)==("function")and YW.__newindex==nil then
local XN=YW.__index 
local nB=rawget(Ao,("Hit"))pcall(
function()rawset(Ao,("Hit"),nil)YW.__index=
function(RM,xj)if xj==("Hit")then
 return Im.CF 
elseif xj==("Target")and Im.Part then
 return Im.Part 
end
 return XN(RM,xj)
end
 YW.__newindex=
function(JB,LG,Gq)if LG==("Hit")then
 nB=Gq return 
end
 rawset(JB,LG,Gq)
end
 table.insert(XC,
function()YW.__index=XN YW.__newindex=nil rawset(Ao,("Hit"),nB)
end
)
end
)
end
end
end
local 
function nM()
local ri=Im.CF 
local tO=ri.Position for mI,v4 in ipairs(Db.MouseMods)do
 if type(v4)==("table")then
 pcall(
function()v4 .Hit=ri 
end
)
end
end
 if yd and yd.Parent then
 pcall(
function()for c4,N4 in ipairs(yd:GetDescendants())do
 if N4 .Name==("MousePos")then
 if N4:IsA(("Vector3Value"))then
 N4 .Value=tO 
elseif N4:IsA(("CFrameValue"))then
 N4 .Value=ri 
end
end
end
end
)
end
local Ib=workspace.CurrentCamera if Ib and(Ib.CFrame.Position-tO).Magnitude>1.5 then
 pcall(
function()Ib.CFrame=CFrame.lookAt(Ib.CFrame.Position,tO)
end
)
end
end
 nM()pcall(
function()ii:UnbindFromRenderStep(u_)
end
)pcall(
function()ii:BindToRenderStep(u_,Enum.RenderPriority.First.Value,nM)
end
)return 
function(wg,hG)if wg then
 Im.CF=wg if hG then
 Im.Part=hG 
end
 nM()return 
end
 Im.Active=false pcall(
function()ii:UnbindFromRenderStep(u_)
end
)for ky,Ce in ipairs(XC)do
 pcall(Ce)
end
 table.clear(XC)
end
end
local 
function af(YV,xn,fc,iD,KQ,k0)ON()
local ll,nf,Ks=xK()if not ll or not nf or not Ks then
 return false 
end
local PJ=(typeof(xn)==("EnumItem"))and xn or Enum.KeyCode[tostring(xn)]if not PJ then
 return false 
end
local hg=PJ.Name YV=YV or ll:FindFirstChildOfClass(("Tool"))if not YV or YV.Parent~=ll then
 return false 
end
 nR(ll)
local 
function q9(j5)
local B6,WM,G8=xK()
local Z1=(G8 and G8 .Position)or Ks.Position 
local KX=j5-Z1 if KX.Magnitude>(1)then
 return CFrame.lookAt(j5,j5+KX.Unit),Z1 
end
 return CFrame.new(j5),Z1 
end
local qN=fc or(Ks.Position+Ks.CFrame.LookVector*(45))
local Kn,rV=q9(qN)
local YY=math.clamp(tonumber(KQ)or 0.12,0.08,0.45)
local oG=Db.GlobalMod if oG and oG.busy then
local oE=os.clock()+0.45 while oG.busy and os.clock()<oE do
 nR(ll)if k0 then
local H6=k0()if H6 then
 qN=H6 Kn=q9(qN)
end
end
 task.wait(0.04)
end
end
local Yp=YV.Name..(":")..hg 
local wR=os.clock()e4[Yp]=wR Z4[Yp]=wR+(BX[Yp]or 2.0)
local Np=No(Kn,qN,iD,YV,rV)
local v0=false 
local 
function BK()if oG and oG.busy~=nil and oG.busy~=false then
 return true 
end
local p8,ss=oZ(YV,hg)if p8==("COOLDOWN")and ss>0.01 then
 return true 
end
local y3=YV:FindFirstChild(("Holding"))if y3 and y3:IsA(("BoolValue"))and y3 .Value==true then
 return true 
end
local s7=ll:FindFirstChild(("Busy"))if s7 and s7:IsA(("BoolValue"))and s7 .Value==true then
 return true 
end
 return false 
end
local xi=pcall(
function()
local sr=Instance.new(("BindableEvent"))
local bS=Vector2 .new((400),(300))pcall(
function()
local Nj=game:GetService(("GuiService"))bS=sY:GetMouseLocation()-Nj:GetGuiInset()
end
)
local JD={KeyCode=PJ,UserInputState=Enum.UserInputState.Begin,Position=bS,Changed=sr.Event,}if oG and type(oG.casFunc)==("function")then
 task.spawn(
function()pcall(oG.casFunc,("DevilFruit"),Enum.UserInputState.Begin,JD,PJ)
end
)
end
 task.wait(0.05)if k0 then
local Ul=k0()if Ul then
 qN=Ul Kn=q9(qN)Np(Kn,iD)
end
end
local Tt=nil 
local J9=false 
local vT,Bz,AO=false,(0),(0)
local K4=false if not BK()then
 Tt=Zu(YV,hg)if Tt then
 J9=Nt(Tt,false)task.wait(0.03)
end
end
 if not BK()then
 Tt=Tt or Zu(YV,hg)if Tt then
 vT,Bz,AO=P2(Tt,true)
end
 pcall(
function()game:GetService(("VirtualInputManager")):SendKeyEvent(true,PJ,false,game)K4=true 
end
)
end
local q7=math.max(YY-0.05,0.05)
local cC=os.clock()+q7 while os.clock()<cC do
 if k0 then
local sV=k0()if sV then
 qN=sV Kn=q9(qN)Np(Kn,iD)
end
end
 task.wait(0.04)
end
 JD.UserInputState=Enum.UserInputState.End pcall(sr.Fire,sr,("UserInputState"))if J9 and Tt then
 Nt(Tt,true)
end
 if vT then
 pcall(
function()game:GetService(("VirtualInputManager")):SendMouseButtonEvent(Bz,AO,(0),false,game,(1))
end
)
end
 if K4 then
 pcall(
function()game:GetService(("VirtualInputManager")):SendKeyEvent(false,PJ,false,game)
end
)
end
 task.wait(0.07)if oG then
local TS=os.clock()+1.65 while oG.busy==YV.Name and os.clock()<TS do
 if k0 then
local S6=k0()if S6 then
 qN=S6 Kn=q9(qN)Np(Kn,iD)
end
end
 task.wait(0.04)
end
end
 pcall(sr.Destroy,sr)v0=true 
end
)Np(nil)if YV and YV.Parent==ll then
local aK,vO=oZ(YV,hg)if aK==("COOLDOWN")and vO>0.02 then
 sQ(Yp,vO,os.clock())
end
local xz=YV:FindFirstChild(("Holding"))if xz and xz:IsA(("BoolValue"))and xz.Value then
local Ju,MD=xK()if MD then
 pcall(MD.UnequipTools,MD)
end
end
end
 return xi and v0 
end
local 
function vo(KY,Mk)if not KY or not Mk then
 return false 
end
local dp,xU,WR=xK()if not dp or not xU or not WR or KY.Parent~=dp then
 return false 
end
local e7=Mk-WR.Position if e7 .Magnitude<=(1)then
 return false 
end
local Yd=KY:FindFirstChild(("LeftClickRemote"))if Yd and Yd:IsA(("RemoteEvent"))then
 pcall(Yd.FireServer,Yd,e7 .Unit,(1))return true 
end
 if Cm(KY)==("Fruit")and(os.clock()-xI>=0.42)then
local ez=xU:FindFirstChildOfClass(("RemoteFunction"))if ez then
 xI=os.clock()task.spawn(
function()pcall(ez.InvokeServer,ez,("TAP"))
end
)return true 
end
end
 return false 
end
local gE={Buddha={Z=true},Diamond={Z=true},Portal={C=true,V=true},Door={C=true,V=true},Rubber={V=true},Phoenix={V=true},Mammoth={V=true},[("T-Rex")]={V=true},Venom={V=true},Gas={V=true},Tiger={V=true},Leopard={V=true},Yeti={V=true},Kitsune={V=true},Dragon={V=true},Werewolf={V=true},Empyrean={V=true},Fiend={V=true},}
local 
function Lv(K1,uf)if uf==("Fruit")then
local CW=tostring(K1 and K1 .Name or (""))
local OL=nil for WT,ce in pairs(gE)do
 if string.sub(CW,(1),#WT)==WT or string.find(string.lower(CW),string.lower(WT),(1),true)then
 OL=ce break 
end
end
local Nm={}for tn,vG in ipairs({("Z"),("X"),("C"),("V")})do
 if not(OL and OL[vG])then
 table.insert(Nm,vG)
end
end
 return Nm 
elseif uf==("Melee")then
 return{("Z"),("X"),("C")}
elseif uf==("Sword")then
 return{("Z"),("X")}
elseif uf==("Gun")then
 return{("Z"),("X")}
end
 return{("Z"),("X")}
end
local R6={("Melee"),("Sword"),("Fruit"),("Gun")}
local Pn={Melee=("Melee"),Sword=("Ki\225\186\191m"),Fruit=("Tr\195\161i \195\129c Qu\225\187\183"),Gun=("S\195\186ng"),}
local 
function M8()
local Uo={}
local SX={}
local p1={}for DX,dY in ipairs({th.Character,th:FindFirstChildOfClass(("Backpack"))})do
 if dY then
 for pU,Id in ipairs(dY:GetChildren())do
 if Id:IsA(("Tool"))and not p1[Id]then
local Dt=Cm(Id)if Dt==("Melee")or Dt==("Sword")or Dt==("Fruit")or Dt==("Gun")then
 p1[Id]=true 
local wx={Tool=Id,Kind=Dt,LabelVi=Pn[Dt]or Dt,Keys=Lv(Id,Dt),}if not Uo[Dt]then
 Uo[Dt]=wx 
else
 table.insert(SX,wx)
end
end
end
end
end
end
local Ww={}for sX,bD in ipairs(R6)do
 if Uo[bD]then
 table.insert(Ww,Uo[bD])
end
end
 for jr,x5 in ipairs(SX)do
 table.insert(Ww,x5)
end
 return Ww 
end
local 
function cl(zR)if not zR or not zR.Parent then
 return false,nil,-(999)
end
local Z9=zR:FindFirstChild(("HealthBBG"))or zR:FindFirstChild(("HealthBBG"),true)
local XW=nil if Z9 then
 pcall(
function()for R1,xB in ipairs(Z9:GetDescendants())do
 if xB:IsA(("TextLabel"))and type(xB.Text)==("string")then
local x7=string.match(xB.Text,("([%d,]+)%s*/%s*[%d,]+"))if x7 then
local FJ=tonumber((string.gsub(x7,(","),(""))))if FJ~=nil then
 XW=FJ break 
end
end
end
end
end
)
end
 if XW~=nil and XW<=(0)then
 return false,nil,-(999)
end
 if XW==nil then
local Fs=false pcall(
function()for QK,_c in ipairs(zR:GetChildren())do
 if _c.Name==("Health")and _c:IsA(("ValueBase"))then
local XL=tonumber(_c.Value)if XL~=nil and XL<=(0)then
 Fs=true 
end
end
end
local Qx=zR:FindFirstChildOfClass(("Humanoid"))if Qx and Qx.MaxHealth>(0)and Qx.Health<=(0)then
 Fs=true 
end
end
)if Fs then
 return false,nil,-(999)
end
end
local ma=zR:FindFirstChild(("HumanoidRootPart"))or zR:FindFirstChild(("RootPart"))if not(ma and ma:IsA(("BasePart")))then
 pcall(
function()if zR:IsA(("Model"))and zR.PrimaryPart then
 ma=zR.PrimaryPart 
end
 if not(ma and ma:IsA(("BasePart")))and Z9 and Z9:IsA(("BillboardGui"))and Z9 .Adornee and Z9 .Adornee:IsA(("BasePart"))then
 ma=Z9 .Adornee 
end
 if not(ma and ma:IsA(("BasePart")))then
 ma=zR:FindFirstChild(("HumanoidRootPart"),true)or zR:FindFirstChildWhichIsA(("BasePart"),true)
end
end
)
end
 if not(ma and ma:IsA(("BasePart")))then
 return false,nil,-(999)
end
local Fp=ma.Position.Y pcall(
function()for UL,aW in ipairs(zR:GetDescendants())do
 if aW:IsA(("BasePart"))then
local dI=aW.Position.Y+(aW.Size.Y*0.45)if dI>Fp then
 Fp=dI 
end
end
end
end
)return true,ma,Fp 
end
local 
function HV(TM,Z8)if not TM or not TM:IsA(("Model"))then
 return false 
end
 if Z8 then
local IS=string.lower(TM.Name)if string.find(IS,("leviathan"),(1),true)then
 return false 
end
 return true 
end
local xO=string.lower(TM.Name)if string.find(xO,("seabeast"),(1),true)or string.find(xO,("sea beast"),(1),true)then
 return true 
end
local nd=TM:FindFirstChild(("HealthBBG"))if nd then
local QJ=false pcall(
function()for N6,uY in ipairs(nd:GetDescendants())do
 if uY:IsA(("TextLabel"))and string.find(string.lower(tostring(uY.Text or (""))),("sea beast"),(1),true)then
 QJ=true break 
end
end
end
)if QJ then
 return true 
end
end
 return false 
end
local 
function yz(oa,Wo)
local mS,Wi,yU=xK()
local Nq=oa or(yU and yU.Position)if not Nq then
 return nil,nil,-(999)
end
local Kx=tonumber(Wo)or (3800)
local dC,Wn,NP=nil,nil,-(999)
local hF=math.huge 
local 
function bf(yq,LJ)if not HV(yq,LJ)then
 return 
end
local Un,MP,pp=cl(yq)if not Un or not MP then
 return 
end
local eh=Vector3 .new(MP.Position.X-Nq.X,(0),MP.Position.Z-Nq.Z).Magnitude 
local NH=yU and(MP.Position-yU.Position).Magnitude or eh if math.min(eh,NH)<=Kx then
local Io=(MP.Position.Y<-(240)and pp<-(120))and (5000)or (0)
local ni=NH+Io if ni<hF then
 hF=ni dC=yq Wn=MP NP=pp 
end
end
end
local n5=workspace:FindFirstChild(("SeaBeasts"))if n5 then
 for q6,YX in ipairs(n5:GetChildren())do
 bf(YX,true)if not YX:IsA(("Model"))then
 for MU,E3 in ipairs(YX:GetChildren())do
 bf(E3,true)
end
end
end
end
 if not dC then
local Ow=workspace:FindFirstChild(("Enemies"))if Ow then
 for fS,yc in ipairs(Ow:GetChildren())do
 bf(yc,false)
end
end
end
 if not dC then
 for Gy,KE in ipairs(workspace:GetChildren())do
 if KE:IsA(("Model"))then
 bf(KE,false)
end
end
local qj=workspace:FindFirstChild(("Map"))if qj and not dC then
 for RQ,rw in ipairs(qj:GetChildren())do
 if string.find(string.lower(rw.Name),("water"),(1),true)or string.find(string.lower(rw.Name),("trial"),(1),true)then
 for Dh,HM in ipairs(rw:GetChildren())do
 bf(HM,false)
end
end
end
end
end
 return dC,Wn,NP 
end
local 
function iX(Wa,Cv)
local u0=Wa.Tool if not u0 or not u0 .Parent then
 return false 
end
local nr=(th.Character~=nil and u0 .Parent==th.Character)for oS,V4 in ipairs(Wa.Keys)do
local mQ=u0 .Name..(":")..V4 if Cv>=(ZF[mQ]or (0))then
 if nr then
local Ji,Hr=oZ(u0,V4)if Ji==("READY")then
 return true 
elseif Ji==("COOLDOWN")then
 sQ(mQ,Hr,Cv)
elseif Ji==("UNLEARNED_NOW")then
 ZF[mQ]=Cv+3.0 
elseif Cv>=(Z4[mQ]or (0))then
 return true 
end
else
 if Cv>=(Z4[mQ]or (0))then
 return true 
end
end
end
end
 return false 
end
 Ih=
function(pW,U2,HY,FS)
local IQ,xd,_W if pW then
 IQ,xd,_W=cl(pW)
else
 pW,xd,_W=yz(U2,(3800))IQ=(pW~=nil and xd~=nil)
end
 if not IQ or not xd then
 return false,("none"),nil 
end
local dL=xd.Position if dL.Y<-(240)and _W<-(120)then
 return false,("submerged"),dL 
end
local zN,sa,cR=xK()if not zN or not sa or not cR then
 return false,("nobody"),dL 
end
 nR(zN)Hc()L4()
local dm=os.clock()if(dm-N5)>=2.0 then
 N5=dm HU()
end
local _k=math.clamp((U2 and U2 .Y)or-4.25,-(15),(10))
local Is=sa.Health/math.max(sa.MaxHealth,(1))if Is<0.48 then
 T6=math.max(T6,dm+2.8)
end
local TZ=(dm<T6)and(Is<0.74)
local 
function Zp()
local mR,QV,dl=cl(pW)
local ny=(QV and QV.Position)or(xd.Parent and xd.Position)or dL 
local M7=(dl and dl>-(500))and dl or _W 
local qO=(M7>_k+(12))and math.clamp(M7-(18),_k+(26),_k+(54))or(_k+(40))
local B9=Vector3 .new(ny.X,qO,ny.Z)
local RH=os.clock()*1.35 
local Ll=TZ and (102)or (50)
local im=TZ and(_k+(122))or(_k+(76))
local JL=Vector3 .new(ny.X+math.cos(RH)*Ll,im,ny.Z+math.sin(RH)*Ll)return JL,B9 
end
local _m,hK=Zp()
local YL=(cR.Position-_m).Magnitude 
local SM=(cR.Position-hK).Magnitude if YL>(150)and SM>(180)then
 Qa(_m,HY,(48),hK,FS,false)
else
 Qa(_m,HY,(48),hK,FS,true)
end
local _n,H8,Mf=xK()if not Mf or(Mf.Position-hK).Magnitude>(270)then
 return true,("approaching"),dL 
end
local Gj=M8()if#Gj==(0)then
 return true,("noweapon"),dL 
end
local Ai=#Gj if RA<(1)or RA>Ai then
 RA=(1)
end
local Uq=nil 
local GR=nil for hB=(0),Ai-(1)do
local k1=((RA-(1)+hB)%Ai)+(1)
local Qu=Gj[k1]if iX(Qu,os.clock())then
 Uq=Qu GR=k1 break 
end
end
 if not Uq then
 GR=RA Uq=Gj[GR]
end
 RA=(GR%Ai)+(1)if Uq and Uq.Tool then
local ig=(HY or ("Sea Beast"))..(" [")..tostring(Uq.LabelVi or Uq.Kind)..(": ")..tostring(Uq.Tool.Name)..("]")
local wF=(Uq.Tool.Parent==zN)if GE(Uq.Tool)then
 if not wF then
 Qk[Uq.Tool]=os.clock()
local py=os.clock()+0.24 while os.clock()<py do
 if FS and FS()then
 return true,("aborted"),dL 
end
 _m,hK=Zp()Qa(_m,ig,(48),hK,FS,true)
local O4=Zc(th,("PlayerGui"),("Main"),("Skills"),Uq.Tool.Name)if O4 and(os.clock()-Qk[Uq.Tool])>=0.14 then
 break 
end
 task.wait(0.04)
end
elseif not Qk[Uq.Tool]then
 Qk[Uq.Tool]=os.clock()-1.0 
end
 for Q0,NI in ipairs(Uq.Keys)do
 if FS and FS()then
 break 
end
local Fm,oA,nC=cl(pW)if not Fm or(oA.Position.Y<-(240)and nC<-(120))then
 break 
end
 if Uq.Tool.Parent~=th.Character then
 if not GE(Uq.Tool)then
 break 
end
 Qk[Uq.Tool]=os.clock()task.wait(0.12)
end
local pM=Uq.Tool.Name..(":")..NI 
local Pq=os.clock()if Pq>=(ZF[pM]or (0))then
local Qz,KR=oZ(Uq.Tool,NI)if Qz==("COOLDOWN")then
 sQ(pM,KR,Pq)
elseif Qz==("UNLEARNED_NOW")then
 ZF[pM]=Pq+3.0 
elseif Qz==("READY")or((Qz==("UNKNOWN")or Qz==("UNEQUIPPED"))and Pq>=(Z4[pM]or (0)))then
 _m,hK=Zp()
local FZ=ig..(" (")..NI..(")")Qa(_m,FZ,(48),hK,FS,true)af(Uq.Tool,NI,hK,oA or xd,0.12,
function()
local UQ,JX=Zp()Qa(UQ,FZ,(48),JX,FS,true)return JX 
end
)
end
end
end
 if Uq.Kind==("Fruit")or Uq.Kind==("Gun")then
 _m,hK=Zp()Qa(_m,ig,(48),hK,FS,true)vo(Uq.Tool,hK)
end
end
end
 return true,("attacking"),dL 
end
local EQ=(0)
local S8=(0)
local OD=(0)
local Sb=setmetatable({},{__mode=("k")})
local 
function DV(Tf,E8)if not E8 then
 return false 
end
local em=os.clock()
local KD=Sb[E8]if KD and(em-KD.At)<0.9 then
 return KD.Big 
end
local un=false 
local _j,AS=pcall(E8 .GetExtentsSize,E8)if _j and AS and AS.Y>(14)then
 un=true 
elseif Tf then
local VQ=Zc(Tf,("Data"),("DevilFruit"))
local lO=E8:FindFirstChildOfClass(("Tool"))if VQ and string.find(tostring(VQ.Value),("Buddha"),(1),true)and lO and Cm(lO)==("Fruit")then
 un=true 
end
end
 Sb[E8]={Big=un,At=em}return un 
end
 nS=
function(R7,Lj,fu,DQ,kw)if not R7 or not R7 .Parent or not R7 .Character then
 return false 
end
local Gk=R7 .Character 
local d7,E4,gr=rq(Gk)if not d7 or not E4 or not gr then
 return false 
end
local sy,cS,VI=xK()if not sy or not cS or not VI then
 return false 
end
 nR(sy)Hc()L4()
local H4=os.clock()if(H4-OD)>=1.8 then
 OD=H4 HU()
end
local Xd=DV(R7,Gk)
local u7=cS.Health/math.max(cS.MaxHealth,(1))if u7<0.35 then
 S8=math.max(S8,H4+2.5)
end
local VS=(H4<S8)and(u7<0.70)
local SP=fu or Vector3 .new(28700.875,14889.656,-154.111)
local Dj=math.max((tonumber(DQ)or (165))-(16),(75))
local Oj=math.clamp(math.floor((E4 .Health/math.max(E4 .MaxHealth,(1)))*(100)+0.5),(0),(100))
local yx=Lj and ("Ng\198\176\225\187\157i l\225\186\161")or (" \196\144\225\187\145i th\225\187\167")
local Kw=VL(string.format(("V\195\178ng PvP: \196\144ang spam chi\195\170u h\225\186\161 %s %s (%d%% HP)..."),yx,R7 .Name,Oj),string.format(("PvP Arena: Spamming skills on %s (%d%% HP)..."),R7 .Name,Oj))
local 
function eG()
local KH=(gr and gr.Parent)and gr.Position or SP 
local v2=(gr and gr.Parent)and gr.AssemblyLinearVelocity or Vector3 .zero if v2 .Magnitude>(85)then
 v2=v2 .Unit*(85)
end
local qc=KH+Vector3 .new(v2 .X,v2 .Y*0.35,v2 .Z)*0.11 
local Zq=os.clock()
local Ho,Rq,Bx if VS then
 Ho,Rq,Bx=(46),(28),3.1 
elseif Xd then
 Ho,Rq,Bx=(27),(13),3.6 
else
 Ho,Rq,Bx=11.5,6.5,4.5 
end
local n8=Zq*Bx 
local gf=KH+Vector3 .new(math.cos(n8)*Ho,Rq,math.sin(n8)*Ho)
local IG=gf-SP if IG.Magnitude>Dj then
 gf=SP+IG.Unit*Dj 
end
 if gf.Y<SP.Y-(4)then
 gf=Vector3 .new(gf.X,SP.Y+(5),gf.Z)
end
 return gf,qc 
end
local Vh,l_=eG()if(VI.Position-Vh).Magnitude>(110)then
 Qa(Vh,Kw,(22),l_,kw,false)
else
 Qa(Vh,Kw,(22),l_,kw,true)
end
local S2,XI,Tu=xK()if not Tu then
 return false 
end
local Bg=Gk:FindFirstChild(("HumanoidRootPart"))or Gk:FindFirstChild(("Head"))or gr 
local Ou=M8()if#Ou==(0)then
 if(Tu.Position-gr.Position).Magnitude<=(55)then
 O7(Gk,{})
end
 return true 
end
local N0=#Ou if EQ<(1)or EQ>N0 then
 EQ=(1)
end
local AU=nil 
local Y9=nil for mu=(0),N0-(1)do
local AF=((EQ-(1)+mu)%N0)+(1)
local yl=Ou[AF]if iX(yl,os.clock())then
 AU=yl Y9=AF break 
end
end
 if not AU then
 Y9=EQ AU=Ou[Y9]
end
 EQ=(Y9%N0)+(1)
local m4=false if AU and AU.Tool then
local d3=Kw..(" [")..tostring(AU.LabelVi or AU.Kind)..(": ")..tostring(AU.Tool.Name)..("]")
local uP=(AU.Tool.Parent==sy)if GE(AU.Tool)then
 if not uP then
 Qk[AU.Tool]=os.clock()
local KT=os.clock()+0.20 while os.clock()<KT do
 if(kw and kw())or not rq(Gk)then
 break 
end
 Vh,l_=eG()Qa(Vh,d3,(22),l_,kw,true)if(AU.Kind==("Melee")or AU.Kind==("Sword"))and(not Xd)and(not VS)then
local yB,fp,RP=xK()if RP and(RP.Position-gr.Position).Magnitude<=(46)then
 O7(Gk,{},true)
end
end
local t5=Zc(th,("PlayerGui"),("Main"),("Skills"),AU.Tool.Name)if t5 and(os.clock()-Qk[AU.Tool])>=0.12 then
 break 
end
 task.wait(0.04)
end
elseif not Qk[AU.Tool]then
 Qk[AU.Tool]=os.clock()-1.0 
end
 for fD,vJ in ipairs(AU.Keys)do
 if kw and kw()then
 break 
end
 if not rq(Gk)or Gk:FindFirstChildOfClass(("ForceField"))then
 break 
end
 if AU.Tool.Parent~=th.Character then
 if not GE(AU.Tool)then
 break 
end
 Qk[AU.Tool]=os.clock()task.wait(0.10)
end
local n6=AU.Tool.Name..(":")..vJ 
local uU=os.clock()if uU>=(ZF[n6]or (0))then
local vZ,iB=oZ(AU.Tool,vJ)if vZ==("COOLDOWN")then
 sQ(n6,iB,uU)
elseif vZ==("UNLEARNED_NOW")then
 ZF[n6]=uU+3.0 
elseif vZ==("READY")or((vZ==("UNKNOWN")or vZ==("UNEQUIPPED"))and uU>=(Z4[n6]or (0)))then
 Vh,l_=eG()
local EF=d3 ..(" (")..vJ..(")")Qa(Vh,EF,(22),l_,kw,true)if af(AU.Tool,vJ,l_,Bg,0.10,
function()
local gJ,km=eG()Qa(gJ,EF,(22),km,kw,true)return km 
end
)then
 m4=true 
end
end
end
end
 Vh,l_=eG()Qa(Vh,d3,(22),l_,kw,true)if AU.Kind==("Fruit")or AU.Kind==("Gun")then
 vo(AU.Tool,l_)
elseif(not Xd)and(not VS)then
local q_,Vk,AC=xK()if AC and(AC.Position-gr.Position).Magnitude<=(48)then
 O7(Gk,{},true)
end
end
end
end
 if(not m4)and(not Xd)and(not VS)then
local rZ,lq,eo=xK()if eo and gr.Parent and(eo.Position-gr.Position).Magnitude<=(50)then
 O7(Gk,{})
end
end
 return true 
end
 do
 local bringState={ActiveUntil=(0),Anchor=nil,Filter=nil,Radius=(310),ZonePos=nil,ZoneRadius=(650),Primary=nil}
 local bossNoBring={[("Cake Prince")]=true,[("Dough King")]=true,[("rip_indra True Form")]=true,[("Soul Reaper")]=true}
 local function stepBringNow()
  if not fg()or not l3 .Enabled or os.clock()>bringState.ActiveUntil or not bringState.Anchor then
   return{}
  end
  pJ()
  local mV=workspace:FindFirstChild(("Enemies"))
  if not mV then return{}end
  local n9=bringState.Anchor
  local wl=bringState.Filter
  local Kl=bringState.Radius
  local P9=bringState.ZonePos
  local si=bringState.ZoneRadius
  local prim=bringState.Primary
  local checkOwner=(type(isnetworkowner)==("function"))and isnetworkowner or nil
  local jO={}
  for _,Ca in ipairs(mV:GetChildren())do
   if(not wl or wl[Ca.Name])and not bossNoBring[Ca.Name]and not C3:GetPlayerFromCharacter(Ca)then
    local b0,TT,d1=rq(Ca)
    if b0 and d1 and d1 .Position.Y>-(250)and(d1 .Position-n9).Magnitude<Kl then
     if not P9 or(d1 .Position-P9).Magnitude<si then
      pcall(function()
       TT.WalkSpeed=(0)
       TT.JumpPower=(0)
       if TT:FindFirstChild(("Animator"))then
        -- keep humanoid stable without flinging
       end
       d1 .AssemblyLinearVelocity=Vector3 .zero
       d1 .AssemblyAngularVelocity=Vector3 .zero
       if Ca~=prim then
        local owned=true
        if checkOwner then
         local okO,resO=pcall(checkOwner,d1)
         if okO and resO==false and(d1 .Position-n9).Magnitude>(95)then
          owned=false
         end
        end
        if owned then
         d1 .CanCollide=false
         if(d1 .Position-n9).Magnitude>(3.2)then
          d1 .CFrame=CFrame.new(n9)
         end
        end
       end
      end)
      table.insert(jO,Ca)
     end
    end
   end
  end
  return jO
 end
 YR(ii.Stepped:Connect(function()
  if os.clock()<=bringState.ActiveUntil then
   stepBringNow()
  end
 end))
 sw=function(n9,wl,qR,P9,si,primaryMob)
  bringState.Anchor=n9
  bringState.Filter=wl
  bringState.Radius=tonumber(qR)or (310)
  bringState.ZonePos=P9
  bringState.ZoneRadius=tonumber(si)or (650)
  bringState.Primary=primaryMob
  bringState.ActiveUntil=os.clock()+0.32
  return stepBringNow()
 end
 end
 kS._PortalSkill={
  FindTool=function()
   local df=string.lower(tostring(tb(("DevilFruit"))or ("")))
   for _,bag in ipairs({th.Character,th:FindFirstChildOfClass(("Backpack"))})do
    if bag then
     for _,tl in ipairs(bag:GetChildren())do
      if tl:IsA(("Tool"))and tl:FindFirstChild(("EatRemote"),true)==nil then
       local nm=string.lower(tostring(tl.Name or ("")))
       if nm==("portal-portal")or nm==("portal")or string.find(nm,("portal"),(1),true)or(Cm(tl)==("Fruit")and string.find(df,("portal"),(1),true))then
        local lvObj=tl:FindFirstChild(("Level"))or tl:FindFirstChild(("Mastery"))
        local lv=lvObj and lvObj:IsA(("ValueBase"))and tonumber(lvObj.Value)or nil
        if lv and lv<(200)then
         return nil,("low_mastery")
        end
        return tl,nil
       end
      end
     end
    end
   end
   return nil,("no_portal")
  end,
  CheckC=function(tl)
   return oZ(tl,("C"))
  end,
  CastC=function(tl)
   ON()
   local ch,hu,hrp=xK()
   if not ch or not hu or not hrp or not tl or tl.Parent~=ch then
    return false
   end
   nR(ch)
   local oG=Db.GlobalMod
   local sr=Instance.new(("BindableEvent"))
   local mPos=Vector2 .new((400),(300))
   pcall(function()
    local gs=game:GetService(("GuiService"))
    mPos=sY:GetMouseLocation()-gs:GetGuiInset()
   end)
   local inp={KeyCode=Enum.KeyCode.C,UserInputState=Enum.UserInputState.Begin,Position=mPos,Changed=sr.Event}
   if oG and type(oG.casFunc)==("function")then
    task.spawn(function()
     pcall(oG.casFunc,("DevilFruit"),Enum.UserInputState.Begin,inp,Enum.KeyCode.C)
    end)
   end
   local sBtn=Zu(tl,("C"))
   local firedSig=false
   if sBtn then
    firedSig=Nt(sBtn,false)
   end
   local vimOk,vx,vy=false,(0),(0)
   if sBtn then
    vimOk,vx,vy=P2(sBtn,true)
   end
   local keyOk=false
   pcall(function()
    game:GetService(("VirtualInputManager")):SendKeyEvent(true,Enum.KeyCode.C,false,game)
    keyOk=true
   end)
   task.wait(0.08)
   inp.UserInputState=Enum.UserInputState.End
   pcall(sr.Fire,sr,("UserInputState"))
   if firedSig and sBtn then
    Nt(sBtn,true)
   end
   if vimOk then
    pcall(function()
     game:GetService(("VirtualInputManager")):SendMouseButtonEvent(vx,vy,(0),false,game,(1))
    end)
   end
   if keyOk then
    pcall(function()
     game:GetService(("VirtualInputManager")):SendKeyEvent(false,Enum.KeyCode.C,false,game)
    end)
   end
   pcall(sr.Destroy,sr)
   return true
  end,
  ClickButton=function(btn)
   if not btn or not btn.Parent then
    return false
   end
   pcall(function()
    local cur=btn.Parent
    while cur and cur~=th do
     if cur:IsA(("ScrollingFrame"))then
      local sfPos=cur.AbsolutePosition
      local sfSize=cur.AbsoluteSize
      local bPos=btn.AbsolutePosition
      local bSize=btn.AbsoluteSize
      if bPos.Y<sfPos.Y or(bPos.Y+bSize.Y)>(sfPos.Y+sfSize.Y)then
       local delta=(bPos.Y+bSize.Y*0.5)-(sfPos.Y+sfSize.Y*0.5)
       cur.CanvasPosition=Vector2 .new(cur.CanvasPosition.X,math.max((0),cur.CanvasPosition.Y+delta))
      end
      break
     end
     cur=cur.Parent
    end
   end)
   task.wait(0.03)
   local s1=Nt(btn,false)
   local vOk,bx,by=P2(btn,true)
   task.wait(0.05)
   local s2=Nt(btn,true)
   if vOk then
    pcall(function()
     game:GetService(("VirtualInputManager")):SendMouseButtonEvent(bx,by,(0),false,game,(1))
    end)
   end
   return s1 or s2 or vOk
  end,
 }
end
local BY=o6(q4)or{}do
local Jx=os.time()for Wx,uC in pairs(BY)do
 if type(uC)~=("number")or Jx-uC>(1800)then
 BY[Wx]=nil 
end
end
end
local Wf=(10)
local vE=Wf-(1)
local _i,_0 do
local Ct=game:GetService(("GuiService"))
local Rj=(0)
local ks={PendingJob=(""),PendingIsHelper=false,FailedAt=(0),BadPublicJobs={},HelperCooldownUntil={},}Mo.__LootoraLastTpFailAt=(0)
local 
function KV(C6)C6=tonumber(C6)if C6==(2753915549)or C6==85211729168715 then
 return ("Sea1")
elseif C6==4442272183 or C6==79091703265657 then
 return ("Sea2")
elseif C6==7449423635 or C6==100117331123089 then
 return ("Sea3")
end
 return nil 
end
local 
function gt(U5)
local gI=zs:FindFirstChild(("__ServerBrowser"))if not gI and U5 and U5>(0)then
 gI=zs:WaitForChild(("__ServerBrowser"),U5)
end
 return gI 
end
local 
function mx(Gz,...)
local P0=gt((4))if not P0 then
 return false,nil 
end
local tZ=tonumber(Gz)or 0.28 
local s1=os.clock()-Rj if s1<tZ then
 task.wait(tZ-s1)
end
 Rj=os.clock()return pcall(P0 .InvokeServer,P0,...)
end
local 
function gM(Kb)
local r4,iU=pcall(Ct.GetErrorCode,Ct)if r4 and iU~=nil then
local m9=tonumber(iU.Value)if m9 and m9>=(256)and m9<=(299)then
 return false 
end
 if m9 and m9>=(769)and m9<=(779)then
 return true 
end
local g6=string.lower(tostring(iU))if string.find(g6,("teleport"),(1),true)then
 return true 
end
end
local cx=string.lower(tostring(Kb or ("")))if cx==("")then
 return false 
end
 if string.find(cx,("267"),(1),true)or string.find(cx,("277"),(1),true)or string.find(cx,("268"),(1),true)or string.find(cx,("273"),(1),true)then
 return false 
end
 if string.find(cx,("773"),(1),true)or string.find(cx,("772"),(1),true)or string.find(cx,("771"),(1),true)or string.find(cx,("770"),(1),true)or string.find(cx,("769"),(1),true)or string.find(cx,("774"),(1),true)or string.find(cx,("teleport failed"),(1),true)or string.find(cx,("d\225\187\139ch chuy\225\187\131n th\225\186\165t b\225\186\161i"),(1),true)or string.find(cx,("b\225\187\139 h\225\186\161n ch\225\186\191"),(1),true)or string.find(cx,("place that is restricted"),(1),true)then
 return true 
end
 return false 
end
local 
function _5(PV)
local fU={}pcall(
function()for be,R4 in ipairs(PV:GetDescendants())do
 if R4:IsA(("TextLabel"))or R4:IsA(("TextButton"))then
local dP=tostring(R4 .Text or (""))if dP~=("")then
 table.insert(fU,dP)
end
end
end
end
)return table.concat(fU,(" | "))
end
local 
function pH()
local Rg=os.clock()ks.FailedAt=Rg Mo.__LootoraLastTpFailAt=Rg 
local HD=ks.PendingJob if type(HD)==("string")and HD~=("")then
 if ks.PendingIsHelper then
 ks.HelperCooldownUntil[string.lower(HD)]=Rg+3.8 
else
 ks.BadPublicJobs[HD]=os.time()BY[HD]=os.time()Qy(q4,BY)
end
end
 if type(Mo.__LootoraClearTpLock)==("function")then
 pcall(Mo.__LootoraClearTpLock)
end
end
local 
function MJ(ah)if not ah or ah.Name~=("ErrorPrompt")then
 return 
end
local E7=_5(ah)if gM(E7)then
 pcall(
function()ah.Visible=false 
end
)pcall(Ct.ClearError,Ct)pH()
end
end
local 
function TW(Jw)if not Jw or Jw.Name~=("ErrorPrompt")then
 return 
end
 task.defer(MJ,Jw)pcall(
function()YR(Jw:GetPropertyChangedSignal(("Visible")):Connect(
function()if fg()and Jw.Visible then
 task.defer(MJ,Jw)
end
end
))
end
)
end
 task.spawn(
function()
local Sd,mk=pcall(game.GetService,game,("CoreGui"))if not Sd or not mk then
 return 
end
local qL=mk:FindFirstChild(("RobloxPromptGui"))or mk:WaitForChild(("RobloxPromptGui"),(15))if not qL or not fg()then
 return 
end
local GQ=qL:FindFirstChild(("promptOverlay"))or qL:WaitForChild(("promptOverlay"),(15))if not GQ or not fg()then
 return 
end
 for NS,EC in ipairs(GQ:GetChildren())do
 TW(EC)
end
 YR(GQ.ChildAdded:Connect(
function(Xh)if fg()then
 TW(Xh)
end
end
))
end
)YR(Ct.ErrorMessageChanged:Connect(
function(kv)if not fg()then
 return 
end
 if gM(kv)then
 pcall(Ct.ClearError,Ct)pcall(
function()
local YZ=game:GetService(("CoreGui"))
local a_=YZ and YZ:FindFirstChild(("RobloxPromptGui"))
local G7=a_ and a_:FindFirstChild(("promptOverlay"))
local PX=G7 and G7:FindFirstChild(("ErrorPrompt"))if PX then
 PX.Visible=false 
end
end
)pH()
end
end
))YR(uO.TeleportInitFailed:Connect(
function(pm,mq,JN)if not fg()then
 return 
end
 if pm==nil or pm==th then
 pcall(Ct.ClearError,Ct)pH()
end
end
))
local M1=nil 
local 
function hb(dS)return type(dS)==("string")and string.match(dS,("^%x+%-%x+%-%x+%-%x+%-%x+$"))~=nil 
end
local 
function Zd(UZ,Ze)if not hb(UZ)or UZ==game.JobId or type(Ze)~=("table")then
 return false 
end
 if Ze.PrivateServer==true or Ze.VipServer==true or Ze.VIP==true or Ze.IsVip==true or Ze.Reserved==true or Ze.FriendsOnly==true then
 return false 
end
 if type(Ze.PrivateServerId)==("string")and Ze.PrivateServerId~=("")and Ze.PrivateServerId~=("0")then
 return false 
end
 if(tonumber(Ze.PrivateServerOwnerId)or (0))~=(0)then
 return false 
end
 if type(Ze.Password)==("string")and Ze.Password~=("")then
 return false 
end
 if type(Ze.AccessCode)==("string")and Ze.AccessCode~=("")then
 return false 
end
 if Ze.MaxPlayers~=nil and tonumber(Ze.MaxPlayers)~=(12)then
 return false 
end
local Al=tonumber(Ze.Count)return Al~=nil and Al>=(1)and Al<(12)
end
local 
function Zv(ML)if type(ML)~=("table")then
 return false 
end
local jR=tostring(ML.id or (""))if not hb(jR)or jR==game.JobId then
 return false 
end
 if ML.friendsOnly==true or ML.isPrivate==true or ML.isVip==true then
 return false 
end
 if ML.privateServerId~=nil and tostring(ML.privateServerId)~=("")and tostring(ML.privateServerId)~=("0")then
 return false 
end
 if ML.vipServerId~=nil and tostring(ML.vipServerId)~=("")and tostring(ML.vipServerId)~=("0")then
 return false 
end
 if ML.accessCode~=nil and tostring(ML.accessCode)~=("")then
 return false 
end
local wi=tonumber(ML.maxPlayers)or (12)if wi~=(12)then
 return false 
end
local Z7=tonumber(ML.playing)return Z7~=nil and Z7>=(1)and Z7<(12)
end
local 
function ng(Hf)
local Ym,_M=pcall(game.HttpGet,game,Hf)if Ym and type(_M)==("string")and#_M>(10)then
 return _M 
end
local f7=fo()if f7 then
local VT,Hq=pcall(f7,{Url=Hf,Method=("GET")})if VT and type(Hq)==("table")and type(Hq.Body)==("string")and#Hq.Body>(10)then
 return Hq.Body 
end
end
 return nil 
end
 _i=
function(Vg,yQ)
local Uj=math.min(tonumber(Vg)or vE,vE)
local YB=math.min(Uj,(9))
local X0=yQ and (4)or (1)
local A1={}
local Q9={}
local tH={}
local Xl=os.time()
local R5=gt((3))if R5 then
local Kc={}
local Eg=(0)
local eJ=(121)
local WB={}if M1 and M1>=(1)and M1<=(115)then
 table.insert(WB,M1)table.insert(WB,math.max((1),M1+math.random(-(4),(5))))
end
local Ha={(36),(52),(68),(24),(84),(14),(96),(7),(3),(1)}for TA=#Ha,(2),-(1)do
local FQ=math.random((1),TA)Ha[TA],Ha[FQ]=Ha[FQ],Ha[TA]
end
 for OI,Cc in ipairs(Ha)do
 table.insert(WB,Cc)
end
local RC=(0)
local gs=(1)while gs<=#WB and RC<(8)and#A1<(20)do
local YO=WB[gs]gs=gs+(1)if YO>=(1)and YO<eJ and YO>Eg and not Kc[YO]then
 Kc[YO]=true RC=RC+(1)
local G4,vl=mx(0.14,YO)if G4 and type(vl)==("table")then
 if next(vl)==nil then
 eJ=math.min(eJ,YO)
local wW=math.max((1),math.floor((Eg+YO)/(2)))if not Kc[wW]then
 table.insert(WB,gs,wW)
end
else
local md=(99)
local zW=(0)for Zl,Ug in pairs(vl)do
 if type(Ug)==("table")then
local qx=tonumber(Ug.Count)if qx and qx<md then
 md=qx 
end
end
local PR=ks.BadPublicJobs[Zl]if Zd(Zl,Ug)and not tH[Zl]and not(PR and(Xl-PR<(900)))then
local xH=tonumber(Ug.Count)or (0)if xH>=X0 and xH<=YB then
 tH[Zl]=true zW=zW+(1)table.insert(A1,{jobId=Zl,players=xH,maxPlayers=(12),fromBrowser=true,rand=math.random()})
elseif xH>=(1)and xH<=YB then
 tH[Zl]=true zW=zW+(1)table.insert(Q9,{jobId=Zl,players=xH,maxPlayers=(12),fromBrowser=true,rand=math.random()})
end
end
end
 if zW>(0)then
 M1=YO 
local XH=YO+(2)
local JI=math.max((1),YO-(2))if XH<eJ and not Kc[XH]then
 table.insert(WB,gs,XH)
end
 if JI>Eg and not Kc[JI]then
 table.insert(WB,gs+(1),JI)
end
elseif md>=(YB+(1))and md<(99)then
 Eg=math.max(Eg,YO)
local vj=(eJ<=(120))and math.floor((YO+eJ)/(2))or math.min((115),YO+(22))if vj>Eg and vj<eJ and not Kc[vj]then
 table.insert(WB,gs,vj)
end
end
end
end
end
end
 if#A1<(6)and#Q9>(0)then
 for Da,e3 in ipairs(Q9)do
 table.insert(A1,e3)
end
end
end
 if#A1<(8)then
local iR=("")for rn=(1),(4)do
local B7=(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100%s")):format(game.PlaceId,(iR~=(""))and(("&cursor=")..kQ:UrlEncode(iR))or (""))
local Bc=ng(B7)if not Bc then
 break 
end
local IM,zD=pcall(kQ.JSONDecode,kQ,Bc)if not(IM and type(zD)==("table")and type(zD.data)==("table"))then
 break 
end
local mU=(0)for ej,Mw in ipairs(zD.data)do
local hf=tonumber(Mw.playing)or (0)if hf>mU then
 mU=hf 
end
 if Zv(Mw)and hf<=YB then
local Rk=tostring(Mw.id)
local TV=ks.BadPublicJobs[Rk]if not tH[Rk]and not(TV and(Xl-TV<(900)))then
 tH[Rk]=true table.insert(A1,{jobId=Rk,players=hf,maxPlayers=(12),fromBrowser=false,rand=math.random()})
end
end
end
 iR=tostring(zD.nextPageCursor or (""))if#A1>=(32)or mU>YB or iR==("")or iR==("nil")then
 break 
end
end
end
 return A1 
end
 _0=
function(Kt,I_,Er)Kt=(tostring(Kt or ("")):gsub(("^%s+"),("")):gsub(("%s+$"),("")))if not hb(Kt)or string.lower(Kt)==string.lower(tostring(game.JobId))then
 return false 
end
 if Er then
local g8=ks.HelperCooldownUntil[string.lower(Kt)]if g8 and os.clock()<g8 then
 return false 
end
else
local UK=ks.BadPublicJobs[Kt]if UK and(os.time()-UK<(900))then
 return false 
end
end
 if k3()then
 return true 
end
local EX=_g()
local KS=KV(I_)or EX if KS~=EX then
 return nb(KS)
end
 m1()kU()BY[game.JobId]=os.time()if not Er then
 BY[Kt]=os.time()
end
 Qy(q4,BY)
local QR=game.JobId 
local mA=os.clock()ks.PendingJob=Kt ks.PendingIsHelper=(Er==true)task.spawn(
function()
local zF,vK=mx(0.35,("teleport"),Kt)if not zF or vK==false then
 task.wait(0.85)if fg()and not k3()and game.JobId==QR and ks.FailedAt<=mA then
 kU()
local OX,tL=mx(0.45,("teleport"),Kt)if not OX or tL==false then
 local tpOk=pcall(uO.TeleportToPlaceInstance,uO,tonumber(I_)or game.PlaceId,Kt,th)
 if tpOk then
  task.wait(2.8)
  if fg()and not k3()and game.JobId==QR then
   pH()
  end
 else
  pH()
 end
end
end
end
end
)return true 
end
end
local X8,aC,j3,V5,fe,oJ,Rr do
local 
function vd()
local Ej,Ae=pcall(DateTime.now)if Ej and Ae and tonumber(Ae.UnixTimestamp)then
 return tonumber(Ae.UnixTimestamp)
end
 return os.time()
end
 X8=
function(fI)fI=tonumber(fI)if fI==(2753915549)or fI==85211729168715 then
 return ("Sea1")
elseif fI==4442272183 or fI==79091703265657 then
 return ("Sea2")
elseif fI==7449423635 or fI==100117331123089 then
 return ("Sea3")
elseif fI and fI>(0)then
 return ("Sea3")
end
 return nil 
end
local 
function ns(rl,XZ)if type(XZ)~=("string")or XZ==("")then
 return ("")
end
local z9=rl..("|")..XZ 
local i3,Xm,XX,iL=(2166136261),(2654435769),(2246822507),(3266489909)for jE=(1),#z9 do
local bO=string.byte(z9,jE)i3=bit32 .band((bit32 .bxor(i3,bO)*(16777619)),(4294967295))Xm=bit32 .band((bit32 .bxor(bit32 .lrotate(Xm,(7)),bO+jE*(31))+(2654435769)),(4294967295))XX=bit32 .band((bit32 .bxor(bit32 .lrotate(XX,(11)),bO*(131))+i3),(4294967295))iL=bit32 .band((bit32 .bxor(bit32 .lrotate(iL,(17)),bO*(257))+Xm),(4294967295))
end
 return string.format(("lkv4_%08x%08x%08x%08x"),i3,Xm,XX,iL)
end
local 
function jV()
local ea=type(l3 .SyncKey)==("string")and al(l3 .SyncKey)or ("")if ea~=("")then
local ip=ns(("LootoraKaitunV4_VMOS_Sync_2026"),ea)return ip,("")
end
local uZ={}for Mc,iJ in ipairs(Iz)do
local lU=al(iJ)if lU~=("")and lU~=("tenaccmain")then
 table.insert(uZ,lU)
end
end
 table.sort(uZ)
local rW=(#uZ>(0))and table.concat(uZ,("|"))or al(th.Name)
local Sx=ns(("LootoraKaitunV4_VMOS_Sync_2026"),rW)
local Rn={}for rh,yK in ipairs(LO)do
local FB=al(yK)if FB~=("")and FB~=("tenacchelp1")and FB~=("tenacchelp2")then
 table.insert(Rn,FB)
end
end
 table.sort(Rn)
local Tq=(#Rn>(0))and ns(("LootoraKaitunV4_VMOS_Team_2026"),table.concat(Rn,("|")))or ("")if Tq==Sx then
 Tq=("")
end
 return Sx,Tq 
end
local gh,hv=jV()
local Ad={("https://ntfy.sh"),("https://ntfy.envs.net")}
local _q={PendingPayload=nil,PendingSig=(""),LastSentSig=(""),LastSentAt=(0),LastTrySendAt=(0),SendBusy=false,PollBusy=false,LastPollAt=(0),PollTick=(0),PreferredRelayIdx=(1),RelayCooldownUntil={(0),(0)},CachedRemote=nil,FirstSeenByEventId={},LatestSeqSeen=(0),MainSeqCounter=(0),FriendFallback=nil,LastFriendCheckAt=(0),LastTipPollAt=(0),ConsumedTipJobs={},}
local 
function GF(BL)if type(BL)~=("table")then
 return 
end
local ax=o6(sF)or{}
local gY=false for QI,sD in pairs(BL)do
 if sD==true and not ax[QI]then
 ax[QI]=true gY=true 
end
end
 if gY then
 Qy(sF,ax)
end
end
local 
function cJ(Fa,of)if not Fa or type(of)~=("table")then
 return false,(0)
end
local UN=tonumber(of.StatusCode)or tonumber(of.Status)or (0)
local W7=tostring(of.Body or (""))if UN==(429)then
 return false,(429)
end
 if(UN==(0)or(UN>=(200)and UN<(300)))and string.find(W7,("\"id\":"),(1),true)~=nil then
 return true,(200)
end
 return false,UN 
end
local 
function EL(sM,Zj,pc)if type(Zj)~=("string")or Zj==("")then
 return false 
end
local BA=false 
local qI=os.clock()
local h_=(_q.PreferredRelayIdx==(2))and{(2),(1)}or{(1),(2)}for us,zt in ipairs(h_)do
 if qI>=(_q.RelayCooldownUntil[zt]or (0))then
local LS=Ad[zt]..("/")..Zj 
local jk,JQ=pcall(sM,{Url=LS,Method=("POST"),Headers={[("Content-Type")]=("text/plain"),[("Cache")]=("yes"),},Body=pc,})
local FT,nj=cJ(jk,JQ)if FT then
 BA=true _q.PreferredRelayIdx=zt 
elseif nj==(429)then
 _q.RelayCooldownUntil[zt]=qI+((kS.TrialSyncWaiting or kS.Phase==("TRIAL_WAIT_TEAM"))and 6.0 or 20.0)
else
 _q.RelayCooldownUntil[zt]=qI+8.0 
end
end
end
 return BA 
end
-- One-way Trial plan hint (2-Helper ACK confirmation completely removed).
local TrialRelay = {}

function TrialRelay.Now()
    local ok, value = pcall(workspace.GetServerTimeNow, workspace)
    if ok and type(value) == "number" and value == value
        and value > 0 and value < math.huge then return value end
    return nil
end

function TrialRelay.ValidPlan(plan)
    if type(plan) ~= "table" or plan.version ~= 1
        or type(plan.id) ~= "string" or plan.id == "" or #plan.id > 160
        or plan.jobId ~= game.JobId or tonumber(plan.placeId) ~= game.PlaceId
        or type(plan.mainUserId) ~= "number"
        or type(plan.roster) ~= "table" or #plan.roster ~= 3
        or type(plan.races) ~= "table" or #plan.races ~= 3
        or type(plan.rosterKey) ~= "string" or #plan.rosterKey > 300
        or (plan.stage ~= "prepare" and plan.stage ~= "commit" and plan.stage ~= "cancel")
        or type(plan.createdAt) ~= "number" or type(plan.fireAt) ~= "number"
        or plan.createdAt ~= plan.createdAt or plan.fireAt ~= plan.fireAt
        or plan.fireAt - plan.createdAt < 0.15 or plan.fireAt - plan.createdAt > 60 then
        return false
    end
    local now = TrialRelay.Now()
    if not now or plan.createdAt > now + 2 or plan.fireAt < now - 35 then return false end
    if plan.roster[1] ~= plan.mainUserId then return false end
    local found, ids, races = false, {}, {}
    for index = 1, 3 do
        local id, race = plan.roster[index], plan.races[index]
        if type(id) ~= "number" or id ~= id or id <= 0 or id == math.huge
            or id % 1 ~= 0 or ids[id]
            or type(race) ~= "string" or race == "" or races[race] then return false end
        ids[id], races[race] = true, true
        if id == th.UserId then found = true end
    end
    return found
end

function TrialRelay.CopyPlan(plan)
    return {
        version = 1, id = plan.id, stage = plan.stage, jobId = plan.jobId,
        placeId = plan.placeId, mainUserId = plan.mainUserId,
        roster = {plan.roster[1], plan.roster[2], plan.roster[3]},
        races = {plan.races[1], plan.races[2], plan.races[3]},
        rosterKey = plan.rosterKey, createdAt = plan.createdAt, fireAt = plan.fireAt,
        cancelledAt = plan.cancelledAt, cancelReason = plan.cancelReason,
    }
end

function TrialRelay.AcceptPlan(message)
    local plan = type(message) == "table" and message.trialSync or nil
    if not TrialRelay.ValidPlan(plan) or message.mainUserId ~= plan.mainUserId then return end
    local old = kS.TrialSyncInbox
    if type(old) == "table" then
        if old.jobId == plan.jobId and old.id == plan.id then
            if old.mainUserId ~= plan.mainUserId or old.rosterKey ~= plan.rosterKey
                or old.fireAt ~= plan.fireAt or old.createdAt ~= plan.createdAt then return end
            for index = 1, 3 do
                if old.roster[index] ~= plan.roster[index]
                    or old.races[index] ~= plan.races[index] then return end
            end
            local ranks = {prepare = 1, commit = 2, cancel = 3}
            if (ranks[plan.stage] or 0) < (ranks[old.stage] or 0) then return end
        elseif old.jobId == plan.jobId and plan.createdAt <= old.createdAt then
            return
        end
    end
    kS.TrialSyncInbox = TrialRelay.CopyPlan(plan)
end

function TrialRelay.Active()
    if not l3.Enabled or kS.TrialSyncWaiting ~= true then return false end
    local plan = MB == "MAIN" and kS.TrialSyncPlan or kS.TrialSyncInbox
    local now = TrialRelay.Now()
    return now ~= nil and TrialRelay.ValidPlan(plan) and plan.stage ~= "cancel"
        and now < plan.fireAt + 1
end

local 
function fj()if _q.SendBusy then
 return 
end
local mf=_q.PendingPayload 
local JT=_q.PendingSig if not mf or JT==("")then
 return 
end
local Ge=os.clock()
local oe=(mf.needHelp==true)and 14.0 or 28.0 
local curSyncSig=(type(mf.trialSync)==("table")and(tostring(mf.trialSync.id or (""))..(":")..tostring(mf.trialSync.stage or (""))))or ("")
local urgentSync=(curSyncSig~=("")and curSyncSig~=_q.LastSentSyncSig)
local AP=(JT~=_q.LastSentSig)or urgentSync or((Ge-_q.LastSentAt)>=oe)if not AP or((not urgentSync)and((Ge-_q.LastTrySendAt)<1.1))then
 return 
end
_q.LastSentSyncSig=curSyncSig
local aA=fo()if not aA then
 return 
end
 _q.SendBusy=true _q.LastTrySendAt=Ge pcall(
function()_q.MainSeqCounter=_q.MainSeqCounter+(1)mf.seq=_q.MainSeqCounter mf.updatedAt=vd()Qy(OG,mf)
local Cb,DA=pcall(kQ.JSONEncode,kQ,mf)if Cb and type(DA)==("string")then
local n4=EL(aA,gh,DA)
local Zr=false if hv~=("")and(mf.needHelp==true or hQ(Iz)or JT~=_q.LastSentSig)then
 Zr=EL(aA,hv,DA)
end
 if n4 or Zr then
 _q.LastSentSig=JT _q.LastSentAt=os.clock()
end
end
end
)_q.SendBusy=false 
end
 task.spawn(
function()while fg()do
 fj()task.wait((kS.TrialSyncWaiting or kS.Phase==("TRIAL_WAIT_TEAM"))and 0.2 or 0.65)
end
end
)
local 
function MG(Pr)if type(Pr)~=("table")or type(Pr.mainName)~=("string")or Pr.mainName==("")then
 return false 
end
 if not hQ(Iz)then
 if SV(Iz,Pr.mainName,Pr.mainDisplayName or Pr.mainName)then
 return true 
end
end
 if type(Pr.helpAccounts)==("table")and SV(Pr.helpAccounts,th.Name,th.DisplayName)then
 return true 
end
 return hQ(Iz)
end
local 
function ld(ih,Jk,Mj)if type(Mj)~=("string")or Mj==("")then
 return false,false 
end
local WQ=os.clock()if WQ<(_q.RelayCooldownUntil[Jk]or (0))then
 return false,false 
end
local qS=Ad[Jk]..("/")..Mj..("/json?poll=1&since=90s")
local cy,sg=pcall(ih,{Url=qS,Method=("GET")})if not cy or type(sg)~=("table")then
 _q.RelayCooldownUntil[Jk]=WQ+8.0 return false,false 
end
local Ci=tonumber(sg.StatusCode)or tonumber(sg.Status)or (200)if Ci==(429)then
 _q.RelayCooldownUntil[Jk]=WQ+((kS.TrialSyncWaiting or kS.Phase==("TRIAL_WAIT_TEAM"))and 6.5 or 20.0)return false,false 
elseif Ci<(200)or Ci>=(300)then
 _q.RelayCooldownUntil[Jk]=WQ+8.0 return false,false 
end
 _q.PreferredRelayIdx=Jk 
local Ii=tostring(sg.Body or (""))if Ii==("")then
 return true,false 
end
local Qj=nil 
local Ez=-(1)for K3 in string.gmatch(Ii,("[^\013\010]+"))do
local wn,Bb=pcall(kQ.JSONDecode,kQ,K3)if wn and type(Bb)==("table")and Bb.event==("message")and type(Bb.message)==("string")and Bb.message~=("")then
local TN,bw=pcall(kQ.JSONDecode,kQ,Bb.message)
if TN and MG(bw)then
 TrialRelay.AcceptPlan(bw)
local Sf=tostring(Bb.id or (""))
local Gx=tonumber(Bb.time)or tonumber(bw.updatedAt)or (0)if Sf~=("")and not _q.FirstSeenByEventId[Sf]then
 _q.FirstSeenByEventId[Sf]=os.clock()
end
 if Gx>=Ez then
 Ez=Gx bw._eventId=Sf bw._firstSeenClock=(Sf~=("")and _q.FirstSeenByEventId[Sf])or os.clock()bw._pollVerifiedClock=os.clock()bw._eventTime=Gx bw._source=("Cloud")Qj=bw 
end
end
end
end
 if Qj then
 if hQ(Iz)and type(Qj.mainName)==("string")and Qj.mainName~=("")then
 table.insert(Iz,Qj.mainName)
end
 GF(Qj.doneMains)
local DH=_q.CachedRemote 
local L7=tonumber(DH and DH._eventTime)or (0)if not DH or Ez>=L7 then
 _q.CachedRemote=Qj 
end
 return true,true 
end
 return true,false 
end
local 
function L5()if _q.PollBusy then
 return 
end
local V6=fo()if not V6 then
 return 
end
 _q.PollBusy=true _q.LastPollAt=os.clock()_q.PollTick=_q.PollTick+(1)pcall(
function()
local Oi=(_q.PreferredRelayIdx==(2))and{(2),(1)}or{(1),(2)}
local EO=false for L2,nq in ipairs(Oi)do
local FF,Pc=ld(V6,nq,gh)if Pc then
 EO=true break 
end
 if hv~=("")and(not EO)and(hQ(Iz)or _q.CachedRemote==nil or(_q.PollTick%(2)==(0)))then
local Zb,NT=ld(V6,nq,hv)if NT then
 EO=true break 
end
 if FF or Zb then
 break 
end
elseif FF then
 break 
end
end
end
)_q.PollBusy=false 
end
 Rr=
function()if(os.clock()-_q.LastPollAt)>=0.9 then
 L5()
end
end
local 
function Wq(OB)if type(OB)~=("table")or type(OB.mainName)~=("string")or OB.mainName==("")then
 return false 
end
local VY=tonumber(OB._pollVerifiedClock)or tonumber(OB._firstSeenClock)or (0)return VY>(0)and((os.clock()-VY)<=(95))
end
local 
function I3()if#Iz==(0)or type(th.GetFriendsOnline)~=("function")then
 return 
end
local h9,dT=pcall(th.GetFriendsOnline,th,(200))if not(h9 and type(dT)==("table"))then
 return 
end
 for FH,JJ in ipairs(dT)do
 if type(JJ)==("table")and JJ.IsOnline then
local K5=tostring(JJ.UserName or (""))
local a4=tostring(JJ.DisplayName or K5)if SV(Iz,K5,a4)then
local _s=tostring(JJ.GameId or (""))
local ie=tonumber(JJ.PlaceId)if ie and string.match(_s,("^%x+%-%x+%-%x+%-%x+%-%x+$"))then
 _q.FriendFallback={mainName=K5,placeId=ie,jobId=(""),sea=X8(ie)or ("Sea3"),phase=("FRIEND_ONLINE"),needHelp=false,allowHelpJoin=false,allowGhoulJoin=false,isFullMoon=false,_receivedClock=os.clock(),_source=("Friends"),}return 
end
end
end
end
end
 task.spawn(function()
    local nextPoll, wasWaiting = 0, false
    task.wait(0.25)
    while fg() do
        local waiting = l3.Enabled and kS.TrialSyncWaiting == true
        if waiting and not wasWaiting then nextPoll = 0 end
        wasWaiting = waiting
        local templeDoorMode = l3.Enabled and (kS.TrialSyncWaiting == true
            or (MB == "MAIN" and kS.Phase == "TRIAL_WAIT_TEAM")
            or (MB == "HELP" and aC() ~= nil and ((th.Character and th.Character:FindFirstChild("HumanoidRootPart") and (th.Character.HumanoidRootPart.Position - Vector3.new(28750, 14900, 0)).Magnitude < 1300) or WF:GetAttribute("MoonPhase") == 5)))
        local fast = TrialRelay.Active() or templeDoorMode
        local mainInServer = MB == "HELP" and aC() ~= nil
        local stopped = MB == "HELP" and not l3.Enabled
            and (kS.AutoStoppedByFullGear == true
                or (type(l3._AutoStoppedHelp) == "table" and l3._AutoStoppedHelp.Active == true))
        local shouldPoll = MB == "HELP" or (MB == "MAIN" and (#Iz > 1 or fast)) or fast
        local interval = fast and 1.1 or ((mainInServer and not stopped) and 4.0 or 2.5)
        if shouldPoll and os.clock() >= nextPoll then
            nextPoll = os.clock() + interval
            pcall(L5)
            if MB == "HELP" and not mainInServer and os.clock() - _q.LastFriendCheckAt >= 15 then
                _q.LastFriendCheckAt = os.clock()
                pcall(I3)
            end
        end
        if fast and nextPoll - os.clock() > 1.1 then nextPoll = os.clock() + 1.1 end
        task.wait(fast and 0.2 or 0.45)
    end
end)aC=
function()for zz,yv in ipairs(C3:GetPlayers())do
 if yv~=th and SV(Iz,yv.Name,yv.DisplayName)then
 return yv 
end
end
 return nil 
end
 j3=
function()
local MV=o6(OG)if MG(MV)then
 TrialRelay.AcceptPlan(MV)
local pP=math.abs(vd()-(tonumber(MV.updatedAt)or (0)))if pP<(85)and MV.isVipServer~=true then
 return MV,true,("Local")
end
end
local i4=_q.CachedRemote if Wq(i4)and i4 .isVipServer~=true then
 TrialRelay.AcceptPlan(i4)
 return i4,true,("Cloud")
end
local Os=_q.FriendFallback if type(Os)==("table")and(os.clock()-(tonumber(Os._receivedClock)or (0)))<(60)then
 return Os,true,("Friends")
end
local rF=aC()if rF then
 return{mainName=rF.Name,mainTeam=(rF.Team and rF.Team.Name)or l3 .Team,sea=_g(),placeId=game.PlaceId,jobId=VD()and ("")or game.JobId,phase=("IN_SERVER"),needHelp=false,allowHelpJoin=false,allowGhoulJoin=false,},true,("InServer")
end
 return nil,false,("None")
end
 V5=
function(ht,db,It)if MB~=("MAIN")then
 return 
end
local RB=_g()
local NE=VD()
local bx=WF:FindFirstChildOfClass(("Sky"))
local o5=WF.ClockTime 
local mB=((bx and string.find(tostring(bx.MoonTextureId),("9709149431"),(1),true)~=nil)or WF:GetAttribute(("MoonPhase"))==(5))
local sh=(kS.MoonEndAt~=nil)and((os.clock()-kS.MoonEndAt)<(180))
local G_=(ht==("TRIAL_WAIT_TEAM")or ht==("TRIAL_ACTIVE")or ht==("WAIT_PVP")or ht==("PVP_FIGHT"))
local _3=G_ and(o5>=16.8 or o5<4.92)or(o5>=17.0 or o5<4.65)
local Ng=(RB==("Sea3"))and mB and(not sh)and _3 
local _E=("Normal")if Ng then
 _E=("Full Moon")
elseif mB then
 _E=("Full Moon (Ban ng\195\160y)")
elseif(bx and string.find(tostring(bx.MoonTextureId),("9709149052"),(1),true))or WF:GetAttribute(("MoonPhase"))==(4)then
 _E=("Near Full Moon")
end
local x6=#C3:GetPlayers()
local ox=C3 .MaxPlayers or (12)
local _7=#wE()
local s2=math.max((1),x6-_7)
local Ua=(#LO>(0))and math.min((2),#LO)or (2)
local FW=math.max((0),Ua-_7)
local fB=math.max((0),ox-x6)
local gF=(not NE)and(db==true)and(ht~=("HOPPING"))and(ht~=("PAUSED"))and(ht~=("GHOUL_V3_HELP"))and(Ng==true)and(s2<=Wf)and(fB>=(1)or FW==(0))
local RN=(not NE)and(db==true)and(ht==("GHOUL_V3_HELP"))and(l3 .HelpGhoulV3==true)and(RB==("Sea2"))and(s2<=Wf)and(fB>=(1)or FW==(0))
local aG=gF or RN 
local GG={mainName=th.Name,mainDisplayName=th.DisplayName,mainUserId=th.UserId,mainTeam=(th.Team and th.Team.Name)or l3 .Team,mainRace=tostring(tb(("Race"))or ("")),helpAccounts=LO,sea=RB,placeId=game.PlaceId,jobId=aG and game.JobId or (""),isVipServer=NE,phase=ht,needHelp=aG,allowHelpJoin=gF,allowGhoulJoin=RN,isFullMoon=Ng,tier=kS.CurrentTier,gears=kS.GearCount,moon=_E,players=x6,nonHelperPlayers=s2,freeSlots=fB,maxPlayers=ox,doneMains=o6(sF),updatedAt=vd(),}if type(It)==("table")then
 for GS,aL in pairs(It)do
 GG[GS]=aL 
end
end
 local syncPlan = kS.TrialSyncPlan
 if TrialRelay.ValidPlan(syncPlan) then
  GG.trialSync = TrialRelay.CopyPlan(syncPlan)
 end
 kS.Phase=ht Qy(OG,GG)
local OZ=table.concat({tostring(GG.jobId),tostring(GG.placeId),tostring(GG.sea),tostring(GG.phase),tostring(GG.allowHelpJoin),tostring(GG.allowGhoulJoin),tostring(GG.isFullMoon),tostring(GG.isVipServer),tostring(GG.nonHelperPlayers),tostring(GG.mainTeam),
 GG.trialSync and GG.trialSync.id or "",
 GG.trialSync and GG.trialSync.stage or "",
 GG.trialSync and tostring(GG.trialSync.fireAt) or "",},("|"))
local IK=(OZ~=_q.PendingSig)or(OZ~=_q.LastSentSig)_q.PendingPayload=GG _q.PendingSig=OZ if IK then
 task.spawn(fj)
end
end
local HF=(0)
local XB=("")fe=
function()if MB~=("HELP")or _g()~=("Sea3")or VD()then
 return 
end
 if not string.match(tostring(game.JobId or ("")),("^%x+%-%x+%-%x+%-%x+%-%x+$"))then
 return 
end
local yr=#C3:GetPlayers()
local kY=math.min(vE,(C3 .MaxPlayers or (12))-(3))if yr>kY then
 return 
end
local _G=os.clock()if game.JobId==XB and(_G-HF)<(110)then
 return 
end
local Xj=fo()if not Xj then
 return 
end
 XB=game.JobId HF=_G 
local jh={helperName=th.Name,jobId=game.JobId,placeId=game.PlaceId,isVipServer=false,players=yr,clockTime=WF.ClockTime,updatedAt=vd(),}
local Ba,ob=pcall(kQ.JSONEncode,kQ,jh)if Ba and type(ob)==("string")then
 task.spawn(
function()EL(Xj,gh..("_fm"),ob)
end
)
end
end
 oJ=
function()
local EI=os.clock()if(EI-_q.LastTipPollAt)<(22)then
 return nil 
end
 _q.LastTipPollAt=EI 
local n3=fo()if not n3 then
 return nil 
end
local w9=_q.PreferredRelayIdx if EI<(_q.RelayCooldownUntil[w9]or (0))then
 w9=(w9==(1))and (2)or (1)if EI<(_q.RelayCooldownUntil[w9]or (0))then
 return nil 
end
end
local NF=Ad[w9]..("/")..gh..("_fm/json?poll=1&since=90s")
local kZ,FP=pcall(n3,{Url=NF,Method=("GET")})if not(kZ and type(FP)==("table")and type(FP.Body)==("string")and FP.Body~=(""))then
 return nil 
end
 if(tonumber(FP.StatusCode)or (200))==(429)then
 _q.RelayCooldownUntil[w9]=EI+35.0 return nil 
end
local Xz=nil for Lm in string.gmatch(FP.Body,("[^\013\010]+"))do
local da,ZX=pcall(kQ.JSONDecode,kQ,Lm)if da and type(ZX)==("table")and ZX.event==("message")and type(ZX.message)==("string")then
local Gp,oN=pcall(kQ.JSONDecode,kQ,ZX.message)if Gp and type(oN)==("table")and oN.isVipServer~=true and type(oN.jobId)==("string")and string.lower(oN.jobId)~=string.lower(tostring(game.JobId))and string.match(oN.jobId,("^%x+%-%x+%-%x+%-%x+%-%x+$"))then
 if not _q.ConsumedTipJobs[oN.jobId]and(tonumber(oN.players)or (12))<=vE then
 Xz=oN 
end
end
end
end
 if Xz and type(Xz.jobId)==("string")then
 _q.ConsumedTipJobs[Xz.jobId]=true 
end
 return Xz 
end
end
local Dy do
local O0=S1 ..("/finder_expect_")..tostring(th.Name)..(".json")
local 
function b8(QT)return type(QT)==("string")and string.match(QT,("^%x+%-%x+%-%x+%-%x+%-%x+$"))~=nil 
end
local 
function k6()if kS.MoonEndAt and(os.clock()-kS.MoonEndAt<(180))then
 return false 
end
local KF=WF:FindFirstChildOfClass(("Sky"))
local bJ=(KF and string.find(tostring(KF.MoonTextureId),("9709149431"),(1),true)~=nil)or(WF:GetAttribute(("MoonPhase"))==(5))if not bJ then
 return false 
end
local gk=WF.ClockTime return(gk>=17.0 or gk<4.65)
end
local 
function Uw(nO)
local kp=table.create(#nO)for ch=(1),#nO do
 kp[ch]=string.char(bit32 .bxor(nO[ch],(90)))
end
 return table.concat(kp)
end
local QD=Uw({(50),(46),(46),(42),(41),(96),(117),(117),(52),(51),(61),(50),(46),(50),(47),(56),(116),(41),(51),(46),(63)})
local ZG=Uw({(2),(119),(20),(18),(119),(25),(54),(51),(63),(52),(46)})
local jz=Uw({(2),(119),(20),(18),(119),(14),(41)})
local SF=Uw({(2),(119),(20),(18),(119),(9),(51),(61)})
local AM=Uw({(2),(119),(20),(18),(119),(9),(63),(43)})
local aH=Uw({(20),(51),(61),(50),(46),(18),(47),(56),(17),(63),(35)})
local fK=Uw({(99),(57),(107),(60),(109),(59),(105),(63),(111),(62),(104),(56),(98),(106),(110),(108),(60),(59),(106),(57),(99),(107),(63),(109),(62),(110),(56),(108),(105),(98),(111),(104),(107),(109),(98),(63),(59),(104),(57),(60),(108),(56),(99),(111),(62),(105),(106),(107),(63),(110),(60),(98),(104),(59),(109),(57),(105),(56),(107),(62),(108),(63),(110),(99)})
local t1={(1116352408),(1899447441),(3049323471),(3921009573),(961987163),(1508970993),(2453635748),(2870763221),(3624381080),(310598401),(607225278),(1426881987),(1925078388),(2162078206),(2614888103),(3248222580),(3835390401),(4022224774),(264347078),(604807628),(770255983),(1249150122),(1555081692),(1996064986),(2554220882),(2821834349),(2952996808),(3210313671),(3336571891),(3584528711),(113926993),(338241895),(666307205),(773529912),(1294757372),(1396182291),(1695183700),(1986661051),(2177026350),(2456956037),(2730485921),(2820302411),(3259730800),(3345764771),(3516065817),(3600352804),(4094571909),(275423344),(430227734),(506948616),(659060556),(883997877),(958139571),(1322822218),(1537002063),(1747873779),(1955562222),(2024104815),(2227730452),(2361852424),(2428436474),(2756734187),(3204031479),(3329325298),}
local Ui=(0)
local 
function lh()if os.clock()-Ui<0.004 then
 return 
end
 task.wait()Ui=os.clock()
end
local 
function eZ(dZ)
local Zy=#dZ*(8)
local Jr,yg,o2,xr,NQ,EJ,z2,kV=(1779033703),(3144134277),(1013904242),(2773480762),(1359893119),(2600822924),(528734635),(1541459225)
local XG=dZ..string.char((128))..string.rep(string.char((0)),((55)-#dZ)%(64))..string.pack((">I4I4"),math.floor(Zy/4294967296),Zy%4294967296)
local oz={}for eN=(1),#XG,(64)do
 lh()for _u=(0),(15)do
 oz[_u]=string.unpack((">I4"),XG,eN+_u*(4))
end
 for xg=(16),(63)do
local bA=oz[xg-(15)]
local tY=bit32 .bxor(bit32 .rrotate(bA,(7)),bit32 .rrotate(bA,(18)),bit32 .rshift(bA,(3)))
local RR=oz[xg-(2)]
local RS=bit32 .bxor(bit32 .rrotate(RR,(17)),bit32 .rrotate(RR,(19)),bit32 .rshift(RR,(10)))oz[xg]=(oz[xg-(16)]+tY+oz[xg-(7)]+RS)%4294967296 
end
local nk,oh,nX,Ft,Lk,z8,ZN,Ir=Jr,yg,o2,xr,NQ,EJ,z2,kV for Tb=(0),(63)do
local ia=bit32 .bxor(bit32 .rrotate(Lk,(6)),bit32 .rrotate(Lk,(11)),bit32 .rrotate(Lk,(25)))
local ST=bit32 .bxor(bit32 .band(Lk,z8),bit32 .band(bit32 .bnot(Lk),ZN))
local d9=(Ir+ia+ST+t1[Tb+(1)]+oz[Tb])%4294967296 
local Gh=bit32 .bxor(bit32 .rrotate(nk,(2)),bit32 .rrotate(nk,(13)),bit32 .rrotate(nk,(22)))
local EB=bit32 .bxor(bit32 .band(nk,oh),bit32 .band(nk,nX),bit32 .band(oh,nX))
local kg=(Gh+EB)%4294967296 Ir=ZN ZN=z8 z8=Lk Lk=(Ft+d9)%4294967296 Ft=nX nX=oh oh=nk nk=(d9+kg)%4294967296 
end
 Jr=(Jr+nk)%4294967296 yg=(yg+oh)%4294967296 o2=(o2+nX)%4294967296 xr=(xr+Ft)%4294967296 NQ=(NQ+Lk)%4294967296 EJ=(EJ+z8)%4294967296 z2=(z2+ZN)%4294967296 kV=(kV+Ir)%4294967296 
end
 return string.pack((">I4I4I4I4I4I4I4I4"),Jr,yg,o2,xr,NQ,EJ,z2,kV)
end
local 
function u6(TD)return(string.gsub(TD,("."),
function(qY)return string.format(("%02x"),string.byte(qY))
end
))
end
local 
function xL(E5,Nx)
local so=#E5 
local w7=table.create(so)for Fd=(1),so do
 if Fd%(4096)==(0)then
 lh()
end
 w7[Fd]=string.char(bit32 .bxor(string.byte(E5,Fd),string.byte(Nx,Fd)))
end
 return table.concat(w7)
end
local ZJ=string.rep(("6"),(64))
local uM=string.rep(("\\"),(64))
local 
function oc(QB,A8)if#QB>(64)then
 QB=eZ(QB)
end
local uH=QB..string.rep(string.char((0)),(64)-#QB)
local wu=eZ(xL(uH,ZJ)..A8)return u6(eZ(xL(uH,uM)..wu))
end
local 
function wj(GB,GL,Jp)
local Ur=math.ceil(Jp/(32))-(1)
local Tz={}for ev=(0),Ur do
 table.insert(Tz,eZ(GB..GL..ev))
end
 return string.sub(table.concat(Tz),(1),Jp)
end
local 
function vz(qa)
local p3=kQ:GenerateGUID(false)..tostring(th.UserId)..tostring(game.JobId)..tostring(os.clock())return string.sub(u6(eZ(p3)),(1),qa*(2))
end
local 
function Bk(X6,o3)
local Am=vz((12))
local NJ=u6(xL(o3,wj(X6,Am,#o3)))
local Eu=string.sub(oc(X6,Am..NJ),(1),(32))return Am..Eu..NJ 
end
local 
function QP(vA,pz)if type(pz)~=("string")or#pz<(56)then
 return nil 
end
local Rs=string.sub(pz,(1),(24))
local Jt=string.sub(pz,(25),(56))
local bE=string.sub(pz,(57))if string.sub(oc(vA,Rs..bE),(1),(32))~=Jt then
 return nil 
end
local Vy=string.gsub(bE,("%x%x"),
function(E1)return string.char(tonumber(E1,(16)))
end
)
local Qf,wv=pcall(kQ.JSONDecode,kQ,xL(Vy,wj(vA,Rs,#Vy)))if Qf then
 return wv 
end
 return nil 
end
local bV={Offset=(0),Seq=(0),Token=nil,SessionKey=nil,BadKey=nil,CallBusy=false,PostedAt=nil,LastPostTryAt=(0),Signed=nil,Error=nil,OfflineStreak=(0),Tried={},RecentJobs={},}
local fE={http=("Executor kh\195\180ng h\225\187\151 tr\225\187\163 HTTP request"),offline=("\196\144ang k\225\186\191t n\225\187\145i l\225\186\161i m\195\161y ch\225\187\167 API Full Moon..."),banned=("T\195\160i kho\225\186\163n \196\145ang b\225\187\139 t\225\186\161m kho\195\161 b\195\161o c\195\161o tr\195\170n Finder"),ip=("M\225\186\161ng \196\145ang gi\225\187\155i h\225\186\161n l\198\176\225\187\163t Finder, \196\145\225\187\163i v\195\160i gi\195\162y..."),slow=("Truy v\225\186\165n Finder nhanh, \196\145\225\187\163i h\225\187\147i nh\225\187\139p..."),cool=("Truy v\225\186\165n Finder nhanh, \196\145\225\187\163i h\225\187\147i nh\225\187\139p..."),poison=("\196\144ang \196\145\225\187\147ng b\225\187\153 x\195\161c th\225\187\177c phi\195\170n server v\225\187\155i Finder..."),job=("\196\144ang l\195\160m m\225\187\155i phi\195\170n server v\225\187\155i Finder..."),token=("\196\144ang c\225\186\165p l\225\186\161i phi\195\170n Finder..."),seq=("\196\144ang \196\145\225\187\147ng b\225\187\153 l\225\186\161i th\225\187\169 t\225\187\177 phi\195\170n Finder..."),hash=("\196\144ang \196\145\225\187\147ng b\225\187\153 l\225\186\161i ch\225\187\175 k\195\189 phi\195\170n Finder..."),clock=("\196\144ang \196\145\225\187\147ng b\225\187\153 th\225\187\157i gian v\225\187\155i Finder..."),}
local hz=nil 
local CZ=false 
local 
function xZ()if type(hz)==("function")then
 return hz 
end
local KU=(type(request)==("function")and request)or(type(http_request)==("function")and http_request)or(type(syn)==("table")and type(syn.request)==("function")and syn.request)or fo()if type(KU)~=("function")then
 return nil 
end
 if not CZ then
 CZ=true if type(isfunctionhooked)==("function")then
local ZQ,U8=pcall(isfunctionhooked,KU)if ZQ and U8==true then
 if type(restorefunction)==("function")then
 pcall(restorefunction,KU)
end
 if type(clonefunction)==("function")then
local pF,Fc=pcall(clonefunction,KU)if pF and type(Fc)==("function")then
 hz=Fc return hz 
end
end
end
end
end
 hz=KU return hz 
end
local 
function Mq()
local Hy=Mo[aH]if type(Hy)==("string")and Hy~=("")then
 return Hy 
end
 return ("")
end
local 
function JA(XE,he,Ke)
local EY=xZ()if not EY then
 return nil,("http")
end
 he[ZG]=("BF1")he[("Content-Type")]=("text/plain")
local U6={Url=XE,Method=("POST"),Headers=he,Body=Ke,}
local jP,up=pcall(EY,U6)if not jP or type(up)~=("table")then
local Pt=fo()if type(Pt)==("function")and Pt~=EY then
 hz=Pt jP,up=pcall(Pt,U6)
end
end
 if not jP or type(up)~=("table")or type(up.Body)~=("string")or up.Body==("")then
 return nil,("offline")
end
local VJ,MI=pcall(kQ.JSONDecode,kQ,up.Body)if not VJ or type(MI)~=("table")then
 return nil,("offline")
end
 if MI.code==("clock")and tonumber(MI.t)then
 bV.Offset=tonumber(MI.t)-DateTime.now().UnixTimestamp 
end
 return MI,nil 
end
local 
function tu()
local kl=("")if type(gethwid)==("function")then
local LK,rv=pcall(gethwid)if LK and rv~=nil then
 kl=tostring(rv)
end
end
local w2=Mq()
local ey=(w2==bV.BadKey)and ("")or w2 
local Ox,mT=nil,nil for Jh=(1),(2)do
local qK=tostring(DateTime.now().UnixTimestamp+bV.Offset)
local Gu=Bk(fK,kQ:JSONEncode({u=tostring(th.UserId),p=tostring(game.PlaceId),j=game.JobId,n=vz((16)),k=ey,h=kl,}))Ox,mT=JA(QD..("/BF/Servers/Session"),{[jz]=qK,[SF]=oc(fK,("S|")..qK..("|")..Gu),},Gu)if not Ox then
 return nil,mT or ("offline")
end
 if Ox.code~=("clock")then
 break 
end
 if Jh==(1)then
 task.wait()
end
end
 if not Ox then
 return nil,mT or ("offline")
end
 if Ox.code==("key")and ey~=("")then
 bV.BadKey=ey return tu()
end
 if Ox.ok then
local wV=QP(fK,Ox.d)if type(wV)==("table")and type(wV.token)==("string")and type(wV.key)==("string")then
 bV.Token=wV.token bV.SessionKey=wV.key bV.Seq=(0)bV.PostedAt=nil return true,nil 
end
 return nil,("offline")
end
 return nil,tostring(Ox.code or ("offline"))
end
local 
function qr(O3,pw,AR,vx)if not bV.Token or not bV.SessionKey then
local IR,qH,F3=pcall(tu)if not IR then
 bV.Error=("offline")return nil,("offline")
end
 if not qH then
 bV.Error=tostring(F3 or ("offline"))return nil,bV.Error 
end
end
 bV.Seq=bV.Seq+(1)
local FG=bV.Token 
local Ah=bV.SessionKey 
local oK=bV.Seq 
local Ux=pw and Bk(Ah,kQ:JSONEncode(pw))or ("")
local Ve=tostring(DateTime.now().UnixTimestamp+bV.Offset)
local Rp=table.concat({("POST"),O3,Ve,tostring(oK),tostring(AR or ("")),u6(eZ(Ux)),},("|"))
local Ay=oc(Ah,Rp)
local Xr=QD..O3 ..("?token=")..FG..("&hash=")..Ay..(AR and(("&server=")..tostring(AR))or (""))
local Nl,Lc=JA(Xr,{[jz]=Ve,[AM]=tostring(oK)},Ux)if not Nl then
 bV.Error=tostring(Lc or ("offline"))return nil,bV.Error 
end
local tv=(Nl.code==("token")or Nl.code==("seq")or Nl.code==("hash"))if tv and bV.Token==FG then
 bV.Token=nil 
end
 if(not Nl.ok)and(not vx)and(tv or Nl.code==("clock"))then
 return qr(O3,pw,AR,true)
end
 if Nl.ok then
 bV.Error=nil return QP(Ah,Nl.d)or{},nil 
end
 if Nl.code~=("gone")and Nl.code~=("premium")then
 bV.Error=tostring(Nl.code or ("offline"))
end
 return nil,tostring(Nl.code or ("offline"))
end
local 
function sK(La,Iw,ut)
local VC=os.clock()while bV.CallBusy and(os.clock()-VC<15.0)do
 task.wait(0.05)
end
 bV.CallBusy=true 
local xJ,IL,hI=pcall(qr,La,Iw,ut,false)bV.CallBusy=false if not xJ then
 bV.Error=("offline")return nil,("offline")
end
 return IL,hI 
end
local 
function EZ()
local yM=tonumber(string.match(tostring(workspace:GetAttribute(("MAP"))),("%d")))if yM then
 return yM 
end
local jv=_g()if jv==("Sea1")then
 return (1)
elseif jv==("Sea2")then
 return (2)
elseif jv==("Sea3")then
 return (3)
end
 return (0)
end
local q2={{Api=("Cake Prince"),Names={[("Cake Prince")]=true}},{Api=("rip_indra"),Names={[("rip_indra")]=true,[("rip_indra True Form")]=true}},{Api=("Dough King"),Names={[("Dough King")]=true}},{Api=("Cursed Captain"),Names={[("Cursed Captain")]=true}},{Api=("Soul Reaper"),Names={[("Soul Reaper")]=true}},{Api=("Darkbeard"),Names={[("Darkbeard")]=true}},{Api=("Tyrant"),Names={[("Tyrant of the Skies")]=true}},{Api=("Elite Hunter"),Names={[("Urban")]=true,[("Deandre")]=true,[("Diablo")]=true}},}
local XS={MysticIsland=("Mirage Island"),KitsuneIsland=("Kitsune Island"),PrehistoricIsland=("Prehistoric"),}
local lo=Vector3 .new(-(5541),(314),-(2961))
local 
function f6(Aw)for G1,VG in ipairs({workspace:FindFirstChild(("Enemies")),zs})do
 if VG then
 for _8,z1 in ipairs(VG:GetChildren())do
 if Aw[z1 .Name]and rq(z1)then
 return true 
end
end
end
end
 return false 
end
local 
function mW()for f8,SJ in ipairs({workspace:FindFirstChild(("Enemies")),zs})do
 if SJ then
 for Fx,f3 in ipairs(SJ:GetChildren())do
local Rh,Hv,nn=rq(f3)if Rh and nn and(nn.Position-lo).Magnitude<(1000)then
 return true 
end
end
end
end
 return false 
end
local 
function zw()
local CC={}for gu,lm in ipairs(workspace:GetChildren())do
 if string.match(lm.Name,("Fruit%s*$"))then
local jK=lm:IsA(("Tool"))or(lm:IsA(("Model"))and lm:FindFirstChildOfClass(("Humanoid"))==nil)
local pY=jK and lm:FindFirstChild(("Handle"))if pY and pY:IsA(("BasePart"))then
local en=string.match(lm.Name,("^(.-)%s*Fruit%s*$"))or ("")
local DG=lm:GetAttribute(("OriginalName"))if type(DG)==("string")and DG~=("")then
local Bp=string.match(DG,(":%s*(.+)$"))if Bp then
 en=Bp 
else
local kn=string.sub(DG,(1),math.floor(#DG/(2)))if DG==(kn..("-")..kn)then
 en=kn 
else
 en=string.match(DG,("^(.-)%-"))or DG 
end
end
end
 table.insert(CC,(en~=("")and en)or ("Fruit"))
end
end
end
 return CC 
end
local 
function vm()
local gR={}
local Ia=EZ()
local 
function vR(jf,hu)table.insert(gR,{n=jf,s=hu or ("Alive"),z=Ia,})
end
 for GA,pk in ipairs(q2)do
 if f6(pk.Names)then
 vR(pk.Api,("Alive"))
end
end
local V8=workspace:FindFirstChild(("Map"))if V8 then
 for iS,ga in pairs(XS)do
 if V8:FindFirstChild(iS)then
 vR(ga,("Alive"))
end
end
end
local UJ=WF:FindFirstChildOfClass(("Sky"))if UJ then
local lS=tostring(UJ.MoonTextureId)
local k_=WF.ClockTime if string.find(lS,("9709149431"),(1),true)and(k_>=(18)or k_<(5))then
 vR(("Full Moon"),("Alive"))
end
 if string.find(lS,("9709149052"),(1),true)then
 vR(("Near Full Moon"),("Alive"))
end
end
 if Ia==(3)and mW()then
 vR(("Pirate Raid"),("Alive"))
end
local h0=zw()if#h0>(0)then
local Jm=string.sub(string.gsub(table.concat(h0,(", ")),("[^%w ',&%.%-]"),("")),(1),(60))vR(("Fruit"),(Jm~=("")and Jm)or ("Alive"))
end
 return gR 
end
local 
function Mi(pK)
local bQ={}for kO,c6 in ipairs(pK)do
 table.insert(bQ,tostring(c6 .n)..("=")..tostring(c6 .s))
end
 table.sort(bQ)return table.concat(bQ,(","))
end
local 
function Qd(Ag,r7)if game.JobId==("")or VD()or not b8(game.JobId)then
 return false 
end
local zk=os.clock()
local bn=r7 and 3.5 or 12.0 if bV.PostedAt and(zk-bV.LastPostTryAt)<bn then
 return true 
end
 bV.LastPostTryAt=zk Ag=Ag or vm()
local wX=sK(("/BF/Servers"),{j=game.JobId,pl=#C3:GetPlayers(),mx=C3 .MaxPlayers,b=Ag,})if wX then
 bV.PostedAt=os.clock()bV.Signed=Mi(Ag)return true 
end
 return false 
end
 task.spawn(
function()task.wait(12.0)while fg()do
 if not VD()and b8(game.JobId)and not bV.CallBusy then
local Gs,Bl=pcall(vm)if Gs and type(Bl)==("table")then
local aI=Mi(Bl)
local uv=bV.PostedAt and(os.clock()-bV.PostedAt)or (999)if(aI~=bV.Signed and uv>=(15))or uv>=(30)then
 pcall(Qd,Bl,false)
end
end
end
 task.wait((8))
end
end
)
local 
function ak(fs)if type(fs)~=("table")or type(fs.list)~=("table")then
 return false 
end
 for c1,Lq in ipairs(fs.list)do
 if type(Lq)==("table")and Lq.st==nil then
 return true 
end
end
 return false 
end
local 
function kW(Vt,PG,tR,WS)if type(Vt)~=("table")or type(Vt.s)~=("string")or type(Vt.b)~=("string")then
 return nil 
end
 if string.lower(Vt.b)~=string.lower(PG)then
 return nil 
end
local ik=tonumber(Vt.z)or (0)if tR~=(0)and ik~=(0)and ik~=tR then
 return nil 
end
local MZ=tonumber(Vt.age)or (0)
local gX=tonumber(Vt.ls)or (0)
local VU=tonumber(Vt.pl)or (0)
local l7=math.max((1),tonumber(Vt.mx)or (12))return{Ref=Vt.s,Api=PG,Age=MZ,Seen=gX,Players=VU,Max=l7,Sea=ik,First=(tonumber(WS)or (0))-MZ,ListedAt=os.clock(),}
end
local 
function Kv(Ka)
local lC=VD()if not lC then
 if(not bV.Token)or(not bV.PostedAt)or((os.clock()-bV.PostedAt)>(35))then
 Qd(nil,true)
end
end
local na,Qq=sK(("/BF/Servers/List"),{q={Ka}})if ak(na)then
 if lC then
 return nil,("vip_poison")
end
 Qd(nil,true)na,Qq=sK(("/BF/Servers/List"),{q={Ka}})if ak(na)then
 return nil,("poison")
end
end
 if not na then
 if lC and(Qq==("poison")or Qq==("job"))then
 return nil,("vip_poison")
end
 return nil,Qq 
end
local Nc={}
local UW={}
local JY=EZ()
local tF=tonumber(na.at)or (0)for bB,N1 in ipairs(type(na.list)==("table")and na.list or{})do
local kB=kW(N1,Ka,JY,tF)if kB and not UW[kB.Ref]then
 UW[kB.Ref]=true table.insert(Nc,kB)
end
end
 table.sort(Nc,
function(Oy,FK)
local jY=Oy.Players>=Oy.Max 
local Rl=FK.Players>=FK.Max if jY==Rl then
 return Oy.Age<FK.Age 
end
 return Rl 
end
)return Nc,nil 
end
local 
function dW(oR)
local rb=Kv(oR.Api)if type(rb)~=("table")then
 return nil 
end
 for Ic,aB in ipairs(rb)do
 if math.abs((tonumber(aB.First)or (0))-(tonumber(oR.First)or (0)))<=(3)then
 return aB 
end
end
 return nil 
end
local 
function W3(aJ,yJ)if type(aJ)~=("table")or type(aJ.Ref)~=("string")then
 return nil,("gone")
end
local PT=aJ.Ref if aJ.ListedAt and((os.clock()-aJ.ListedAt)>(100))then
local t2=dW(aJ)if not t2 then
 return nil,("gone")
end
 PT=t2 .Ref 
end
local Tx={s=PT,u=tostring(th.UserId),pn=th.DisplayName,}
local dq,Cd=sK(("/BF/Servers/Join"),Tx,PT)if dq and type(dq.j)==("string")and dq.j~=("")then
 return dq.j,Cd 
end
 if Cd==("premium")then
 if yJ==false then
 return nil,("new_wait")
end
local zZ=math.clamp((11)-(tonumber(aJ.Age)or (0)),(2),(11))for QO=(1),zZ do
 if not fg()then
 break 
end
 task.wait((1))dq,Cd=sK(("/BF/Servers/Join"),Tx,PT)if dq and type(dq.j)==("string")and dq.j~=("")then
 return dq.j,Cd 
end
 if Cd~=("premium")then
 break 
end
end
end
 return(dq and type(dq.j)==("string")and dq.j~=("")and dq.j)or nil,Cd 
end
local 
function Nv(Pj,aZ)if type(Pj)~=("table")then
 return false 
end
 if Pj.Max~=(12)or Pj.Players>=Pj.Max or Pj.Players>aZ then
 return false 
end
local bH=os.clock()for Dq,Ny in ipairs(bV.Tried)do
 if Ny.Api==Pj.Api and math.abs((tonumber(Ny.First)or (0))-(tonumber(Pj.First)or (0)))<=(3)and bH<(tonumber(Ny.Until)or (0))then
 return false 
end
end
 return true 
end
local 
function nG(ja,id)if#bV.Tried>(150)then
 table.clear(bV.Tried)
end
 table.insert(bV.Tried,{Api=ja.Api,First=ja.First,Until=os.clock()+(id or (300)),})
end
local 
function ft(B_,Eq,Lu,SB)
local vp,Y5=Kv(B_)if Y5==("vip_poison")then
 return ("escape_vip"),Y5 
end
 if not vp then
 if Y5==("http")then
 return ("fallback_public"),Y5 
end
 if Y5==("offline")then
 bV.OfflineStreak=bV.OfflineStreak+(1)if bV.OfflineStreak>=(2)then
 bV.Token=nil 
end
end
 return ("wait_finder"),Y5 or ("offline")
end
 bV.OfflineStreak=(0)
local tW={}
local KZ={}for UF,LN in ipairs(vp)do
 if Nv(LN,Eq)then
 if(tonumber(LN.Age)or (0))>=(10)then
 table.insert(tW,LN)
else
 table.insert(KZ,LN)
end
end
end
local 
function WD(ds,Rf)
local fT=tonumber(ds.Seen)or (0)
local Vd=tonumber(Rf.Seen)or (0)
local A0=(fT<=(90))and (0)or((fT<=(210))and (1)or (2))
local TY=(Vd<=(90))and (0)or((Vd<=(210))and (1)or (2))if A0~=TY then
 return A0<TY 
end
local RV=((tonumber(ds.Players)or (12))<=math.min(Eq,(8)))and (0)or (1)
local Sg=((tonumber(Rf.Players)or (12))<=math.min(Eq,(8)))and (0)or (1)if RV~=Sg then
 return RV<Sg 
end
 return(tonumber(ds.Age)or (0))<(tonumber(Rf.Age)or (0))
end
 table.sort(tW,WD)table.sort(KZ,WD)
local 
function kN(H1,ek,kd)for HI=(1),math.min(#H1,ek)do
 if not fg()or game.JobId~=SB then
 return true 
end
local PF=H1[HI]if kd and(tonumber(PF.Age)or (0))<(10)then
local r2=math.clamp((10)-(tonumber(PF.Age)or (0)),(1),(10))Le(VL(string.format(("API %s: Server m\225\187\155i (<10s), \196\145\225\187\163i %ds t\225\187\177 \196\145\225\187\153ng v\195\160o (%d/12 ng\198\176\225\187\157i)..."),B_,r2,PF.Players),string.format(("Finder %s: Fresh server (<10s), waiting %ds (%d/12)..."),B_,r2,PF.Players)))
end
local qz,b_=W3(PF,kd)
local YJ=type(qz)==("string")and string.lower(qz)or ("")
local zl=(YJ~=(""))and bV.RecentJobs[YJ]or nil if qz and b8(qz)and YJ~=string.lower(SB)and not(zl and(os.clock()-zl<(300)))then
 while fg()and k3()do
 task.wait(0.25)
end
 if not fg()or game.JobId~=SB then
 return true 
end
 Le(VL(string.format(("API %s: \196\144ang v\195\160o server %s | b\195\161o %ds tr\198\176\225\187\155c | %d/%d ng\198\176\225\187\157i..."),B_,string.sub(qz,(1),(8)),tonumber(PF.Seen)or (0),PF.Players,PF.Max),string.format(("Finder %s: Joining %s | seen %ds ago | %d/%d players..."),B_,string.sub(qz,(1),(8)),tonumber(PF.Seen)or (0),PF.Players,PF.Max)))bV.RecentJobs[YJ]=os.clock()Qy(O0,{jobId=qz,api=B_,at=os.time(),})if Lu(qz,game.PlaceId)then
 return true 
end
 Qy(O0,{jobId=(""),api=(""),at=(0)})nG(PF,(300))
elseif b_==("gone")or b_==("same")or b_==("joined")or YJ==string.lower(SB)then
 nG(PF,(300))
end
end
 return false 
end
 if kN(tW,(8),false)then
 return ("hopped"),nil 
end
 if kN(KZ,(4),true)then
 return ("hopped"),nil 
end
 return ("empty_match"),tostring(#vp)
end
 Dy=
function(Ht,pG,XU,DY)
local Op=math.min(tonumber(pG)or vE,vE)
local sE=math.min(Op,(9))
local nJ=(XU==true)
local no=(type(DY)==("string")and DY~=(""))and DY or(nJ and ("Full Moon")or nil)if no then
 Le(VL(("API Finder: \196\144ang t\195\172m & hop \196\145\195\186ng Server ")..no..(" (\226\137\16410 ng\198\176\225\187\157i)..."),("Finder API: Searching & hopping ")..no..(" server (<=10)...")))
else
 Le(VL(("\196\144ang \196\145\225\187\149i sang Server th\198\176\225\187\157ng \226\137\16410 ng\198\176\225\187\157i: "),("Hopping to regular server (<=10): "))..tostring(Ht or ("")))
end
 V5(("HOPPING"),false)
local VM=game.JobId 
local 
function _P(oX,PE)if not fg()or game.JobId~=VM then
 return true 
end
 if type(Mo.__LootoraClearTpLock)==("function")and not k3()then
 kU()
end
local T0=os.clock()if not _0(oX,PE or game.PlaceId,false)then
 return false 
end
local o7=(0)while fg()and game.JobId==VM and(o7<4.5 or k3())and o7<13.0 do
 if(tonumber(Mo.__LootoraLastTpFailAt)or (0))>T0 then
 break 
end
 task.wait(0.25)o7=o7+0.25 
end
 return game.JobId~=VM 
end
 if no and _g()==("Sea3")then
local cL=(no==("Full Moon"))and(not VD())and k6()for D3=(1),(3)do
 if not fg()or game.JobId~=VM then
 return 
end
 if D3>(1)and not VD()and#C3:GetPlayers()<=Wf then
 if no==("Full Moon")and not cL and k6()then
 return 
elseif no==("Mirage Island")and Zc(workspace,("Map"),("MysticIsland"))~=nil then
 return 
end
end
 if no==("Full Moon")then
local fi=oJ()if fi and fi.isVipServer~=true and not BY[fi.jobId]then
 Qy(O0,{jobId=fi.jobId,api=("Full Moon"),at=os.time(),})if _P(fi.jobId,tonumber(fi.placeId)or game.PlaceId)then
 return 
end
 Qy(O0,{jobId=(""),api=(""),at=(0)})
end
end
local O9,qn=ft(no,Op,_P,VM)if O9==("hopped")or not fg()or game.JobId~=VM then
 return 
elseif O9==("escape_vip")then
 Le(VL(("\196\144ang \225\187\159 Server VIP: chuy\225\187\131n sang Server th\198\176\225\187\157ng \196\145\225\187\131 l\225\186\165y API ")..no..(" ch\195\173nh x\195\161c..."),("In VIP server: moving to regular public server to authenticate Finder API...")))nJ=false break 
elseif O9==("fallback_public")then
 break 
else
local W1=5.5 if O9==("empty_match")then
local zB=tonumber(qn)or (0)if zB>(0)then
 Le(VL(string.format(("API %s: \196\144ang c\195\179 %d server (\196\145\225\187\129u >%d ng\198\176\225\187\157i ho\225\186\183c v\225\187\171a th\225\187\173), \196\145\225\187\163i 5s qu\195\169t l\225\186\161i..."),no,zB,Op),string.format(("Finder %s: %d listed servers full/tried, retrying in 5s..."),no,zB)))
else
 Le(VL(string.format(("API %s: Ch\198\176a c\195\179 server %s ph\195\185 h\225\187\163p, \196\145ang \196\145\225\187\163i Finder qu\195\169t m\225\187\155i..."),no,no),string.format(("Finder %s: Waiting for matching %s server..."),no,no)))
end
else
local cn=tostring(qn or ("offline"))if cn==("poison")or cn==("job")then
 pcall(Qd,nil,true)W1=5.5 
elseif cn==("slow")or cn==("cool")then
 W1=10.0 
end
local YQ=fE[cn]or(("Finder (")..cn..("), \196\145ang th\225\187\173 l\225\186\161i..."))Le(VL(("API ")..no..(": ")..YQ,("Finder ")..no..(": ")..cn..(", retrying...")))
end
 task.wait(W1)
end
end
 if no and not VD()and bV.Error~=("http")then
 return 
end
end
 for Eo=(1),(2)do
 if not fg()or game.JobId~=VM then
 return 
end
local XM=_i(Op,nJ)table.sort(XM,
function(vc,bp)
local ta=(vc.fromBrowser==true)and (0)or (1)
local PI=(bp.fromBrowser==true)and (0)or (1)if ta~=PI then
 return ta<PI 
end
 if nJ then
local v5=(vc.players>=(5)and vc.players<=sE)and (0)or((vc.players>=(3)and vc.players<=sE)and (1)or (2))
local UU=(bp.players>=(5)and bp.players<=sE)and (0)or((bp.players>=(3)and bp.players<=sE)and (1)or (2))if v5~=UU then
 return v5<UU 
end
 return(vc.rand or (0))<(bp.rand or (0))
end
local Hd=(vc.players>=(2)and vc.players<=math.min(Op,(7)))and (0)or (1)
local c_=(bp.players>=(2)and bp.players<=math.min(Op,(7)))and (0)or (1)if Hd~=c_ then
 return Hd<c_ 
end
 return vc.players<bp.players 
end
)
local MW={}for XD,o4 in ipairs(XM)do
 if o4 .players<=Op and not BY[o4 .jobId]then
 table.insert(MW,o4)if#MW>=(8)then
 break 
end
end
end
 if#MW==(0)and#XM>(0)then
 table.clear(BY)BY[VM]=os.time()Qy(q4,BY)for Us,W2 in ipairs(XM)do
 if W2 .players<=Op and W2 .jobId~=VM then
 table.insert(MW,W2)if#MW>=(6)then
 break 
end
end
end
end
 for k8,rs in ipairs(MW)do
 if not fg()or game.JobId~=VM then
 return 
end
 while fg()and k3()do
 task.wait(0.25)
end
 if not fg()or game.JobId~=VM then
 return 
end
 Le(VL(string.format(("\196\144ang \196\145\225\187\149i sang Server th\198\176\225\187\157ng (%d/12 ng\198\176\225\187\157i, th\225\187\173 #%d)..."),rs.players,k8),string.format(("Hopping to regular server (%d/12 players, try #%d)..."),rs.players,k8)))if _P(rs.jobId,game.PlaceId)then
 return 
end
end
 if Eo==(1)and fg()and game.JobId==VM then
 table.clear(BY)BY[VM]=os.time()Qy(q4,BY)task.wait(0.8)
end
end
 task.wait(1.5)
end
end
local xp=false 
local Bn,cD do
local Oh={("Halloween26Gacha"),("ZiolesGacha")}
local el=setmetatable({},{__mode=("k")})
local tq=false 
local 
function pI(WV)if not WV or not WV:IsA(("Tool"))then
 return false 
end
 if WV:FindFirstChild(("EatRemote"),true)~=nil then
 return true 
end
 if WV.ToolTip==("Blox Fruit")or WV:GetAttribute(("WeaponType"))==("Blox Fruit")then
 return false 
end
 return string.match(WV.Name,("%sFruit$"))~=nil 
end
 Bn=
function()
local X7={}for aX,sx in ipairs({th.Character,th:FindFirstChildOfClass(("Backpack"))})do
 if sx then
 for BQ,ZP in ipairs(sx:GetChildren())do
 if pI(ZP)then
 table.insert(X7,ZP)
end
end
end
end
 return X7 
end
local 
function jW(xh)if not xh or not xh.Parent or el[xh]or xp then
 return false 
end
local Ys=xh:GetAttribute(("OriginalName"))if type(Ys)~=("string")or Ys==("")then
local hD=os.clock()while(type(Ys)~=("string")or Ys==(""))and os.clock()-hD<0.4 do
 task.wait(0.1)Ys=xh:GetAttribute(("OriginalName"))
end
end
 if type(Ys)~=("string")or Ys==("")then
local fN=(xh.Name:gsub(("%s*Fruit%s*$"),("")))if fN~=("")then
 Ys=fN..("-")..fN 
end
end
 if type(Ys)==("string")and Ys~=("")then
local AA=Te(("StoreFruit"),Ys,xh)if AA==true then
 n1 .At=(0)return true 
else
 el[xh]=true 
end
end
 return false 
end
local 
function Pk()
local Do=zs:FindFirstChild(("Controllers"))
local Dz=Do and Do:FindFirstChild(("UI"))
local HJ=Dz and Dz:FindFirstChild(("Spinner"))
local Yr=HJ and HJ:FindFirstChild(("SpinnerUtil"))
local G2=MT(HJ)
local Bi=MT(Yr)if type(G2)~=("table")or type(G2 .IsOpen)~=("function")then
 task.wait(1.2)return 
end
local pn=os.clock()while not G2:IsOpen()and os.clock()-pn<(8)do
 task.wait(0.2)
end
 if G2:IsOpen()then
local nx=os.clock()while G2:IsOpen()and os.clock()-nx<(45)do
local io,f2=pcall(
function()return Bi.Window.Navigation.Frame:FindFirstChild(("CloseButton"))
end
)if io and f2 and f2 .Visible then
 break 
end
 task.wait(0.2)
end
 if G2:IsOpen()and type(G2 .Close)==("function")then
 pcall(G2 .Close,G2)
end
end
end
local 
function oP(fV)fV=math.max((0),math.floor(tonumber(fV)or (0)))
local jN=math.floor(fV/(3600))
local xV=math.floor((fV%(3600))/(60))
local wP=fV%(60)if jN>(0)then
 return string.format(("%dh %02dm %02ds"),jN,xV,wP)
elseif xV>(0)then
 return string.format(("%dm %02ds"),xV,wP)
end
 return string.format(("%ds"),wP)
end
 cD=
function(c0)if tq then
 return (10)
end
 tq=true 
local gg=(60)
local C8,pT=pcall(
function()
local uD={}for Hx,YM in ipairs(Bn())do
 uD[YM]=true 
end
local IT=Zc(zs,("Controllers"),("GachaClient"))
local a5=MT(IT)if type(a5)==("table")and type(a5 .PurchaseGachaAsync)==("function")then
local je=nil 
local Y8=false for O8,m7 in ipairs(Oh)do
local NU=false if type(a5 .CheckGachaAsync)==("function")then
local pv,mM=pcall(a5 .CheckGachaAsync,m7,("Blox Fruit Gacha"))if pv and type(mM)==("table")then
local OS=mM.Cooldown or{}
local wf=mM.Price or{}if OS.RequirementMet and wf.RequirementMet then
 NU=true 
elseif not OS.RequirementMet then
local d0=(type(OS.TimeEnds)==("number"))and math.max((0),math.floor(OS.TimeEnds-os.time()))or (60)gg=math.min(gg,math.clamp(d0,(10),(60)))if m7==("ZiolesGacha")or not je then
 je=VL(("\196\144ang h\225\187\147i chi\195\170u Random tr\195\161i (")..oP(d0)..(")"),("Random Fruit cooldown (")..oP(d0)..(")"))
end
elseif not wf.RequirementMet then
 gg=math.min(gg,(20))if m7==("ZiolesGacha")or not je then
local Y6=tostring(wf.Value or ("?"))
local ij=tostring(wf.DisplayName or ("Beli"))je=VL(("Ch\198\176a \196\145\225\187\167 ")..ij..(" \196\145\225\187\131 Random (")..Y6 ..(")"),("Not enough ")..ij..(" (")..Y6 ..(")"))
end
end
elseif c0 and m7==("ZiolesGacha")then
 NU=true 
end
else
 NU=true 
end
 if NU then
 if c0 then
 Le(VL(("\196\144ang quay Random Tr\195\161i \195\129c Qu\225\187\183..."),("Rolling Blox Fruit Gacha...")))
end
local kM,vv,He=pcall(a5 .PurchaseGachaAsync,m7)if kM and vv then
 Y8=true gg=(15)pcall(Pk)
local Gw={}for eR,Ar in ipairs(Bn())do
 if not uD[Ar]then
 table.insert(Gw,Ar.Name)if l3 .Fruit and l3 .Fruit.Store and not xp then
 jW(Ar)
end
end
end
local fh=(#Gw>(0))and table.concat(Gw,(", "))or VL(("Tr\195\161i m\225\187\155i"),("New Fruit"))Le(VL(("\196\144\195\163 Random \196\145\198\176\225\187\163c: ")..fh..("!"),("Rolled Fruit: ")..fh..("!")))break 
elseif c0 and m7==("ZiolesGacha")then
local cu=(type(He)==("table")and He.ErrorMessage)or tostring(He or ("Cooldown / Beli"))je=VL(("Kh\195\180ng th\225\187\131 Random l\195\186c n\195\160y: "),("Gacha refused: "))..tostring(cu)
end
end
end
 if not Y8 and c0 and je then
 Le(je)
end
else
local jp=Te(("Cousin"),("Buy"))
local mF={}for Sy,M5 in ipairs(Bn())do
 if not uD[M5]then
 table.insert(mF,M5 .Name)if l3 .Fruit and l3 .Fruit.Store and not xp then
 jW(M5)
end
end
end
 if#mF>(0)then
 Le(VL(("\196\144\195\163 Random \196\145\198\176\225\187\163c: ")..table.concat(mF,(", "))..("!"),("Rolled: ")..table.concat(mF,(", "))..("!")))
elseif c0 then
 Le(VL(("K\225\186\191t qu\225\186\163 Random: ")..tostring(jp or ("\196\144ang h\225\187\147i chi\195\170u / Thi\225\186\191u Beli")),("Random result: ")..tostring(jp or ("Cooldown"))))
end
end
end
)if not C8 and c0 then
 Le(VL(("L\225\187\151i Random tr\195\161i: "),("Gacha error: "))..tostring(pT))
end
 tq=false return gg 
end
 task.spawn(
function()
local IN=(0)while fg()do
 if type(l3 .Fruit)==("table")then
 if l3 .Fruit.Random and os.clock()>=IN then
local BU=cD(false)IN=os.clock()+(tonumber(BU)or (30))
end
 if l3 .Fruit.Store and not xp then
 for _4,f9 in ipairs(Bn())do
 jW(f9)
end
end
end
 task.wait((2))
end
end
)
end
local Tp={Human=Vector3 .new(29236.645,14890.664,-206.42139),Mink=Vector3 .new(29021.082,14890.664,-379.87592),Fishman=Vector3 .new(28224.113,14890.664,-211.6206),Skypiea=Vector3 .new(28968.242,14919.313,234.31606),Cyborg=Vector3 .new(28492.775,14895.664,-422.77484),Ghoul=Vector3 .new(28673.205,14890.365,454.80374),}
local Q4={Human=Vector3 .new(10044.15,10019.37,89.04),Ghoul=Vector3 .new(-11693.02,10011.22,85.4),}
local C0=Vector3 .new(28700.875,14889.656,-154.111)
local lR=Vector3 .new(25029.346,-4.25,12478.964)
local Pe=Vector3 .new((28750),(14900),(0))
local wH=Vector3 .new(28575.182,14936.628,72.31637)
local jy=Vector3 .new(3032.78,2280.85,-7325.48)
local dK=Vector3 .new((3740),(0),-(8032))
local vN=Vector3 .new(-(1992),(125),-(73))
local PU=Vector3 .new(-2777.6,(73),-3571.4)
local Dp=Vector3 .new(-(355),(73),(295))
local pq={("Last Resort"),("Agility"),("Water Body"),("Heavenly Blood"),("Energy Core"),("Heightened Senses"),}
-- A local round belongs to one character in one job. Other players' notices
-- and Main's relay phase do not establish local trial participation.
local PvpPhase = {}
do
    local nextArenaStreamAt = 0

    local function clearFlags()
        kS.DoneAt, kS.PvpFightSignalAt = nil, nil
        kS.TrialStarted, kS.ResetDone = false, false
        kS.ResetTryAt, kS.ResetTryCount, kS.ResetTryChar = nil, 0, nil
    end

    local function freshRound(jobId, character, roundId)
        clearFlags()
        return {JobId = jobId, Character = character, SyncRoundId = roundId}
    end

    local function closeRound(state)
        state.Closed, state.Active, state.SeenTrial = true, false, false
        state.TrialAt, state.CompletedAt, state.FightAt, state.ReturnedTempleAt = nil, nil, nil, nil
        state.LastInsideAt, state.LastTimer, state.TimerEndedAt, state.LeftTempleAt = nil, false, nil, nil
        kS.DoneAt, kS.PvpFightSignalAt, kS.TrialStarted = nil, nil, false
    end

    local function recent(at, seconds)
        return type(at) == "number" and os.clock() >= at and os.clock() - at < seconds
    end

    local function leftArena(state, alive, inTemple, timer)
        state.Active = false
        if not alive then
            if state.EnteredAt then closeRound(state) end
            return
        end
        if not timer then
            state.LastTimer = false
            if state.EnteredAt then
                state.TimerEndedAt = state.TimerEndedAt or os.clock()
                if os.clock() - state.TimerEndedAt >= 2.0 then closeRound(state) end
            end
            return
        end
        state.TimerEndedAt = nil
        if not inTemple then
            if state.EnteredAt then
                state.LeftTempleAt = state.LeftTempleAt or os.clock()
                if os.clock() - state.LeftTempleAt >= 2.5 then closeRound(state) end
            end
            return
        end
        state.LeftTempleAt = nil
        if state.EnteredAt and not recent(state.TrialAt, 210) then
            state.ExitAt = state.ExitAt or os.clock()
            if os.clock() - state.ExitAt >= 3.0 then closeRound(state) end
        end
    end

    local function round()
        local state = kS.PvpRound
        if type(state) ~= "table" or state.JobId ~= game.JobId
            or state.Character ~= th.Character then
            state = freshRound(game.JobId, th.Character)
            kS.CountAt = 0
            kS.PvpRound = state
        end
        local firedAt = tonumber(kS.TrialSyncFiredAt)
        if kS.TrialSyncFiredJobId == game.JobId
            and kS.TrialSyncFiredCharacter == th.Character
            and type(kS.TrialSyncFiredRoundId) == "string"
            and firedAt and os.clock() >= firedAt and os.clock() - firedAt < 90
            and state.SyncRoundId ~= kS.TrialSyncFiredRoundId then
            state = freshRound(game.JobId, th.Character, kS.TrialSyncFiredRoundId)
            kS.PvpRound = state
        end
        return state
    end

    function PvpPhase.Inside(position, border)
        local center = (border and border:IsA("BasePart") and border.Position) or C0
        local dx = position.X - center.X
        local dy = position.Y - center.Y
        local dz = position.Z - center.Z
        local horizSq = dx * dx + dz * dz
        if horizSq > 168 * 168 and dy > 45 then
            return false
        end
        if border and border:IsA("BasePart") then
            local cf = border.CFrame
            local hs = border.Size * 0.5
            local rx, uy, lz = cf.RightVector, cf.UpVector, cf.LookVector
            local wx = math.abs(rx.X) * hs.X + math.abs(uy.X) * hs.Y + math.abs(lz.X) * hs.Z
            local wy = math.abs(rx.Y) * hs.X + math.abs(uy.Y) * hs.Y + math.abs(lz.Y) * hs.Z
            local wz = math.abs(rx.Z) * hs.X + math.abs(uy.Z) * hs.Y + math.abs(lz.Z) * hs.Z
            local horizR = math.clamp(math.max(wx, wz) + 12, 180, 215)
            local vertMax = math.max(wy + 18, 76)
            return horizSq <= horizR * horizR and dy >= -48 and dy <= vertMax
        end
        return horizSq <= 185 * 185 and dy >= -48 and dy <= 80
    end

    function PvpPhase.EnteredAt()
        local state = kS.PvpRound
        return (type(state) == "table" and state.Active and state.EnteredAt) or nil
    end

    function PvpPhase.Observe(inTrial, inTemple, timer, root, humanoid, border)
        local state = round()
        local alive = root ~= nil and humanoid ~= nil and humanoid.Health > 0
        if not alive then
            leftArena(state, false, inTemple, timer)
            return false
        end
        if not inTrial and timer and not inTemple then
            local fired = kS.TrialSyncFiredJobId == game.JobId
                and kS.TrialSyncFiredCharacter == th.Character
                and recent(kS.TrialSyncFiredAt, 75)
            inTrial = (state.InTrial and state.SeenTrial) or fired
        end
        if inTrial then
            if not state.InTrial then
                state.CompletedAt, state.FightAt, state.EnteredAt, state.ReturnedTempleAt = nil, nil, nil, nil
                state.ExitAt, state.TimerEndedAt, state.LeftTempleAt, state.Closed = nil, nil, nil, nil
                kS.DoneAt, kS.PvpFightSignalAt = nil, nil
            end
            state.InTrial, state.SeenTrial, state.Active = true, true, false
            state.TrialAt, state.LastTimer = os.clock(), false
            kS.TrialStarted = true
            return false
        end
        local wasInTrial = state.InTrial == true
        state.InTrial = false
        if wasInTrial and inTemple then
            if type(m1) == "function" then m1() end
            state.ReturnedTempleAt = state.ReturnedTempleAt or os.clock()
        end
        if state.SeenTrial and not state.Closed and not state.EnteredAt and inTemple and timer then
            state.ReturnedTempleAt = state.ReturnedTempleAt or os.clock()
        end
        if inTemple and timer and not border and os.clock() >= nextArenaStreamAt
            and type(th.RequestStreamAroundAsync) == "function" then
            nextArenaStreamAt = os.clock() + 1.1
            task.spawn(function()
                pcall(th.RequestStreamAroundAsync, th, C0, 1.5)
            end)
        end
        local inside = inTemple and PvpPhase.Inside(root.Position, border)
        state.LastTimer = timer == true
        if inside and timer then state.LastInsideAt = os.clock() end
        if not inside or not timer then
            leftArena(state, true, inTemple, timer)
            return false
        end
        if state.Closed then return false end
        state.ExitAt, state.TimerEndedAt, state.LeftTempleAt = nil, nil, nil
        local fight = recent(state.FightAt, 65)
        local participated = state.SeenTrial and recent(state.TrialAt, 210)
        local closed = border and border:IsA("BasePart") and border.Transparency < 0.98
        if not participated and MB == "HELP" and closed and timer and type(aC) == "function" then
            local mainPlr = aC()
            local mAlive, _, mRoot = rq(mainPlr and mainPlr.Character)
            if mAlive and mRoot and PvpPhase.Inside(mRoot.Position, border) then
                participated = true
                state.SeenTrial = true
                state.TrialAt = state.TrialAt or os.clock()
            end
        end
        if (participated or fight or state.Active) and (closed or fight) then
            if not state.Active and type(m1) == "function" then m1() end
            state.Active = true
            state.EnteredAt = state.EnteredAt or os.clock()
            state.CompletedAt = nil
            kS.DoneAt = nil
            return true
        end
        state.Active = false
        return false
    end

    function PvpPhase.Record(fight)
        local state = round()
        if state.Closed then return false end
        local participated = state.SeenTrial and recent(state.TrialAt, 210)
        local localFight = fight and state.LastTimer and recent(state.LastInsideAt, 4)
        if not participated and not localFight then return false end
        if state.EnteredAt and not fight then return false end
        if not state.SeenTrial then
            state.SeenTrial, state.TrialAt = true, os.clock()
        end
        if fight then
            state.FightAt = os.clock()
            kS.PvpFightSignalAt = state.FightAt
            kS.DoneAt = kS.DoneAt or state.FightAt
        else
            state.CompletedAt = os.clock()
            state.ReturnedTempleAt = state.ReturnedTempleAt or state.CompletedAt
            kS.DoneAt = state.CompletedAt
        end
        return true
    end

    function PvpPhase.Waiting()
        local state = round()
        if state.Closed or state.EnteredAt or state.SeenTrial ~= true then
            return false
        end
        if Tj() and DJ() and recent(state.TrialAt, 195) then
            return true
        end
        return recent(state.CompletedAt or state.ReturnedTempleAt, 145)
            or recent(state.FightAt, 65)
    end

    function PvpPhase.Clear()
        local state = round()
        local closed = freshRound(state.JobId, state.Character, state.SyncRoundId)
        closed.Closed = true
        kS.PvpRound = closed
    end
end

local eI={("Trial of the Machine"),("Trial of Speed"),("Trial of Strength"),("Trial of Water"),("Trial of the King"),("Trial of Carnage"),("Trial of Flames"),}task.spawn(
function()
local dJ=th:WaitForChild(("PlayerGui"),(20))
local Xb=dJ and dJ:WaitForChild(("Notifications"),(20))
local hn=Xb and Xb:WaitForChild(("NotificationStack"),(20))if not hn then
 return 
end
local DW=setmetatable({},{__mode=("k")})
local JK=setmetatable({},{__mode=("k")})
local 
function hq(rS)if not rS or not rS:IsA(("TextLabel"))or DW[rS]then
 return 
end
 DW[rS]=true 
local 
function D0()if not rS.Visible then
 return 
end
local Kq=(rS.Text:gsub(("<[^>]*>"),("")):gsub(("&lt;"),("<")):gsub(("&gt;"),(">")):gsub(("^%s+"),("")):gsub(("%s+$"),("")))if Kq==("")or JK[rS]==Kq then
 return 
end
 JK[rS]=Kq 
local ly=tonumber(Kq)
local WW=th.Character 
local Rt=WW and WW:FindFirstChild(("HumanoidRootPart"))
local kc=Rt~=nil and(Rt.Position-Pe).Magnitude<(1200)if(ly and ly>=(1)and ly<=(10)and math.floor(ly)==ly and kc)or Kq==("GO!")or string.find(Kq,("^<Trial of"))then
 kS.CountAt=os.clock()return 
end
local GK=string.lower(Kq)
local GF=foldVi(Kq)
 if GF==("fight!")or GF==("<fight!>")or string.find(GF,("chien dau"),(1),true)then
 if PvpPhase.Record(true) then m1() end return 
end
 if string.find(GF,("completed your trial"),(1),true)or string.find(GF,("all trials have been completed"),(1),true)or string.find(GF,("trial complete"),(1),true)or string.find(GF,("hoan thanh thu thach"),(1),true)or string.find(GF,("hoan thanh tat ca"),(1),true)or string.find(GF,("hoan tat thu thach"),(1),true)or string.find(GF,("vuot qua thu thach"),(1),true)then
 if PvpPhase.Record(false) then m1() end
elseif string.find(GK,("failed a trial"),(1),true)or string.find(GK,("th\225\186\165t b\225\186\161i th\225\187\173 th\195\161ch"),(1),true)then
 PvpPhase.Clear()kS.CountAt=(0)kS.FailAt=os.clock()m1()
elseif string.find(GK,("full moon ends"),(1),true)or string.find(GK,("tr\196\131ng tr\195\178n k\225\186\191t th\195\186c"),(1),true)then
 kS.MoonEndAt=os.clock()
elseif string.find(GK,("more training"),(1),true)or string.find(GK,("need to train"),(1),true)or string.find(GK,("training session"),(1),true)or string.find(GK,("luy\225\187\135n t\225\186\173p th\195\170m"),(1),true)then
 kS.DoorNeedTrainAt=os.clock()
elseif string.find(GK,("ancient clock"),(1),true)or string.find(GK,("place the gear"),(1),true)or string.find(GK,("\196\145\225\187\147ng h\225\187\147 c\225\187\149"),(1),true)then
 kS.DoorNeedClockAt=os.clock()
elseif string.find(GK,("pull the lever"),(1),true)or string.find(GK,("remain sealed"),(1),true)or string.find(GK,("c\225\186\167n g\225\186\161t"),(1),true)then
 kS.LeverPulled=false kS.LeverVerifiedJobId=("")
end
end
 YR(rS:GetPropertyChangedSignal(("Text")):Connect(D0))YR(rS:GetPropertyChangedSignal(("Visible")):Connect(
function()task.delay(0.08,D0)
end
))D0()
end
local 
function m0(GW)if not GW then
 return 
end
 if GW:IsA(("TextLabel"))then
 hq(GW)
end
 for ke,M_ in ipairs(GW:GetDescendants())do
 if M_:IsA(("TextLabel"))then
 hq(M_)
end
end
end
 for wL,iZ in ipairs(hn:GetChildren())do
 m0(iZ)
end
 YR(hn.ChildAdded:Connect(m0))YR(hn.DescendantAdded:Connect(
function(as)if as:IsA(("TextLabel"))then
 hq(as)
end
end
))
end
)
local M4,Rv,_N,__,N2,Go,de do
local um=o6(PY)or{}
local la={}
local W4=false Rv=
function(H0)
local PP=tostring(H0 or tb(("Race"))or (""))if PP==("")then
 return 
end
 if um[PP]~=true then
 um[PP]=true Qy(PY,um)
end
end
local v3FoldedNames={
 [("last resort")]=true,[("phuong ke cuoi cung")]=true,[("no luc cuoi cung")]=true,
 [("agility")]=true,[("nhanh nhen")]=true,[("linh hoat")]=true,
 [("water body")]=true,[("co the nuoc")]=true,[("thuy the")]=true,
 [("heavenly blood")]=true,[("dong mau thien than")]=true,[("mau thien than")]=true,
 [("energy core")]=true,[("loi nang luong")]=true,[("hat nhan nang luong")]=true,
 [("heightened senses")]=true,[("giac quan nhay ben")]=true,[("cam giac nhay ben")]=true,[("tang cuong giac quan")]=true,
}
local 
function T5()
local ym={th.Character,th:FindFirstChildOfClass(("Backpack")),th:FindFirstChild(("StarterGear")),}for g5,Z3 in ipairs(ym)do
 if Z3 then
  for _,tl in ipairs(Z3:GetChildren())do
   if tl:IsA(("Tool"))then
    if table.find(pq,tl.Name)or v3FoldedNames[foldVi(tl.Name)]then
     return true
    end
    local oa=tl:GetAttribute(("OriginalName"))
    if type(oa)==("string")and(table.find(pq,oa)or v3FoldedNames[foldVi(oa)])then
     return true
    end
   end
  end
 end
end
 return false 
end
local 
function Z0()
local qT=th.Character if qT and(qT:FindFirstChild(("RaceEnergy"))or qT:FindFirstChild(("RaceTransformed")))then
 return true 
end
 if Eb(("Awakening"))then
 return true 
end
local JF=th:FindFirstChild(("StarterGear"))if JF and JF:FindFirstChild(("Awakening"))then
 return true 
end
 if(tonumber(kS.CurrentTier)or (0))>=(1)or(tonumber(kS.RaceLevel)or (0))>=(1)or(tonumber(kS.GearCount)or (0))>=(1)then
 return true 
end
 return false 
end
 M4=
function()
local mG=tostring(tb(("Race"))or (""))if mG==("Draco")then
 return true 
end
 if mG~=("")and um[mG]==true then
 return true 
end
 if T5()or Z0()then
 Rv(mG)return true 
end
local zI=o6(PY)if type(zI)==("table")then
 for hh,d4 in pairs(zI)do
 if d4==true then
 um[hh]=true 
end
end
 if mG~=("")and um[mG]==true then
 return true 
end
end
 if not th.Team then
 BT(l3 .Team)
end
local n_=mG~=("")and mG or ("__pending")
local YS=la[n_]and 1.2 or 6.5 
local jc=os.clock()
local KN=false while fg()and(os.clock()-jc)<YS do
 if not th.Team then
 BT(l3 .Team)
end
 mG=tostring(tb(("Race"))or mG)if mG~=("")and um[mG]==true then
 return true 
end
 if T5()or Z0()then
 Rv(mG)return true 
end
 if not KN and th:FindFirstChild(("Data"))and zs:FindFirstChild(("Remotes"))then
 KN=true 
local aD=Te(("Wenlocktoad"),("1"))if aD==-(2)then
 Rv(mG)return true 
end
 if _g()==("Sea3")then
local IO=Te(("TempleClock"),("Check"))if type(IO)==("table")then
local U9=tonumber(IO.RaceLevel)or (0)
local gp=type(IO.RaceDetails)==("table")and IO.RaceDetails or{}if U9>=(1)or IO.HadPoint==true or((tonumber(gp.A)or (0))+(tonumber(gp.B)or (0)))>(0)then
 Rv(mG)return true 
end
end
end
end
 task.wait(0.35)
end
 if mG~=("")and xK()then
 la[mG]=true 
end
 return false 
end
 Go=
function()if W4 then
 return 
end
local NG=os.clock()
local xT=S1 ..("/finder_expect_")..tostring(th.Name)..(".json")
local qP=o6(xT)
local WU=type(qP)==("table")and tostring(qP.jobId or (""))~=("")and string.lower(tostring(qP.jobId))==string.lower(tostring(game.JobId))and qP.api==("Full Moon")and math.abs(os.time()-(tonumber(qP.at)or (0)))<(120)
local ic=WU and 8.5 or 5.5 while fg()and(os.clock()-NG)<ic do
local Wt=WF:FindFirstChildOfClass(("Sky"))
local dz=th:FindFirstChild(("Data"))~=nil 
local Uh=(th:GetAttribute(("LoadComplete"))==true)or((os.clock()-NG)>3.0)if Wt and tostring(Wt.MoonTextureId)~=("")and dz and Uh then
 if not WU then
 break 
end
local CL=string.find(tostring(Wt.MoonTextureId),("9709149431"),(1),true)~=nil or WF:GetAttribute(("MoonPhase"))==(5)
local pV=WF.ClockTime if CL and(pV>=17.0 or pV<4.65)then
 break 
end
end
 task.wait(0.3)
end
 if WU then
 Qy(xT,{jobId=(""),api=(""),at=(0)})
end
 W4=true 
end
 _N=
function()Go()
local Md=WF:FindFirstChildOfClass(("Sky"))if Md and string.find(tostring(Md.MoonTextureId),("9709149431"),(1),true)then
 return true 
end
 return WF:GetAttribute(("MoonPhase"))==(5)
end
 __=
function()Go()
local xG=WF:FindFirstChildOfClass(("Sky"))if xG and string.find(tostring(xG.MoonTextureId),("9709149052"),(1),true)then
 return true 
end
 return WF:GetAttribute(("MoonPhase"))==(4)
end
 N2=
function()Go()if kS.MoonEndAt and(os.clock()-kS.MoonEndAt<(180))then
 return false 
end
 if not _N()then
 return false 
end
local Tk=WF.ClockTime return(Tk>=17.0 or Tk<4.65)
end
 de=
function()
local wY=WF.ClockTime 
local AK=math.floor(wY)
local gV=math.floor((wY-AK)*(60))
local iM=_N()and ("Full Moon 5/5")or(__()and ("4/5")or ("Th\198\176\225\187\157ng"))return string.format(("%s %02d:%02d"),iM,AK,gV)
end
end
local 
function DJ()
local Pl=Zc(th,("PlayerGui"),("Main"),("TopHUDList"),("RaidTimer"))return Pl~=nil and Pl.Visible 
end
local 
function Tj()
local Zg,o_,Es=xK()return Es~=nil and(Es.Position-Pe).Magnitude<(1200)
end
local 
function zQ()
local sL,qZ,g4=xK()if not g4 then
 return false 
end
local pos=g4 .Position
 if(pos-lR).Magnitude<(2800)or(pos-Q4.Human).Magnitude<(1500)or(pos-Q4.Ghoul).Magnitude<(1500)then
 return true 
end
local rr=Zc(workspace,("_WorldOrigin"),("Locations"))if rr then
 for ZH,g1 in ipairs(rr:GetChildren())do
  if g1:IsA(("BasePart"))and table.find(eI,g1 .Name)then
   local v8=(g1 .Name==("Trial of Water"))and (2800)or (1500)if(g1 .Position-pos).Magnitude<v8 then
    return true 
   end
  end
 end
end
local mp=workspace:FindFirstChild(("Map"))if mp and(pos-Pe).Magnitude>=(1450)then
 for _,tName in ipairs({("CyborgTrial"),("SkyTrial"),("MinkTrial"),("GhoulTrial"),("HumanTrial")})do
  local tm=mp:FindFirstChild(tName)if tm then
   local okP,pv=pcall(tm.GetPivot,tm)if okP and typeof(pv)==("CFrame")and(pv.Position-pos).Magnitude<(1650)then
    return true 
   end
  end
 end
end
 return false 
end
local 
function CG()
local cj=workspace:FindFirstChild(("Map"))if not cj then
 return nil 
end
local Hp=cj:FindFirstChild(("Temple of Time"))if Hp then
 return Hp 
end
 for jl,Oo in ipairs({zs:FindFirstChild(("MapStash")),zs})do
local Nh=Oo and Oo:FindFirstChild(("Temple of Time"))if Nh and Nh:IsA(("Model"))then
 pcall(
function()Nh.Parent=cj 
end
)return Nh 
end
end
 return nil 
end
local 
function EW()
local dO=Zc(workspace,("Map"),("Temple of Time"))if not dO and Tj()then
 dO=CG()
end
local ff=dO and Zc(dO,("FFABorder"),("Forcefield"))
if not ff and dO then
 local fb=dO:FindFirstChild(("FFABorder"))
 ff=fb and(fb:FindFirstChild(("Forcefield"),true)or fb:FindFirstChildWhichIsA(("BasePart")))or nil
end
if not ff then
 local stash=zs:FindFirstChild(("MapStash"))
 local stTemple=stash and stash:FindFirstChild(("Temple of Time"))
 if stTemple then
  ff=Zc(stTemple,("FFABorder"),("Forcefield"))
 end
end
 return ff 
end
local
function JU()
local _, humanoid, root = xK()
local inTemple, timer = Tj(), DJ()
local inTrial = zQ()
local border = inTemple and EW() or nil
return PvpPhase.Observe(inTrial, inTemple, timer, root, humanoid, border)
end
local 
function dy(hO)
local t6=EW()if t6 and t6:IsA(("BasePart"))then
 return(hO-t6 .Position).Magnitude<(t6 .Size.Magnitude/(2))
end
 return(hO-C0).Magnitude<(350)
end
do
 local entranceCooldowns={}
 local nextCPortalAt=(0)
 local tpBusy=false
 local templeEntranceVec=Vector3 .new(28286.35546875,14895.3017578125,102.62469482421875)
 local seaEntrances={
  Sea3={
   {Id=("Castle"),LabelVi=("Ph\195\161o \196\144\195\160i Tr\195\170n Bi\225\187\131n"),LabelEn=("Castle on the Sea"),Pos=Vector3 .new(-5075.50927734375,314.5155029296875,-3150.0224609375)},
   {Id=("Mansion"),LabelVi=("Dinh Th\225\187\177 R\195\185a N\225\187\149i"),LabelEn=("Mansion"),Pos=Vector3 .new(-12463.8740234375,374.9144592285156,-7550.2236328125),AltPos=Vector3 .new(-12471.169921875,374.94024658203125,-7551.677734375)},
   {Id=("Hydra"),LabelVi=("\196\144\225\186\163o Hydra"),LabelEn=("Hydra Island"),Pos=Vector3 .new(5749.7861328125,611.9736938476562,-276.2497863769531),AltPos=Vector3 .new(5661.5322265625,1013.3587036132812,-334.9619140625)},
   {Id=("Temple"),LabelVi=("\196\144\225\187\129n Th\225\187\157i Gian"),LabelEn=("Temple of Time"),Pos=templeEntranceVec,TempleOnly=true},
  },
  Sea2={
   {Id=("SwanMansion"),LabelVi=("Dinh Th\225\187\177 Swan"),LabelEn=("Swan Mansion"),Pos=Vector3 .new(-287.46246337890625,306.130615234375,597.9988403320312)},
   {Id=("SwanRoom"),LabelVi=("Ph\195\178ng Swan"),LabelEn=("Swan Room"),Pos=Vector3 .new(2284.912109375,15.152046203613281,905.48291015625)},
   {Id=("ShipOut"),LabelVi=("T\195\160u B\225\187\139 Nguy\225\187\129n"),LabelEn=("Cursed Ship"),Pos=Vector3 .new(-6508.55810546875,89.03499603271484,-132.83953857421875)},
   {Id=("ShipIn"),LabelVi=("Trong T\195\160u B\225\187\139 Nguy\225\187\129n"),LabelEn=("Inside Cursed Ship"),Pos=Vector3 .new(923.2125244140625,126.97600555419922,32852.83203125),InsideShipOnly=true},
  },
  Sea1={
   {Id=("Sky2"),LabelVi=("\196\144\225\186\163o Tr\195\170n Tr\225\187\157i 2"),LabelEn=("Upper Yard"),Pos=Vector3 .new(-4607.82275390625,872.54248046875,-1667.556884765625)},
   {Id=("Sky3"),LabelVi=("\196\144\225\186\163o Tr\195\170n Tr\225\187\157i 3"),LabelEn=("Sky 3"),Pos=Vector3 .new(-7894.61767578125,5547.1416015625,-380.29119873046875)},
   {Id=("Underwater"),LabelVi=("Th\195\160nh Ph\225\187\145 D\198\176\225\187\155i N\198\176\225\187\155c"),LabelEn=("Underwater City"),Pos=Vector3 .new(61163.8515625,11.6796875,1819.7841796875),UnderwaterOnly=true},
   {Id=("Whirlpool"),LabelVi=("Xo\195\161y N\198\176\225\187\155c"),LabelEn=("Whirlpool"),Pos=Vector3 .new(3864.6884765625,6.736950397491455,-1926.214111328125)},
  },
 }
 local cPortalZones={
  Sea3={
   {Id=("Haunted Castle"),LabelVi=("L\195\162u \196\144\195\160i Ma \195\129m"),Pos=Vector3 .new(-(9515),(142),(5535)),Keys={("haunted castle"),("haunted"),("l\195\162u \196\145\195\160i ma"),("lau dai ma")}},
   {Id=("Sea of Treats"),LabelVi=("Bi\225\187\131n B\195\161nh K\225\186\185o"),Pos=Vector3 .new(-(2077),(70),-(12320)),Keys={("sea of treats"),("cake land"),("cake"),("loaf"),("ice cream"),("chocolate"),("peanut"),("candy"),("bi\225\187\131n b\195\161nh"),("v\195\185ng \196\145\225\186\165t b\195\161nh"),("b\195\161nh k\225\186\185o")}},
   {Id=("Great Tree"),LabelVi=("\196\144\225\186\161i Th\225\187\165"),Pos=Vector3 .new((2681),(1682),-(7190)),Keys={("great tree"),("\196\145\225\186\161i th\225\187\165"),("dai thu")}},
   {Id=("Floating Turtle"),LabelVi=("R\195\185a N\225\187\149i"),Pos=Vector3 .new(-(12463),(375),-(7550)),Keys={("floating turtle"),("mansion"),("r\195\185a n\225\187\149i"),("rua noi"),("dinh th\225\187\177")}},
   {Id=("Castle on the Sea"),LabelVi=("Ph\195\161o \196\144\195\160i Tr\195\170n Bi\225\187\131n"),Pos=Vector3 .new(-(5075),(314),-(3150)),Keys={("castle on the sea"),("ph\195\161o \196\145\195\160i tr\195\170n bi\225\187\131n"),("l\195\162u \196\145\195\160i tr\195\170n bi\225\187\131n")}},
   {Id=("Hydra Island"),LabelVi=("\196\144\225\186\163o Hydra"),Pos=Vector3 .new((5749),(611),-(276)),Keys={("hydra island"),("hydra"),("\196\145\225\186\163o hydra")}},
   {Id=("Port Town"),LabelVi=("Th\225\187\139 Tr\225\186\165n C\225\186\163ng"),Pos=Vector3 .new(-(290),(44),(5368)),Keys={("port town"),("th\225\187\139 tr\225\186\165n c\225\186\163ng")}},
   {Id=("Tiki Outpost"),LabelVi=("Ti\225\187\129n \196\144\225\187\147n Tiki"),Pos=Vector3 .new(-(16218),(9),(439)),Keys={("tiki outpost"),("tiki"),("ti\225\187\129n \196\145\225\187\147n tiki")}},
  },
  Sea2={
   {Id=("Kingdom of Rose"),LabelVi=("V\198\176\198\161ng Qu\225\187\145c Hoa H\225\187\147ng"),Pos=Vector3 .new(-(380),(73),(298)),Keys={("kingdom of rose"),("cafe"),("rose"),("v\198\176\198\161ng qu\225\187\145c hoa h\225\187\147ng"),("qu\195\161n c\195\160 ph\195\170")}},
   {Id=("Green Zone"),LabelVi=("Khu R\225\187\171ng Xanh"),Pos=Vector3 .new(-(2448),(73),-(3210)),Keys={("green zone"),("khu r\225\187\171ng xanh"),("v\195\185ng xanh")}},
   {Id=("Graveyard"),LabelVi=("Ngh\196\169a \196\144\225\187\139a"),Pos=Vector3 .new(-(5429),(49),-(745)),Keys={("graveyard"),("ngh\196\169a \196\145\225\187\139a")}},
   {Id=("Snow Mountain"),LabelVi=("N\195\186i Tuy\225\186\191t"),Pos=Vector3 .new((561),(401),-(5297)),Keys={("snow mountain"),("n\195\186i tuy\225\186\191t")}},
   {Id=("Hot and Cold"),LabelVi=("N\195\179ng V\195\160 L\225\186\161nh"),Pos=Vector3 .new(-(5924),(15),-(5059)),Keys={("hot and cold"),("n\195\179ng v\195\160 l\225\186\161nh")}},
   {Id=("Cursed Ship"),LabelVi=("T\195\160u B\225\187\139 Nguy\225\187\129n"),Pos=Vector3 .new(-(6508),(89),-(132)),Keys={("cursed ship"),("t\195\160u b\225\187\139 nguy\225\187\129n")}},
   {Id=("Ice Castle"),LabelVi=("L\195\162u \196\144\195\160i B\196\131ng"),Pos=Vector3 .new((5505),(40),-(6178)),Keys={("ice castle"),("awakened ice"),("l\195\162u \196\145\195\160i b\196\131ng")}},
   {Id=("Forgotten Island"),LabelVi=("\196\144\225\186\163o L\195\163ng Qu\195\170n"),Pos=Vector3 .new(-(3054),(237),-(10148)),Keys={("forgotten island"),("\196\145\225\186\163o l\195\163ng qu\195\170n")}},
   {Id=("Dark Arena"),LabelVi=("\196\144\225\186\165u Tr\198\176\225\187\157ng B\195\179ng T\225\187\145i"),Pos=Vector3 .new((3780),(22),-(3499)),Keys={("dark arena"),("\196\145\225\186\165u tr\198\176\225\187\157ng b\195\179ng t\225\187\145i")}},
  },
  Sea1={
   {Id=("Middle Town"),LabelVi=("Th\225\187\139 Tr\225\186\165n Trung T\195\162m"),Pos=Vector3 .new(-(655),(8),(1573)),Keys={("middle town"),("th\225\187\139 tr\225\186\165n trung t\195\162m")}},
   {Id=("Jungle"),LabelVi=("R\225\187\171ng R\225\186\173m"),Pos=Vector3 .new(-(1602),(37),(153)),Keys={("jungle"),("r\225\187\171ng r\225\186\173m")}},
   {Id=("Upper Yard"),LabelVi=("\196\144\225\186\163o Tr\195\170n Tr\225\187\157i"),Pos=Vector3 .new(-(4607),(872),-(1667)),Keys={("upper yard"),("skyland"),("sky"),("\196\145\225\186\163o tr\195\170n tr\225\187\157i")}},
   {Id=("Prison"),LabelVi=("Nh\195\160 T\195\185"),Pos=Vector3 .new((4854),(6),(740)),Keys={("prison"),("nh\195\160 t\195\185")}},
   {Id=("Colosseum"),LabelVi=("\196\144\225\186\165u Tr\198\176\225\187\157ng"),Pos=Vector3 .new(-(1428),(7),-(2792)),Keys={("colosseum"),("\196\145\225\186\165u tr\198\176\225\187\157ng")}},
   {Id=("Magma Village"),LabelVi=("L\195\160ng Dung Nham"),Pos=Vector3 .new(-(5231),(9),(8467)),Keys={("magma"),("l\195\160ng dung nham")}},
   {Id=("Underwater City"),LabelVi=("Th\195\160nh Ph\225\187\145 D\198\176\225\187\155i N\198\176\225\187\155c"),Pos=Vector3 .new((61163),(12),(1819)),Keys={("underwater"),("th\195\160nh ph\225\187\145 d\198\176\225\187\155i n\198\176\225\187\155c")}},
   {Id=("Fountain City"),LabelVi=("Th\195\160nh Ph\225\187\145 \196\144\195\160i Phun"),Pos=Vector3 .new((5132),(4),(4037)),Keys={("fountain"),("th\195\160nh ph\225\187\145 \196\145\195\160i phun")}},
  },
 }
 local function isInCombatNow()
  if th:GetAttribute(("InCombat"))==true then
   return true
  end
  local icGui=Zc(th,("PlayerGui"),("Main"),("InCombat"))
  if icGui and icGui:IsA(("GuiObject"))and icGui.Visible then
   return true
  end
  return false
 end
 local function isGuiActuallyVisible(obj)
  if not obj or not obj:IsA(("GuiObject"))or not obj.Visible then
   return false
  end
  local p=obj.Parent
  while p and p~=th do
   if p==DN then
    return false
   end
   if p:IsA(("GuiObject"))and not p.Visible then
    return false
   end
   if p:IsA(("LayerCollector"))and not p.Enabled then
    return false
   end
   p=p.Parent
  end
  return true
 end
 local ignoredGuiRoots={[("LootoraKaitunV4_UI")]=true,[("Notifications")]=true,[("Chat")]=true,[("Backpack")]=true,[("TouchGui")]=true,[("Freecam")]=true}
 local function invokeEntranceVec(vec)
  local _,_,hrp=xK()
  if not hrp then
   return false
  end
  local startPos=hrp.Position
  if(startPos-vec).Magnitude<(320)then
   return true
  end
  if type(kS._PauseMotionForTp)==("function")then
   kS._PauseMotionForTp(false)
  end
  pcall(th.AddTag,th,("Teleporting"))
  local res=Te(("requestEntrance"),vec)
  local _,_,h2=xK()
  if typeof(res)==("Vector3")and h2 then
   h2 .CFrame=CFrame.new(res)
  end
  local waitEnd=os.clock()+0.65
  local moved=false
  while os.clock()<waitEnd do
   local _,_,hNow=xK()
   if not hNow then
    break
   end
   if(hNow.Position-vec).Magnitude<(750)or(hNow.Position-startPos).Magnitude>(650)then
    moved=true
    break
   end
   task.wait(0.05)
  end
  pcall(th.RemoveTag,th,("Teleporting"))
  local _,_,hEnd=xK()
  if moved and hEnd then
   if type(kS._HoldHoverAt)==("function")then
    kS._HoldHoverAt(hEnd.Position)
   end
   return true
  end
  return false
 end
 local function tryEntranceEntry(entry)
  if not entry then
   return false
  end
  local cdKey=tostring(game.PlaceId)..(":")..tostring(entry.Id)
  if os.clock()<(entranceCooldowns[cdKey]or (0))then
   return false
  end
  Le(VL(("C\225\187\149ng d\225\187\139ch chuy\225\187\131n nhanh -> ")..entry.LabelVi..("..."),("Portal Fast TP -> ")..entry.LabelEn..("...")))
  if invokeEntranceVec(entry.Pos)then
   return true
  end
  if entry.AltPos and invokeEntranceVec(entry.AltPos)then
   return true
  end
  entranceCooldowns[cdKey]=os.clock()+22.0
  return false
 end
 local function pickBestEntrance(sea,curPos,targetPos,targetInTemple)
  local list=seaEntrances[sea]
  if not list then
   return nil,math.huge
  end
  local curDist=(targetPos-curPos).Magnitude
  local best,bestDist=nil,math.huge
  for _,ent in ipairs(list)do
   local cdKey=tostring(game.PlaceId)..(":")..tostring(ent.Id)
   if os.clock()>=(entranceCooldowns[cdKey]or (0))then
    local allowed=true
    if ent.TempleOnly and not(targetInTemple and(kS.LeverPulled or kS.TempleDoorOpen))then
     allowed=false
    elseif(not ent.TempleOnly)and targetInTemple then
     if(curPos-ent.Pos).Magnitude<(500)then
      allowed=false
     end
    end
    if ent.InsideShipOnly and targetPos.Z<(25000)then
     allowed=false
    end
    if ent.UnderwaterOnly and targetPos.X<(40000)then
     allowed=false
    end
    if allowed then
     local d=(targetPos-ent.Pos).Magnitude
     if ent.AltPos then
      d=math.min(d,(targetPos-ent.AltPos).Magnitude)
     end
     if(d+(1350))<curDist and(curPos-ent.Pos).Magnitude>(380)and d<bestDist then
      best,bestDist=ent,d
     end
    end
   end
  end
  return best,bestDist
 end
 local function pickBestCPortal(sea,curPos,targetPos)
  if os.clock()<nextCPortalAt or isInCombatNow()then
   return nil,math.huge,nil
  end
  local ps=kS._PortalSkill
  if type(ps)~=("table")or type(ps.FindTool)~=("function")then
   return nil,math.huge,nil
  end
  local tool=ps.FindTool()
  if not tool then
   return nil,math.huge,nil
  end
  local list=cPortalZones[sea]
  if not list then
   return nil,math.huge,nil
  end
  local curDist=(targetPos-curPos).Magnitude
  local best,bestDist=nil,math.huge
  for _,zn in ipairs(list)do
   local d=(targetPos-zn.Pos).Magnitude
   if(d+(2100))<curDist and(curPos-zn.Pos).Magnitude>(650)and d<bestDist then
    best,bestDist=zn,d
   end
  end
  if not best then
   return nil,math.huge,nil
  end
  return best,bestDist,tool
 end
 local function findWarpUiButton(pg,preVis,zone)
  local bestBtn,bestScore,warpRoot=nil,-(1),nil
  local skillsFolder=Zc(pg,("Main"),("Skills"))
  local topHud=Zc(pg,("Main"),("TopHUDList"))
  for _,root in ipairs(pg:GetChildren())do
   if not ignoredGuiRoots[root.Name]and(not root:IsA(("LayerCollector"))or root.Enabled)then
    for _,obj in ipairs(root:GetDescendants())do
     if obj:IsA(("GuiObject"))and(not skillsFolder or not obj:IsDescendantOf(skillsFolder))and(not topHud or not obj:IsDescendantOf(topHud))and isGuiActuallyVisible(obj)then
      local blob=""
      local nm=string.lower(tostring(obj.Name or ("")))
      if obj:IsA(("TextButton"))or obj:IsA(("TextLabel"))then
       blob=nm..(" | ")..string.lower(tostring(obj.Text or ("")))
      else
       blob=nm
      end
      local matchedKey=false
      for _,kw in ipairs(zone.Keys)do
       if string.find(blob,kw,(1),true)then
        matchedKey=true
        break
       end
      end
      if matchedKey then
       local btn=nil
       if obj:IsA(("GuiButton"))then
        btn=obj
       else
        btn=obj:FindFirstChildWhichIsA(("GuiButton"),true)
        if not btn then
         local anc=obj.Parent
         for _=(1),(3)do
          if not anc or anc==pg then
           break
          end
          if anc:IsA(("GuiButton"))then
           btn=anc
           break
          end
          anc=anc.Parent
         end
        end
       end
       if btn and isGuiActuallyVisible(btn)and btn.AbsoluteSize.X>(12)and btn.AbsoluteSize.Y>(10)then
        local score=(not preVis[btn]and not preVis[obj])and (10)or (0)
        local anc=btn.Parent
        local ancRoot=nil
        while anc and anc~=pg do
         local an=string.lower(tostring(anc.Name or ("")))
         if not preVis[anc]then
          score=score+(4)
          ancRoot=ancRoot or anc
         end
         if string.find(an,("portal"),(1),true)or string.find(an,("warp"),(1),true)or string.find(an,("teleport"),(1),true)or string.find(an,("map"),(1),true)then
          score=score+(8)
          ancRoot=anc
         end
         anc=anc.Parent
        end
        if nm==string.lower(zone.Id)then
         score=score+(5)
        end
        if score>bestScore then
         bestScore=score
         bestBtn=btn
         warpRoot=ancRoot or btn.Parent
        end
       end
      end
     end
    end
   end
  end
  return bestBtn,warpRoot
 end
 local function findConfirmOrCloseButtons(container)
  if not container or not container.Parent then
   return nil,nil
  end
  local confirmBtn,closeBtn=nil,nil
  for _,obj in ipairs(container:GetDescendants())do
   if obj:IsA(("GuiButton"))and isGuiActuallyVisible(obj)then
    local s=string.lower(tostring(obj.Name or ("")))..(" ")..(obj:IsA(("TextButton"))and string.lower(tostring(obj.Text or ("")))or (""))
    if not confirmBtn and(string.find(s,("teleport"),(1),true)or string.find(s,("warp"),(1),true)or string.find(s,("confirm"),(1),true)or string.find(s,("travel"),(1),true)or string.find(s,("d\225\187\139ch chuy\225\187\131n"),(1),true)or string.find(s,("x\195\161c nh\225\186\173n"),(1),true))then
     confirmBtn=obj
    elseif not closeBtn and(s==("x ")or string.find(s,("close"),(1),true)or string.find(s,("cancel"),(1),true)or string.find(s,("exit"),(1),true)or string.find(s,("\196\145\195\179ng"),(1),true)or string.find(s,("hu\225\187\183"),(1),true))then
     closeBtn=obj
    end
   end
  end
  return confirmBtn,closeBtn
 end
 local function tryCPortalZone(zone,tool,abortFn)
  local ps=kS._PortalSkill
  local pg=th:FindFirstChildOfClass(("PlayerGui"))
  local ch,hu,hrp=xK()
  if not ps or not pg or not ch or not hu or not hrp or not tool or isInCombatNow()then
   return false
  end
  local startPos=hrp.Position
  local startLook=hrp.CFrame.LookVector
  if startLook.Magnitude<0.5 then
   startLook=Vector3 .new((0),(0),-(1))
  else
   startLook=Vector3 .new(startLook.X,(0),startLook.Z)
   startLook=(startLook.Magnitude>0.1)and startLook.Unit or Vector3 .new((0),(0),-(1))
  end
  if type(kS._HoldHoverAt)==("function")then
   kS._HoldHoverAt(startPos)
  end
  if not GE(tool)then
   return false
  end
  local eqDeadline=os.clock()+0.28
  while os.clock()<eqDeadline do
   if Zc(pg,("Main"),("Skills"),tool.Name)then
    break
   end
   task.wait(0.04)
  end
  local cState,cScale=ps.CheckC(tool)
  if cState==("UNLEARNED_NOW")then
   nextCPortalAt=os.clock()+60.0
   return false
  elseif cState==("COOLDOWN")and(tonumber(cScale)or (0))>0.03 then
   nextCPortalAt=os.clock()+math.clamp((tonumber(cScale)or 0.5)*16.0,3.5,18.0)
   return false
  end
  local preVis={}
  for _,root in ipairs(pg:GetChildren())do
   if not ignoredGuiRoots[root.Name]then
    for _,g in ipairs(root:GetDescendants())do
     if g:IsA(("GuiObject"))and isGuiActuallyVisible(g)then
      preVis[g]=true
     end
    end
   end
  end
  local preParts={}
  local wo=workspace:FindFirstChild(("_WorldOrigin"))
  for _, container in ipairs({wo,workspace})do
   if container then
    for _,child in ipairs(container:GetChildren())do
     preParts[child]=true
    end
   end
  end
  Le(VL(("C Portal (World Warp) -> ")..zone.LabelVi..("..."),("C Portal (World Warp) -> ")..zone.Id..("...")))
  if not ps.CastC(tool)then
   return false
  end
  local targetBtn,warpContainer=nil,nil
  local uiWait=os.clock()+1.45
  while fg()and os.clock()<uiWait do
   if abortFn and abortFn()then
    break
   end
   local _,_,hNow=xK()
   if not hNow or isInCombatNow()then
    break
   end
   targetBtn,warpContainer=findWarpUiButton(pg,preVis,zone)
   if targetBtn then
    break
   end
   task.wait(0.06)
  end
  if not targetBtn then
   nextCPortalAt=os.clock()+6.0
   local _,hu2=xK()
   if hu2 then
    pcall(hu2 .UnequipTools,hu2)
   end
   return false
  end
  if type(kS._PauseMotionForTp)==("function")then
   kS._PauseMotionForTp(true)
  end
  ps.ClickButton(targetBtn)
  local clickedConfirm=false
  local warpDeadline=os.clock()+2.55
  local castAt=os.clock()
  local stepIdx=(0)
  while fg()and os.clock()<warpDeadline do
   if abortFn and abortFn()then
    break
   end
   local _,_,hNow=xK()
   if not hNow then
    break
   end
   if(hNow.Position-startPos).Magnitude>(220)or(hNow.Position-zone.Pos).Magnitude<(480)then
    local _,cBtnDone=findConfirmOrCloseButtons(warpContainer)
    if cBtnDone then
     pcall(ps.ClickButton,cBtnDone)
    end
    local _,huDone=xK()
    if huDone then
     pcall(huDone.UnequipTools,huDone)
    end
    task.wait(0.12)
    local _,_,hSettled=xK()
    if hSettled and type(kS._HoldHoverAt)==("function")then
     kS._HoldHoverAt(hSettled.Position)
    end
    nextCPortalAt=os.clock()+13.5
    return true
   end
   if(not clickedConfirm)and(os.clock()-castAt)>=0.24 then
    clickedConfirm=true
    local cfmBtn=findConfirmOrCloseButtons(warpContainer)
    if cfmBtn and cfmBtn~=targetBtn then
     ps.ClickButton(cfmBtn)
    elseif isGuiActuallyVisible(targetBtn)then
     ps.ClickButton(targetBtn)
    end
   end
   local riftPart=nil
   for _,container in ipairs({workspace:FindFirstChild(("_WorldOrigin")),workspace})do
    if container and not riftPart then
     for _,child in ipairs(container:GetChildren())do
      if not preParts[child]and child~=th.Character and child.Name~=("Enemies")then
       if child:IsA(("BasePart"))and(child.Position-startPos).Magnitude<(42)then
        riftPart=child
        break
       elseif child:IsA(("Model"))then
        for _,sub in ipairs(child:GetDescendants())do
         if sub:IsA(("BasePart"))and(sub.Position-startPos).Magnitude<(42)then
          riftPart=sub
          break
         end
        end
       end
      end
     end
    end
   end
   if riftPart then
    if type(firetouchinterest)==("function")then
     pcall(firetouchinterest,hNow,riftPart,(0))
     pcall(firetouchinterest,hNow,riftPart,(1))
    end
    pcall(function()
     hNow.CFrame=CFrame.new(riftPart.Position)
    end)
   elseif(os.clock()-castAt)>=0.42 then
    stepIdx=(stepIdx%(4))+(1)
    local fwdDist=stepIdx*3.2
    pcall(function()
     hNow.CFrame=CFrame.new(startPos+startLook*fwdDist,startPos+startLook*(fwdDist+(5)))
    end)
   end
   task.wait(0.06)
  end
  local _,closeBtn=findConfirmOrCloseButtons(warpContainer)
  if closeBtn then
   ps.ClickButton(closeBtn)
  end
  local _,huEnd,hrpEnd=xK()
  if huEnd then
   pcall(huEnd.UnequipTools,huEnd)
  end
  if hrpEnd and(hrpEnd.Position-startPos).Magnitude>(220)then
   if type(kS._HoldHoverAt)==("function")then
    kS._HoldHoverAt(hrpEnd.Position)
   end
   nextCPortalAt=os.clock()+13.5
   return true
  end
  nextCPortalAt=os.clock()+8.0
  return false
 end
 kS._TryTempleEntrance=function()
  if _g()~=("Sea3")or Tj()or l3 .FastTP==false then
   return Tj()
  end
  if not(kS.LeverPulled or kS.TempleDoorOpen)then
   return false
  end
  local cdKey=tostring(game.PlaceId)..(":Temple")
  if os.clock()<(entranceCooldowns[cdKey]or (0))then
   return false
  end
  Le(VL(("D\225\187\139ch chuy\225\187\131n c\225\187\149ng v\195\160o th\225\186\179ng \196\144\225\187\129n Th\225\187\157i Gian..."),("Teleporting via Portal directly into Temple of Time...")))
  CG()
  if invokeEntranceVec(templeEntranceVec)and Tj()then
   return true
  end
  entranceCooldowns[cdKey]=os.clock()+25.0
  return Tj()
 end
 kS._FastTravel=function(targetPos,_,abortFn)
  if tpBusy or k3()or not fg()or not l3 .Enabled or l3 .FastTP==false or typeof(targetPos)~=("Vector3")then
   return false
  end
  if kS.TrialSyncWaiting==true then
   return false
  end
  if kS.CountAt and(os.clock()-kS.CountAt<(18))then
   return false
  end
  if JU()or zQ()or(DJ()and not Tj())or PvpPhase.Waiting()then
   return false
  end
  local _,_,hrp=xK()
  if not hrp then
   return false
  end
  local inTempleNow=Tj()
  local targetInTemple=(targetPos-Pe).Magnitude<(1500)
  if inTempleNow and targetInTemple then
   return false
  end
  local curPos=hrp.Position
  local curDist=(targetPos-curPos).Magnitude
  if curDist<(1550)and not(inTempleNow and not targetInTemple)then
   return false
  end
  tpBusy=true
  local didWarp=false
  pcall(function()
   local sea=_g()
   local bestEnt,entDist=pickBestEntrance(sea,curPos,targetPos,targetInTemple)
   local bestCP,cpDist,portalTool=pickBestCPortal(sea,curPos,targetPos)
   if bestCP and portalTool and((not bestEnt)or(cpDist+(1600)<entDist))then
    if inTempleNow and not targetInTemple then
     local castleEnt=seaEntrances.Sea3 and seaEntrances.Sea3[(1)]
     if castleEnt then
      tryEntranceEntry(castleEnt)
     end
    end
    if tryCPortalZone(bestCP,portalTool,abortFn)then
     didWarp=true
     return
    end
    local _,_,hAfter=xK()
    if hAfter then
     curPos=hAfter.Position
     bestEnt,entDist=pickBestEntrance(sea,curPos,targetPos,targetInTemple)
    end
   end
   if bestEnt then
    if tryEntranceEntry(bestEnt)then
     didWarp=true
     local _,_,h2=xK()
     if h2 and not targetInTemple then
      local cp2,cpDist2,pTool2=pickBestCPortal(sea,h2 .Position,targetPos)
      if cp2 and pTool2 and(cpDist2+(2200))<(targetPos-h2 .Position).Magnitude then
       tryCPortalZone(cp2,pTool2,abortFn)
      end
     end
    end
   end
  end)
  tpBusy=false
  return didWarp
 end
end
local 
function rM(Xq)kS.LeverPulled=true kS.TempleDoorOpen=true if Xq then
 kS.LeverVerifiedInTemple=true Qy(HS,{Done=true})
end
end
local 
function wI(TJ)if TJ==nil or TJ==false or TJ==(0)or TJ==("")or TJ==("false")then
 return false 
end
 return true 
end
local 
function yD()if _g()~=("Sea3")then
 return false 
end
local C4=Zc(workspace,("Map"),("Temple of Time"))or CG()
local pN=C4 and Zc(C4,("Lever"),("Part"))if pN and pN:IsA(("BasePart"))then
local V2=pN.Position.Y if V2>(14920)and V2<14937.6 then
 return true 
end
end
 return false 
end
local 
function qy(_h)if not Tj()then
 return 
end
local ao=tostring(game.JobId or (""))..(":")..tostring(tb(("Race"))or (""))if(not _h)and kS.LeverVerifiedJobId==ao and kS.LeverPulled then
 return 
end
 CG()if yD()then
 kS.JustCollectedBlueGear=false kS.LeverVerifiedJobId=ao rM(true)return 
end
local P4=Zc(workspace,("Map"),("Temple of Time"),("Lever"))if not P4 then
 return 
end
local rc=Zc(P4,("Prompt"),("ProximityPrompt"))or P4:FindFirstChildWhichIsA(("ProximityPrompt"),true)if rc and rc.Enabled then
local QW=P4:FindFirstChild(("Part"))
local di=(QW and QW:IsA(("BasePart"))and QW.Position)or wH if OQ(di,VL(("\196\144ang g\225\186\161t c\225\186\167n m\225\187\159 c\225\187\173a \196\145\195\161 \196\144\225\187\129n Th\225\187\157i Gian..."),("Pulling Temple of Time Lever...")),(7))then
 if type(fireproximityprompt)==("function")then
 pcall(fireproximityprompt,rc,(1))
end
 task.wait(1.2)if yD()or wI(Te(("CheckTempleDoor")))then
 kS.JustCollectedBlueGear=false kS.LeverVerifiedJobId=ao rM(true)
end
end
elseif wI(Te(("CheckTempleDoor")))then
 kS.LeverVerifiedJobId=ao rM(true)
end
end
local 
function yp()if Tj()then
 qy(false)return true 
end
 CG()
 if l3 .FastTP~=false and(kS.LeverPulled or kS.TempleDoorOpen)and type(kS._TryTempleEntrance)==("function")then
  if kS._TryTempleEntrance()and Tj()then
   qy(false)return true 
  end
 end
local mv=Zc(workspace,("NPCs"),("Mysterious Force"))
local Za=(mv and mv:GetPivot().Position)or jy 
local Xo,vV,uK=xK()if not uK then
 return false 
end
 if uK.Position.Y<=Za.Y-(300)then
local L0=Vector3 .new(Za.X,(0),Za.Z)
local va=Vector3 .new(uK.Position.X,(0),uK.Position.Z)-L0 
local hR=(va.Magnitude>(1))and va.Unit or(dK-L0).Unit 
local bd=L0+hR*(dK-L0).Magnitude if(Vector3 .new(uK.Position.X,(0),uK.Position.Z)-bd).Magnitude>(60)then
 if not OQ(bd+Vector3 .new((0),(60),(0)),VL(("Bay ra s\198\176\225\187\157n \196\144\225\186\161i Th\225\187\165..."),("Flying to Great Tree side...")),(60))then
 return false 
end
end
 if not OQ(Vector3 .new(bd.X,Za.Y+(50),bd.Z),VL(("Bay l\195\170n \196\145\225\187\137nh \196\144\225\186\161i Th\225\187\165..."),("Climbing Great Tree...")),(35))then
 return false 
end
end
 if not OQ(Za,VL(("V\195\160o \196\144\225\187\129n Th\225\187\157i Gian (Mysterious Force)..."),("Entering Temple of Time...")),(7))then
 return false 
end
 for Aq=(1),(3)do
 m1()CG()
local tp=Te(("RaceV4Progress"),("Teleport"))
local cA=os.clock()+(3)while os.clock()<cA and not Tj()do
 task.wait(0.1)
end
 if Tj()then
 qy(false)return true 
end
local y2=string.lower(tostring(type(tp)==("table")and tp[(1)]or tp))if string.find(y2,("strong force"),(1),true)or string.find(y2,("come back later"),(1),true)then
 Le(VL(("\196\144\225\187\129n \196\145ang v\198\176\225\187\155ng v\195\178ng Trial kh\195\161c, \196\145\225\187\163i ho\225\186\183c \196\145\225\187\149i server..."),("Temple busy (strong force)...")))return false,("busy")
end
 OQ(Za,nil,(7))
end
 if Tj()then
 qy(false)return true 
end
 return false 
end
local 
function P8(Fb)
local ew=Tp[Fb]if not ew then
 return nil 
end
 CG()
local Ku=Zc(workspace,("Map"),("Temple of Time"),tostring(Fb)..("Corridor"))
local w6=Ku and Zc(Ku,("Door"),("Door"),("RightDoor"),("Union"))
local zL=Ku and Zc(Ku,("Door"),("Door"),("LeftDoor"),("Union"))if w6 and w6:IsA(("BasePart"))and zL and zL:IsA(("BasePart"))then
local ji=(w6 .Position+zL.Position)*0.5 
local TR=(Vector3 .new(ji.X,(0),ji.Z)-Vector3 .new(ew.X,(0),ew.Z)).Magnitude if TR<(9)then
 return Vector3 .new(ji.X,ew.Y,ji.Z)
end
elseif w6 and w6:IsA(("BasePart"))then
local eH=(Vector3 .new(w6 .Position.X,(0),w6 .Position.Z)-Vector3 .new(ew.X,(0),ew.Z)).Magnitude if eH<6.5 then
 return Vector3 .new(w6 .Position.X,ew.Y,w6 .Position.Z)
end
end
 return ew 
end
local 
function SQ(Ue)if not Ue or not Ue.Character then
 return false,nil 
end
local oL=Zc(Ue,("Data"),("Race"))
local z5=oL and tostring(oL.Value)or ("")
local sn=Tp[z5]if not sn then
 return false,nil 
end
local hU=Ue.Character:FindFirstChildOfClass(("Humanoid"))if hU and hU.Health<=(0)then
 return false,nil 
end
local BC=Ue.Character:FindFirstChild(("HumanoidRootPart"))
local Eh=nil
if BC then
 if BC.AssemblyLinearVelocity.Magnitude>(24)then
  return false,z5 
 end
 Eh=BC.Position
else
 local okP,piv=pcall(Ue.Character.GetPivot,Ue.Character)
 if okP and typeof(piv)==("CFrame")then
  Eh=piv.Position
 end
end
if not Eh or math.abs(Eh.Y-sn.Y)>(18)then
 return false,z5 
end
local eQ=(Vector3 .new(Eh.X,(0),Eh.Z)-Vector3 .new(sn.X,(0),sn.Z)).Magnitude if eQ<=12.5 then
 return true,z5 
end
local kP=P8(z5)if kP and(Eh-kP).Magnitude<=12.5 then
 return true,z5 
end
 return false,z5 
end
local pd do
    -- Direct No-ACK 3-Account Door V3 Activation:
    -- 1) Zero 2-Helper ACK confirmation wait (no LootoraTrialSyncAck, no passive Helper wait).
    -- 2) Direct in-game 3-door verification (HumanoidRootPart + Character:GetPivot() + RequestStreamAroundAsync).
    -- 3) Fires in 0.35s on same-device or on the immediate 1.5s GetServerTimeNow() pulse (~0.75s avg) across devices + <0.05s RaceAuraEffect catch-up.
    local T2 = Vector3.new(28700.875, 14893.5, -154.111)
    local COOLDOWN = 30.5
    local LOCAL_LEAD = 0.35
    local PULSE_STEP = 1.5
    local MAX_LATE = 1.1
    local S = {
        intent = nil, plan = nil, remote = nil, characters = nil, team = nil,
        records = setmetatable({}, {__mode = "k"}),
        inTempleAt = setmetatable({}, {__mode = "k"}),
        streamOutSince = setmetatable({}, {__mode = "k"}),
        rejected = {}, rejectedOrder = {}, sequence = 0,
        nextPlanAt = 0, observeAt = 0, stableAt = nil, selfParkedSince = nil, lastClock = nil,
        fired = false, armed = false,
        failedAttempts = 0, maintenanceBusy = false, statusAt = 0, rosterAt = 0, inboxAt = 0,
        streamAt = 0, localWriteAt = 0, jobKey = "",
    }

    local function getJobKey()
        local raw = tostring(game.JobId or "local")
        local cleaned = (raw:gsub("[^%w%-]", "")):sub(1, 36)
        if cleaned == "" then cleaned = "local" end
        S.jobKey = cleaned
        return cleaned
    end

    local function doorPlanPath()
        return S1 .. "/door_plan_" .. getJobKey() .. ".json"
    end

    local function doorReadyPath(uid)
        return S1 .. "/door_rdy_" .. getJobKey() .. "_" .. tostring(uid) .. ".json"
    end

    local function nowServer()
        local ok, value = pcall(workspace.GetServerTimeNow, workspace)
        value = ok and tonumber(value) or nil
        if value and value == value and value > 0 and value < 10000000000000 then
            return value
        end
        return nil
    end

    local function report(vi, en)
        kS.TrialSyncStatus = VL(vi, en)
        if S.intent and os.clock() - S.statusAt >= 0.18 then
            S.statusAt = os.clock()
            Le(kS.TrialSyncStatus)
        end
    end

    local function remember(id)
        if type(id) ~= "string" or S.rejected[id] then return end
        S.rejected[id] = true
        table.insert(S.rejectedOrder, id)
        if #S.rejectedOrder > 48 then
            S.rejected[table.remove(S.rejectedOrder, 1)] = nil
        end
    end

    local function copyPlan(plan)
        local result = {}
        for key, value in pairs(plan) do result[key] = value end
        result.roster = {plan.roster[1], plan.roster[2], plan.roster[3]}
        result.races = {plan.races[1], plan.races[2], plan.races[3]}
        return result
    end

    local function publish(plan)
        kS.TrialSyncPlan = plan
        if type(plan) == "table" then
            pcall(Qy, doorPlanPath(), plan)
        end
        task.spawn(function()
            if fg() and MB == "MAIN" and type(V5) == "function" then
                local phase = kS.Phase or "TRIAL_WAIT_TEAM"
                pcall(V5, phase, phase == "TRIAL_WAIT_TEAM")
            end
        end)
    end

    local function writeLocalReady(race, now, myReadyAt, atDoorNow)
        if os.clock() - S.localWriteAt < 0.30 then return end
        S.localWriteAt = os.clock()
        pcall(Qy, doorReadyPath(th.UserId), {
            u = th.UserId,
            j = tostring(game.JobId),
            p = game.PlaceId,
            r = tostring(race or ""),
            at = now,
            ra = tonumber(myReadyAt) or 0,
            d = atDoorNow == true,
        })
    end

    local function readLocalReady(uid, expectedRace, now)
        local data = o6(doorReadyPath(uid))
        if type(data) ~= "table" then return false, nil end
        if tonumber(data.u) ~= uid or tostring(data.j or "") ~= tostring(game.JobId)
            or tonumber(data.p) ~= game.PlaceId or data.d ~= true then
            return false, nil
        end
        if expectedRace and expectedRace ~= "" and tostring(data.r or "") ~= expectedRace then
            return false, nil
        end
        local stamp = tonumber(data.at)
        if not stamp or math.abs(now - stamp) > 3.8 then return false, nil end
        return true, tonumber(data.ra) or 0
    end

    local function cancel(reason, now, clearIntent)
        local plan = S.plan
        local wasFired = S.fired == true
        now = now or S.lastClock
        if plan then
            remember(plan.id)
            if now then
                if MB == "MAIN" then
                    local stopped = copyPlan(plan)
                    stopped.stage, stopped.cancelReason, stopped.cancelledAt = "cancel", reason, now
                    publish(stopped)
                end
                if wasFired then
                    S.nextPlanAt = math.max(S.nextPlanAt, now + COOLDOWN)
                else
                    S.nextPlanAt = math.max(S.nextPlanAt, now + 0.30)
                end
            end
        end
        S.plan, S.remote, S.characters, S.team = nil, nil, nil, nil
        S.stableAt = nil
        if clearIntent then
            S.intent = nil
            S.selfParkedSince = nil
        end
        S.fired, S.armed = false, false
        kS.TrialSyncWaiting = S.intent ~= nil
        kS.TrialSyncCancelReason = reason
    end

    kS.TrialSyncCancel = function(reason)
        cancel(reason or "round_changed", nowServer(), true)
    end

    local function fullMoonNow()
        if kS.MoonEndAt and os.clock() - kS.MoonEndAt < 180 then return false end
        local sky = WF:FindFirstChildOfClass("Sky")
        local full = (sky and string.find(tostring(sky.MoonTextureId), "9709149431", 1, true) ~= nil)
            or WF:GetAttribute("MoonPhase") == 5
        local hour = WF.ClockTime
        return full and (hour >= 18.0 or hour < 4.95)
    end

    local function recordFor(player, now)
        local record = S.records[player]
        if not record or record.character ~= player.Character then
            record = {character = player.Character, readyAt = 0, active = false}
            S.records[player] = record
        end
        return record
    end

    local function observe(now)
        if now < S.observeAt then return end
        local inTemple = Tj()
        S.observeAt = now + (inTemple and 0.06 or 0.5)
        local active = {}
        local origin = inTemple and workspace:FindFirstChild("_WorldOrigin") or nil
        if origin then
            for _, effect in ipairs(origin:GetChildren()) do
                if effect.Name == "RaceAuraEffect" then
                    local body = effect:FindFirstChild("Body", true)
                    local weld = body and body:FindFirstChild("Weld")
                    if weld and (weld:IsA("Weld") or weld:IsA("WeldConstraint"))
                        and weld.Part0 and weld.Part0.Parent then
                        active[weld.Part0.Parent] = true
                    end
                end
            end
        end
        for _, player in ipairs(C3:GetPlayers()) do
            local record = recordFor(player, now)
            if player ~= th and player.Character then
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    S.streamOutSince[player] = nil
                    if math.abs(hrp.Position.Y - 14895) < 450 then
                        S.inTempleAt[player] = now
                    end
                else
                    local okP, piv = pcall(player.Character.GetPivot, player.Character)
                    if okP and typeof(piv) == "CFrame" and math.abs(piv.Position.Y - 14895) < 450 then
                        S.inTempleAt[player] = S.inTempleAt[player] or now
                    end
                end
            end
            local isActive = inTemple and player.Character ~= nil and active[player.Character] == true
            if isActive and not record.active then
                record.auraAt = now
                record.readyAt = math.max(record.readyAt, now + COOLDOWN)
            end
            record.active = isActive
        end
    end

    local function streamCorridors(team)
        if not team or os.clock() < S.streamAt or type(th.RequestStreamAroundAsync) ~= "function" then return end
        S.streamAt = os.clock() + 1.4
        for idx = 1, 3 do
            local dPos = team.doors and team.doors[idx]
            if dPos and team.members[idx] ~= th then
                task.spawn(function()
                    pcall(th.RequestStreamAroundAsync, th, dPos, 1.4)
                end)
            end
        end
    end

    local function resolveName(name, players)
        name = al(name)
        if name == "" then return nil end
        for _, player in ipairs(players) do
            if al(player.Name) == name then return player end
        end
        local match = nil
        for _, player in ipairs(players) do
            if al(player.DisplayName) == name then
                if match then return nil end
                match = player
            end
        end
        return match
    end

    local function buildTeamStruct(members)
        local ids, races, seen, keys, raceValues, doors = {}, {}, {}, {}, {}, {}
        local containsSelf = false
        for index, player in ipairs(members) do
            if not player or player.Parent ~= C3 then return nil, "missing" end
            if player == th then containsSelf = true end
            local value = Zc(player, "Data", "Race")
            local race = value and tostring(value.Value) or ""
            if not Tp[race] then return nil, "race" end
            if seen[race] then return nil, "duplicate" end
            seen[race] = true
            ids[index], races[index] = player.UserId, race
            raceValues[index], doors[index] = value, P8(race) or Tp[race]
            keys[index] = tostring(player.UserId) .. ":" .. race
        end
        if not containsSelf then return nil, "config" end
        return {
            members = members, ids = ids, races = races,
            raceValues = raceValues, doors = doors, key = table.concat(keys, "|"),
        }
    end

    local function isPlayerAtOwnDoor(player, expectedRace, doorHint, now)
        now = now or S.lastClock or 0
        if not player or player.Parent ~= C3 then return false, false end
        local baseDoor = Tp[expectedRace]
        local dynDoor = doorHint or P8(expectedRace) or baseDoor
        local char = player.Character
        if player == th then
            if not char then return false, false end
            local alive, _, root = rq(char)
            if not alive or not root or root.AssemblyLinearVelocity.Magnitude > 12 then
                return false, false
            end
            local pos = root.Position
            if dynDoor and (pos - dynDoor).Magnitude <= 5.5 then return true, false end
            if baseDoor and (Vector3.new(pos.X, 0, pos.Z) - Vector3.new(baseDoor.X, 0, baseDoor.Z)).Magnitude <= 5.8
                and math.abs(pos.Y - baseDoor.Y) <= 10 then
                return true, false
            end
            return false, false
        end
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health <= 0 then
                S.streamOutSince[player] = nil
                return false, false
            end
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                S.streamOutSince[player] = nil
                if math.abs(root.Position.Y - 14895) < 450 then
                    S.inTempleAt[player] = now
                end
                if root.AssemblyLinearVelocity.Magnitude > 25 then
                    return false, false
                end
                local pos = root.Position
                if SQ(player) then return true, false end
                if dynDoor and (pos - dynDoor).Magnitude <= 15.0 then return true, false end
                if baseDoor and (Vector3.new(pos.X, 0, pos.Z) - Vector3.new(baseDoor.X, 0, baseDoor.Z)).Magnitude <= 15.5
                    and math.abs(pos.Y - baseDoor.Y) <= 16 then
                    return true, false
                end
                return false, false
            end
            local okP, piv = pcall(char.GetPivot, char)
            if okP and typeof(piv) == "CFrame" then
                local pPos = piv.Position
                if math.abs(pPos.Y - 14895) < 450 then
                    S.inTempleAt[player] = S.inTempleAt[player] or now
                end
                if dynDoor and (pPos - dynDoor).Magnitude <= 15.5 then return true, false end
                if baseDoor and (Vector3.new(pPos.X, 0, pPos.Z) - Vector3.new(baseDoor.X, 0, baseDoor.Z)).Magnitude <= 16.0
                    and math.abs(pPos.Y - baseDoor.Y) <= 18 then
                    return true, false
                end
            end
        end
        -- Far corridor streamed out by Roblox (>500..1,012 studs away): never wait on Helper HTTP confirmation!
        S.streamOutSince[player] = S.streamOutSince[player] or now
        local seenTemple = S.inTempleAt[player]
        if seenTemple and (now - seenTemple) < 180 and (now - S.streamOutSince[player]) >= 2.0 then
            return true, true
        end
        if S.selfParkedSince and (now - S.selfParkedSince) >= 3.2 then
            return true, true
        end
        return false, true
    end

    local function roster(mainId, now)
        now = now or nowServer() or 0
        local players = C3:GetPlayers()
        local main = nil
        if MB == "MAIN" and th.UserId == mainId then
            main = th
        else
            for _, p in ipairs(players) do
                if p.UserId == mainId and (SV(Iz, p.Name, p.DisplayName) or aC() == p) then
                    main = p
                    break
                end
            end
            if not main and not hQ(Iz) then
                for _, name in ipairs(Iz) do
                    local p = resolveName(name, players)
                    if p then main = p; break end
                end
            end
            if not main then main = aC() end
        end
        if not main then return nil, hQ(Iz) and "config" or "missing" end
        local mainRaceVal = Zc(main, "Data", "Race")
        local mainRace = mainRaceVal and tostring(mainRaceVal.Value) or ""
        if not Tp[mainRace] then return nil, "race" end

        local candidates = {}
        local added = {[main] = true}
        local function addCandidate(p, tierBonus)
            if not p or added[p] or p.Parent ~= C3 then return end
            local rv = Zc(p, "Data", "Race")
            local rc = rv and tostring(rv.Value) or ""
            if not Tp[rc] then return end
            local atDoor = isPlayerAtOwnDoor(p, rc, Tp[rc], now)
            local locOk = readLocalReady(p.UserId, rc, now)
            local inTemp = (S.inTempleAt[p] ~= nil and (now - S.inTempleAt[p]) < 180)
            if not inTemp and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    inTemp = (hrp.Position - Pe).Magnitude < 1300
                else
                    local okP, piv = pcall(p.Character.GetPivot, p.Character)
                    if okP and typeof(piv) == "CFrame" then
                        inTemp = math.abs(piv.Position.Y - 14895) < 450
                    end
                end
            end
            local score = tierBonus + ((atDoor or locOk) and 40 or (inTemp and 15 or 0))
            added[p] = true
            table.insert(candidates, {player = p, race = rc, score = score})
        end

        for _, hName in ipairs(LO) do
            local p = resolveName(hName, players)
            if p then addCandidate(p, 100) end
        end
        if #candidates < 2 then
            for _, p in ipairs(players) do
                if not added[p] and not SV(Iz, p.Name, p.DisplayName) then
                    local rv = Zc(p, "Data", "Race")
                    local rc = rv and tostring(rv.Value) or ""
                    if Tp[rc] then
                        local locOk = readLocalReady(p.UserId, rc, now)
                        local atDoor = isPlayerAtOwnDoor(p, rc, Tp[rc], now)
                        local inTemp = (S.inTempleAt[p] ~= nil and (now - S.inTempleAt[p]) < 180)
                        if not inTemp and p.Character then
                            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                            if hrp then
                                inTemp = (hrp.Position - Pe).Magnitude < 1300
                            else
                                local okP, piv = pcall(p.Character.GetPivot, p.Character)
                                if okP and typeof(piv) == "CFrame" then
                                    inTemp = math.abs(piv.Position.Y - 14895) < 450
                                end
                            end
                        end
                        if locOk or atDoor or inTemp or (MB == "HELP" and p == th) then
                            addCandidate(p, (atDoor or locOk) and 50 or 25)
                        end
                    end
                end
            end
        end
        if #candidates < 2 then
            return nil, "missing"
        end
        table.sort(candidates, function(a, b)
            if a.score ~= b.score then return a.score > b.score end
            return a.player.UserId < b.player.UserId
        end)

        local chosen = {}
        local usedRaces = {[mainRace] = true}
        local sawDupRace = false
        for _, c in ipairs(candidates) do
            if not usedRaces[c.race] then
                usedRaces[c.race] = true
                table.insert(chosen, c.player)
                if #chosen == 2 then break end
            else
                sawDupRace = true
            end
        end
        if #chosen < 2 then
            return nil, sawDupRace and "duplicate" or "missing"
        end
        if chosen[1].UserId > chosen[2].UserId then
            chosen[1], chosen[2] = chosen[2], chosen[1]
        end
        return buildTeamStruct({main, chosen[1], chosen[2]})
    end

    local function remoteReady()
        local folder = zs:FindFirstChild("Remotes")
        local remote = folder and folder:FindFirstChild("CommE")
        if remote and remote:IsA("RemoteEvent") then return remote end
        return nil
    end

    local function validPlan(plan, now)
        if type(plan) ~= "table" or plan.version ~= 1 or type(plan.id) ~= "string" or #plan.id > 180
            or plan.jobId ~= game.JobId or tonumber(plan.placeId) ~= game.PlaceId
            or type(plan.mainUserId) ~= "number" or type(plan.rosterKey) ~= "string"
            or type(plan.roster) ~= "table" or #plan.roster ~= 3
            or type(plan.races) ~= "table" or #plan.races ~= 3
            or type(plan.createdAt) ~= "number" or type(plan.fireAt) ~= "number"
            or plan.createdAt ~= plan.createdAt or plan.fireAt ~= plan.fireAt
            or plan.fireAt - plan.createdAt < 0.15 or plan.fireAt - plan.createdAt > 45
            or plan.createdAt > now + 2.0 or now - plan.fireAt > 40
            or (plan.stage ~= "prepare" and plan.stage ~= "commit" and plan.stage ~= "cancel") then
            return nil
        end
        if plan.roster[1] ~= plan.mainUserId then return nil end
        local byId = {}
        for _, p in ipairs(C3:GetPlayers()) do byId[p.UserId] = p end
        local members = {byId[plan.roster[1]], byId[plan.roster[2]], byId[plan.roster[3]]}
        if not members[1] or not members[2] or not members[3] then return nil end
        if MB == "HELP" then
            if th.UserId ~= plan.roster[2] and th.UserId ~= plan.roster[3] then return nil end
            if not (SV(Iz, members[1].Name, members[1].DisplayName) or aC() == members[1]
                or SV(LO, th.Name, th.DisplayName) or hQ(Iz)) then
                return nil
            end
        elseif th.UserId ~= plan.mainUserId then
            return nil
        end
        local team = buildTeamStruct(members)
        if not team or team.key ~= plan.rosterKey then return nil end
        for index = 1, 3 do
            if plan.roster[index] ~= team.ids[index] or plan.races[index] ~= team.races[index] then return nil end
        end
        return team
    end

    local function ready(team, now, fireWindow)
        streamCorridors(team)
        local remaining = 0
        local allOtherLocal = true
        for index, player in ipairs(team.members) do
            if player.Parent ~= C3 then return false, "missing", 0, false end
            if S.characters and S.characters[index] and player.Character and S.characters[index] ~= player.Character then
                return false, "character", 0, false
            end
            local raceValue = team.raceValues[index]
            local expectedRace = team.races[index]
            if not raceValue or not raceValue.Parent or tostring(raceValue.Value) ~= expectedRace then
                return false, "race", 0, false
            end
            local locReady, locReadyAt = false, 0
            if player ~= th then
                locReady, locReadyAt = readLocalReady(player.UserId, expectedRace, now)
                if not locReady then allOtherLocal = false end
            end
            local atDoor = locReady or isPlayerAtOwnDoor(player, expectedRace, team.doors[index], now)
            if not atDoor then
                return false, "door", 0, false
            end
            local record = recordFor(player, now)
            local effReadyAt = math.max(record.readyAt or 0, locReadyAt or 0)
            local refFireAt = (S.plan and S.plan.fireAt) or now
            local justFiredTogether = fireWindow and record.auraAt and record.auraAt >= refFireAt - 0.35
            if not justFiredTogether then
                if record.active then
                    return false, "cooldown", math.max(0.5, effReadyAt - now), false
                end
                remaining = math.max(remaining, effReadyAt - now)
            end
        end
        if remaining > 0 then return false, "cooldown", remaining, false end
        return true, nil, 0, allOtherLocal
    end

    local function capture(team)
        S.team = team
        S.characters = {}
        for index, player in ipairs(team.members) do S.characters[index] = player.Character end
    end

    local function touchDoor(race)
        if type(firetouchinterest) ~= "function" then return end
        local _, _, root = xK()
        local door = Zc(workspace, "Map", "Temple of Time", race .. "Corridor", "Door")
        if not root or not door then return end
        pcall(function()
            for _, item in ipairs(door:GetDescendants()) do
                if item:IsA("TouchTransmitter") and item.Parent and item.Parent:IsA("BasePart") then
                    firetouchinterest(root, item.Parent, 0)
                    firetouchinterest(root, item.Parent, 1)
                end
            end
        end)
    end

    local function fire(plan, team, now, isCatchup)
        local character, humanoid = xK()
        local rem = (S.remote and S.remote.Parent and S.remote) or remoteReady()
        if not character or not rem then cancel("remote_changed", now, false); return end
        S.remote = rem
        local stun = character:FindFirstChild("Stun")
        if stun and stun:IsA("NumberValue") then stun.Value = 0 end
        local busy = character:FindFirstChild("Busy")
        if busy and busy:IsA("BoolValue") then busy.Value = false end
        if humanoid and humanoid.Sit then humanoid.Sit = false end
        S.fired = true
        local roundId = (plan and plan.id) or ("direct:" .. tostring(math.floor(now * 10)))
        remember(roundId)
        local baseTime = (plan and plan.fireAt) or now
        for _, player in ipairs(team.members) do
            local record = recordFor(player, now)
            record.readyAt = math.max(record.readyAt, baseTime + COOLDOWN)
        end
        S.nextPlanAt = math.max(S.nextPlanAt, baseTime + COOLDOWN)
        writeLocalReady(S.intent and S.intent.race or tostring(tb("Race") or ""), now, baseTime + COOLDOWN, true)
        local ok = pcall(rem.FireServer, rem, "ActivateAbility")
        if not ok then cancel("activation_error", now, false); return end
        kS.TrialSyncFiredAt = os.clock()
        kS.TrialSyncFiredServerAt = now
        kS.TrialSyncFiredRoundId = roundId
        kS.TrialSyncFiredJobId = game.JobId
        kS.TrialSyncFiredCharacter = character
        kS.TrialSyncWaiting = false
        local myRace = S.intent and S.intent.race or tostring(tb("Race") or "")
        touchDoor(myRace)
        report(
            isCatchup and "Đã bật Tộc V3 ngay theo đội; đang mở cửa Trial..."
                or "Đã bật Tộc V3 trực tiếp (không cần chờ xác nhận); đang mở ải Trial...",
            "Race V3 activated directly; waiting for Trial countdown..."
        )
        task.delay(0.12, function()
            if not fg() or th.Character ~= character or game.JobId ~= kS.TrialSyncFiredJobId then return end
            touchDoor(myRace)
            local rec = S.records[th]
            if not (rec and rec.active) and not ((kS.CountAt or 0) > 0 and os.clock() - kS.CountAt < 10) then
                local st2 = character:FindFirstChild("Stun")
                if st2 and st2:IsA("NumberValue") then st2.Value = 0 end
                local bs2 = character:FindFirstChild("Busy")
                if bs2 and bs2:IsA("BoolValue") then bs2.Value = false end
                pcall(rem.FireServer, rem, "ActivateAbility")
            end
        end)
        task.delay(0.28, function()
            if fg() and th.Character == character then touchDoor(myRace) end
        end)
    end

    local function receiveHelperPlan(now)
        local localPlan = o6(doorPlanPath())
        local candidates = {localPlan, kS.TrialSyncInbox}
        for _, incoming in ipairs(candidates) do
            if type(incoming) == "table" and type(incoming.id) == "string" and not S.rejected[incoming.id] then
                local team = validPlan(incoming, now)
                if team then
                    if incoming.stage == "cancel" then
                        remember(incoming.id)
                        if S.plan and S.plan.id == incoming.id then
                            cancel("main_cancelled", now, false)
                            return
                        end
                    elseif now <= incoming.fireAt + MAX_LATE then
                        if S.plan and S.plan.id ~= incoming.id then
                            if incoming.createdAt > S.plan.createdAt or incoming.fireAt < S.plan.fireAt then
                                cancel("replaced_plan", now, false)
                            end
                        end
                        if not S.plan then
                            S.plan = copyPlan(incoming)
                            S.plan.stage = "commit"
                            capture(team)
                            S.remote = remoteReady()
                            S.armed, S.fired = true, false
                            return
                        end
                    end
                end
            end
        end
    end

    local function checkTeammateAuraCatchup(team, now)
        if S.fired or not team then return false end
        local myRec = recordFor(th, now)
        if myRec.active or (myRec.readyAt or 0) > now then return false end
        local myRace = S.intent and S.intent.race or tostring(tb("Race") or "")
        local atMyDoor = isPlayerAtOwnDoor(th, myRace, P8(myRace) or Tp[myRace], now)
        if not atMyDoor then return false end
        for _, member in ipairs(team.members) do
            if member ~= th then
                local rec = recordFor(member, now)
                if rec.active and rec.auraAt and (now - rec.auraAt) <= 2.8 then
                    fire(S.plan, team, now, true)
                    return true
                end
            end
        end
        return false
    end

    local function step(now)
        local published = kS.TrialSyncPlan
        if MB == "MAIN" and type(published) == "table" and published.stage == "cancel"
            and now - (published.cancelledAt or published.fireAt) > 6 then
            kS.TrialSyncPlan = nil
        end
        observe(now)
        if not S.intent then kS.TrialSyncWaiting = false; S.selfParkedSince = nil; return end
        kS.TrialSyncWaiting = not S.fired
        local intent = S.intent
        if not fg() or not l3.Enabled or not l3.AutoTrial or S.maintenanceBusy
            or (MB ~= "MAIN" and MB ~= "HELP") or intent.character ~= th.Character
            or intent.jobId ~= game.JobId or intent.placeId ~= game.PlaceId
            or (MB == "MAIN" and kS.Phase ~= "TRIAL_WAIT_TEAM")
            or tostring(tb("Race") or "") ~= intent.race or not Tj() then
            cancel("local_state_changed", now, true); return
        end
        if (kS.CountAt or 0) > 0 and os.clock() - kS.CountAt < 15 then
            S.failedAttempts = 0
            cancel("countdown_started", now, true); return
        end
        local nearDeadline = S.plan and not S.fired and S.plan.fireAt - now <= 0.30
        if not nearDeadline and zQ() then S.failedAttempts = 0; cancel("trial_entered", now, true); return end

        local myRec = recordFor(th, now)
        local moonOk = fullMoonNow()
        local atOwnDoor = isPlayerAtOwnDoor(th, intent.race, P8(intent.race) or Tp[intent.race], now)
        writeLocalReady(intent.race, now, myRec.readyAt or 0, atOwnDoor and moonOk)

        if not moonOk then
            S.selfParkedSince = nil
            cancel("moon_unavailable", now, false)
            report("Đã đứng sẵn sát cửa; bật V3 ngay khi Trăng Tròn lên (18:00).",
                "Pre-parked at door; activating V3 right at Full Moon rise (18:00).")
            return
        end

        if MB == "HELP" and not S.fired and now >= S.inboxAt then
            S.inboxAt = now + 0.06
            receiveHelperPlan(now)
        end

        local plan = S.plan
        local team, reason = S.team, nil
        if not team or (not nearDeadline and now >= S.rosterAt) then
            team, reason = roster(plan and plan.mainUserId or th.UserId, now)
            S.rosterAt = now + 0.16
            if team then S.team = team end
        end

        if not team then
            S.selfParkedSince = nil
            cancel(reason or "roster_changed", now, false)
            if reason == "duplicate" then
                report("Main và 2 Help phải dùng 3 tộc khác nhau để mở cửa Trial.",
                    "Main and both Helpers need three distinct races.")
            elseif reason == "config" then
                report("Điền tên Acc Main trong cấu hình để đồng bộ cửa.",
                    "Configure Main account name.")
            else
                report("Đang chờ đủ 3 acc (Main + 2 Help) vào Đền Thời Gian...",
                    "Waiting for Main and both Helpers inside Temple of Time...")
            end
            return
        end

        if atOwnDoor then
            S.selfParkedSince = S.selfParkedSince or now
        else
            S.selfParkedSince = nil
        end

        if plan and team.key ~= plan.rosterKey then cancel("roster_changed", now, false); return end

        if not S.fired and checkTeammateAuraCatchup(team, now) then
            return
        end

        if S.fired then
            local refAt = (plan and plan.fireAt) or (kS.TrialSyncFiredServerAt or now)
            if now - refAt > 4.6 then
                S.failedAttempts = S.failedAttempts + 1
                local callback = intent.callback
                cancel("trial_not_started", now, false)
                if type(callback) == "function" then
                    S.maintenanceBusy = true
                    task.spawn(function()
                        if fg() and l3.Enabled then pcall(callback) end
                        S.maintenanceBusy = false
                    end)
                end
            end
            return
        end

        local inFireWindow = plan ~= nil and (plan.fireAt - now) <= 0.30
        local isReady, failure, waitLeft, allOtherLocal = ready(team, now, inFireWindow)
        if not isReady then
            S.stableAt = nil
            if plan and failure ~= "door" then
                cancel(failure or "team_not_ready", now, false)
            elseif plan and failure == "door" and (plan.fireAt - now) <= 0.12 then
                cancel("door_unparked", now, false)
            end
            if failure == "cooldown" then
                report(string.format("Đang hồi Tộc V3 (còn %.0fs) rồi bật ngay...", math.ceil(waitLeft or 0)),
                    string.format("Waiting V3 cooldown (%.0fs) before direct trigger...", math.ceil(waitLeft or 0)))
            else
                report("Đang vào vị trí đủ 3 acc sát cửa tộc để bật V3 trực tiếp...",
                    "Positioning all 3 accounts at their race doors for direct V3...")
            end
            return
        end

        if not S.stableAt then S.stableAt = now end
        S.remote = (S.remote and S.remote.Parent and S.remote) or remoteReady()
        if not S.remote then
            report("Đang tải Remote CommE để bật Tộc V3...", "Waiting for CommE remote...")
            return
        end

        -- Zero Helper ACK confirmation: both Main and Helpers fire directly as soon as all 3 are at their doors!
        if not plan then
            if now < S.nextPlanAt or (now - S.stableAt) < 0.08 then return end
            if MB == "MAIN" then
                S.sequence = S.sequence + 1
                local fireAt = allOtherLocal and (now + LOCAL_LEAD) or (math.ceil((now + 0.18) / PULSE_STEP) * PULSE_STEP)
                plan = {
                    version = 1, id = tostring(bj) .. ":" .. tostring(S.sequence), stage = "commit",
                    jobId = game.JobId, placeId = game.PlaceId, mainUserId = th.UserId,
                    roster = team.ids, races = team.races, rosterKey = team.key,
                    createdAt = now, fireAt = fireAt,
                }
                S.plan, S.fired, S.armed = plan, false, true
                capture(team)
                publish(plan)
            elseif MB == "HELP" then
                receiveHelperPlan(now)
                plan = S.plan
                if not plan then
                    if allOtherLocal and (now - S.stableAt) < 0.45 then
                        return
                    end
                    local gridFire = math.ceil((now + 0.18) / PULSE_STEP) * PULSE_STEP
                    plan = {
                        version = 1, id = "pulse:" .. tostring(math.floor(gridFire * 10)), stage = "commit",
                        jobId = game.JobId, placeId = game.PlaceId, mainUserId = team.ids[1],
                        roster = team.ids, races = team.races, rosterKey = team.key,
                        createdAt = now, fireAt = gridFire,
                    }
                    S.plan, S.fired, S.armed = plan, false, true
                    capture(team)
                end
            end
        end

        local remaining = plan.fireAt - now
        if remaining < -MAX_LATE then cancel("missed_deadline", now, false); return end
        if remaining <= 0.02 then
            fire(plan, team, now, false)
        elseif remaining > 0.08 then
            report(string.format("Đủ 3 acc tại cửa! Bật Tộc V3 trực tiếp sau %.1fs...", remaining),
                string.format("All 3 at doors! Triggering V3 directly in %.1fs...", remaining))
        end
    end

    task.spawn(function()
        while fg() do
            local now = nowServer()
            if not now or (S.lastClock and now < S.lastClock - 0.1) then
                cancel("server_clock_unavailable", S.lastClock, false)
                report("Chờ đồng hồ server ổn định để bật V3.", "Waiting for reliable server clock.")
            else
                S.lastClock = now
                local ok, syncError = pcall(step, now)
                if not ok then kS.TrialSyncError = tostring(syncError); cancel("sync_check_failed", now, false) end
            end
            local remaining = S.plan and not S.fired and S.plan.fireAt - (now or 0) or nil
            if remaining and remaining > -0.2 and remaining < 0.45 then
                task.wait()
            else
                task.wait(S.intent and 0.04 or 0.25)
            end
        end
        cancel("script_stopped", S.lastClock, true)
    end)

    local function abortDoorMove()
        return JU() or PvpPhase.Waiting() or zQ() or (DJ() and not Tj())
    end

    pd = function(race, isMain, callback)
        if abortDoorMove() then
            cancel("round_in_progress", nowServer(), true)
            m1()
            return false
        end
        local door = P8(race)
        if not door then
            cancel("unsupported_race", nowServer(), true)
            Le(VL("Tộc " .. tostring(race) .. " không dùng cửa Đền Thời Gian!", "No Temple door for race " .. tostring(race)))
            return false
        end
        local _, _, root = xK()
        if not root then return false end
        if (root.Position - door).Magnitude > 255 and (root.Position - T2).Magnitude > 85 then
            if not OQ(T2, VL("Đang qua sảnh giữa Đền tới hành lang " .. race .. "...",
                "Routing through Temple center to " .. race .. " Corridor..."), 30, abortDoorMove) then return false end
        end
        if abortDoorMove() then
            cancel("round_in_progress", nowServer(), true)
            m1()
            return false
        end
        local _, _, current = xK()
        if not current then return false end
        if (current.Position - door).Magnitude > 2.6 then
            if not Qa(door, VL("Đang vào sát cửa tộc " .. race .. "...", "Moving to " .. race .. " Door..."), 2.2, nil, abortDoorMove, false) then
                return false
            end
        end
        if abortDoorMove() then
            cancel("round_in_progress", nowServer(), true)
            m1()
            return false
        end
        local character, _, parked = xK()
        if not parked or (parked.Position - door).Magnitude > 5.2 then return false end
        local rightDoor = Zc(workspace, "Map", "Temple of Time", race .. "Corridor", "Door", "Door", "RightDoor", "Union")
        local face = nil
        if rightDoor and rightDoor:IsA("BasePart") then
            local cand = Vector3.new(rightDoor.Position.X, door.Y, rightDoor.Position.Z)
            if (cand - door).Magnitude > 0.5 then face = cand end
        end
        if type(kS._HoldHoverAt) == "function" then
            kS._HoldHoverAt(door, face)
        else
            Qa(door, nil, 2.0, face, nil, true)
        end
        if face then
            parked.CFrame = CFrame.lookAt(door, face)
        else
            parked.CFrame = CFrame.new(door)
        end
        parked.AssemblyLinearVelocity = Vector3.zero
        parked.AssemblyAngularVelocity = Vector3.zero
        touchDoor(race)
        if not S.intent or S.intent.character ~= character or S.intent.race ~= race or S.intent.jobId ~= game.JobId then
            cancel("door_intent_changed", nowServer(), true)
            S.intent = {race = race, character = character, jobId = game.JobId, placeId = game.PlaceId, callback = callback}
            S.stableAt = nil
        else
            S.intent.callback = callback
        end
        kS.TrialSyncWaiting = not S.fired
        Le(kS.TrialSyncStatus or VL("Đã khóa sát cửa " .. race .. "; đủ 3 acc là bật Tộc V3 ngay...",
            "Locked at " .. race .. " door; triggering V3 immediately once all 3 are at doors..."))
        return true
    end
end
local yW={AAB=("Gear4"),BBA=("Gear4"),ABB=("Gear4 Gear2"),BAB=("Gear4 Gear3"),BAA=("Gear4 Gear2"),ABA=("Gear4 Gear3"),}
local 
function Wl(x_)if type(x_)~=("table")or type(x_.RaceDetails)~=("table")then
 return nil 
end
local OO=tonumber(x_.RaceLevel)or (0)if OO<(2)then
 return ("Gear1")
end
 if not x_.HadPoint then
 return nil 
end
local fL=x_.RaceDetails 
local rp=(tonumber(fL.A)or (0))+(tonumber(fL.B)or (0))if rp<=(2)then
 return ("Gear")..tostring(rp+(2))
end
local SO=fL.Gears or{}
local wd=yW[tostring(SO[(1)])..tostring(SO[(2)])..tostring(SO[(3)])]or ("")for NB,bz in ipairs({("Gear2"),("Gear3"),("Gear4")})do
 if not string.find(wd,bz,(1),true)then
 return bz 
end
end
 return nil 
end
local bc do
local nu=false 
local lw=(0)
local u3=("")
local v4ProgPath=S1 ..("/v4_prog_")..tostring(th.Name)..(".json")
local STAIR_FOOT_POS=Vector3 .new(28981.5,14888.4,-120.2)
local ANCIENT_CLOCK_FALLBACK=Vector3 .new(29551.0,15069.0,-85.0)
local function findAncientClock()
 CG()
 local tMap=Zc(workspace,("Map"),("Temple of Time"))
 local leverModel=tMap and tMap:FindFirstChild(("Lever"))
 local bestPos,bestPrompt,bestClick=nil,nil,nil
 local function partPos(inst)
  if not inst then return nil end
  if inst:IsA(("BasePart"))then return inst.Position end
  if inst:IsA(("Model"))then
   local okP,pv=pcall(inst.GetPivot,inst)
   if okP and typeof(pv)==("CFrame")then return pv.Position end
  end
  local p=inst.Parent
  while p and p~=workspace do
   if p:IsA(("BasePart"))then return p.Position end
   if p:IsA(("Model"))then
    local okP,pv=pcall(p.GetPivot,p)
    if okP and typeof(pv)==("CFrame")then return pv.Position end
   end
   p=p.Parent
  end
  return nil
 end
 if tMap then
  for _,d in ipairs(tMap:GetDescendants())do
   if(not leverModel or not d:IsDescendantOf(leverModel))then
    if d:IsA(("ProximityPrompt"))then
     local pp=partPos(d)
     if pp and(pp.X>(29050)or pp.Y>(14965))then
      bestPos,bestPrompt=pp,d break
     end
    elseif d:IsA(("ClickDetector"))and not bestClick then
     local cp=partPos(d)
     if cp and(cp.X>(29050)or cp.Y>(14965))then
      bestPos,bestClick=cp,d
     end
    end
   end
  end
  if not bestPos then
   for _,d in ipairs(tMap:GetDescendants())do
    if(d:IsA(("BasePart"))or d:IsA(("Model")))and(not leverModel or not d:IsDescendantOf(leverModel))then
     local nm=string.lower((tostring(d.Name or ("")):gsub(("%s+"),(""))))
     if string.find(nm,("templeclock"),(1),true)or string.find(nm,("ancientclock"),(1),true)or nm==("clock")then
      local cp=partPos(d)
      if cp then
       bestPos=cp
       bestPrompt=d:FindFirstChildWhichIsA(("ProximityPrompt"),true)
       bestClick=d:FindFirstChildWhichIsA(("ClickDetector"),true)
       break
      end
     end
    end
   end
  end
 end
 if not bestPos then
  local npcs=workspace:FindFirstChild(("NPCs"))
  if npcs then
   for _,n in ipairs(npcs:GetChildren())do
    local nm=string.lower((tostring(n.Name or ("")):gsub(("%s+"),(""))))
    if string.find(nm,("templeclock"),(1),true)or string.find(nm,("ancientclock"),(1),true)then
     bestPos=partPos(n)break
    end
   end
  end
 end
 return bestPos or ANCIENT_CLOCK_FALLBACK,bestPrompt,bestClick
end
local function interactAncientClock()
 if _g()~=("Sea3")then return false end
 if not Tj()then
  if not yp()then return false end
 end
 if type(th.RequestStreamAroundAsync)==("function")then
  pcall(th.RequestStreamAroundAsync,th,ANCIENT_CLOCK_FALLBACK,1.5)
 end
 local clkPos,clkPrompt,clkClick=findAncientClock()
 local _,_,hrp=xK()
 if hrp and(hrp.Position-clkPos).Magnitude>(280)and(hrp.Position-STAIR_FOOT_POS).Magnitude>(90)then
  OQ(STAIR_FOOT_POS,VL(("\196\144ang l\195\170n c\225\186\167u thang \196\144\225\187\147ng H\225\187\147 C\225\187\149..."),("Climbing stairs to Ancient Clock...")),(22))
  if type(th.RequestStreamAroundAsync)==("function")then
   pcall(th.RequestStreamAroundAsync,th,ANCIENT_CLOCK_FALLBACK,1.5)
  end
  clkPos,clkPrompt,clkClick=findAncientClock()
 end
 if not OQ(clkPos,VL(("\196\144ang t\225\187\155i \196\144\225\187\147ng H\225\187\147 C\225\187\149 g\225\186\175n Gear..."),("Moving to Ancient Clock to socket Gear...")),(7))then
  return false
 end
 clkPos,clkPrompt,clkClick=findAncientClock()
 if clkPrompt and type(fireproximityprompt)==("function")then
  pcall(fireproximityprompt,clkPrompt,(1))
 end
 if clkClick and type(fireclickdetector)==("function")then
  pcall(fireclickdetector,clkClick)
 end
 task.wait(0.28)
 return true
end
kS._VisitAncientClock=interactAncientClock
local function trySpendClockPoint(qi)
 local bi=Wl(qi)
 local tried={}
 local candidates={}
 local rLv=tonumber(type(qi)==("table")and qi.RaceLevel)or (0)
 local rDet=type(qi)==("table")and type(qi.RaceDetails)==("table")and qi.RaceDetails or{}
 local cntA=tonumber(rDet.A)or (0)
 local cntB=tonumber(rDet.B)or (0)
 local totalAB=cntA+cntB
 if rLv<(2)then
  table.insert(candidates,("Gear1"))
 end
 if bi and not table.find(candidates,bi)then
  table.insert(candidates,bi)
 end
 local slotOrder=(rLv>=(2)and totalAB>=(3))and{("Gear2"),("Gear3"),("Gear4"),("Gear1")}or{("Gear4"),("Gear3"),("Gear2"),("Gear1")}
 for _,sl in ipairs(slotOrder)do
  if not table.find(candidates,sl)then
   table.insert(candidates,sl)
  end
 end
 local spentSlot,spentKind=nil,nil
 for _,slot in ipairs(candidates)do
  if not(type(qi)==("table")and qi.HadPoint)then
   break
  end
  local pref=bT[slot]or ("Omega")
  local alt=(pref==("Alpha"))and ("Omega")or ("Alpha")
  -- On Trial 5 (totalAB == 3), one color is already maxed at 2/2, so try the missing color FIRST!
  local choices
  if slot==("Gear1")then
   choices={pref,alt,("A"),("B")}
  elseif totalAB>=(3)and cntA>=(2)and cntB<(2)then
   choices={("Omega"),("Alpha"),("B"),("A")}
  elseif totalAB>=(3)and cntB>=(2)and cntA<(2)then
   choices={("Alpha"),("Omega"),("A"),("B")}
  else
   choices={pref,alt,("A"),("B")}
  end
  for _,choice in ipairs(choices)do
   local key=slot..(":")..tostring(choice)
   if not tried[key]then
    tried[key]=true
    Le(VL(("\196\144ang g\225\186\175n Gear "),("Spending Gear "))..slot..(" (")..tostring(choice)..(")..."))
    Te(("TempleClock"),("SpendPoint"),slot,choice)
    local nextQi=Te(("TempleClock"),("Check"))
    if type(nextQi)==("table")then
     qi=nextQi
     if not qi.HadPoint then
      spentSlot,spentKind=slot,choice
      break
     end
    end
   end
  end
  if(type(qi)==("table")and qi.HadPoint)and slot==("Gear1")then
   Te(("TempleClock"),("SpendPoint"),("Gear1"))
   local nextQi=Te(("TempleClock"),("Check"))
   if type(nextQi)==("table")then
    qi=nextQi
    if not qi.HadPoint then
     spentSlot,spentKind=("Gear1"),pref
     break
    end
   end
  end
 end
 return qi,spentSlot,spentKind
end
local 
function lf()if Eb(("Awakening"))~=nil then
 return true 
end
local ba=th.Character if ba and(ba:FindFirstChild(("RaceEnergy"))~=nil or ba:FindFirstChild(("RaceTransformed"))~=nil)then
 return true 
end
 return false 
end
local 
function Fn(pE)if type(pE)~=("table")then
 return false 
end
 if(tonumber(pE.RaceLevel)or (0))>=(1)or pE.HadPoint==true then
 return true 
end
 if pE.Unlocked==true or pE.DoorOpen==true or pE.Pulled==true then
 return true 
end
local qX=pE.RaceDetails if type(qX)==("table")then
 if((tonumber(qX.A)or (0))+(tonumber(qX.B)or (0)))>(0)then
 return true 
end
 if type(qX.Gears)==("table")and next(qX.Gears)~=nil then
 return true 
end
end
 for CA,G5 in pairs(pE)do
 if type(G5)==("table")and G5~=qX then
 if(tonumber(G5 .RaceLevel)or (0))>=(1)or((tonumber(G5 .A)or (0))+(tonumber(G5 .B)or (0)))>(0)then
 return true 
end
end
end
 return false 
end
 bc=
function(Ud)if nu then
 if not Ud then
 return 
end
local Xs=os.clock()+2.5 while nu and os.clock()<Xs do
 task.wait(0.08)
end
 if nu then
 return 
end
end
 if not th:FindFirstChild(("Data"))or not zs:FindFirstChild(("Remotes"))then
 return 
end
 nu=true pcall(
function()if(o6(HS)or{}).Done==true then
 rM(false)
end
 if lf()then
 rM(true)
end
local jC=tostring(tb(("Race"))or (""))if jC~=("")and u3~=("")and jC~=u3 then
 kS.CurrentTier=(0)kS.GearCount=(0)kS.RaceLevel=(0)kS.UpgradeCode=nil kS.UpgradeCount=(0)kS.UpgradePrice=(0)kS.HasUnspentClockPoint=false kS.HasColorGear=false kS.ClockCheckedInSession=false kS.ClockVerifiedAtTop=false kS.ClockSpendFailCount=(0) 
end
 if jC~=("")then
 u3=jC 
 local savedAll=o6(v4ProgPath)
 local savedRace=type(savedAll)==("table")and savedAll[jC]or nil
 if type(savedRace)==("table")then
  if(tonumber(kS.GearCount)or (0))==(0)and(tonumber(savedRace.GearCount)or (0))>(0)then
   kS.GearCount=math.clamp(tonumber(savedRace.GearCount)or (0),(0),(4))
  end
  if(tonumber(kS.RaceLevel)or (0))==(0)and(tonumber(savedRace.RaceLevel)or (0))>(0)then
   kS.RaceLevel=tonumber(savedRace.RaceLevel)or (0)
  end
  if(tonumber(kS.CurrentTier)or (0))==(0)and(tonumber(savedRace.CurrentTier)or (0))>(0)then
   kS.CurrentTier=math.clamp(tonumber(savedRace.CurrentTier)or (0),(0),(6))
  end
  -- Only trust ColorGearClockVerified (recorded strictly from live TempleClock A+B >= 4)
  if savedRace.ColorGearClockVerified==true then
   kS.HasColorGear=true
  end
  if not kS.GearDetailText and type(savedRace.GearDetailText)==("string")and savedRace.GearDetailText~=("")then
   kS.GearDetailText=savedRace.GearDetailText 
  end
 end
end
local CY=_g()
local BZ,xX=nil,nil if CY==("Sea3")then
 if not kS.LeverPulled and yD()then
 rM(true)
end
local qi=Te(("TempleClock"),("Check"))if type(qi)==("table")then
local j7=type(qi.RaceDetails)==("table")and qi.RaceDetails or{}
local VF=tonumber(qi.RaceLevel)or (0)if Fn(qi)then
 rM(true)
end
  if Ud and qi.HadPoint and type(qi.RaceDetails)==("table")then
   qi,BZ,xX=trySpendClockPoint(qi)
   if type(qi)==("table")and qi.HadPoint and not kS.TrialSyncWaiting and not(kS.CountAt and(os.clock()-kS.CountAt<(16)))and not JU()and not PvpPhase.Waiting()and not zQ()and not(DJ()and not Tj())then
    if interactAncientClock()then
     qi=Te(("TempleClock"),("Check"))or qi
     qi,BZ,xX=trySpendClockPoint(qi)
     if type(qi)==("table")and qi.HadPoint then
      interactAncientClock()
      qi=Te(("TempleClock"),("Check"))or qi
      qi,BZ,xX=trySpendClockPoint(qi)
     end
    end
    if type(qi)==("table")and qi.HadPoint then
     kS.ClockSpendFailCount=(tonumber(kS.ClockSpendFailCount)or (0))+(1)
    else
     kS.ClockSpendFailCount=(0)
    end
   elseif not(type(qi)==("table")and qi.HadPoint)then
    kS.ClockSpendFailCount=(0)
   end
   -- If Trial 5 unlocked the spare opposite-color gear (A+B >= 4), restore the user's configured A-B-A active colors!
   local afterDetails=type(qi)==("table")and type(qi.RaceDetails)==("table")and qi.RaceDetails or nil
   local afterAB=afterDetails and((tonumber(afterDetails.A)or (0))+(tonumber(afterDetails.B)or (0)))or (0)
   if BZ and afterAB>=(4)and not(type(qi)==("table")and qi.HadPoint)then
    for _,slot in ipairs({("Gear2"),("Gear3"),("Gear4")})do
     if bT[slot]then
      Te(("TempleClock"),("SpendPoint"),slot,bT[slot])
     end
    end
    qi=Te(("TempleClock"),("Check"))or qi
   end
  end
  if Tj()then
   kS.ClockCheckedInSession=true
  end
  kS.HasUnspentClockPoint=(type(qi)==("table")and qi.HadPoint==true)or false
  if not kS.HasUnspentClockPoint then
   kS.ClockSpendFailCount=(0)
  end
 j7=(type(qi)==("table")and type(qi.RaceDetails)==("table")and qi.RaceDetails)or j7 VF=(type(qi)==("table")and tonumber(qi.RaceLevel))or VF kS.RaceLevel=VF 
local totalAB=(tonumber(j7 .A)or (0))+(tonumber(j7 .B)or (0))
local y_=(VF>=(2))and (1)or (0)kS.GearCount=math.min(y_+totalAB,(4))
 -- Authoritative check: ONLY A+B >= 4 on TempleClock means Trial 5 (Color-Swap Gear) is completed & socketed!
 kS.HasColorGear=(VF>=(2)and totalAB>=(4)and not kS.HasUnspentClockPoint)
 if type(j7 .Gears)==("table")and#j7 .Gears>(0)then
local e8={}for ZT=(1),#j7 .Gears do
 if j7 .Gears[ZT]~=nil and tostring(j7 .Gears[ZT])~=("")then
 table.insert(e8,tostring(j7 .Gears[ZT]))
end
end
 if#e8>(0)then
 kS.GearDetailText=table.concat(e8,("-"))
end
elseif totalAB>(0)then
 kS.GearDetailText=("A:")..tostring(tonumber(j7 .A)or (0))..("/B:")..tostring(tonumber(j7 .B)or (0))
else
 kS.GearDetailText=tostring(l3 .Main.Gear or ("A-B-A"))
end
end
local Jz,me,C7=Te(("UpgradeRace"),("Check"))kS.UpgradeCode=tonumber(Jz)kS.UpgradeCount=tonumber(me)or (0)kS.UpgradePrice=tonumber(C7)or (0)if kS.UpgradeCode~=nil and kS.UpgradeCode~=(9)then
 rM(true)
end
 -- Infer ONLY 1..4 main Gears from UpgradeRace("Check") when TempleClock is streamed out at Mainland (NEVER infer HasColorGear!):
 -- UpgradeCode 5 / 8 / (7 with Count >= 5 or Price >= 3000) => Trial 4 done (4/4 main Gears), 5 final trainings in progress or finished
 -- UpgradeCode 6 / (7 with Price < 3000) / (0 with Count >= 5) => Trial 3 done (3/4 Gears), 3 trainings for Trial 4
 if kS.UpgradeCode==(5)or kS.UpgradeCode==(8)or(kS.UpgradeCode==(7)and((tonumber(kS.UpgradeCount)or (0))>=(5)or(tonumber(kS.UpgradePrice)or (0))>=(3000)))then
  kS.RaceLevel=math.max(tonumber(kS.RaceLevel)or (0),(2))
  kS.GearCount=(4)
 elseif kS.UpgradeCode==(6)or kS.UpgradeCode==(7)or(kS.UpgradeCode==(0)and(tonumber(kS.UpgradeCount)or (0))>=(5))then
  kS.RaceLevel=math.max(tonumber(kS.RaceLevel)or (0),(2))
  kS.GearCount=math.max(tonumber(kS.GearCount)or (0),(3))
 elseif kS.UpgradeCode==(3)or kS.UpgradeCode==(4)or(kS.UpgradeCode==(0)and(tonumber(kS.UpgradeCount)or (0))>=(2))then
  kS.RaceLevel=math.max(tonumber(kS.RaceLevel)or (0),(2))
  kS.GearCount=math.max(tonumber(kS.GearCount)or (0),(2))
 elseif kS.UpgradeCode==(1)or kS.UpgradeCode==(2)or(kS.UpgradeCode==(0)and(tonumber(kS.UpgradeCount)or (0))>=(1))then
  kS.RaceLevel=math.max(tonumber(kS.RaceLevel)or (0),(2))
  kS.GearCount=math.max(tonumber(kS.GearCount)or (0),(1))
 end
 if(tonumber(kS.RaceLevel)or (0))>=(1)or(tonumber(kS.GearCount)or (0))>=(1)then
 Rv(tb(("Race")))
end
end
 if not kS.LeverPulled then
local MK=Te(("CheckTempleDoor"))if wI(MK)then
 kS.TempleDoorOpen=true if not kS.JustCollectedBlueGear then
 rM(true)
end
elseif CY==("Sea3")and(os.clock()-lw>=(15))then
 lw=os.clock()
local MO=Te(("GetTempleDoorState"))if MO==true or MO==(1)or(type(MO)==("table")and(MO.Open==true or MO.Unlocked==true or MO[(1)]==true))then
 kS.TempleDoorOpen=true if not kS.JustCollectedBlueGear then
 rM(true)
end
elseif wI(Te(("CheckTempleDoor")))or yD()then
 kS.TempleDoorOpen=true if not kS.JustCollectedBlueGear then
 rM(true)
end
end
end
end
 if kS.UpgradeCode==(5)then
 kS.GearCount=(4)kS.CurrentTier=(6)
elseif kS.GearCount>=(4)and((kS.UpgradeCode==(8)and(tonumber(kS.UpgradeCount)or (0))>=(6))or(kS.UpgradeCode==(7)and(tonumber(kS.UpgradePrice)or (0))>=(3250))or kS.HasColorGear)then
 kS.CurrentTier=(5)
elseif kS.GearCount>(0)then
 kS.CurrentTier=kS.GearCount 
elseif(tonumber(kS.RaceLevel)or (0))>=(1)or(kS.UpgradeCode~=nil and kS.UpgradeCode~=(9))or lf()then
 kS.CurrentTier=math.max(kS.CurrentTier,(1))
elseif CY==("Sea3")then
 kS.CurrentTier=(0)
end
 if CY==("Sea3")then
local uc=tostring(tb(("Race"))or (""))if uc~=("")then
 local savedAll=o6(v4ProgPath)or{}
 local prevEntry=type(savedAll[uc])==("table")and savedAll[uc]or{}
 local verifiedSwap=(kS.ClockCheckedInSession and kS.HasColorGear==true)or((not kS.ClockCheckedInSession)and prevEntry.ColorGearClockVerified==true)
 savedAll[uc]={GearCount=kS.GearCount,CurrentTier=kS.CurrentTier,RaceLevel=kS.RaceLevel,ColorGearClockVerified=(verifiedSwap==true),GearDetailText=kS.GearDetailText,UpdatedAt=os.time()}
 Qy(v4ProgPath,savedAll)
 kS.BaselineTierByRace=kS.BaselineTierByRace or{}if kS.BaselineTierByRace[uc]==nil then
 kS.BaselineTierByRace[uc]=kS.CurrentTier 
elseif kS.BaselineTierByRace[uc]==(0)and kS.CurrentTier>=(1)then
 kS.BaselineTierByRace[uc]=kS.CurrentTier Ik(("\240\159\140\159 \196\144\195\163 M\225\187\159 Kho\195\161 Th\225\187\169c T\225\187\137nh T\225\187\153c V4 (Tier 1)!"),("\196\144\195\163 ho\195\160n th\195\160nh \225\186\163i Trial & v\195\178ng PvP \196\145\225\186\167u ti\195\170n, m\225\187\159 kho\195\161 th\225\187\169c t\225\187\137nh **")..uc..(" V4**."),(15844367),("v4_tier1_")..uc)
end
 if BZ then
local Uk=math.clamp(tonumber(l3 .Main and l3 .Main.Tier)or (6),(1),(6))
local xQ=(kS.UpgradeCode==(5)and kS.GearCount>=(4))or(kS.CurrentTier>=Uk)if not xQ then
local cF=(kS.GearCount>=(4))and (" \196\144\195\163 g\225\186\175n \196\145\225\187\167 **4/4 Gear**, chuy\225\187\131n sang Train n\195\162ng Max Tier cu\225\187\145i!")or ("")Ik(("\226\154\153\239\184\143 \196\144\195\163 M\225\187\159 Kho\195\161 & G\225\186\175n Xong Gear M\225\187\155i (")..tostring(kS.GearCount)..("/4)!"),("\196\144\195\163 ho\195\160n th\195\160nh Trial/PvP v\195\160 g\225\186\175n **")..tostring(BZ)..(" (")..tostring(xX)..(")** theo c\225\186\165u h\195\172nh `")..tostring(l3 .Main.Gear)..("`.")..cF,(5814783),("gear_")..uc..("_")..tostring(BZ))
end
end
end
end
 kS.StatusSynced=true 
end
)nu=false 
end
end
local 
function Mg()bc(true)
end
local 
function Wm(tz)for iP,aF in ipairs(tz:GetDescendants())do
 if aF:IsA(("MeshPart"))and aF.Transparency<(1)then
 if aF.Name==("Part")or string.find(aF.MeshId,("10153114969"),(1),true)then
 return aF 
end
end
end
 return nil 
end
local 
function Yy(GY)for t3,ou in ipairs(GY:GetDescendants())do
 if ou:IsA(("MeshPart"))and string.find(ou.MeshId,("6745037796"),(1),true)then
 return ou 
end
end
 return nil 
end
local 
function tD()if _g()~=("Sea3")then
 Le(VL(("\196\144ang qua Sea 3 \196\145\225\187\131 ki\225\187\131m tra / G\225\186\161t C\225\186\167n..."),("Traveling to Sea 3 for Lever...")))nb(("Sea3"))task.wait((10))return 
end
 bc(true)if kS.LeverPulled and not kS.JustCollectedBlueGear then
 return 
end
 if wI(Te(("CheckTempleDoor")))or yD()then
 kS.TempleDoorOpen=true if yD()and not kS.JustCollectedBlueGear then
 rM(true)Le(VL(("\196\144\195\163 x\195\161c nh\225\186\173n C\225\186\167n G\225\186\161t \196\144\225\187\129n Th\225\187\157i Gian \196\145\195\163 m\225\187\159 s\225\186\181n!"),("Confirmed Temple Lever already pulled!")))return 
end
 if yp()then
 if yD()and not kS.JustCollectedBlueGear then
 rM(true)Le(VL(("\196\144\195\163 x\195\161c nh\225\186\173n C\225\186\167n G\225\186\161t \196\144\225\187\129n Th\225\187\157i Gian \196\145\195\163 m\225\187\159 s\225\186\181n!"),("Confirmed Temple Lever already pulled!")))return 
end
local bR=Zc(workspace,("Map"),("Temple of Time"),("Lever"))
local Qw=bR and(Zc(bR,("Prompt"),("ProximityPrompt"))or bR:FindFirstChildWhichIsA(("ProximityPrompt"),true))if Qw and Qw.Enabled then
local ZW=bR:FindFirstChild(("Part"))
local UG=(ZW and ZW:IsA(("BasePart"))and ZW.Position)or wH if OQ(UG,VL(("\196\144ang bay t\225\187\155i G\225\186\161t C\225\186\167n \196\144\225\187\129n Th\225\187\157i Gian..."),("Moving to Temple Lever...")),(7))then
 if type(fireproximityprompt)==("function")then
 pcall(fireproximityprompt,Qw,(1))
end
 task.wait((2))kS.JustCollectedBlueGear=false rM(true)Ik(("\240\159\148\147 \196\144\195\163 G\225\186\161t C\225\186\167n \196\144\225\187\129n Th\225\187\157i Gian!"),("T\195\160i kho\225\186\163n \196\145\195\163 m\225\187\159 c\225\187\173a \196\144\225\187\129n Th\225\187\157i Gian v\195\160 g\225\186\161t c\225\186\167n ho\195\160n t\225\186\165t."),(3447003),("lever_pulled"))Le(VL(("\196\144\195\163 G\225\186\161t C\225\186\167n xong! Chuy\225\187\131n sang Trial / Train V4..."),("Lever Pulled! Moving to Trial...")))
end
else
 kS.JustCollectedBlueGear=false rM(true)Le(VL(("\196\144\195\163 m\225\187\159 c\225\187\173a \196\144\225\187\129n Th\225\187\157i Gian & G\225\186\161t C\225\186\167n t\225\187\171 tr\198\176\225\187\155c! Chuy\225\187\131n sang Trial / Train V4..."),("Temple Lever already pulled! Moving to Trial...")))
end
end
 return 
end
local YN=Te(("RaceV4Progress"),("Check"))if YN==(1)or YN==(2)or YN==(3)then
 if not jI(("Mirror Fractal"))or not jI(("Valkyrie Helm"))then
 pO(true)
end
 if not jI(("Mirror Fractal"))or not jI(("Valkyrie Helm"))then
 Le(VL(("Thi\225\186\191u Mirror Fractal ho\225\186\183c Valkyrie Helm \196\145\225\187\131 m\225\187\159 phong \225\186\165n \196\144\225\187\129n Th\225\187\157i Gian!"),("Missing Mirror Fractal or Valkyrie Helm!")))task.wait((5))return 
end
 V5(("PULL_LEVER"),false)if YN==(1)then
 Le(VL(("B\225\186\175t \196\145\225\186\167u nhi\225\187\135m v\225\187\165 \196\144\225\187\129n Th\225\187\157i Gian (Sealed King)..."),("Starting Race V4 Temple quest...")))Te(("RaceV4Progress"),("Begin"))task.wait((1))return 
elseif YN==(2)then
 Le(VL(("V\195\160o \196\144\225\187\129n Th\225\187\157i Gian l\225\186\167n \196\145\225\186\167u..."),("Entering Temple of Time...")))yp()task.wait((1))return 
elseif YN==(3)then
 Le(VL(("N\195\179i chuy\225\187\135n ho\195\160n t\225\186\165t m\225\187\159 phong \225\186\165n..."),("Continuing RaceV4Progress...")))Te(("RaceV4Progress"),("Continue"))task.wait((1))return 
end
end
 if YN==(4)and not kS.CheckedInsideTempleOnce then
 kS.CheckedInsideTempleOnce=true Le(VL(("\196\144ang v\195\160o \196\144\225\187\129n Th\225\187\157i Gian ki\225\187\131m tra tr\225\186\161ng th\195\161i C\225\186\167n G\225\186\161t..."),("Entering Temple of Time to verify Lever state...")))if yp()then
 task.wait(0.8)Te(("GetTempleDoorState"))if yD()or wI(Te(("CheckTempleDoor")))then
 kS.JustCollectedBlueGear=false rM(true)Le(VL(("\196\144\195\163 x\195\161c nh\225\186\173n \196\144\225\187\129n Th\225\187\157i Gian \196\145\195\163 g\225\186\161t c\225\186\167n t\225\187\171 tr\198\176\225\187\155c!"),("Confirmed Temple Lever already pulled!")))return 
end
end
end
 if not jI(("Mirror Fractal"))then
 pO(true)if not jI(("Mirror Fractal"))then
 Le(VL(("Thi\225\186\191u Mirror Fractal \196\145\225\187\131 c\225\187\153ng h\198\176\225\187\159ng B\195\161nh R\196\131ng Xanh tr\195\170n \196\144\225\186\163o Mirage!"),("Missing Mirror Fractal for Mirage Blue Gear!")))task.wait((5))return 
end
end
 V5(("PULL_LEVER"),false)
local d8=Zc(workspace,("Map"),("MysticIsland"))if not d8 then
local hN=S1 ..("/finder_expect_")..tostring(th.Name)..(".json")
local Jv=o6(hN)if type(Jv)==("table")and tostring(Jv.jobId or (""))~=("")and string.lower(tostring(Jv.jobId))==string.lower(tostring(game.JobId))and Jv.api==("Mirage Island")and math.abs(os.time()-(tonumber(Jv.at)or (0)))<(120)then
 Le(VL(("\196\144\195\163 v\195\160o Server c\195\179 \196\144\225\186\163o Mirage! \196\144ang \196\145\225\187\163i t\225\186\163i Map MysticIsland..."),("Arrived in Mirage server! Waiting for MysticIsland map...")))
local j_=os.clock()while fg()and not d8 and(os.clock()-j_)<8.0 do
 task.wait(0.4)d8=Zc(workspace,("Map"),("MysticIsland"))
end
 Qy(hN,{jobId=(""),api=(""),at=(0)})
end
end
 if not d8 then
 Dy(VL(("T\195\172m \196\144\225\186\163o B\195\173 \225\186\168n (Mirage Island) l\225\186\165y B\195\161nh R\196\131ng Xanh"),("Finding Mirage Island for Blue Gear")),(9),true,("Mirage Island"))return 
end
local t9=Wm(d8)if t9 then
 if OQ(t9 .Position,VL(("\196\144ang nh\225\186\183t B\195\161nh R\196\131ng Xanh (Blue Gear)!"),("Collecting Blue Gear!")),(4))then
local vU,sd,my=xK()if my and type(firetouchinterest)==("function")then
 pcall(firetouchinterest,my,t9,(0))task.wait()pcall(firetouchinterest,my,t9,(1))
end
 task.wait((2))if not t9 .Parent or t9 .Transparency>=(1)then
 kS.JustCollectedBlueGear=true Te(("GetTempleDoorState"))Ik(("\240\159\146\160 \196\144\195\163 Nh\225\186\183t Xong B\195\161nh R\196\131ng Xanh!"),("\196\144\195\163 c\225\187\153ng h\198\176\225\187\159ng Tr\196\131ng tr\195\170n \196\144\225\186\163o Mirage v\195\160 nh\225\186\183t th\195\160nh c\195\180ng **Blue Gear**."),(3447003),("blue_gear_collected"))
else
 kS.JustCollectedBlueGear=true Te(("GetTempleDoorState"))
end
end
 return 
end
local jM=Yy(d8)if jM then
local uJ=(jM.CFrame*CFrame.new((0),211.88,(0))).Position if OQ(uJ,VL(("\196\144ang l\195\170n \196\145\225\187\137nh Mirage nh\195\172n Tr\196\131ng..."),("Moving to Mirage Peak...")),(9))then
 if WF.ClockTime>(6)and WF.ClockTime<(18)then
 Le(VL(("\196\144ang \196\145\225\187\163i tr\225\187\157i t\225\187\145i tr\195\170n \196\145\225\186\163o Mirage..."),("Waiting for Night on Mirage...")))task.wait((3))return 
end
local k4,N7,HC=xK()
local AJ=workspace.CurrentCamera if HC and AJ then
 m1()
local te=WF:GetMoonDirection()HC.CFrame=CFrame.lookAt(HC.Position,HC.Position+te)AJ.CFrame=CFrame.lookAt(AJ.CFrame.Position,AJ.CFrame.Position+te)Le(VL(("\196\144ang nh\195\172n Tr\196\131ng & b\225\186\173t T\225\187\153c V3 c\225\187\153ng h\198\176\225\187\159ng..."),("Looking at Moon & activating V3...")))HU()task.wait(2.5)Te(("GetTempleDoorState"))
end
end
 return 
end
 OQ(d8:GetPivot().Position+Vector3 .new((0),(280),(0)),VL(("\196\144ang bay t\225\187\155i \196\144\225\186\163o Mirage..."),("Flying to Mirage Island...")),(150))
end
local ZB={{Name=("Diamond"),Pos=Vector3 .new(-1576.71,198.59,13.72)},{Name=("Jeremy"),Pos=Vector3 .new(2006.92,448.95,853.98)},{Name=("Orbitus"),Pos=Vector3 .new(-2172.73,103.32,-4015.02)},}
local l0={}
local ghostMobSkip=setmetatable({},{__mode=("k")})
local patrolIdx=(0)
local lastPatrolStepAt=(0)
local 
function Mh(iu,Xy)
local oy=workspace:FindFirstChild(("Enemies"))if not oy then
 return nil 
end
local nowM=os.clock()
local Td,kK=nil,math.huge 
local fallbackMob,fallbackDist=nil,math.huge
local YA,cM,rK=xK()
local xE=Xy or(rK and rK.Position)or nil for ff,QN in ipairs(oy:GetChildren())do
 if iu[QN.Name]and not C3:GetPlayerFromCharacter(QN)then
local eg,cY,SH=rq(QN)if eg and SH and SH.Position.Y>-(250)then
 if not xE then
 return QN 
end
local vX=(SH.Position-xE).Magnitude
local skipUntil=ghostMobSkip[QN]
if skipUntil and nowM<skipUntil then
 if vX<fallbackDist then fallbackDist=vX fallbackMob=QN end
elseif vX<kK then
 kK=vX Td=QN 
end
end
end
end
 return Td or fallbackMob 
end
local 
function LT(uw)
local BD=Mh(uw)if BD then
 return BD 
end
 for FI,AI in ipairs(zs:GetChildren())do
 if uw[AI.Name]and rq(AI)then
 return AI 
end
end
 return nil 
end
local 
function uy(G9)
local zU=Zc(workspace,("_WorldOrigin"),("EnemySpawns"))if not zU then
 return nil 
end
local spawns={}
for cm,R3 in ipairs(zU:GetChildren())do
local w4=(R3 .Name:gsub(("%s*%[Lv%.?%s*%d+%]%s*"),("")):gsub(("^%s+"),("")):gsub(("%s+$"),("")))if G9[R3 .Name]or G9[w4]then
local i6=R3:IsA(("BasePart"))and R3 .Position or R3:GetPivot().Position 
table.insert(spawns,i6)
end
end
if#spawns==(0)then return nil end
if(os.clock()-lastPatrolStepAt)>=1.6 then
 lastPatrolStepAt=os.clock()
 patrolIdx=(patrolIdx%#spawns)+(1)
end
if patrolIdx<(1)or patrolIdx>#spawns then patrolIdx=(1)end
return spawns[patrolIdx]
end
local function hasKataHazardNear(pos)
 local wo=workspace:FindFirstChild(("_WorldOrigin"))
 if not wo then return false end
 for _,ch in ipairs(wo:GetChildren())do
  local nm=ch.Name
  if nm==("Ring")or nm==("MochiSwirl")or string.find(nm,("Mochi"),(1),true)then
   local hp=ch:IsA(("BasePart"))and ch.Position or(ch:IsA(("Model"))and ch:GetPivot().Position)or nil
   if hp and(hp-pos).Magnitude<(55)then
    return true
   end
  end
 end
 return false
end
local 
function eM(wo,zA,Z6,UD)
local cX={}for i7,a3 in ipairs(wo)do
 cX[a3]=true 
end
local tU=Mh(cX)if not tU then
local uG=nil for rD,kk in ipairs(zs:GetChildren())do
 if cX[kk.Name]then
local M2,hX,nY=rq(kk)if M2 and nY and nY.Position.Y>-(100)then
 uG=nY.Position break 
end
end
end
local zP=uy(cX)or uG or zA if zP then
 if type(th.RequestStreamAroundAsync)==("function")then
  pcall(th.RequestStreamAroundAsync,th,zP,1.5)
 end
 local waitSpot=Vector3 .new(zP.X,math.max(zP.Y,(8))+(18),zP.Z)
 Qa(waitSpot,Z6,(22),nil,UD,false)
end
 tU=Mh(cX)if not tU then
 return false 
end
end
local Ec,ci,jo=rq(tU)if not Ec or not ci or not jo then
 return false 
end
local isKataBoss=(tU.Name==("Cake Prince")or tU.Name==("Dough King"))
local hoverOffset=isKataBoss and 14.5 or 13.0
-- Lock cluster anchor without upward baseMobY ratcheting so player NEVER drifts out of M1 range!
local anchorPos=jo.Position
local CM=Vector3 .new(anchorPos.X,anchorPos.Y+hoverOffset,anchorPos.Z)
local RL,wT,cT=xK()if cT and(cT.Position-CM).Magnitude>(48)then
 if not Qa(CM,Z6,(18),nil,UD,false)then
 return false 
end
else
 Qa(CM,Z6,(18),nil,UD,true)
end
local LZ=os.clock()
local lastDmgAt=os.clock()
local bestHp=ci.Health
while fg()and l3 .Enabled and not k3()and(os.clock()-LZ)<6.0 do
 if UD and UD()then
 break 
end
local DZ,ZC,op=rq(tU)if not DZ or not ZC or not op or op.Position.Y<=-(180)or not tU:IsDescendantOf(workspace)then
 break 
end
local BR,ul,CT=xK()if not BR or not CT then
 break 
end
 if ZC.Health<bestHp then
  bestHp=ZC.Health
  lastDmgAt=os.clock()
 elseif(os.clock()-lastDmgAt)>=2.6 and(CT.Position-op.Position).Magnitude<(32)then
  -- Zero-damage desynced ghost mob: skip for 10s and stream fresh mobs!
  ghostMobSkip[tU]=os.clock()+10.0
  break
 end
 if not isKataBoss and(Vector3 .new(op.Position.X,(0),op.Position.Z)-Vector3 .new(anchorPos.X,(0),anchorPos.Z)).Magnitude>(38)then
  anchorPos=op.Position
 elseif isKataBoss then
  anchorPos=op.Position
 end
 local targetY=op.Position.Y+hoverOffset
 if isKataBoss and hasKataHazardNear(op.Position)then
  targetY=op.Position.Y+36.0
 end
 local hoverPos=Vector3 .new(op.Position.X,targetY,op.Position.Z)
 local bringPos=Vector3 .new(anchorPos.X,op.Position.Y,anchorPos.Z)
 if(CT.Position-hoverPos).Magnitude>(65)then
  Qa(hoverPos,Z6,(18),nil,UD,false)
 else
  Qa(hoverPos,Z6,(18),nil,UD,true)
  CT.AssemblyLinearVelocity=Vector3 .zero CT.AssemblyAngularVelocity=Vector3 .zero 
  if kS.Phase==("TRAINING")then
   local rEn=BR:FindFirstChild(("RaceEnergy"))
   local rTr=BR:FindFirstChild(("RaceTransformed"))
   if rEn and rEn.Value>=(1)and not(rTr and rTr.Value)then
    L4()
   end
  end
  local zv=isKataBoss and{}or sw(bringPos,cX,(295),nil,nil,tU)
  O7(tU,zv)
 end
 task.wait(0.07)
end
 return true 
end
local Yx=setmetatable({},{__mode=("k")})
local Yj=nil 
local 
function FL(ne)
local SZ=os.clock()
local Qb,WH=nil,math.huge 
local aU=Wu:GetTagged(("_ChestTagged"))if#aU==(0)then
local gj=workspace:FindFirstChild(("ChestModels"))if gj then
 aU=gj:GetDescendants()
else
local Tn=workspace:FindFirstChild(("Map"))aU=Tn and Tn:GetDescendants()or{}
end
end
 for tw,lH in ipairs(aU)do
local zO=nil if lH:IsA(("BasePart"))then
 if string.find(lH.Name,("Chest"),(1),true)or Wu:HasTag(lH,("_ChestTagged"))then
 zO=lH 
end
elseif lH:IsA(("Model"))and string.find(lH.Name,("Chest"),(1),true)then
 zO=lH.PrimaryPart or lH:FindFirstChildWhichIsA(("BasePart"))
end
 if zO and zO.Parent and zO.Transparency<(1)then
local ql=Yx[zO]if not ql or(SZ-ql>(30))then
local Ig=(zO.Position-ne).Magnitude if Ig<WH then
 Qb,WH=zO,Ig 
end
end
end
end
 return Qb 
end
local 
function Jj()if _g()~=("Sea2")then
 Le(VL(("\196\144ang qua Sea 2 \196\145\225\187\131 n\195\162ng T\225\187\153c V2 / V3..."),("Traveling to Sea 2 for Race V2/V3...")))nb(("Sea2"))task.wait((10))return 
end
 V5(("UPGRADE_V2_V3"),false)
local d6=Zc(th,("Data"),("Race"),("Evolved"))
local gq=(not d6)and Te(("Alchemist"),("1"))or-(2)if not d6 and gq~=-(2)then
 if gq==(0)then
 if OQ(PU,VL(("Nh\225\186\173n nhi\225\187\135m v\225\187\165 T\225\187\153c V2 (Alchemist)..."),("Taking Race V2 quest...")),(8))then
 Te(("Alchemist"),("2"))
end
 return 
elseif gq==(2)then
 if OQ(PU,VL(("Tr\225\186\163 nhi\225\187\135m v\225\187\165 l\195\170n T\225\187\153c V2..."),("Completing Race V2...")),(8))then
 Te(("Alchemist"),("3"))task.wait(0.6)
local tS=tostring(tb(("Race"))or (""))if Zc(th,("Data"),("Race"),("Evolved"))or Te(("Alchemist"),("1"))==-(2)then
 Ik(("\226\156\133 \196\144\195\163 N\195\162ng C\225\186\165p Xong T\225\187\153c V2!"),("\196\144\195\163 ho\195\160n th\195\160nh nhi\225\187\135m v\225\187\165 Alchemist v\195\160 l\195\170n **")..tS..(" V2**."),(3066993),("v2_")..tS)
end
end
 return 
elseif gq==(1)then
local fO=workspace:FindFirstChild(("Flower2"))
local pR=workspace:FindFirstChild(("Flower1"))if not Eb(("Flower 2"))and fO and fO.Transparency<(1)then
 OQ(fO.Position,VL(("\196\144ang nh\225\186\183t Hoa \196\144\225\187\143 (Flower 2)..."),("Picking Flower 2...")),(3))return 
end
 if not Eb(("Flower 3"))then
 eM({("Swan Pirate")},Vector3 .new(967.17,72.97,1180.76),VL(("\196\144ang \196\145\195\161nh Swan Pirate l\225\186\165y Hoa V\195\160ng..."),("Farming Flower 3...")))return 
end
 if not Eb(("Flower 1"))then
 if pR and pR.Transparency<(1)then
 OQ(pR.Position,VL(("\196\144ang nh\225\186\183t Hoa Xanh (Flower 1)..."),("Picking Flower 1...")),(3))
else
 OQ(Vector3 .new(-(382),(73),(290)),VL(("\196\144\225\187\163i ban \196\145\195\170m \196\145\225\187\131 m\225\187\141c Hoa Xanh (Flower 1)..."),("Waiting Night for Flower 1...")),(20))task.wait((3))
end
 return 
end
 return 
else
local VO=Te(("BartiloQuestProgress"))if type(VO)==("table")and not VO.DidPlates then
 if VO.KilledSpring then
local _H=Zc(workspace,("Map"),("Dressrosa"),("BartiloPlates"))if _H then
 for Ab=(1),(8)do
 if not fg()or not l3 .Enabled or not xK()then break end
local BI=_H:FindFirstChild(("Plate")..Ab)if BI then
 OQ(BI:GetPivot().Position,VL(("Gi\225\186\171m \195\180 Bartilo ")..Ab..("/8..."),("Stepping Bartilo plate ")..Ab),(3))task.wait(0.25)
end
end
else
 OQ(Vector3 .new(-1837.7,(11),1667.96),VL(("Bay t\225\187\155i khu \195\180 ch\225\187\175 Bartilo..."),("Moving to Bartilo Plates...")),(25))
end
elseif VO.KilledBandits then
 eM({("Jeremy")},Vector3 .new(2006.92,448.95,853.98),VL(("\196\144ang h\225\186\161 Boss Jeremy (Bartilo)..."),("Killing Jeremy...")))
else
 if OQ(Vector3 .new(-461.5,72.3,300.3),VL(("Nh\225\186\173n nhi\225\187\135m v\225\187\165 Bartilo..."),("Taking Bartilo quest...")),(9))then
 Te(("StartQuest"),("BartiloQuest"),(1))
end
 eM({("Swan Pirate")},Vector3 .new(967.17,72.97,1180.76),VL(("\196\144\195\161nh 50 Swan Pirate (Bartilo)..."),("Farming Swan Pirates...")))
end
 return 
end
end
end
local bC=tostring(tb(("Race"))or (""))
if bC~=("Cyborg")then xp=false end
local vL=Te(("Wenlocktoad"),("1"))if vL==-(2)then
 xp=false Rv(bC)return 
elseif vL==(0)then
 xp=false table.clear(l0)if OQ(vN,VL(("Nh\225\186\173n nhi\225\187\135m v\225\187\165 T\225\187\153c V3 (Arowe)..."),("Taking Race V3 quest (Arowe)...")),(8))then
 Te(("Wenlocktoad"),("2"))
end
 return 
elseif vL==(2)then
 xp=false if OQ(vN,VL(("Tr\225\186\163 nhi\225\187\135m v\225\187\165 m\225\187\159 kho\195\161 T\225\187\153c V3!"),("Unlocking Race V3!")),(8))then
 Te(("Wenlocktoad"),("3"))task.wait(0.6)if Te(("Wenlocktoad"),("1"))==-(2)then
 Rv(bC)Ik(("\226\154\161 \196\144\195\163 M\225\187\159 Kho\195\161 Xong T\225\187\153c V3!"),("\196\144\195\163 ho\195\160n th\195\160nh nhi\225\187\135m v\225\187\165 Arowe v\195\160 m\225\187\159 kho\195\161 **")..bC..(" V3**."),(3447003),("v3_")..bC)
end
end
 return 
elseif vL==(1)then
local v9=tostring(tb(("Race"))or (""))if v9==("Human")then
 for L6,FM in ipairs(ZB)do
 if not l0[FM.Name]and LT({[FM.Name]=true})then
 Yj=nil eM({FM.Name},FM.Pos,VL(("Nhi\225\187\135m v\225\187\165 Human V3: H\225\186\161 ")..FM.Name,("Human V3: Killing ")..FM.Name))if not LT({[FM.Name]=true})then
 l0[FM.Name]=true 
end
 return 
end
end
 Yj=Yj or os.clock()if MB==("MAIN")and(os.clock()-Yj>=(10))then
 Yj=nil Dy(VL(("Human V3: T\195\172m server c\195\179 Boss Diamond / Jeremy / Orbitus"),("Human V3: Finding boss server")),(9))return 
end
 Le(VL(("\196\144ang \196\145\225\187\163i Boss Diamond / Jeremy / Orbitus h\225\187\147i sinh..."),("Waiting Human V3 bosses...")))task.wait((3))
elseif v9==("Mink")then
local Fl,Xg,rL=xK()if rL then
local dv=FL(rL.Position)if dv and OQ(dv.Position,VL(("Nhi\225\187\135m v\225\187\165 Mink V3: Nh\225\186\183t R\198\176\198\161ng..."),("Mink V3: Collecting Chests...")),(3))then
 Yx[dv]=os.clock()
local ux,nh,Jy=xK()if Jy and type(firetouchinterest)==("function")then
 pcall(firetouchinterest,Jy,dv,(0))task.wait()pcall(firetouchinterest,Jy,dv,(1))
end
 task.wait(0.15)
elseif MB==("MAIN")then
 Dy(VL(("Mink V3: \196\144\225\187\149i server nh\225\186\183t th\195\170m R\198\176\198\161ng"),("Mink V3: Hopping for more chests")),(9))
end
end
elseif v9==("Cyborg")then
 xp=true 
local n7=Bn()[(1)]if not n7 then
 for eE,RZ in pairs(pO(true))do
 if RZ.Type==("Blox Fruit")or RZ.Type==("PhysicalMoveset")then
 Te(("LoadFruit"),eE)task.wait((1))break 
end
end
else
 GE(n7)if OQ(vN,VL(("\196\144ang n\225\187\153p Tr\195\161i \195\129c Qu\225\187\183 cho Arowe (Cyborg V3)..."),("Delivering fruit to Arowe...")),(8))then
 Te(("Wenlocktoad"),("3"))xp=false task.wait(0.6)if Te(("Wenlocktoad"),("1"))==-(2)then
 Rv(v9)Ik(("\226\154\161 \196\144\195\163 M\225\187\159 Kho\195\161 Xong T\225\187\153c V3!"),("\196\144\195\163 n\225\187\153p Tr\195\161i \195\129c Qu\225\187\183 cho Arowe v\195\160 m\225\187\159 kho\195\161 **")..tostring(v9)..(" V3**."),(3447003),("v3_")..tostring(v9))
end
end
end
elseif v9==("Ghoul")and MB==("MAIN")and l3 .HelpGhoulV3 then
local K6=wE((2))
local Au=#K6 
local tg=math.max((0),math.min((2),#LO)-Au)
local J5=math.max((1),#C3:GetPlayers()-Au)if(VD()and tg>(0))or J5>Wf or(tg>(0)and(C3 .MaxPlayers-#C3:GetPlayers())<tg)then
 Dy(VL(("Ghoul V3: \196\144\225\187\149i sang Server th\198\176\225\187\157ng \226\137\16410 ng\198\176\225\187\157i cho 2 Acc ph\225\187\165 v\195\160o"),("Ghoul V3: Hopping to regular server <=10 for Helpers")),(9))return 
end
 V5(("GHOUL_V3_HELP"),true,{ghoulSpot={Dp.X,Dp.Y,Dp.Z},})Te(("EnablePvp"))
local TI=nil for J3,uF in ipairs(K6)do
 if uF and uF.Character then
local Mm,mm,mN=rq(uF.Character)if Mm and mN and uF:GetAttribute(("InSafeZone"))~=true and(mN.Position-Dp).Magnitude<(250)then
 TI=uF break 
end
end
end
 if TI and TI.Character then
local V1,GX,zj=rq(TI.Character)if zj then
 Le(VL(("Ghoul V3: \196\144ang h\225\186\161 Acc Help ")..TI.Name..("..."),("Ghoul V3: Killing helper ")..TI.Name))
local gd,c8,_v=xK()if _v and(_v.Position-zj.Position).Magnitude>(35)then
 OQ(zj.Position+Vector3 .new((0),(6),(0)),nil,(12))
else
 Qa(zj.Position+Vector3 .new((0),(5),(4)),nil,(12),zj.Position,nil,true)
 O7(TI.Character,{})
end
end
else
 OQ(Dp,VL(("Ghoul V3: \196\144ang \196\145\225\187\163i 2 Acc Help v\195\160o Sea 2 h\225\187\151 tr\225\187\163..."),("Ghoul V3: Waiting for 2 Helpers at Rose...")),(9))
end
elseif v9==("Ghoul")then
 Te(("EnablePvp"))
local Cy=nil for C_,yZ in ipairs(C3:GetPlayers())do
 if yZ~=th and not lI(yZ)and yZ.Character and yZ:GetAttribute(("InSafeZone"))~=true and yZ:GetAttribute(("PvpDisabled"))~=true then
local zq=th.Team and yZ.Team==th.Team and th.Team.Name==("Marines")if not zq and rq(yZ.Character)then
 Cy=yZ break 
end
end
end
 if Cy and Cy.Character then
local RT,n0,Tv=rq(Cy.Character)
local h6,AY,hp=xK()if Tv and hp then
 if(hp.Position-Tv.Position).Magnitude>(40)then
 OQ(Tv.Position+Vector3 .new((0),(6),(0)),VL(("Ghoul V3: \196\144ang h\225\186\161 ")..Cy.Name,("Ghoul V3: Killing ")..Cy.Name),(14))
else
 Qa(Tv.Position+Vector3 .new((0),(6),(4)),nil,(14),Tv.Position,nil,true)O7(Cy.Character,{})
end
end
elseif MB==("MAIN")then
 Dy(VL(("Ghoul V3: T\195\172m server c\195\179 ng\198\176\225\187\157i ch\198\161i b\225\186\173t PvP"),("Ghoul V3: Finding PvP server")),(9))
else
 Le(VL(("Ghoul V3: \196\144ang t\195\172m m\225\187\165c ti\195\170u PvP ngo\195\160i SafeZone..."),("Ghoul V3: Waiting PvP target...")))task.wait((2))
end
elseif v9==("Fishman")then
local Yn,r5,TH=xK()
local lD=TH and Vector3 .new(TH.Position.X,(0),TH.Position.Z)or Vector3 .zero 
local ZE,sp,sG=Ih(nil,lD,VL(("Fishman V3: \196\144ang xoay v\195\178ng 4 v\197\169 kh\195\173 & spam chi\195\170u h\225\186\161 Sea Beast..."),("Fishman V3: Spamming 4-weapon skills on Sea Beast...")),nil)if ZE then
 return 
elseif sp==("submerged")and sG then
 Qa(Vector3 .new(sG.X,(85),sG.Z),VL(("Fishman V3: Sea Beast \196\145ang l\225\186\183n s\195\162u, \196\145\225\187\163i tr\225\187\147i l\195\170n..."),("Fishman V3: Sea Beast submerged, waiting...")),(18))
else
local pA={Vector3 .new(-(2500),(65),(9000)),Vector3 .new((3500),(65),(15000)),Vector3 .new(-(7550),(65),-(5200)),Vector3 .new(-(9200),(65),-(6800)),}kS.SeaSpotIdx=((kS.SeaSpotIdx or (0))%#pA)+(1)OQ(pA[kS.SeaSpotIdx],VL(("Fishman V3: Bay ra bi\225\187\131n t\195\172m Sea Beast..."),("Fishman V3: Searching Sea Beast...")),(45))task.wait(1.5)
end
elseif v9==("Skypiea")then
 Te(("EnablePvp"))
local J2=nil for D9,Sr in ipairs(C3:GetPlayers())do
 if Sr~=th and Sr.Character and Sr:GetAttribute(("InSafeZone"))~=true and Sr:GetAttribute(("PvpDisabled"))~=true then
local MN=Zc(Sr,("Data"),("Race"))
local El=th.Team and Sr.Team==th.Team and th.Team.Name==("Marines")if MN and MN.Value==("Skypiea")and not El and rq(Sr.Character)then
 J2=Sr break 
end
end
end
 if J2 and J2 .Character then
local Pg,fw,SC=rq(J2 .Character)
local D8,j6,IZ=xK()if SC and IZ then
 if(IZ.Position-SC.Position).Magnitude>(40)then
 OQ(SC.Position+Vector3 .new((0),(6),(0)),VL(("Skypiea V3: \196\144ang h\225\186\161 ")..J2 .Name,("Skypiea V3: Killing ")..J2 .Name),(14))
else
 Qa(SC.Position+Vector3 .new((0),(6),(4)),nil,(14),SC.Position,nil,true)O7(J2 .Character,{})
end
end
else
 Dy(VL(("Skypiea V3: T\195\172m server c\195\179 ng\198\176\225\187\157i ch\198\161i T\225\187\153c Skypiea"),("Skypiea V3: Finding Skypiea player")),(9))
end
else
 Le(VL(("\196\144ang l\195\160m nhi\225\187\135m v\225\187\165 V3 cho t\225\187\153c ")..v9 ..("..."),("Running V3 task for ")..v9))task.wait((2))
end
end
end
local T1,Rd do
local CD=(0)
local e1=(0)
local FA=(0)
local hc=setmetatable({},{__mode=("k")})
local Zk=nil 
local Br=(0)
local z3=(0)
local 
function bo(ub)if not ub then
 return 
end
local st=ub:FindFirstChild(("Stun"))if st and st:IsA(("NumberValue"))and st.Value~=(0)then
 st.Value=(0)
end
local _Z=ub:FindFirstChild(("Busy"))if _Z and _Z:IsA(("BoolValue"))and _Z.Value then
 _Z.Value=false 
end
end
local 
function tr(WX)bo(WX)Hc()
local DB=os.clock()if(DB-e1)>=1.2 then
 e1=DB HU()
end
 if(DB-CD)>=3.2 then
 CD=DB pcall(
function()if type(getrenv)==("function")then
local _L=getrenv()._G and getrenv()._G.OM if type(_L)==("table")and not _L.active and type(_L.setActive)==("function")then
 _L:setActive(true)
end
end
end
)
local K0=Zc(zs,("Remotes"),("CommE"))if K0 then
 pcall(K0 .FireServer,K0,("Ken"),true)
end
end
end
local 
function N8()return zQ()or(DJ()and not Tj())
end
 T1=
function(I8)
local PN,II,Yq=xK()if not PN or not II or not Yq then
 return 
end
 tr(PN)
local o1=Zc(workspace,("_WorldOrigin"),("Locations"))
local c9=os.clock()if Q4[I8]then
 L4()
local QQ=(I8==("Human"))and ("Trial of Strength")or ("Trial of Carnage")
local ES=o1 and o1:FindFirstChild(QQ)
local trialMap=Zc(workspace,("Map"),(I8==("Human"))and ("HumanTrial")or ("GhoulTrial"))
local mapPos=nil
if trialMap then
 local okP,pv=pcall(trialMap.GetPivot,trialMap)
 if okP and typeof(pv)==("CFrame")then mapPos=pv.Position end
end
local g9=(ES and ES:IsA(("BasePart"))and ES.Position)or mapPos or Q4[I8]
local il=II.Health/math.max(II.MaxHealth,(1))if il<0.38 then
 FA=math.max(FA,c9+3.0)
end
 if c9<FA and il<0.72 then
local TG=c9*2.4 
local bY=Vector3 .new(Yq.Position.X+math.cos(TG)*(20),math.max(Yq.Position.Y+(55),g9 .Y+(35)),Yq.Position.Z+math.sin(TG)*(20))
Qa(bY,VL(("Trial ")..I8 ..(": \196\144ang l\198\161 l\225\187\173ng h\225\187\147i m\195\161u an to\195\160n (")..math.floor(il*(100))..("% HP)..."),("Trial: Safe air regen...")),(12),nil,
function()return not N8()
end
)return 
end
local dg=workspace:FindFirstChild(("Enemies"))
local Cj=nil 
local aO=nil 
local NX=(1800)if dg then
 for uQ,Cl in ipairs(dg:GetChildren())do
  if not C3:GetPlayerFromCharacter(Cl)then
   local _V,Vr,pf=rq(Cl)if _V and Vr and Vr.MaxHealth>(5)and pf and pf.Position.Y>-(250)then
    local xD=(pf.Position-g9).Magnitude 
    local Zm=(pf.Position-Yq.Position).Magnitude 
    local ZY=math.min(xD,Zm)
    if mapPos then ZY=math.min(ZY,(pf.Position-mapPos).Magnitude)end
    if ZY<(1800)then
     local TU=hc[Cl]if TU and c9<TU then
      if not aO then aO=Cl end
     elseif ZY<NX then
      NX=ZY Cj=Cl 
     end
    end
   end
  end
 end
end
 Cj=Cj or aO if Cj then
local lx,Sk,WK=rq(Cj)
local BE,tK,BV=xK()if lx and Sk and WK and BV then
 if Zk~=Cj then
 Zk=Cj Br=Sk.Health z3=c9 
elseif Sk.Health<Br then
 Br=Sk.Health z3=c9 
elseif(c9-z3)>2.6 and(BV.Position-WK.Position).Magnitude<(36)then
 hc[Cj]=c9+10.0 Zk=nil 
end
local IU=c9*2.4 
-- Anchor strictly +13.0 studs above the live mob WK.Position.Y (NEVER g9.Y+8, because Trial of Carnage's Location part floats 50-90 studs above the floor!)
local safeTrialY=math.max(WK.Position.Y+(13.0),-(150))
local oH=Vector3 .new(WK.Position.X+math.cos(IU)*(2.8),safeTrialY,WK.Position.Z+math.sin(IU)*(2.8))if(BV.Position-oH).Magnitude>(26)then
 Qa(oH,VL(("Trial ")..I8 ..(": \196\144ang \195\161p s\195\161t di\225\187\135t qu\195\161i / Boss..."),("Trial: Engaging mobs...")),(14),nil,
function()return not N8()
end
)
else
 Qa(oH,VL(("Trial ")..I8 ..(": \196\144ang di\225\187\135t qu\195\161i an to\195\160n tr\195\170n kh\195\180ng..."),("Trial: Clearing mobs safely...")),(18),nil,function()return not N8()end)
 if N8()then
  local trialBringPos=WK.Position
  local yf=sw(trialBringPos,nil,(340),WK.Position,(900),Cj)
  O7(Cj,yf)
 end
 if not N8()then m1()end
end
end
else
 local waitOrigin=mapPos or g9
 if type(th.RequestStreamAroundAsync)==("function")then
  pcall(th.RequestStreamAroundAsync,th,waitOrigin,1.2)
 end
 local k9=Vector3 .new(waitOrigin.X,math.min(waitOrigin.Y+(18),Yq.Position.Y+(25)),waitOrigin.Z)
 Qa(k9,VL(("Trial ")..I8 ..(": Treo tr\195\170n kh\195\180ng \196\145\225\187\163i \196\145\225\187\163t qu\195\161i ti\225\186\191p theo..."),("Trial: Hovering for next wave...")),(16),nil,
function()return not N8()
end
)
end
 return 
end
 if I8==("Cyborg")then
local QG=Zc(workspace,("Map"),("CyborgTrial"))
local p4=QG and QG:FindFirstChild(("Roof"),true)
local AZ=o1 and o1:FindFirstChild(("Trial of the Machine"))
local cg=(p4 and p4:IsA(("BasePart"))and(p4 .Position+Vector3 .new((0),(88),(0))))or(QG and(QG:GetPivot().Position+Vector3 .new((0),(105),(0))))or(AZ and AZ:IsA(("BasePart"))and(AZ.Position+Vector3 .new((0),(118),(0))))or Vector3 .new(Yq.Position.X,math.max(Yq.Position.Y+(95),(10110)),Yq.Position.Z)
local mz=c9*1.35 
local Gv=cg+Vector3 .new(math.cos(mz)*(6),(0),math.sin(mz)*(6))Qa(Gv,VL(("Trial Cyborg: \196\144ang kho\195\161 l\198\161 l\225\187\173ng tr\195\170n cao n\195\169 bom an to\195\160n 100%..."),("Trial Cyborg: Locked high above roof dodging bombs...")),(10),nil,
function()return not N8()
end
)return 
end
 if I8==("Skypiea")then
local R8=Zc(workspace,("Map"),("SkyTrial"))
local Gl=Zc(workspace,("Map"),("SkyTrial"),("Model"),("FinishPart"))or(R8 and R8:FindFirstChild(("FinishPart"),true))if Gl and Gl:IsA(("BasePart"))then
local XP=Gl.Position+Vector3 .new((0),2.2,(0))if Qa(XP,VL(("Trial Skypiea: \196\144ang bay kh\195\180ng tr\225\187\141ng l\225\187\177c t\225\187\155i \196\145\195\173ch..."),("Trial Skypiea: Flying zero-G to FinishPart...")),4.5,nil,
function()return not N8()
end
)then
local _X,_C,lB=xK()if lB and type(firetouchinterest)==("function")then
 pcall(firetouchinterest,lB,Gl,(0))task.wait()pcall(firetouchinterest,lB,Gl,(1))
end
end
else
local ef=o1 and o1:FindFirstChild(("Trial of the King"))
local Fv=(ef and ef:IsA(("BasePart"))and(ef.Position+Vector3 .new((0),(25),(0))))or Vector3 .new(Yq.Position.X,math.max(Yq.Position.Y,(10020)),Yq.Position.Z)Qa(Fv,VL(("Trial Skypiea: Gi\225\187\175 kh\195\180ng tr\225\187\141ng l\225\187\177c \196\145\225\187\163i t\225\186\163i \196\145\195\173ch..."),("Trial Skypiea: Holding air for FinishPart...")),(8),nil,function()return not N8()end)
end
 return 
end
 if I8==("Mink")then
local iN=o1 and o1:FindFirstChild(("Trial of Speed"))
local vy=(iN and iN:IsA(("BasePart"))and iN.Position)or Yq.Position 
local Y2=Zc(workspace,("Map"),("MinkTrial"))
local PB=(Y2 and Y2:FindFirstChild(("FinishPart"),true))if not(PB and PB:IsA(("BasePart")))then
local lM=workspace:FindFirstChild(("StartPoint"))or(Y2 and Y2:FindFirstChild(("StartPoint"),true))if lM and lM:IsA(("BasePart"))and(lM.Position-vy).Magnitude<(1600)then
 PB=lM 
end
end
 if not(PB and PB:IsA(("BasePart")))then
local e5=Zc(workspace,("Map"),("MinkTrial"),("Ceiling"))or(Y2 and Y2:FindFirstChild(("Ceiling"),true))if e5 and e5:IsA(("BasePart"))then
 PB=e5 
end
end
 if PB and PB:IsA(("BasePart"))then
local BN=(PB.Name==("Ceiling"))
local nA=BN and Vector3 .new((0),-(5),(0))or Vector3 .new((0),(2),(0))if Qa(PB.Position+nA,VL(("Trial Mink: \196\144ang l\198\176\225\187\155t xuy\195\170n m\195\170 cung t\225\187\155i \196\145\195\173ch..."),("Trial Mink: Moving zero-G to maze goal...")),4.5,nil,
function()return not N8()
end
)and not BN then
local Od,Ip,uA=xK()if uA and type(firetouchinterest)==("function")then
 pcall(firetouchinterest,uA,PB,(0))task.wait()pcall(firetouchinterest,uA,PB,(1))
end
end
else
 Qa(vy+Vector3 .new((0),(8),(0)),VL(("Trial Mink: \196\144ang \196\145\225\187\163i t\225\186\163i \196\145i\225\187\131m \196\145\195\173ch m\195\170 cung..."),("Trial Mink: Waiting maze goal...")),(8),nil,function()return not N8()end)
end
 return 
end
 if I8==("Fishman")then
 L4()
local yX=o1 and o1:FindFirstChild(("Trial of Water"))
local HP=(yX and yX:IsA(("BasePart"))and Vector3 .new(yX.Position.X,lR.Y,yX.Position.Z))or lR 
local vf,SE,OE=Ih(nil,HP,VL(("Trial Fishman: \196\144ang xoay v\195\178ng 4 v\197\169 kh\195\173 & spam chi\195\170u di\225\187\135t Sea Beast..."),("Trial Fishman: Rotating 4 weapons & spamming skills on Sea Beast...")),
function()return not N8()
end
)if not N8()then m1()return end if vf then
 return 
end
local aV=(SE==("submerged")and OE)and Vector3 .new(OE.X,lR.Y+(84),OE.Z)or Vector3 .new(HP.X,lR.Y+(84),HP.Z)
local vD=(SE==("submerged"))and VL(("Trial Fishman: Sea Beast \196\145ang l\225\186\183n s\195\162u, \196\145\225\187\163i tr\225\187\147i l\195\170n m\225\186\183t n\198\176\225\187\155c..."),("Trial Fishman: Sea Beast submerged, waiting resurface..."))or VL(("Trial Fishman: \196\144ang \196\145\225\187\163i Sea Beast xu\225\186\165t hi\225\187\135n..."),("Trial Fishman: Waiting for Sea Beast spawn..."))Qa(aV,vD,(15),nil,
function()return not N8()
end
)
end
end
local uB=(0)Rd=
function()if not JU() then
 if PvpPhase.Waiting() then V5(("WAIT_PVP"),true) end
 return
end
local jm,A9,mw=xK()if not jm or not mw then
 return
end
V5(("PVP_FIGHT"),true)
 tr(jm)L4()if(os.clock()-uB)>=4.0 then
 uB=os.clock()task.spawn(Te,("EnablePvp"))
end
local iY=EW()
local hT=(iY and iY:IsA(("BasePart"))and iY.Position)or C0 
local w0=(iY and iY:IsA(("BasePart"))and(iY.Size.Magnitude/(2)))or (175)
local BF,gA=nil,math.huge 
local aP,Yo=nil,math.huge for av,vC in ipairs(C3:GetPlayers())do
 if vC~=th and vC.Character and not vC.Character:FindFirstChildOfClass(("ForceField"))then
local Y1,zi,q3=rq(vC.Character)if Y1 and zi and q3 and dy(q3 .Position)then
local Sq=SV(LO,vC.Name,vC.DisplayName)
local _y=SV(Iz,vC.Name,vC.DisplayName)
local vb=(not Sq)and(not _y)
local Xn=zi.Health/math.max(zi.MaxHealth,(1))
local Kh=((q3 .Position-mw.Position).Magnitude/(2000))
local fx=Xn+Kh if vb then
 if fx<gA then
 gA=fx BF=vC 
end
elseif(not Sq)or(l3 .Help and l3 .Help.Reset==false)or(PvpPhase.EnteredAt()and(os.clock()-PvpPhase.EnteredAt())>=7.5)then
 if fx<Yo then
 Yo=fx aP=vC 
end
end
end
end
end
local Qt=BF or aP 
local Hh=(BF~=nil)if Qt and Qt.Character then
 nS(Qt,Hh,hT,w0,
function()return not JU()
end
)return 
end
 m1()Le(VL(("V\195\178ng PvP: \196\144ang \196\145\225\187\163i 2 Acc Help Reset / ho\195\160n t\225\186\165t v\195\178ng \196\145\225\186\165u..."),("PvP Arena: Waiting Helpers reset / round end...")))
end
end
do
 local function allMainsFinished(doneTbl)
  doneTbl=type(doneTbl)==("table")and doneTbl or(o6(sF)or{})
  if hQ(Iz)then
   return doneTbl[al(th.Name)]==true
  end
  for _,acc in ipairs(Iz)do
   local k=al(acc)
   if k~=("")and not doneTbl[k]then
    return false
   end
  end
  return true
 end
 kS.IsV4TargetCompleted=function()
  if not kS.StatusSynced then
   return false
  end
  local cfgTier=math.clamp(tonumber(l3 .Main and l3 .Main.Tier)or (6),(1),(6))
  local trainAndMainGearsDone=(kS.UpgradeCode==(5)and(tonumber(kS.GearCount)or (0))>=(4))or(cfgTier<(6)and(tonumber(kS.CurrentTier)or (0))>=cfgTier)
  if not trainAndMainGearsDone then
   return false
  end
  if kS.HasUnspentClockPoint and(tonumber(kS.ClockSpendFailCount)or (0))<(2)then
   return false
  end
  if l3 .UpgradeColorGear==true then
   return(kS.UpgradeCode==(5)and kS.HasColorGear==true)
  end
  return true
 end
 kS.IsFullGearDone=function()
  if l3 .AutoStopFullGear==false then
   return false
  end
  return kS.IsV4TargetCompleted()
 end
 kS._WakeMainFromUi=function(fromColorToggle)
  if MB~=("MAIN")then
   return
  end
  local curRace=tostring(tb(("Race"))or (""))
  if(l3 .UpgradeColorGear==true and not kS.HasColorGear)or kS.UpgradeCode~=(5)then
   local dm=o6(sF)
   if type(dm)==("table")then
    dm[al(th.Name)]=nil
    if al(th.DisplayName)~=("")then
     dm[al(th.DisplayName)]=nil
    end
    if curRace~=("")then
     dm[al(th.Name)..(":")..al(curRace)]=nil
    end
    Qy(sF,dm)
   end
   local wasAutoStopped=(kS.AutoStoppedByFullGear==true)or(type(l3 ._AutoStoppedMain)==("table")and l3 ._AutoStoppedMain.Active==true)
   if fromColorToggle and wasAutoStopped and not l3 .Enabled then
    kS.AutoStoppedByFullGear=false
    kS.AutoStoppedAtRace=nil
    l3 ._AutoStoppedMain=nil
    kS.CompletedStopMsg=nil
    l3 .Enabled=true
    if ec and ec.EnableKaitunToggle then
     ec.EnableKaitunToggle.Set(true,false)
    end
    Qy(aE,l3)
    JS(false)
   end
   if l3 .Enabled then
    V5(("RACE_SWITCHED"),false,{allMainsDone=false,switchedToRace=curRace})
   end
  end
 end
 kS.StopOnFullGear=function()
  if MB~=("MAIN")or not kS.IsFullGearDone()then
   return false
  end
  if type(kS.TrialSyncCancel)==("function")then
   pcall(kS.TrialSyncCancel,("full_gear_done"))
  end
  m1()
  Mg()
  if not kS.IsFullGearDone()then
   return false
  end
  local Rm=tostring(tb(("Race"))or (""))
  local qD=math.clamp(tonumber(l3 .Main and l3 .Main.Tier)or (6),(1),(6))
  local hasSwap=(kS.HasColorGear==true)
  local A_=o6(sF)or{}
  local b6=al(th.Name)
  local wN=al(th.DisplayName)
  local hP=b6 ..(":")..al(Rm)
  A_[b6]=true
  if wN~=("")then
   A_[wN]=true
  end
  A_[hP]=true
  Qy(sF,A_)
  local P3=tostring(kS.GearDetailText or l3 .Main.Gear or ("A-B-A"))
  local swapBadgeVi=hasSwap and (" + Gear \196\144\225\187\149i M\195\160u \226\156\147")or ("")
  local swapBadgeEn=hasSwap and (" + Color-Swap Gear \226\156\147")or ("")
  Ik(
   hasSwap and ("\240\159\143\134 \196\144\195\163 Up Full Gear + Gear \196\144\225\187\149i M\195\160u V4 \226\128\148 T\225\187\177 \196\144\225\187\153ng D\225\187\171ng!")or ("\240\159\143\134 \196\144\195\163 Up Full Gear T\225\187\153c V4 \226\128\148 T\225\187\177 \196\144\225\187\153ng D\225\187\171ng!"),
   ("T\195\160i kho\225\186\163n **")..th.Name..("** \196\145\195\163 n\195\162ng **")..tostring(kS.GearCount)..("/4 Gear")..swapBadgeVi..("** (`")..P3 ..("` \226\128\162 **Tier V4 ")..tostring(kS.CurrentTier)..("/")..tostring(qD)..("**) cho t\225\187\153c **")..tostring(Rm)..("**!\010\240\159\155\145 Script \196\145\195\163 **t\225\187\177 \196\145\225\187\153ng d\225\187\171ng** ho\195\160n t\225\186\165t."),
   (3066993),
   ("full_gear_")..b6 ..("_")..al(Rm)..("_t")..tostring(qD)..(hasSwap and ("_swap")or ("_noswap"))
  )
  local Vq=allMainsFinished(A_)
  m1()
  Qy(iQ,{Active=false})
  local r8=VL(
   ("\240\159\143\134 \196\144\195\131 UP FULL GEAR ")..tostring(Rm)..(" V4 (")..tostring(kS.GearCount)..("/4 Gear")..swapBadgeVi..(" \226\128\162 Tier ")..tostring(kS.CurrentTier)..("/")..tostring(qD)..(") \226\128\148 \196\144\195\131 T\225\187\176 \196\144\225\187\152NG D\225\187\170NG!"),
   ("\240\159\143\134 FULL GEAR ")..tostring(Rm)..(" V4 (")..tostring(kS.GearCount)..("/4 Gears")..swapBadgeEn..(" \226\128\162 Tier ")..tostring(kS.CurrentTier)..("/")..tostring(qD)..(") \226\128\148 AUTO STOPPED!")
  )
  kS.CompletedStopMsg=r8
  kS.AutoStoppedByFullGear=true
  kS.AutoStoppedAtRace=tostring(Rm or (""))
  l3 ._AutoStoppedMain={Active=true,Race=tostring(Rm or (""))}
  Le(r8)
  V5(("DONE"),false,{allMainsDone=Vq,fullGearStop=true,completedRace=Rm})
  l3 .Enabled=false
  ec.EnableKaitunToggle.Set(false,false)
  Qy(aE,l3)
  JS(false)
  return true
 end
end
local ov do
local rY=Vector3 .new(-(9515),(172),(5785))
local Tr=Vector3 .new(-(2077),(70),-(12320))
local X4=Vector3 .new(-5075.509,314.515,-3150.022)
local rk={bone={Label=("Bone"),Center=rY,AllMobs={("Posessed Mummy"),("Demonic Soul"),("Living Zombie"),("Reborn Skeleton")},QuestSet={HauntedQuest1=true,HauntedQuest2=true},Quests={{Quest=("HauntedQuest2"),Index=(2),Mob=("Posessed Mummy"),LevelReq=(2050),Giver=("Haunted Castle Quest Giver 2"),Fallback=Vector3 .new(-9516.9,172.1,6078.5)},{Quest=("HauntedQuest2"),Index=(1),Mob=("Demonic Soul"),LevelReq=(2025),Giver=("Haunted Castle Quest Giver 2"),Fallback=Vector3 .new(-9516.9,172.1,6078.5)},{Quest=("HauntedQuest1"),Index=(2),Mob=("Living Zombie"),LevelReq=(2000),Giver=("Haunted Castle Quest Giver 1"),Fallback=Vector3 .new(-9479.2,141.2,5566.1)},{Quest=("HauntedQuest1"),Index=(1),Mob=("Reborn Skeleton"),LevelReq=(1975),Giver=("Haunted Castle Quest Giver 1"),Fallback=Vector3 .new(-9479.2,141.2,5566.1)},},},cake={Label=("Cake"),Center=Tr,AllMobs={("Head Baker"),("Baking Staff"),("Cake Guard"),("Cookie Crafter")},QuestSet={CakeQuest1=true,CakeQuest2=true},Quests={{Quest=("CakeQuest2"),Index=(2),Mob=("Head Baker"),LevelReq=(2275),Giver=("Cake Quest Giver 2"),Fallback=Vector3 .new(-1927.9,37.8,-12842.5)},{Quest=("CakeQuest2"),Index=(1),Mob=("Baking Staff"),LevelReq=(2250),Giver=("Cake Quest Giver 2"),Fallback=Vector3 .new(-1927.9,37.8,-12842.5)},{Quest=("CakeQuest1"),Index=(2),Mob=("Cake Guard"),LevelReq=(2225),Giver=("Cake Quest Giver 1"),Fallback=Vector3 .new(-2021.3,37.8,-12028.7)},{Quest=("CakeQuest1"),Index=(1),Mob=("Cookie Crafter"),LevelReq=(2200),Giver=("Cake Quest Giver 1"),Fallback=Vector3 .new(-2021.3,37.8,-12028.7)},},},}
local gQ=(0)
local zT=(0)
local pu=(0)
local R0={}
local du=(0)
local 
function cO()
local eD,XJ,bh=xK()if not bh then
 return false 
end
 for nP,SL in ipairs(C3:GetPlayers())do
 if not lI(SL)and SL.Character then
local UM=SL.Character:FindFirstChild(("HumanoidRootPart"))if UM and(UM.Position-bh.Position).Magnitude<=(500)then
 return true,SL.Name 
end
end
end
 return false 
end
local mobAliases={
 [("Posessed Mummy")]={("posessed mummy"),("possessed mummy"),("x\195\161c \198\176\225\187\155p"),("xac uop"),("mummy")},
 [("Demonic Soul")]={("demonic soul"),("linh h\225\187\147n"),("linh hon")},
 [("Living Zombie")]={("living zombie"),("x\195\161c s\225\187\145ng"),("xac song"),("zombie")},
 [("Reborn Skeleton")]={("reborn skeleton"),("b\225\187\153 x\198\176\198\161ng"),("bo xuong"),("skeleton")},
 [("Head Baker")]={("head baker"),("b\225\186\191p tr\198\176\225\187\159ng"),("bep truong")},
 [("Baking Staff")]={("baking staff"),("nh\195\162n vi\195\170n n\198\176\225\187\155ng"),("nhan vien nuong"),("n\198\176\225\187\155ng b\195\161nh"),("nuong banh")},
 [("Cake Guard")]={("cake guard"),("v\225\187\135 binh b\195\161nh"),("ve binh banh"),("b\225\186\163o v\225\187\135 b\195\161nh"),("bao ve banh")},
 [("Cookie Crafter")]={("cookie crafter"),("th\225\187\163 l\195\160m b\195\161nh"),("tho lam banh"),("b\195\161nh quy"),("banh quy"),("cookie")},
}
local lastStartedMob=nil
local lastStartedQuestName=nil
local mirrorCooldownUntil=(0)
local mirrorTouchTries=(0)
local 
function j4()
local e2=Zc(th,("PlayerGui"),("Main"),("Quest"))
-- In Blox Fruits v30.1.7+, GuideModule.Data.QuestData remains cached after quest completion;
-- Quest UI visibility is the authoritative active-quest gate!
if not(e2 and e2 .Visible)then
 return false,nil,("")
end
local Ws=Zc(e2,("Container"),("QuestTitle"),("Title"))or e2:FindFirstChild(("Title"),true)
local uiTitle=(Ws and Ws:IsA(("TextLabel")))and tostring(Ws.Text or (""))or ("")
local Du,Gr=pcall(function()
 local X9=MT(zs:FindFirstChild(("GuideModule")))or MT(Zc(zs,("GuideModule"),("GuideData")))
 return X9 and type(X9 .Data)==("table")and X9 .Data.QuestData or nil 
end)
if Du and type(Gr)==("table")then
 local qInternal=(type(Gr.InternalQuestName)==("string")and Gr.InternalQuestName~=(""))and Gr.InternalQuestName or nil
 local LC=("")
 if type(Gr.Task)==("table")then
  for _l in pairs(Gr.Task)do
   if type(_l)==("string")and _l~=("")then LC=_l break end
  end
 end
 if LC==("")and type(Gr.Info)==("table")then
  if type(Gr.Info.Task)==("table")then
   for _l in pairs(Gr.Info.Task)do
    if type(_l)==("string")and _l~=("")then LC=_l break end
   end
  end
  if LC==("")then LC=tostring(Gr.Info.Name or (""))end
 end
 local combined=(LC~=("")and uiTitle~=(""))and(LC..(" | ")..uiTitle)or(LC~=("")and LC or uiTitle)
 return true,qInternal,combined
end
return true,nil,uiTitle
end
local 
function po(sz,Fe)if type(sz)~=("string")or sz==("")or type(Fe)~=("string")or Fe==("")then
 return false 
end
 if sz==Fe or string.find(sz,Fe,(1),true)then
 return true 
end
local Zf=foldVi(sz)
local T_=foldVi(Fe)if string.find(Zf,T_,(1),true)then
 return true 
end
 local aliases=mobAliases[Fe]
 if aliases then
  for _,alStr in ipairs(aliases)do
   if string.find(Zf,foldVi(alStr),(1),true)then
    return true
   end
  end
 end
 if string.sub(T_,-(1))==("y")then
local OC=string.sub(T_,(1),-(2))..("ies")if string.find(Zf,OC,(1),true)then
 return true 
end
end
 return false 
end
local Gn={}
local 
function yj(yO,b5,YH)for sO,UC in ipairs({workspace:FindFirstChild(("NPCs")),zs:FindFirstChild(("NPCs"))})do
local CJ=UC and UC:FindFirstChild(yO)if CJ then
local Yt,BW=pcall(CJ.GetPivot,CJ)if Yt and typeof(BW)==("CFrame")then
 Gn[b5]=BW.Position return BW.Position 
end
end
end
 pcall(
function()
local LU=MT(zs:FindFirstChild(("GuideModule")))
local OR=LU and type(LU.Data)==("table")and LU.Data.NPCList if type(OR)==("table")then
 for nF,zc in pairs(OR)do
 if type(zc)==("table")and typeof(zc.Position)==("Vector3")then
 if zc.InternalQuestName==b5 or zc.NPCName==yO then
 Gn[b5]=zc.Position 
end
end
end
end
end
)return Gn[b5]or YH 
end
local wasAwakened=false
local lastTrainSyncAt=(0)
local 
function mD()if not Tj()then
 return false 
end
 Mg()
 if MB==("MAIN")and type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()then
  kS.StopOnFullGear()
  return true
 end
 -- If there is still an unspent Gear point, attempt socketing at the real Ancient Clock up to 2 times;
 -- never stay frozen forever in Temple if SpendPoint cannot clear HadPoint!
 if kS.HasUnspentClockPoint and(tonumber(kS.ClockSpendFailCount)or (0))<(2)then
  Mg()
  if MB==("MAIN")and type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()then
   kS.StopOnFullGear()
   return true
  end
  if kS.HasUnspentClockPoint and(tonumber(kS.ClockSpendFailCount)or (0))<(2)then
   return true
  end
 end
 if kS.UpgradeCode==(5)and l3 .UpgradeColorGear==true and not kS.HasColorGear then
  return false
 end
 if type(kS._PauseMotionForTp)==("function")then
  kS._PauseMotionForTp(false)
 else
  m1()
 end
 Le(VL(("\196\144ang r\225\187\157i \196\144\225\187\129n Th\225\187\157i Gian v\225\187\129 \196\145\225\186\163o ch\195\173nh \196\145\225\187\131 Train V4..."),("Exiting Temple of Time to mainland for V4 Training...")))pcall(th.AddTag,th,("Teleporting"))
local MC=Te(("requestEntrance"),X4)
local t8,Ov,eL=xK()if typeof(MC)==("Vector3")and eL then
 eL.CFrame=CFrame.new(MC)
end
 task.wait(0.85)pcall(th.RemoveTag,th,("Teleporting"))
 local _,Ov2,eL2=xK()
 if Tj()and Ov2 and Ov2 .Health>(0)then
  Ov2 .Health=(0)
  pcall(Ov2.ChangeState,Ov2,Enum.HumanoidStateType.Dead)
  if th.Character then pcall(th.Character.BreakJoints,th.Character)end
  task.wait(4.2)
 elseif eL2 and type(kS._HoldHoverAt)==("function")then
  kS._HoldHoverAt(eL2 .Position)
 end
 return true 
end
local 
function YE()
 if not l3 .Enabled or(MB==("MAIN")and type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone())then
  return true
 end
 if kS.UpgradeCode==(5)then
  return true
 end
local Zh=xK()if not Zh then
 return true 
end
local BG=Zh:FindFirstChild(("RaceEnergy"))
local tj=Zh:FindFirstChild(("RaceTransformed"))
local isAwk=(tj~=nil and tj.Value==true)
 if wasAwakened and not isAwk then
  return true
 end
 if BG and BG.Value>=(1)and not isAwk and(os.clock()-gQ>0.75)then
  return true 
 end
 if(kS.UpgradeCode==(2)or kS.UpgradeCode==(4)or kS.UpgradeCode==(7))and((tonumber(tb(("Fragments")))or (0))>=(kS.UpgradePrice or (0)))then
  return true
 end
 if l3 .HopNear and not isAwk and cO()then
  return true 
 end
 return false 
end
local 
function hW(bb)
local xy=tonumber(tb(("Level")))or (2600)
local Je,EN,gx=j4()if Je then
local iw=nil if not EN or bb.QuestSet[EN]then
 for M0,kz in ipairs(bb.Quests)do
 if po(gx,kz.Mob)then
 iw=kz.Mob break 
end
end
 if not iw and((EN and bb.QuestSet[EN])or(lastStartedQuestName and bb.QuestSet[lastStartedQuestName]))then
  iw=lastStartedMob or(bb.Quests[(1)]and bb.Quests[(1)].Mob)
 end
end
 if iw then
 return iw,false 
end
 lastStartedMob=nil lastStartedQuestName=nil
 Te(("AbandonQuest"))task.wait(0.35)
end
 if os.clock()<du then
 return nil,false 
end
local bU=nil for ac,T3 in ipairs(bb.Quests)do
 if xy>=T3 .LevelReq and Mh({[T3 .Mob]=true})then
 bU=T3 break 
end
end
 if not bU then
 for f0,tV in ipairs(bb.Quests)do
 if xy>=tV.LevelReq then
 bU=tV break 
end
end
end
 if not bU then
 du=os.clock()+(60)return nil,false 
end
local iO,fz,IE=xK()if IE and(IE.Position-bb.Center).Magnitude>(1400)then
 Qa(bb.Center+Vector3 .new((0),(35),(0)),VL(("\196\144ang t\225\187\155i b\195\163i Train V4 (")..bb.Label..(")..."),("Moving to ")..bb.Label..(" area...")),(60),nil,nil,false)
end
local hk=yj(bU.Giver,bU.Quest,bU.Fallback)if Qa(hk+Vector3 .new((0),3.5,(0)),VL(("\196\144ang nh\225\186\173n nhi\225\187\135m v\225\187\165 ")..bU.Mob..(" (")..bb.Label..(")..."),("Taking ")..bU.Mob..(" quest...")),(7),nil,nil,false)then
 task.wait(0.18)Te(("StartQuest"),bU.Quest,bU.Index)task.wait(0.28)
local RU=j4()
local D1=bU.Quest..tostring(bU.Index)if RU then
 R0[D1]=(0)lastStartedMob=bU.Mob lastStartedQuestName=bU.Quest return bU.Mob,true 
else
 R0[D1]=(R0[D1]or (0))+(1)if R0[D1]>=(3)then
 R0[D1]=(0)du=os.clock()+(35)
end
end
end
 return bU.Mob,false 
end
local function enterKataMirrorPortal()
 if os.clock()<mirrorCooldownUntil then return false end
 local cakeLoaf=Zc(workspace,("Map"),("CakeLoaf"))
 local bigMirror=cakeLoaf and cakeLoaf:FindFirstChild(("BigMirror"))
 local mirMain=bigMirror and bigMirror:FindFirstChild(("Main"))
 local mirOther=bigMirror and bigMirror:FindFirstChild(("Other"))
 local portalOpen=false
 if mirOther and mirOther:IsA(("BasePart"))and mirOther.Transparency<(0.95)then
  portalOpen=true
 end
 local bossAny=LT({[("Dough King")]=true,[("Cake Prince")]=true})
 if not portalOpen and not bossAny then
  mirrorTouchTries=(0)
  return false
 end
 local liveBoss=Mh({[("Dough King")]=true,[("Cake Prince")]=true})
 local _,_,myRoot=xK()
 if not myRoot then return false end
 if liveBoss then
  local okB,_,bRoot=rq(liveBoss)
  if okB and bRoot and(bRoot.Position-myRoot.Position).Magnitude<(1350)then
   mirrorTouchTries=(0)
   return false -- Already inside Mirror Dimension with live boss!
  end
 end
 local portalPos=(mirMain and mirMain:IsA(("BasePart"))and mirMain.Position)or Vector3 .new(-2151.8,149.3,-12404.9)
 local prePos=myRoot.Position
 if OQ(portalPos,VL(("Train V4 (Katakuri): \196\144ang v\195\160o c\225\187\149ng G\198\176\198\161ng (Mirror Dimension)..."),("Entering Katakuri Mirror Dimension portal...")),(8),YE)then
  local _,_,rNow=xK()
  if rNow and mirMain and mirMain:IsA(("BasePart"))and type(firetouchinterest)==("function")then
   pcall(firetouchinterest,rNow,mirMain,(0))
   task.wait(0.05)
   pcall(firetouchinterest,rNow,mirMain,(1))
  end
  task.wait(0.65)
  local _,_,rAfter=xK()
  if rAfter and(rAfter.Position-prePos).Magnitude>(350)then
   mirrorTouchTries=(0)
   return true
  end
  mirrorTouchTries=mirrorTouchTries+(1)
  if mirrorTouchTries>=(3)then
   mirrorTouchTries=(0)
   mirrorCooldownUntil=os.clock()+16.0
  end
 end
 return true
end
 ov=
function()if _g()~=("Sea3")then
 Le(VL(("\196\144ang qua Sea 3 \196\145\225\187\131 Train T\225\187\153c V4..."),("Traveling to Sea 3 for V4 Training...")))nb(("Sea3"))task.wait((10))return 
end
 if MB==("MAIN")and type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()then
  if kS.StopOnFullGear()then
   return
  end
 end
 -- Always check mD() BEFORE returning on UpgradeCode == 5 so character never gets stranded inside Temple!
 if mD()then
  return 
 end
 if kS.UpgradeCode==(5)then
  return
 end
local _1=xK()
local yL=_1 and _1:FindFirstChild(("RaceTransformed"))and _1 .RaceTransformed.Value==true 
 if(wasAwakened and not yL)or(os.clock()-lastTrainSyncAt>6.0)then
  wasAwakened=yL
  lastTrainSyncAt=os.clock()
  Mg()
  if MB==("MAIN")and type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()then
   if kS.StopOnFullGear()then
    return
   end
  end
  if kS.UpgradeCode==(0)or kS.UpgradeCode==(5)then
   return
  end
 else
  wasAwakened=yL
 end
 V5(("TRAINING"),false)
 if l3 .HopNear and not yL then
local k7,aQ=cO()if k7 then
 Dy(VL(("C\195\179 ng\198\176\225\187\157i l\225\186\161 g\225\186\167n <500 studs (")..tostring(aQ)..(")"),("Player within 500 studs (")..tostring(aQ)..(")")),(9),false)return 
end
end
 if(kS.UpgradeCode==(2)or kS.UpgradeCode==(4)or kS.UpgradeCode==(7))then
local _S=tonumber(tb(("Fragments")))or (0)if _S>=(kS.UpgradePrice or (0))then
local h7=kS.UpgradeCode 
local Iy=kS.UpgradePrice or (0)Le(VL(("\196\144ang mua n\195\162ng c\225\186\165p V4 (")..tostring(Iy)..(" Fragments)..."),("Buying V4 Upgrade...")))Te(("UpgradeRace"),("Buy"))task.wait((1))Mg()
 if MB==("MAIN")and type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()then
  kS.StopOnFullGear()
  return
 end
 if kS.UpgradeCode~=h7 then
  local KO=(type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone())
  if not KO then
   local D5=tostring(tb(("Race"))or (""))Ik(("\240\159\148\165 \196\144\195\163 Train Xong & Mua N\195\162ng C\225\186\165p V4!"),("\196\144\195\163 ho\195\160n th\195\160nh l\198\176\225\187\163t luy\225\187\135n t\225\187\153c v\195\160 mua n\195\162ng c\225\186\165p (")..tostring(Iy)..(" Frag) cho **")..D5 ..("** \226\128\148 s\225\186\181n s\195\160ng b\198\176\225\187\155c ti\225\186\191p theo!"),(15105570),("train_buy_")..D5 ..("_")..tostring(h7)..("_")..tostring(kS.UpgradeCount))
  end
 end
 return 
end
end
local lG=xK()if lG then
local Kp=lG:FindFirstChild(("RaceEnergy"))
local qd=lG:FindFirstChild(("RaceTransformed"))if Kp and Kp.Value>=(1)and(not qd or not qd.Value)and(os.clock()-gQ>0.75)then
 gQ=os.clock()Le(VL(("Thanh n\225\187\153 \196\145\225\186\167y! B\225\186\173t th\225\187\169c t\225\187\137nh T\225\187\153c V4 ngay..."),("Activating Race V4 Awakening immediately!")))L4()task.wait(0.16)
end
end
local taStr=string.lower(tostring(l3 .trainingAreas or ("Bone")))
local s0=(string.find(taStr,("cake"),(1),true)~=nil or string.find(taStr,("kata"),(1),true)~=nil or string.find(taStr,("dough"),(1),true)~=nil)
local MY=s0 and rk.cake or rk.bone if s0 then
 local liveKata=Mh({[("Dough King")]=true,[("Cake Prince")]=true})
 local _,_,myHrp=xK()
 if liveKata and myHrp then
  local okB,_,bHrp=rq(liveKata)
  if okB and bHrp and(bHrp.Position-myHrp.Position).Magnitude<(1350)then
   eM({liveKata.Name},bHrp.Position,VL(("Train V4 (Katakuri): \196\144ang h\225\186\161 ")..liveKata.Name..("..."),("Killing ")..liveKata.Name),YE)
   return
  end
 end
 if enterKataMirrorPortal()then
  return
 end
 if os.clock()-pu>(10)then
  pu=os.clock()
  local tN=tostring(Te(("CakePrinceSpawner"),true)or (""))
  if string.find(string.lower(tN),("open the portal"),(1),true)or tonumber(string.match(tN,("(%d+)")))==(0)then
   Te(("CakePrinceSpawner"))
  end
 end
else
local Yu=(kS.UpgradeCode==(2)or kS.UpgradeCode==(4)or kS.UpgradeCode==(7))and((tonumber(tb(("Fragments")))or (0))<(kS.UpgradePrice or (0)))if Yu and os.clock()-zT>(15)and fM(("Bones"))>=(50)then
 zT=os.clock()Te(("Bones"),("Buy"),(1),(1))
end
end
local LH=hW(MY)if LH and Mh({[LH]=true})then
 eM({LH},MY.Center,VL(("\196\144ang Train V4 (")..MY.Label..("): \196\144\195\161nh ")..LH..("..."),("Training V4 (")..MY.Label..("): ")..LH),YE)
else
 eM(MY.AllMobs,MY.Center,VL(("\196\144ang Train V4 & c\195\160y n\225\187\153 khu ")..MY.Label..("..."),("Training V4 at ")..MY.Label..("...")),YE)
end
end
end
local Qp=(0)
local GP=(0)
local 
function dH(vH)vH=type(vH)==("table")and vH or(o6(sF)or{})if hQ(Iz)then
 return vH[al(th.Name)]==true 
end
 for lX,D4 in ipairs(Iz)do
local xc=al(D4)if xc~=("")and not vH[xc]then
 return false 
end
end
 return true 
end
local 
function Vi()if#Iz<=(1)then
 return true 
end
local ap=o6(sF)or{}for cI,Og in ipairs(Iz)do
local ZA=al(Og)if not ap[ZA]then
 return ZA==al(th.Name)or ZA==al(th.DisplayName)
end
end
 return true 
end
local 
function F8()if#LO==(0)then
 return (0),(0)
end
local WJ=math.min((2),#LO)
local sB=#wE(WJ)return math.max((0),WJ-sB),sB 
end
local 
function yE()if not Vi()then
 Le(VL(("\196\144ang \196\145\225\187\163i Acc Main tr\198\176\225\187\155c trong danh s\195\161ch ho\195\160n t\225\186\165t Tier..."),("Waiting for earlier Main.Account to finish...")))task.wait((3))return 
end
 if not th.Team or th.Team.Name~=l3 .Team then
 BT(l3 .Team)
end
local oM=o6(iQ)or{}if oM.Active==true and(math.abs(os.time()-(tonumber(oM.UpdatedAt)or (0)))<(600))then
 if _g()==("Sea3")and(not VD())and N2()and#C3:GetPlayers()<=Wf then
 Qy(iQ,{Active=false})Le(VL(("\196\144\195\163 v\195\160o \196\145\195\186ng Server th\198\176\225\187\157ng Full Moon (\226\137\16410 ng\198\176\225\187\157i)! (")..de()..(")"),("Arrived in regular Full Moon server (<=10 players)!")))
elseif _g()==("Sea3")then
 Dy(VL(("T\195\172m Server th\198\176\225\187\157ng Full Moon (")..de()..(")"),("Finding regular Full Moon server")),(9),true)return 
else
 Qy(iQ,{Active=false})
end
end
 if not M4()then
 if l3 .AutoUpgradeRace then
 Jj()
else
 Le(VL(("Ch\198\176a c\195\179 T\225\187\153c V3 (h\195\163y b\225\186\173t AutoUpgradeRace)!"),("Missing Race V3 (enable AutoUpgradeRace)!")))task.wait((3))
end
 return 
end
local Rm=tostring(tb(("Race"))or (""))if Rm==("Draco")then
 m1()Le(VL(("T\225\187\153c Draco n\195\162ng V4 t\225\186\161i \196\144\225\186\163o Ti\225\187\129n S\225\187\173 (kh\195\180ng d\195\185ng \196\144\225\187\129n Th\225\187\157i Gian)!"),("Draco upgrades V4 at Prehistoric Island!")))task.wait((4))return 
end
 if _g()~=("Sea3")then
 Le(VL(("\196\144\195\163 c\195\179 V3! \196\144ang qua Sea 3..."),("Race V3 ready! Traveling to Sea 3...")))V5(("HOPPING"),false)nb(("Sea3"))task.wait((10))return 
end
local TF=JU()or zQ()or(DJ()and not Tj())if(not TF)and(os.clock()-Qp>(4))then
 Qp=os.clock()Mg()
end
 if not kS.LeverPulled then
 if l3 .AutoUpgradeRace then
 tD()
else
 Le(VL(("Ch\198\176a G\225\186\161t C\225\186\167n \196\144\225\187\129n Th\225\187\157i Gian (b\225\186\173t AutoUpgradeRace)!"),("Temple Lever not pulled!")))task.wait((3))
end
 return 
end
if type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()then
 if kS.StopOnFullGear()then
  return 
 end
end
local lT=tostring(tb(("Race"))or (""))if JU()then
 kS.TrialStarted=false kS.DoneAt=nil kS.LastPvpActiveAt=os.clock()Rd()Qp=(0)return 
end
 if zQ()or(DJ()and not Tj())then
 kS.TrialStarted=true V5(("TRIAL_ACTIVE"),true)T1(lT)return 
end
 if PvpPhase.Waiting() and Tj()then
 if os.clock()-Qp>2.2 then
  Qp=os.clock()Mg()
  local doingTrial5=(kS.UpgradeCode==(5)and l3 .UpgradeColorGear==true and not kS.HasColorGear)
  if(kS.UpgradeCode~=nil and kS.UpgradeCode~=(0)and not doingTrial5)or kS.HasUnspentClockPoint then
   PvpPhase.Clear()return 
  end
 end
 m1()V5(("WAIT_PVP"),true)Le(VL(("\196\144\195\163 xong \225\186\163i Trial! \196\144ang \196\145\225\187\163i m\225\187\159 v\195\178ng PvP..."),("Trial complete! Waiting for PvP round...")))task.wait(0.4)return 
end
 -- Post-PvP staircase walk directly up to the real Ancient Clock so newly earned Gear (including Trial 5 Color-Swap Gear) is always unlocked & socketed!
 if kS.LastPvpActiveAt and(os.clock()-kS.LastPvpActiveAt<16.0)and Tj()then
  Le(VL(("\196\144ang l\195\170n \196\144\225\187\147ng H\225\187\147 C\225\187\149 nh\225\186\173n & g\225\186\175n Gear sau v\195\178ng PvP..."),("Climbing to Ancient Clock to claim & socket Gear after PvP...")))
  if type(kS._VisitAncientClock)==("function")then
   kS._VisitAncientClock()
  end
  for pass=(1),(7)do
   if pass==(4)and type(kS._VisitAncientClock)==("function")then
    kS._VisitAncientClock()
   end
   Mg()
   if type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()then
    kS.LastPvpActiveAt=nil
    if kS.StopOnFullGear()then
     return
    end
   end
   local waitingTrial5Orb=(kS.UpgradeCode==(5)and l3 .UpgradeColorGear==true and not kS.HasColorGear)
   local waitingFirstPoint=(kS.UpgradeCode==(0)and not kS.HasUnspentClockPoint and pass<(4))
   if not kS.HasUnspentClockPoint and not waitingTrial5Orb and not waitingFirstPoint then
    break
   end
   task.wait(0.95)
  end
  kS.LastPvpActiveAt=nil
 end
 if kS.DoorNeedClockAt and(os.clock()-kS.DoorNeedClockAt<(12))then
 kS.DoorNeedClockAt=nil Mg()
end
 if kS.DoorNeedTrainAt and(os.clock()-kS.DoorNeedTrainAt<(15))then
 kS.DoorNeedTrainAt=nil Mg()if kS.UpgradeCode==nil or kS.UpgradeCode==(0)then
 kS.UpgradeCode=(1)
end
end
 if kS.CountAt and(os.clock()-kS.CountAt<(15))and Tj()then
 V5(("TRIAL_ACTIVE"),true)
local xm=P8(lT)
local OF,mb,yS=xK()if xm and yS and(yS.Position-xm).Magnitude>3.5 then
 OQ(xm,VL(("\196\144ang \196\145\225\186\191m ng\198\176\225\187\163c v\195\160o \225\186\163i Trial, kh\195\179a s\195\161t c\225\187\173a ")..lT..("..."),("Countdown active, locking at ")..lT..(" Door...")),2.0)
else
 if xm and type(kS._HoldHoverAt)==("function")then kS._HoldHoverAt(xm)else m1()end Le(VL(("\196\144ang \196\145\225\186\191m ng\198\176\225\187\163c v\195\160o \225\186\163i Trial, gi\225\187\175 nguy\195\170n v\225\187\139 tr\195\173 s\195\161t c\225\187\173a..."),("Trial countdown active, holding at door...")))task.wait(0.2)
end
 return 
end
 if kS.UpgradeCode==nil then
 Mg()
end
local y4=(kS.UpgradeCode==(0))if not y4 and kS.UpgradeCode==nil and kS.GearCount==(0)then
local Qm=tonumber((Te(("UpgradeRace"),("Check"))))kS.UpgradeCode=Qm y4=(Qm==(0))or(Qm==nil and kS.LeverPulled==true)
end
 if kS.HasUnspentClockPoint and Tj()then
  Mg()
  if type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()and kS.StopOnFullGear()then
   return
  end
 end
 -- When all trainings are completed (UpgradeCode == 5):
 if kS.UpgradeCode==(5)and(not kS.HasUnspentClockPoint or(tonumber(kS.ClockSpendFailCount)or (0))>=(2))then
  if l3 .UpgradeColorGear==true and not kS.HasColorGear then
   if not kS.ClockVerifiedAtTop then
    Le(VL(("\196\144ang l\195\170n \196\144\225\187\147ng H\225\187\147 C\225\187\149 ki\225\187\131m tra & g\225\186\175n Gear \196\145\225\187\149i m\195\160u..."),("Visiting Ancient Clock to verify & socket Color-Swap Gear...")))
    if yp()then
     kS.ClockVerifiedAtTop=true
     if type(kS._VisitAncientClock)==("function")then
      kS._VisitAncientClock()
     end
     Mg()
     if type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()and kS.StopOnFullGear()then
      return
     end
    end
   end
   if not kS.HasColorGear then
    y4=true
   end
  elseif type(kS.IsFullGearDone)==("function")and kS.IsFullGearDone()then
   if kS.StopOnFullGear()then
    return
   end
  elseif l3 .AutoStopFullGear==false then
   if Tj()then
    mD()
   end
   m1()Le(VL(("\196\144\195\163 Max Train V4 (b\225\186\173t 'Up s\225\186\181n Gear \196\145\225\187\149i m\195\160u' n\225\186\191u mu\225\187\145n \196\145i th\195\170m Trial 5)..."),("Max V4 trained (enable Color-Swap Gear option for Trial 5)...")))task.wait(2.5)return
  end
 end
 if not y4 then
 ov()return 
end
 if not l3 .AutoTrial then
 Le(VL(("\196\144\195\163 s\225\186\181n s\195\160ng v\195\160o Trial (AutoTrial \196\145ang t\225\186\175t)..."),("Ready for Trial (AutoTrial is false)...")))task.wait((2))return 
end
local rt=#wE()
local DK=(#LO>(0))and math.min((2),#LO)or (2)
local _z=math.max((0),DK-rt)
local I2=C3 .MaxPlayers-#C3:GetPlayers()if VD()and _z>(0)then
 Dy(VL(("\196\144ang \225\187\159 Server VIP, \196\145\225\187\149i sang Server th\198\176\225\187\157ng Full Moon \226\137\16410 ng\198\176\225\187\157i cho 2 Acc ph\225\187\165 v\195\160o"),("In VIP server, hopping to regular Full Moon server")),(9),true)return 
end
local Bd=math.max((1),#C3:GetPlayers()-rt)if not N2()then
 if l3 .HopFullMoon~=false then
 Dy(VL(("T\195\172m server Full Moon (")..de()..(" -> Full Moon \226\137\16410 ng\198\176\225\187\157i)"),("Finding Full Moon server (<=10 players)")),(9),true)
else
 V5(("WAIT_FULL_MOON"),false)Le(VL(("\196\144ang \196\145\225\187\163i tr\196\131ng tr\195\178n (Full Moon) trong server n\195\160y (")..de()..(")..."),("Waiting for Full Moon in current server...")))task.wait((3))
end
 return 
end
local xl=kS.CountAt and((os.clock()-kS.CountAt)<(15))
local T7=(_z>(0))and(I2<_z)
local WG=Bd>Wf if(T7 or(WG and rt<DK))and(not kS.TrialStarted)and(not xl)then
 if l3 .HopFullMoon~=false then
 Dy(VL(("Server Full Moon qu\195\161 \196\145\195\180ng (")..tostring(Bd)..(" ng\198\176\225\187\157i l\225\186\161, tr\225\187\145ng ")..tostring(I2)..(" slot), \196\145\225\187\149i server Full Moon \226\137\16410 ng\198\176\225\187\157i cho Acc Help v\195\160o"),("Full Moon server crowded, hopping Full Moon <=10")),(9),true)
else
 V5(("WAIT_SLOT_FULL_MOON"),false)Le(VL(("Server Full Moon \196\145ang qu\195\161 10 ng\198\176\225\187\157i (")..tostring(Bd)..("/10, tr\225\187\145ng ")..tostring(I2)..(" slot), \196\145\225\187\163i tr\225\187\145ng slot \196\145\225\187\131 g\225\187\141i Acc Help..."),("Full Moon server >10 players, waiting for free slot...")))task.wait(2.5)
end
 return 
end
 V5(("TRIAL_WAIT_TEAM"),true)
local YC,Oc=yp()if not YC then
 if Oc==("busy")and l3 .HopFullMoon~=false and rt==(0)then
 Dy(VL(("\196\144\225\187\129n Th\225\187\157i Gian \196\145ang b\225\186\173n, \196\145\225\187\149i server Full Moon kh\195\161c"),("Temple busy, hopping Full Moon")),(9),true)
end
 task.wait((1))return 
end
 pd(lT,true,
function()qy(true)Mg()
end
)
end
local NZ do
local function helperPvpResetStep()
 local EH=tostring(tb(("Race"))or (""))
 if JU()then
  m1()
  if kS.TrialSyncWaiting and type(kS.TrialSyncCancel)==("function")then
   pcall(kS.TrialSyncCancel,("pvp_active"))
  end
  local shouldReset=(l3 .Help==nil)or(l3 .Help.Reset~=false)
  if shouldReset then
   local charNow=th.Character
   local humNow=charNow and charNow:FindFirstChildOfClass(("Humanoid"))
   if charNow and humNow and humNow.Health>(0)then
    if kS.ResetTryChar~=charNow then
     kS.ResetTryChar=charNow
     kS.ResetTryCount=(0)
     kS.ResetTryAt=(0)
     kS.ResetDone=false
    end
    local enteredAt=PvpPhase.EnteredAt()or os.clock()
    if charNow:FindFirstChildOfClass(("ForceField"))and(os.clock()-enteredAt)<0.35 then
     Le(VL(("Xong \225\186\163i Trial! Chu\225\186\169n b\225\187\139 Reset nh\195\162n v\225\186\173t nh\198\176\225\187\157ng Main th\225\186\175ng PvP..."),("Trial complete! Preparing to reset for Main...")))
     task.wait(0.12)
     return true
    end
    local nowClk=os.clock()
    if(nowClk-(kS.ResetTryAt or (0)))>=0.45 then
     kS.ResetTryAt=nowClk
     kS.ResetTryCount=(kS.ResetTryCount or (0))+(1)
     kS.ResetDone=true
     Le(VL(("Xong \225\186\163i Trial! T\225\187\177 Reset nh\195\162n v\225\186\173t nh\198\176\225\187\157ng Main th\225\186\175ng PvP!"),("Trial complete! Resetting for Main!")))
     local st=charNow:FindFirstChild(("Stun"))if st and st:IsA(("NumberValue"))then st.Value=(0)end
     local bs=charNow:FindFirstChild(("Busy"))if bs and bs:IsA(("BoolValue"))then bs.Value=false end
     if humNow.Sit then humNow.Sit=false end
     pcall(humNow.UnequipTools,humNow)
     pcall(function()humNow.Health=(0)end)
     pcall(humNow.ChangeState,humNow,Enum.HumanoidStateType.Dead)
     pcall(charNow.BreakJoints,charNow)
     if kS.ResetTryCount>=(2)and humNow.Health>(0)then
      local neck=charNow:FindFirstChild(("Neck"),true)
      if neck then pcall(neck.Destroy,neck)end
      pcall(function()humNow.MaxHealth=(0)humNow.Health=(0)end)
     end
    end
    task.wait(0.15)
    return true
   end
   return true
  else
   local cZ=false for KC,zK in ipairs(C3:GetPlayers())do
    if zK~=th and zK.Character then
     local nU,lu,zo=rq(zK.Character)if nU and zo and dy(zo.Position)then
      if(not SV(Iz,zK.Name,zK.DisplayName))and(not SV(LO,zK.Name,zK.DisplayName))then
       cZ=true break 
      end
     end
    end
   end
   if cZ then
    Qa(C0+Vector3 .new((0),(56),(0)),VL(("\196\144\225\187\163i Main spam chi\195\170u h\225\186\161 ng\198\176\225\187\157i l\225\186\161 trong s\195\162n PvP..."),("Waiting Main eliminate outsider in PvP...")),(10))
   else
    OQ(C0,VL(("\196\144\225\187\169ng y\195\170n gi\225\187\175a s\195\162n PvP cho Main k\225\186\191t li\225\187\133u..."),("Standing at PvP center for Main...")),(6))
   end
   return true
  end
 else
  kS.ResetDone=false
  kS.ResetTryCount=(0)
 end
 if zQ()or(DJ()and not Tj())then
  if kS.TrialSyncWaiting and type(kS.TrialSyncCancel)==("function")then
   pcall(kS.TrialSyncCancel,("trial_entered"))
  end
  T1(EH)
  return true
 end
 if PvpPhase.Waiting()and Tj()then
  if kS.TrialSyncWaiting and type(kS.TrialSyncCancel)==("function")then
   pcall(kS.TrialSyncCancel,("waiting_pvp"))
  end
  m1()
  Le(VL("Đã xong Trial, đang chờ vào sân PvP...", "Trial complete, waiting to enter PvP arena..."))
  task.wait(0.15)
  return true
 end
 return false
end
NZ=function()if not th.Team then
 BT(l3 .Team)
end
 if _g()==("Sea3")and helperPvpResetStep()then
 return 
end
 if _g()==("Sea3")and N2()then
 fe()
end
local nH,gC=j3()if not gC or(type(nH)==("table")and nH.allowHelpJoin~=true and nH.allowGhoulJoin~=true)then
 pcall(Rr)nH,gC=j3()
end
 if hQ(Iz)and not gC then
 m1()Le(VL(("H\195\163y \196\145i\225\187\129n \196\145\195\186ng t\195\170n Acc Main v\195\160o Main.Account (ho\225\186\183c ch\225\187\157 Main ph\195\161t t\195\173n hi\225\187\135u nh\195\179m)..."),("Fill Main's username in Main.Account!")))task.wait(2.5)return 
end
 if gC and type(nH)==("table")and nH.phase==("DONE")and(nH.allMainsDone==true or nH.fullGearStop==true)then
local wG=tostring(nH.completedRace or nH.mainRace or (""))
local fQ=tonumber(nH.seq)or (0)
local E_=aC()
local HR=E_ and Zc(E_,("Data"),("Race"))and tostring(E_.Data.Race.Value)or ("")
local fk=(HR~=("")and wG~=("")and al(HR)~=al(wG))
local bZ=(fQ>(0)and kS.IgnoredDoneSeq==fQ)or(fQ==(0)and wG~=("")and kS.IgnoredDoneRace==al(wG)and(os.clock()-(kS.LastHelpAutoWakeAt or (0))<(25)))if(not fk)and(not bZ)then
 m1()
local Va=VL(("\240\159\143\134 Acc Main (")..tostring(nH.mainName or ("Main"))..(") \196\145\195\163 Up Full Gear ")..tostring(wG~=("")and wG or ("V4"))..(" \226\128\148 T\225\186\161m d\225\187\171ng ch\225\187\157 Main \196\145\225\187\149i t\225\187\153c m\225\187\155i!"),("\240\159\143\134 Main (")..tostring(nH.mainName or ("Main"))..(") reached Full Gear \226\128\148 Pausing until Main switches race!"))kS.CompletedStopMsg=Va kS.AutoStoppedByFullGear=true l3 ._AutoStoppedHelp={Active=true,MainName=tostring(nH.mainName or ("")),MainRace=wG,DoneSeq=fQ,}Le(Va)l3 .Enabled=false ec.EnableKaitunToggle.Set(false,false)Qy(aE,l3)JS(false)return 
end
end
local BH=gC and nH.phase==("GHOUL_V3_HELP")and l3 .HelpGhoulV3 and(v1==(1)or v1==(2))if l3 .AutoUpgradeRace and not M4()and not BH then
 Jj()return 
end
local y8=aC()
local tC=tonumber(nH and(nH.nonHelperPlayers or nH.players))or (99)
local Re=gC and(nH.isVipServer~=true)and(nH.allowHelpJoin==true)and(nH.isFullMoon==true)and(tC<=Wf)and type(nH.jobId)==("string")and nH.jobId~=("")
local bM=BH and(nH.isVipServer~=true)and(nH.allowGhoulJoin==true)and(tC<=Wf)and type(nH.jobId)==("string")and nH.jobId~=("")if Re or bM then
local AN=_g()
local PO=(type(nH.sea)==("string")and nH.sea~=(""))and nH.sea or X8(nH.placeId)or ("Sea3")if AN~=PO then
 Le(VL(("Main \196\145\195\163 v\195\160o Full Moon \226\137\16410 ng\198\176\225\187\157i! \196\144ang qua ")..PO..(" \196\145\225\187\131 Join theo..."),("Main in Full Moon <=10! Traveling to ")..PO..("...")))nb(PO)task.wait((8))return 
end
 if string.lower(tostring(game.JobId))~=string.lower(tostring(nH.jobId))then
 if not k3()and(os.clock()-GP>4.8)then
 if v1==(2)and GP==(0)then
 task.wait(0.55)
end
 if _0(nH.jobId,nH.placeId,true)then
 GP=os.clock()Le(VL(("\196\144\195\163 nh\225\186\173n l\225\187\135nh t\225\187\171 Main (")..tostring(nH.mainName or ("Main"))..(") t\225\186\161i Full Moon (")..tostring(nH.nonHelperPlayers or nH.players or ("?"))..("/12)! \196\144ang Join ngay (")..string.sub(nH.jobId,(1),(8))..(")..."),("Auto-joining Main's verified Full Moon (<=10) server (")..string.sub(nH.jobId,(1),(8))..(")...")))
end
end
 task.wait(1.0)return 
end
elseif not y8 then
 m1()if _g()==("Sea3")and N2()then
 fe()
end
 if gC then
local UP=tostring(nH.phase or ("ONLINE"))..(" \226\128\162 ")..tostring(nH.moon or ("?"))..(" \226\128\162 ")..tostring(nH.nonHelperPlayers or nH.players or ("?"))..("/12")Le(VL(("\196\144\225\187\163i Main v\195\160o \196\145\195\186ng server Full Moon & \226\137\16410 ng\198\176\225\187\157i m\225\187\155i Join (")..UP..(")..."),("Waiting for Main to enter Full Moon <=10 server (")..UP..(")...")))
else
 Le(VL(("\196\144ang d\195\178 t\195\173n hi\225\187\135u Cloud Sync t\225\187\171 Acc Main (")..tostring(Iz[(1)]or ("?"))..(")..."),("Waiting Cloud Sync signal from Main (")..tostring(Iz[(1)]or ("?"))..(")...")))
end
 task.wait(1.8)return 
end
local bs=aC()
local Xv=false 
local Ax=false if bs and bs.Character then
local Ac=bs.Character:FindFirstChild(("HumanoidRootPart"))if Ac then
 Xv=(Ac.Position-Pe).Magnitude<(1200)Ax=(_g()==("Sea2"))and((Ac.Position-Dp).Magnitude<(300))
end
end
 if(BH or(l3 .HelpGhoulV3 and Ax))and(v1==(1)or v1==(2))then
local Qo=(bs and bs.Team and bs.Team.Name)or(nH and nH.mainTeam)or l3 .Team 
local mh=(Qo==("Marines"))and ("Pirates")or ("Marines")if not th.Team or th.Team.Name~=mh then
 BT(mh)
end
 Te(("EnablePvp"))
local Yi=Dp if nH and type(nH.ghoulSpot)==("table")and#nH.ghoulSpot==(3)then
 Yi=Vector3 .new(nH.ghoulSpot[(1)],nH.ghoulSpot[(2)],nH.ghoulSpot[(3)])
end
 OQ(Yi,VL(("\196\144ang \196\145\225\187\169ng h\225\187\151 tr\225\187\163 Main l\195\160m nhi\225\187\135m v\225\187\165 Ghoul V3..."),("Assisting Main's Ghoul V3 quest...")),(6))return 
end
 if th.Team and th.Team.Name~=l3 .Team then
 BT(l3 .Team)
end
local EH=tostring(tb(("Race"))or (""))if helperPvpResetStep()then
 return 
end
 if kS.CountAt and(os.clock()-kS.CountAt<(15))and Tj()then
local Ty=P8(EH)
local Ly,ZI,pt=xK()if Ty and pt and(pt.Position-Ty).Magnitude>3.5 then
 OQ(Ty,VL(("\196\144ang \196\145\225\186\191m ng\198\176\225\187\163c v\195\160o \225\186\163i Trial, Acc Help kh\195\179a s\195\161t c\225\187\173a ")..EH..("..."),("Countdown active, Helper locking at ")..EH..(" Door...")),2.0)
else
 if Ty and type(kS._HoldHoverAt)==("function")then kS._HoldHoverAt(Ty)else m1()end Le(VL(("\196\144ang \196\145\225\186\191m ng\198\176\225\187\163c v\195\160o \225\186\163i Trial, Acc Help gi\225\187\175 nguy\195\170n v\225\187\139 tr\195\173 s\195\161t c\225\187\173a..."),("Trial countdown active, Helper holding at door...")))task.wait(0.2)
end
 return 
end
 if _g()~=("Sea3")then
 if not gC or nH.sea==("Sea3")then
 Le(VL(("Acc Help \196\145ang qua Sea 3..."),("Helper traveling to Sea 3...")))nb(("Sea3"))task.wait((8))
end
 return 
end
 local needTrainNotice=(kS.DoorNeedTrainAt~=nil and(os.clock()-kS.DoorNeedTrainAt<(15)))
 if needTrainNotice or(kS.DoorNeedClockAt and(os.clock()-kS.DoorNeedClockAt<(12)))or(os.clock()-Qp>(12))then
 kS.DoorNeedClockAt=nil kS.DoorNeedTrainAt=nil Qp=os.clock()Mg()if(kS.UpgradeCode==(2)or kS.UpgradeCode==(4)or kS.UpgradeCode==(7))then
local qM=tonumber(tb(("Fragments")))or (0)if qM>=(kS.UpgradePrice or (0))then
 Te(("UpgradeRace"),("Buy"))Mg()
end
end
 if(kS.UpgradeCode==(1)or kS.UpgradeCode==(3)or kS.UpgradeCode==(6))and not(gC and(nH.phase==("TRIAL_ACTIVE")or nH.phase==("WAIT_PVP")or nH.phase==("PVP_FIGHT")))then
  if type(kS.TrialSyncCancel)==("function")then pcall(kS.TrialSyncCancel,("helper_need_train"))end
  Le(VL(("Acc Help \196\145ang k\225\186\185t l\198\176\225\187\163t Train V4 \226\128\148 t\225\187\177 Train & mua n\195\162ng c\225\186\165p \196\145\225\187\131 m\225\187\159 l\225\186\161i c\225\187\173a Trial..."),("Helper needs V4 training to open door — auto-training...")))
  ov()return
 end
 if not kS.LeverPulled and l3 .AutoUpgradeRace then
 if wI(Te(("CheckTempleDoor")))or(tonumber((Te(("RaceV4Progress"),("Check"))))or (0))>=(1)then
 tD()return 
end
end
end
 if Xv or N2()or _N()or Tj()or(gC and(nH.phase==("TRIAL_WAIT_TEAM")or nH.phase==("TRIAL_ACTIVE")or nH.phase==("WAIT_PVP")or nH.phase==("PVP_FIGHT")))then
 if yp()then
 pd(EH,false,
function()qy(true)Mg()if(kS.UpgradeCode==(2)or kS.UpgradeCode==(4)or kS.UpgradeCode==(7))then
local pg=tonumber(tb(("Fragments")))or (0)if pg>=(kS.UpgradePrice or (0))then
 Te(("UpgradeRace"),("Buy"))Mg()
end
end
end
)
end
else
 m1()
local mo=(gC and nH.mainName)or(bs and bs.Name)or ("Main")
local wK=(gC and nH.phase)or ("In Server")Le(VL(("\196\144\195\163 \225\187\159 c\195\185ng server v\225\187\155i ")..mo..(" (")..wK..("), ch\225\187\157 l\225\187\135nh Trial..."),("In Main's server (")..wK..("), standing by...")))task.wait(0.45)
end
end
end
 c2 .JoinJobId=
function(Bs)
local ki=(tostring(Bs or ("")):gsub(("^%s+"),("")):gsub(("%s+$"),("")))
local c5=game.PlaceId if ki==("")then
local qW,XV=j3()if XV and type(qW)==("table")and qW.isVipServer~=true and type(qW.jobId)==("string")and qW.jobId~=("")then
 ki=qW.jobId c5=tonumber(qW.placeId)or game.PlaceId 
else
 Le(VL(("H\195\163y nh\225\186\173p JobId Server th\198\176\225\187\157ng h\225\187\163p l\225\187\135 tr\198\176\225\187\155c khi b\225\186\165m V\195\160o m\195\161y ch\225\187\167!"),("Paste a valid public JobId first!")))return 
end
end
 if ki~=("")and ki~=game.JobId then
 Le(VL(("\196\144ang v\195\160o m\195\161y ch\225\187\167 th\198\176\225\187\157ng ")..string.sub(ki,(1),(8))..("..."),("Joining regular server ")..string.sub(ki,(1),(8))..("...")))_0(ki,c5,false)
end
end
 c2 .Rejoin=
function()if k3()then
 return 
end
 if VD()then
 Le(VL(("\196\144ang \225\187\159 Server VIP, chuy\225\187\131n sang Server th\198\176\225\187\157ng \226\137\16410 ng\198\176\225\187\157i..."),("In VIP server, hopping to regular public server...")))task.spawn(Dy,VL(("R\225\187\157i Server VIP sang Server th\198\176\225\187\157ng"),("Leaving VIP to regular server")),(9),false)return 
end
 m1()kU()Le(VL(("\196\144ang v\195\160o l\225\186\161i m\195\161y ch\225\187\167 th\198\176\225\187\157ng hi\225\187\135n t\225\186\161i..."),("Rejoining current regular server...")))
local YD=game.JobId 
local hr=_g()
local hx=zs:FindFirstChild(("__ServerBrowser"))or zs:WaitForChild(("__ServerBrowser"),(4))if hx then
 task.spawn(
function()
local qf=os.clock()
local bl,GN=pcall(hx.InvokeServer,hx,("teleport"),YD)if(not bl or GN==false)and fg()and not k3()then
 task.wait(1.0)if fg()and not k3()and(tonumber(Mo.__LootoraLastTpFailAt)or (0))<=qf then
 kU()
local Gm,Cw=pcall(hx.InvokeServer,hx,("teleport"),YD)if not Gm or Cw==false then
 pcall(uO.TeleportToPlaceInstance,uO,game.PlaceId,YD,th)
 task.wait(2.8)
 if fg()and not k3()then
  Dy(VL(("M\195\161y ch\225\187\167 c\197\169 \196\145\195\163 \196\145\195\179ng, \196\145\225\187\149i sang Server th\198\176\225\187\157ng m\225\187\155i"),("Old server closed, hopping to new regular server")),(9),false)
 end
end
end
 return 
end
 task.wait(7.5)if fg()and not k3()then
 Dy(VL(("V\195\160o l\225\186\161i qu\195\161 h\225\186\161n, \196\145\225\187\149i sang Server th\198\176\225\187\157ng m\225\187\155i"),("Rejoin timed out, hopping to regular server")),(9),false)
end
end
)
else
 pcall(uO.TeleportToPlaceInstance,uO,game.PlaceId,YD,th)
end
end
 do
local eA=false c2 .HopFullMoonNow=
function()if k3()or eA then
 return 
end
 task.spawn(
function()if _g()==("Sea3")and(not VD())and N2()and#C3:GetPlayers()<=Wf then
 Qy(iQ,{Active=false})Le(VL(("Server th\198\176\225\187\157ng hi\225\187\135n t\225\186\161i \196\144\195\131 L\195\128 Full Moon (\226\137\16410 ng\198\176\225\187\157i)! (")..de()..(")"),("Current regular server IS already Full Moon (<=10 players)!")))return 
end
 eA=true 
local mC=game.JobId Qy(iQ,{Active=true,UpdatedAt=os.time()})for I4=(1),(10)do
 if not fg()or game.JobId~=mC then
 break 
end
 if _g()==("Sea3")and(not VD())and N2()and#C3:GetPlayers()<=Wf then
 Qy(iQ,{Active=false})break 
end
 Dy(VL(("Ch\225\187\167 \196\145\225\187\153ng t\195\172m \196\145\195\186ng Server Full Moon (\226\137\16410 ng\198\176\225\187\157i)"),("Manual Hop verified Full Moon (<=10 players)")),(9),true)if not fg()or game.JobId~=mC then
  break 
 end
 task.wait(1.0)
end
 eA=false 
end
)
end
end
 c2 .RandomFruitNow=
function()cD(true)
end
 c2 .BuyGhoul=
function()Le(VL(("\196\144ang ki\225\187\131m tra / \196\145\225\187\149i sang T\225\187\153c Qu\225\187\183 (Ghoul)..."),("Buying / switching to Ghoul Race...")))Te(("Ectoplasm"),("BuyCheck"),(4))Te(("Ectoplasm"),("Buy"),(4))Te(("Ectoplasm"),("Change"),(4))task.wait(0.5)bc(false)if tostring(tb(("Race"))or (""))==("Ghoul")then
 Le(VL(("\196\144\195\163 \196\145\225\187\149i sang T\225\187\153c Qu\225\187\183 (Ghoul) th\195\160nh c\195\180ng!"),("Switched to Ghoul Race!")))
else
 Le(VL(("Ch\198\176a th\225\187\131 \196\145\225\187\149i sang Ghoul (c\225\186\167n m\225\187\159 kho\195\161 \225\187\159 Sea 2 + 100 Ectoplasm)!"),("Cannot switch to Ghoul (need Sea 2 unlock + Ectoplasm)!")))
end
end
 c2 .BuyCyborg=
function()Le(VL(("\196\144ang mua / \196\145\225\187\149i sang T\225\187\153c Cyborg (2.500 Frag)..."),("Buying / switching to Cyborg Race...")))Te(("CyborgTrainer"),("Check"))Te(("CyborgTrainer"),("Buy"))task.wait(0.5)bc(false)if tostring(tb(("Race"))or (""))==("Cyborg")then
 Le(VL(("\196\144\195\163 \196\145\225\187\149i sang T\225\187\153c Cyborg th\195\160nh c\195\180ng!"),("Switched to Cyborg Race!")))
else
 Le(VL(("Ch\198\176a th\225\187\131 \196\145\225\187\149i sang Cyborg (c\225\186\167n m\225\187\159 kho\195\161 \225\187\159 Sea 2 + 2.500 Fragment)!"),("Cannot switch to Cyborg (need Sea 2 unlock + 2,500 Frag)!")))
end
end
local 
function xe()
local SA=tostring(tb(("Race"))or (""))if SA==("Draco")or kS.UpgradeCode==(9)then
 return VL(("Draco"),("Draco"))
end
 if kS.LeverPulled then
 return VL(("\196\144\195\163 g\225\186\161t \226\156\147"),("Pulled \226\156\147"))
end
 if not kS.StatusSynced then
 return VL(("\196\144ang ki\225\187\131m tra..."),("Checking..."))
end
 if _g()~=("Sea3")then
 return VL(("Qua Sea 3 ki\225\187\131m tra"),("Sync in Sea 3"))
end
 return VL(("Ch\198\176a g\225\186\161t"),("Not pulled"))
end
local 
function aa()
local tB=tostring(tb(("Race"))or (""))
local YP=kS.UpgradeCode 
local ar=tonumber(kS.UpgradeCount)or (0)
local S3=tonumber(kS.UpgradePrice)or (0)if tB==("Draco")or YP==(9)then
 return VL(("T\225\187\153c Draco n\195\162ng c\225\186\165p t\225\186\161i \196\144\225\186\163o Ti\225\187\129n S\225\187\173 (kh\195\180ng d\195\185ng c\225\186\167n g\225\186\161t \196\144\225\187\129n Th\225\187\157i Gian)."),("Draco upgrades at Prehistoric Island (no Temple lever)."))
end
 if not kS.LeverPulled then
 if not kS.StatusSynced then
 return VL(("\196\144ang \196\145\225\187\147ng b\225\187\153 tr\225\186\161ng th\195\161i G\225\186\161t C\225\186\167n & ti\225\186\191n \196\145\225\187\153 V4..."),("Syncing Temple Lever & V4 status..."))
end
 if _g()~=("Sea3")then
 return VL(("\196\144ang \225\187\159 ").._g()..(" \226\128\148 qua Sea 3 \196\145\225\187\131 \196\145\225\187\147ng b\225\187\153 tr\225\186\161ng th\195\161i G\225\186\161t C\225\186\167n & \196\144\225\187\129n Th\225\187\157i Gian."),("In ").._g()..(" \226\128\148 enter Sea 3 to sync Temple Lever & V4 status."))
end
 return VL(("Ch\198\176a m\225\187\159 c\225\187\173a \196\144\225\187\129n Th\225\187\157i Gian / ch\198\176a g\225\186\161t c\225\186\167n."),("Temple door locked / lever not pulled yet."))
end
 if YP==(0)then
 return VL(("\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 S\225\186\181n s\195\160ng v\195\160o \225\186\163i Trial ti\225\186\191p theo (")..tostring(kS.GearCount)..("/4 Gear)."),("Lever pulled \226\156\147 \226\128\162 Ready for next trial (")..tostring(kS.GearCount)..("/4 Gears)."))
elseif YP==(1)or YP==(3)then
 return VL(("\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 C\225\186\167n b\225\186\173t th\225\187\169c t\225\187\137nh V4 luy\225\187\135n t\225\186\173p th\195\170m."),("Lever pulled \226\156\147 \226\128\162 Need to transform and train V4 further."))
elseif YP==(2)or YP==(4)or YP==(7)then
 return VL(("\196\144\195\163 train \196\145\225\187\167 l\198\176\225\187\163t \226\128\162 S\225\186\181n s\195\160ng mua n\195\162ng c\225\186\165p (")..tostring(S3)..(" Fragment)."),("Training ready \226\128\162 Ready to buy upgrade (")..tostring(S3)..(" Fragments)."))
elseif YP==(5)then
 if kS.HasColorGear then
  return VL(("\196\144\195\163 ho\195\160n th\195\160nh 100%: 4/4 Gear + Max Train + \196\144\195\163 c\195\179 Gear \196\145\225\187\149i m\195\160u \226\156\147!"),("100% Maxed: 4/4 Gears + Max Train + Color-Swap Gear \226\156\147!"))
 elseif l3 .UpgradeColorGear==true then
  return VL(("\196\144\195\163 train h\225\186\191t 4/4 Gear \226\156\147 \226\128\162 Ch\198\176a c\195\179 Gear \196\145\225\187\149i m\195\160u (\196\145ang \196\145i Trial 5 \196\145\225\187\131 m\225\187\159 kho\195\161)."),("4/4 Gears Max Trained \226\156\147 \226\128\162 Running Trial 5 for Color-Swap Gear."))
 end
 return VL(("\196\144\195\163 ho\195\160n th\195\160nh Full 4/4 Gear + Max Train \226\156\147 (Ch\198\176a up Gear \196\145\225\187\149i m\195\160u)."),("Completed 4/4 Gears + Max Train \226\156\147 (Color-Swap Gear not unlocked)."))
elseif YP==(6)then
local d5=math.clamp(ar-(2),(0),(3))
local WN=math.max((0),(3)-d5)return VL(("\196\144ang \225\187\159 3/4 Gear \226\128\162 C\195\178n ")..tostring(WN)..(" l\198\176\225\187\163t train m\225\187\159 Trial 4 (")..tostring(d5)..("/3)."),("At 3/4 Gears \226\128\162 ")..tostring(WN)..(" trainings left for Trial 4 (")..tostring(d5)..("/3)."))
elseif YP==(8)then
local xC=math.max((0),(10)-ar)
local done5=math.clamp((5)-xC,(0),(5))
 if l3 .UpgradeColorGear==true then
  return VL(("\196\144\195\163 \196\145\225\187\167 4/4 Gear \226\128\162 C\195\178n ")..tostring(xC)..(" l\198\176\225\187\163t train cu\225\187\145i (")..tostring(done5)..("/5) r\225\187\147i m\225\187\155i \196\145i Trial 5 up Gear \196\145\225\187\149i m\195\160u."),("4/4 Gears \226\128\162 ")..tostring(xC)..(" final trainings left (")..tostring(done5)..("/5) before Trial 5 Color-Swap Gear."))
 end
 return VL(("\196\144\195\163 \196\145\225\187\167 4/4 Gear \226\128\162 C\195\178n ")..tostring(xC)..(" l\198\176\225\187\163t train n\196\131ng l\198\176\225\187\163ng cu\225\187\145i (")..tostring(done5)..("/5)."),("4/4 Gears \226\128\162 ")..tostring(xC)..(" final energy trainings left (")..tostring(done5)..("/5)."))
end
 return VL(("\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 S\225\186\181n s\195\160ng v\195\160o \225\186\163i Trial \196\145\225\186\167u ti\195\170n m\225\187\159 kho\195\161 V4."),("Lever pulled \226\156\147 \226\128\162 Ready for first Trial to unlock V4."))
end
local 
function eS(Fo)Fo=math.max((0),math.floor(Fo))
local xx=math.floor(Fo/(3600))
local ZS=math.floor((Fo%(3600))/(60))
local So=Fo%(60)return string.format(("%02dh %02dm %02ds"),xx,ZS,So)
end
 task.spawn(
function()
local cG=false while fg()do
 if kS.AutoReroll and kS.RerollTarget~=("")then
local Pu=tostring(tb(("Race"))or (""))if Pu==kS.RerollTarget then
 kS.AutoReroll=false kS.CompletedStopMsg=nil ec.AutoRerollToggle.Set(false,false)bc(false)Le(VL(("\196\144\195\163 \196\145\225\187\149i th\195\160nh c\195\180ng sang t\225\187\153c ")..Pu..("!"),("Race is now ")..Pu..("!")))if cG then
 cG=false Ik(("\240\159\167\172 \196\144\195\163 \196\144\225\187\149i T\225\187\153c Th\195\160nh C\195\180ng!"),("\196\144\195\163 random tr\195\186ng t\225\187\153c m\225\187\165c ti\195\170u **")..Pu..("**."),(10181046))
end
else
local hS=tonumber(tb(("Fragments")))or (0)if hS>=(3000)then
 cG=true Le(VL(("\196\144ang t\225\187\177 \196\145\225\187\149i t\225\187\153c (")..Pu..(" \226\134\146 ")..kS.RerollTarget..(")..."),("Rerolling race to ")..kS.RerollTarget..("...")))Te(("BlackbeardReward"),("Reroll"),("1"))Te(("BlackbeardReward"),("Reroll"),("2"))task.wait(2.5)
else
 kS.AutoReroll=false ec.AutoRerollToggle.Set(false,false)Le(VL(("Kh\195\180ng \196\145\225\187\167 3.000 Fragment \196\145\225\187\131 \196\145\225\187\149i t\225\187\153c!"),("Need 3,000 Fragments to reroll race!")))
end
end
end
 task.wait(1.5)
end
end
 )task.spawn(
function()bc(false)while fg()do
 task.wait((kS.StatusSynced and kS.LeverPulled)and (5)or (2))if not fg()then
 break 
end
 local busyDoorOrPvp=kS.TrialSyncWaiting==true or(kS.CountAt and(os.clock()-kS.CountAt<(16)))or PvpPhase.Waiting()
 if not(busyDoorOrPvp or JU()or zQ()or(DJ()and not Tj()))then
  bc(false)
 end
end
end
)task.spawn(
function()while fg()do
 pcall(
function()
local nI=tostring(tb(("Race"))or ("..."))
local Xu=(MB==("HELP"))and VL(("Acc ph\225\187\165 #")..tostring(v1 or (1)),("Helper #")..tostring(v1 or (1)))or VL(("Acc ch\195\173nh"),("Main Acc"))ec.PillTitleLbl.Text=(MB==("HELP"))and(("iz \226\128\162 Help #")..tostring(v1 or (1)))or ("iz")
local Ey=eS(os.clock()-J4)local swapTag=(kS.HasColorGear and kS.UpgradeCode==(5))and VL(("+\196\144\225\187\149i m\195\160u\226\156\147"),("+Swap\226\156\147"))or ("")ec.AccountInfoCard.SetValue(string.format(("%s - %s\010%s: %s | Tier: V4 %d | Gear: %d/4%s (%s) | %s: %s\010%s"),Xu,th.Name,VL(("T\225\187\153c"),("Race")),nI,kS.CurrentTier,kS.GearCount,swapTag,tostring(l3 .Main.Gear),VL(("C\225\186\167n g\225\186\161t"),("Lever")),xe(),Ey))ec.TrainerInfoCard.SetValue(aa())ec.ServerJobCard.SetValue(tostring(game.JobId))if MB==("MAIN")then
 if kS.LastHudMainRace==nil and nI~=("")and nI~=("...")then
 kS.LastHudMainRace=nI 
elseif nI~=("")and nI~=("...")and kS.LastHudMainRace~=nI then
 kS.LastHudMainRace=nI 
 kS.CurrentTier=(0)kS.GearCount=(0)kS.RaceLevel=(0)kS.UpgradeCode=nil kS.HasColorGear=false kS.HasUnspentClockPoint=false kS.ClockCheckedInSession=false kS.ClockVerifiedAtTop=false kS.ClockSpendFailCount=(0) kS.StatusSynced=false
 xp=false
 task.spawn(bc,false)
local FY=o6(sF)or{}FY[al(th.Name)]=nil if al(th.DisplayName)~=("")then
 FY[al(th.DisplayName)]=nil 
end
 FY[al(th.Name)..(":")..al(nI)]=nil
 Qy(sF,FY)V5(l3 .Enabled and ("RACE_SWITCHED")or ("PAUSED"),false,{allMainsDone=false,switchedToRace=nI,})
end
 if not l3 .Enabled and kS.Phase~=("PAUSED")and kS.Phase~=("DONE")and kS.Phase~=("INIT")then
 V5(("PAUSED"),false)
elseif l3 .Enabled and kS.Phase~=("INIT")and kS.Phase~=("HOPPING")and kS.Phase~=("PAUSED")then
local livePhase = kS.Phase
if livePhase == "PVP_FIGHT" and not JU() then
 if PvpPhase.Waiting() then livePhase = "WAIT_PVP"
 elseif zQ() or (DJ() and not Tj()) then livePhase = "TRIAL_ACTIVE"
 else livePhase = "POST_TRIAL" end
end
local sU=(livePhase==("TRIAL_WAIT_TEAM")or livePhase==("TRIAL_ACTIVE")or livePhase==("WAIT_PVP")or livePhase==("PVP_FIGHT")or livePhase==("GHOUL_V3_HELP"))V5(livePhase,sU,livePhase==("GHOUL_V3_HELP")and{ghoulSpot={Dp.X,Dp.Y,Dp.Z},}or nil)
end
end
local jX,ho,sP=j3()
local F4=("")if MB==("MAIN")then
local H2={}for KM,jF in ipairs(wE())do
 table.insert(H2,jF.Name..(SQ(jF)and (" [C\225\187\173a]")or (" [Server]")))
end
 if#H2>(0)then
 F4=(" | Help: ")..table.concat(H2,(", "))
end
elseif ho and type(jX)==("table")and jX.mainName then
local zC=(type(jX.jobId)==("string")and jX.jobId~=("")and jX.jobId==game.JobId)or(aC()~=nil)
local Cn=zC and VL(("C\195\185ng server"),("In server"))or((jX.allowHelpJoin==true and jX.isFullMoon==true)and VL(("\196\144ang Join Full Moon \226\137\16410"),("Joining Full Moon <=10"))or(jX.allowGhoulJoin==true and VL(("\196\144ang Join Ghoul V3"),("Joining Ghoul V3"))or VL(("Ch\225\187\157 Full Moon \226\137\16410"),("Waiting Full Moon <=10"))))F4=(" | Main: ")..tostring(jX.mainName)..(" (")..Cn..(sP and(("/")..sP)or (""))..(")")
end
 ec.StatusInfoCard.SetValue(tostring(kS.Status)..F4)ec.PillStatusLbl.Text=VL(("Tr\225\186\161ng th\195\161i : "),("Status : "))..tostring(kS.Status)ec.EnableKaitunToggle.Set(l3 .Enabled==true,false)
end
)task.wait((1))
end
end
)lQ=
function()m1()if TL then
 pcall(
function()TL:Disconnect()
end
)TL=nil 
end
 for Sv,bG in ipairs(ve)do
 pcall(
function()bG:Disconnect()
end
)
end
 table.clear(ve)if DN then
 pcall(DN.Destroy,DN)
end
end
 Mo.__LootoraKaitunV4Cleanup=lQ _G.__LootoraKaitunV4Cleanup=lQ Bh.__LootoraKaitunV4Cleanup=lQ task.spawn(
function()while fg()do
 if not l3 .Enabled then
 m1()
local F1=false if MB==("MAIN")then
local My=(kS.AutoStoppedByFullGear==true)or(type(l3 ._AutoStoppedMain)==("table")and l3 ._AutoStoppedMain.Active==true)
local Q7=tostring(kS.AutoStoppedAtRace or(type(l3 ._AutoStoppedMain)==("table")and l3 ._AutoStoppedMain.Race)or (""))
local aT=tostring(tb(("Race"))or (""))local switchedRace=(My and Q7~=("")and aT~=("")and al(aT)~=al(Q7))local incompleteStop=(My and not switchedRace and kS.StatusSynced and _g()==("Sea3")and kS.UpgradeCode~=nil and type(kS.IsV4TargetCompleted)==("function")and not kS.IsV4TargetCompleted())if switchedRace or incompleteStop then
local mY=o6(sF)or{}mY[al(th.Name)]=nil if al(th.DisplayName)~=("")then
 mY[al(th.DisplayName)]=nil 
end
 if aT~=("")then mY[al(th.Name)..(":")..al(aT)]=nil end
 Qy(sF,mY)kS.AutoStoppedByFullGear=false kS.AutoStoppedAtRace=nil l3 ._AutoStoppedMain=nil kS.CompletedStopMsg=nil if switchedRace then kS.StatusSynced=false bc(false)end l3 .Enabled=true ec.EnableKaitunToggle.Set(true,false)Qy(aE,l3)JS(false)V5(("RACE_SWITCHED"),false,{allMainsDone=false,switchedToRace=aT,})Le(switchedRace and VL(("\240\159\148\132 \196\144\195\163 \196\145\225\187\149i sang t\225\187\153c ")..aT..("! T\225\187\177 \196\145\225\187\153ng b\225\186\173t l\225\186\161i Kaitun V4 & g\225\187\141i 2 Acc Help s\225\186\181n s\195\160ng..."),("\240\159\148\132 Switched to ")..aT..("! Auto-resumed Kaitun V4 & woke Helpers..."))or VL(("\240\159\148\132 Ti\225\186\191p t\225\187\165c ho\195\160n t\225\186\165t Train V4 / Gear \196\145\225\187\149i m\195\160u cho t\225\187\153c ")..aT..("..."),("\240\159\148\132 Resuming remaining V4 Trainings / Color-Swap Gear for ")..aT..("...")))F1=true 
end
elseif MB==("HELP")then
local C1=type(l3 ._AutoStoppedHelp)==("table")and l3 ._AutoStoppedHelp or nil 
local SW=(kS.AutoStoppedByFullGear==true)or(C1 and C1 .Active==true)if SW then
local Ea=tostring((C1 and C1 .MainRace)or (""))
local vr=tonumber(C1 and C1 .DoneSeq)or (0)
local Hj,N_=j3()if not N_ then
 pcall(Rr)Hj,N_=j3()
end
local AE=aC()
local Yz=AE and Zc(AE,("Data"),("Race"))and tostring(AE.Data.Race.Value)or ("")
local sI=(N_ and type(Hj)==("table")and tostring(Hj.mainRace or ("")))or ("")
local XQ=(Yz~=("")and Yz)or sI 
local Kz=(XQ~=("")and Ea~=("")and al(XQ)~=al(Ea))
local j9=N_ and type(Hj)==("table")and Hj.phase~=("DONE")and Hj.phase~=("PAUSED")and Hj.phase~=("FRIEND_ONLINE")and Hj.phase~=("IN_SERVER")and Hj.allMainsDone~=true if Kz or j9 then
 kS.IgnoredDoneSeq=vr kS.IgnoredDoneRace=al(Ea)kS.LastHelpAutoWakeAt=os.clock()kS.AutoStoppedByFullGear=false l3 ._AutoStoppedHelp=nil kS.CompletedStopMsg=nil l3 .Enabled=true ec.EnableKaitunToggle.Set(true,false)Qy(aE,l3)JS(false)
local s_=(XQ~=("")and XQ)or ("m\225\187\155i")Le(VL(("\240\159\148\132 Acc Main \196\145\195\163 \196\145\225\187\149i sang t\225\187\153c ")..tostring(s_)..("! \196\144\195\163 t\225\187\177 \196\145\225\187\153ng b\225\186\173t l\225\186\161i Acc Help s\225\186\181n s\195\160ng h\225\187\151 tr\225\187\163..."),("\240\159\148\132 Main switched to ")..tostring(s_)..("! Auto-enabled Helper...")))F1=true 
end
end
end
 if not F1 then
 Le(kS.CompletedStopMsg or VL(("\196\144ang t\225\186\161m d\225\187\171ng Kaitun V4"),("Paused Kaitun V4")))task.wait((1))
end
elseif MB==("IDLE")then
 m1()Le(VL(("T\195\160i kho\225\186\163n ch\198\176a \196\145i\225\187\129n trong Main.Account ho\225\186\183c Help.Account!"),("Account not in Main.Account or Help.Account!")))task.wait((3))
else
local TX,m6=pcall(
function()if MB==("MAIN")then
 yE()
else
 NZ()
end
end
)if not TX then
 warn(("[iz Error]"),m6)task.wait((1))
end
end
local Nd=l3 .Enabled and(JU()or zQ()or(DJ()and not Tj())or(Tj()and _N()))task.wait(Nd and 0.05 or 0.15)
end
end
)]====]
local __lootora_compile = loadstring or load
if type(__lootora_compile) ~= "function" then
    error("[iz] Executor does not provide loadstring/load", 0)
end
local __lootora_run, __lootora_error = __lootora_compile(
    __lootora_source, "@LootoraKaitunV4_FastDoorV3Sync_InstantV4_ColorGear.lua"
)
if type(__lootora_run) ~= "function" then
    error("[iz] " .. tostring(__lootora_error), 0)
end
if type(writefile) == "function" then
    local __lootora_saved, __lootora_save_error = pcall(function()
        local folder = "LootoraKaitunV4"
        if type(makefolder) == "function" then
            if type(isfolder) ~= "function" or not isfolder(folder) then
                pcall(makefolder, folder)
            end
        end
        writefile(folder .. "/vm_boot_cache.lua", __lootora_source)
    end)
    if not __lootora_saved then
        warn("[iz] Could not save the fixed Auto Load cache: "
            .. tostring(__lootora_save_error))
    end
end
__lootora_source = nil
return __lootora_run(...)
