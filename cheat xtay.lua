-- X-TAY HUB | v3.0 PREMIUM — UNIFIED VISUAL ENGINE
local Players=game:GetService("Players")
local CoreGui=game:GetService("CoreGui")
local UIS=game:GetService("UserInputService")
local Lighting=game:GetService("Lighting")
local RS=game:GetService("RunService")
local WS=workspace
local LP=Players.LocalPlayer
local Http=game:GetService("HttpService")

local PAL={
 {"neon",Color3.fromRGB(0,255,170)},
 {"violet",Color3.fromRGB(150,70,255)},
 {"ice",Color3.fromRGB(80,200,255)},
 {"crimson",Color3.fromRGB(255,60,90)},
 {"gold",Color3.fromRGB(255,200,60)},
 {"magenta",Color3.fromRGB(255,70,200)},
 {"ember",Color3.fromRGB(255,120,40)},
 {"frost",Color3.fromRGB(235,240,255)}
}

local S={
 visible=true,
 accent=Color3.fromRGB(0,255,170),
 accent2=Color3.fromRGB(90,180,255),
 toggleKey=Enum.KeyCode.RightControl,
 flyKey=Enum.KeyCode.F,
 menuPage="Combat", subActive="aimbot",
 subTabs={},
 -- combat
 aimbot=false, aimKey=Enum.UserInputType.MouseButton2, aimKeyDown=false,
 aimFov=120, aimSmooth=0.2, aimFovColor=Color3.fromRGB(0,255,170),
 aimPart="Head", aimMaxDist=400, aimVisibleOnly=false, aimSkipTeam=true,
 aimSkipKnocked=true, aimRainbowFov=false, aimHitboxSize=1.0,
 aimPrediction=false, aimPredFactor=0.16, aimFovCircle=true,
 aimLockIndicator=true, aimLockColor=Color3.fromRGB(255,60,90),
 antiAim=false, antiAimSpin=true, antiAimSpinSpeed=30,
 -- esp
 esp=false, espBox=true, espSkel=true, espName=true, espDist=true,
 espHp=true, espTracer=true, espVisibleCheck=false, espShowTeam=false,
 espMaxDist=1500, espBoxScale=1.0, espBoxWidthMul=0.5,
 espBoxColor=Color3.fromRGB(0,255,170), espSkelColor=Color3.fromRGB(245,250,255),
 espNameColor=Color3.fromRGB(245,250,255), espDistColor=Color3.fromRGB(190,200,220),
 espHpColor=Color3.fromRGB(0,255,120), espTracerColor=Color3.fromRGB(0,255,170),
 espTracerMode="Bottom", espHighlight=false, espHighlightFill=0.5, espHighlightOutline=0,
 espShowHeadDot=true, espShowVisibleDot=true, espShowBar=true, espShowThreat=true,
 espThreatMode=true, espExecutorTag=true, espHealthText=true, espArmor=false,
 espShowDistDot=false, espBoxGlow=true, espBoxCorners=true, espBoxFill=true,
 espScanLine=true, espRainbowBox=false, espCornerLen=12,
 -- chams
 chams=false, chamsPlayers=false, chamsOwnAll=false, chamsOwnBody=false,
 chamsOwnHead=false, chamsOwnHands=false, chamsColor=Color3.fromRGB(255,0,255),
 chamsVisible=false,
 -- world
 worldColorEnabled=false, worldColor=Color3.fromRGB(120,40,200),
 worldBrightness=1.5, worldFog=true,
 -- movement
 fly=false, flySpeed=50, flyVert=30, walkEnabled=false, walkSpeed=16,
 jumpSpeedEnabled=false, jumpSpeed=50, jumpPowerEnabled=false, jumpPower=50,
 infJump=false, noclip=false, speedMult=1, bhop=false, bhopSpeed=22,
 flyWings=false, flyWingsColor=Color3.fromRGB(0,255,170),
 -- misc
 hitboxes=false, hitboxSize=1.2, hitboxTransparency=0.7,
 hitboxColor=Color3.fromRGB(255,0,0),
 -- snow
 snow=true, snowCount=80, snowSize=3, snowColor=Color3.fromRGB(255,255,255),
 snowSpeed=1.0, snowAngle=10,
 -- fx
 auraNeon=false, auraFire=false, auraColor=Color3.fromRGB(0,255,170), auraRate=60,
 particles=false, particleColor=Color3.fromRGB(190,80,255),
 trail=false, trailColor=Color3.fromRGB(190,80,255),
 wings=false, wingsStyle="Feather", wingsColor=Color3.fromRGB(255,255,255),
 auraCircle=false, auraCircleColor=Color3.fromRGB(255,255,255), auraCircleRadius=5,
 orbit=false, orbitColor=Color3.fromRGB(0,255,170), orbitRadius=4, orbitSpeed=2,
 hat=false, hatType="Santa", hatColor=Color3.fromRGB(220,30,30), hatColor2=Color3.fromRGB(255,255,255),
 snowStep=false, snowStepColor=Color3.fromRGB(0,220,255),
 -- self beam / ring
 selfRing=false, selfRingColor=Color3.fromRGB(0,255,170), selfRingRadius=3,
}
local unloaded=false
local cleanupConns={}; local cleanupInstances={}
local function regConn(c) table.insert(cleanupConns,c); return c end
local function regInst(i) table.insert(cleanupInstances,i); return i end

local function parentGui()
 local ok,h=pcall(function() if gethui then return gethui() end end)
 if ok and h then return h end
 local ok2,cg=pcall(function() return CoreGui end)
 if ok2 and cg then return cg end
 return LP:WaitForChild("PlayerGui")
end
local function mk(c,p,par)
 local i=Instance.new(c)
 for k,v in pairs(p or {}) do i[k]=v end
 i.Parent=par
 return i
end

if getgenv and getgenv().XTayHub and getgenv().XTayHub.Destroy then
 pcall(function() getgenv().XTayHub:Destroy() end)
end
local gui=regInst(mk("ScreenGui",{Name="XTayHub",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=999,IgnoreGuiInset=true},parentGui()))
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end if protect_gui then protect_gui(gui) end end)
if getgenv then getgenv().XTayHub=gui end

-- ================= SNOW =================
local snowLayer=regInst(mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=4,ClipsDescendants=true},gui))
local snowDots={}
for i=1,140 do
 local d=mk("Frame",{Size=UDim2.new(0,3,0,3),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,BackgroundTransparency=0.1,ZIndex=4,Visible=false},snowLayer)
 mk("UICorner",{CornerRadius=UDim.new(1,0)},d)
 snowDots[i]={obj=d,x=math.random(),y=math.random(),spd=0.6+math.random()*0.8,off=math.random()*6.28}
end
regConn(RS.RenderStepped:Connect(function()
 if unloaded then return end
 if not S.snow then for _,d in ipairs(snowDots) do d.obj.Visible=false end return end
 local count=math.clamp(S.snowCount,0,#snowDots)
 local ang=math.rad(S.snowAngle)
 for i,d in ipairs(snowDots) do
  if i<=count then
   d.obj.Visible=true
   d.obj.Size=UDim2.new(0,S.snowSize,0,S.snowSize)
   d.obj.BackgroundColor3=S.snowColor
   d.y=d.y+(0.0025*S.snowSpeed*d.spd)
   d.x=d.x+math.sin(d.off+d.y*9)*0.0018+math.cos(ang)*0.001*S.snowSpeed
   if d.y>1.02 then d.y=-0.02; d.x=math.random() end
   if d.x>1.02 then d.x=-0.02 elseif d.x<-0.02 then d.x=1.02 end
   d.obj.Position=UDim2.new(d.x,-S.snowSize/2,d.y,-S.snowSize/2)
  else d.obj.Visible=false end
 end
end))

-- ================= MENU =================
local frame=regInst(mk("Frame",{
 Size=UDim2.new(0,900,0,700), Position=UDim2.new(0.5,-450,0.5,-350),
 BackgroundColor3=Color3.fromRGB(7,8,11), BorderSizePixel=0, Active=true,
 Visible=true, ZIndex=1, ClipsDescendants=true
},gui))
mk("UICorner",{CornerRadius=UDim.new(0,14)},frame)
local frameStroke=mk("UIStroke",{Color=S.accent,Thickness=1.5,Transparency=0.1},frame)
local frameGlow=mk("UIStroke",{Color=S.accent2,Thickness=0.8,Transparency=0.75},frame)

local topBar=regInst(mk("Frame",{
 Size=UDim2.new(1,0,0,40), BackgroundColor3=Color3.fromRGB(6,7,10),
 BorderSizePixel=0, ZIndex=30, Active=true
},frame))
mk("UICorner",{CornerRadius=UDim.new(0,14)},topBar)
local logoBar=mk("Frame",{Size=UDim2.new(0,3,0,20),Position=UDim2.new(0,16,0,10),BackgroundColor3=S.accent,BorderSizePixel=0,ZIndex=31},topBar)
mk("UICorner",{CornerRadius=UDim.new(1,0)},logoBar)
mk("TextLabel",{Size=UDim2.new(0,200,1,0),Position=UDim2.new(0,26,0,0),BackgroundTransparency=1,Text="X-TAY HUB",Font=Enum.Font.GothamBlack,TextSize=15,TextColor3=S.accent,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=31},topBar)
mk("TextLabel",{Size=UDim2.new(0,100,1,0),Position=UDim2.new(0,150,0,0),BackgroundTransparency=1,Text="v3.0 PREMIUM",Font=Enum.Font.Gotham,TextSize=10,TextColor3=Color3.fromRGB(100,110,130),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=31},topBar)
local closeBtn=regInst(mk("TextButton",{Size=UDim2.new(0,26,0,22),Position=UDim2.new(1,-34,0,9),BackgroundColor3=Color3.fromRGB(18,20,24),BorderSizePixel=0,Text="×",Font=Enum.Font.GothamBold,TextSize=18,TextColor3=S.accent,ZIndex=31},topBar))
mk("UICorner",{CornerRadius=UDim.new(0,6)},closeBtn)
closeBtn.MouseButton1Click:Connect(function() S.visible=false; frame.Visible=false end)

local santaHat=mk("ImageLabel",{Size=UDim2.new(0,48,0,48),Position=UDim2.new(1,-48,1,-48),BackgroundTransparency=1,Image="rbxassetid://106194381038723",ZIndex=40,AnchorPoint=Vector2.new(1,1)},frame)

local dragging=false; local dragStartMouse=nil; local dragStartPos=nil; local dragConn=nil
local function startDrag()
 dragging=true; dragStartMouse=UIS:GetMouseLocation(); dragStartPos=frame.Position
 if dragConn then dragConn:Disconnect() end
 dragConn=RS.RenderStepped:Connect(function()
  if not dragging then return end
  local m=UIS:GetMouseLocation()
  frame.Position=UDim2.new(dragStartPos.X.Scale,dragStartPos.X.Offset+(m.X-dragStartMouse.X),dragStartPos.Y.Scale,dragStartPos.Y.Offset+(m.Y-dragStartMouse.Y))
 end)
end
local function stopDrag() dragging=false; if dragConn then dragConn:Disconnect(); dragConn=nil end end
topBar.InputBegan:Connect(function(i)
 if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then startDrag() end
end)
regConn(UIS.InputEnded:Connect(function(i)
 if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then stopDrag() end
end))

local sideNav=regInst(mk("Frame",{Size=UDim2.new(0,172,1,-40),Position=UDim2.new(0,0,0,40),BackgroundColor3=Color3.fromRGB(7,8,11),BorderSizePixel=0,ZIndex=20},frame))
mk("TextLabel",{Size=UDim2.new(1,-20,0,22),Position=UDim2.new(0,14,0,12),BackgroundTransparency=1,Text="NAVIGATION",Font=Enum.Font.GothamBold,TextSize=10,TextColor3=Color3.fromRGB(90,100,120),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=21},sideNav)

local pages={"Combat","Visuals","Movement","Misc","Configs","Settings"}
local pageIcons={Combat="✦",Visuals="◈",Movement="➤",Misc="✧",Configs="❖",Settings="⚙"}
local pageBtns={}
for i,name in ipairs(pages) do
 local row=regInst(mk("TextButton",{Size=UDim2.new(1,-16,0,38),Position=UDim2.new(0,8,0,44+(i-1)*46),BackgroundColor3=Color3.fromRGB(12,14,18),BorderSizePixel=0,Text="",ZIndex=21,AutoButtonColor=false},sideNav))
 mk("UICorner",{CornerRadius=UDim.new(0,8)},row)
 local bar=mk("Frame",{Size=UDim2.new(0,3,0,18),Position=UDim2.new(0,0,0.5,-9),BackgroundColor3=S.accent,BorderSizePixel=0,ZIndex=23,Visible=false},row)
 mk("UICorner",{CornerRadius=UDim.new(1,0)},bar)
 local ic=mk("TextLabel",{Size=UDim2.new(0,24,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,Text=pageIcons[name],Font=Enum.Font.GothamBold,TextSize=14,TextColor3=Color3.fromRGB(140,150,170),ZIndex=22},row)
 local tx=mk("TextLabel",{Size=UDim2.new(1,-40,1,0),Position=UDim2.new(0,36,0,0),BackgroundTransparency=1,Text=name,Font=Enum.Font.GothamMedium,TextSize=13,TextColor3=Color3.fromRGB(170,180,200),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=22},row)
 pageBtns[name]={btn=row,bar=bar,icon=ic,text=tx}
 row.MouseButton1Click:Connect(function() selectPage(name) end)
end

local content=regInst(mk("Frame",{Size=UDim2.new(1,-172,1,-40),Position=UDim2.new(0,172,0,40),BackgroundColor3=Color3.fromRGB(10,12,16),BorderSizePixel=0,ZIndex=10,ClipsDescendants=true},frame))
local header=regInst(mk("Frame",{Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,ZIndex=11},content))
local headerTitle=mk("TextLabel",{Size=UDim2.new(0,220,0,28),Position=UDim2.new(0,24,0,10),BackgroundTransparency=1,Text="Combat",Font=Enum.Font.GothamBlack,TextSize=20,TextColor3=Color3.fromRGB(245,248,255),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},header)
local headerSub=mk("TextLabel",{Size=UDim2.new(0,400,0,14),Position=UDim2.new(0,24,0,34),BackgroundTransparency=1,Text="Aim assist & anti-aim systems",Font=Enum.Font.Gotham,TextSize=10,TextColor3=Color3.fromRGB(100,110,130),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},header)

local subBar=regInst(mk("Frame",{Size=UDim2.new(1,-48,0,30),Position=UDim2.new(0,24,0,52),BackgroundTransparency=1,ZIndex=12,Visible=false},content))
local right=regInst(mk("Frame",{Size=UDim2.new(1,-48,1,-96),Position=UDim2.new(0,24,0,88),BackgroundTransparency=1,ZIndex=10,ClipsDescendants=true},content))

local function newPage(name)
 local p=regInst(mk("ScrollingFrame",{Name=name,Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=10,ScrollBarThickness=4,ScrollBarImageColor3=S.accent,CanvasSize=UDim2.new(0,0,0,2500),ScrollingDirection=Enum.ScrollingDirection.Y,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,Visible=false},right))
 p:SetAttribute("Page",name); p:SetAttribute("cursorY",6); return p
end
local function newSection(page,name)
 local s=regInst(mk("Frame",{Name=name,Size=UDim2.new(1,-8,0,0),Position=UDim2.new(0,4,0,6),BackgroundTransparency=1,ZIndex=11,Visible=false},page))
 s:SetAttribute("Section",name); s:SetAttribute("cursorY",8); return s
end
local function addTo(s,obj)
 local y=s:GetAttribute("cursorY") or 8
 obj.Position=UDim2.new(0,0,0,y)
 s:SetAttribute("cursorY",y+obj.Size.Y.Offset+7)
 return obj
end
local function finalizeSection(s)
 local y=(s:GetAttribute("cursorY") or 8)+8
 s.Size=UDim2.new(1,-8,0,y)
end

local acc={}
local function reg(o,p) table.insert(acc,{o=o,p=p}) end
local function refreshAccent()
 frameStroke.Color=S.accent; frameGlow.Color=S.accent2; logoBar.BackgroundColor3=S.accent
 for _,a in ipairs(acc) do pcall(function() a.o[a.p]=S.accent end) end
 for k,b in pairs(pageBtns) do
  local on=(S.menuPage==k)
  b.bar.Visible=on
  b.icon.TextColor3=on and S.accent or Color3.fromRGB(140,150,170)
  b.text.TextColor3=on and Color3.fromRGB(245,248,255) or Color3.fromRGB(170,180,200)
  b.btn.BackgroundColor3=on and Color3.fromRGB(16,19,24) or Color3.fromRGB(12,14,18)
 end
 for _,ch in ipairs(subBar:GetChildren()) do
  if ch:IsA("TextButton") then ch.TextColor3=(S.subActive==ch.Text) and S.accent or Color3.fromRGB(140,150,170) end
 end
end

local function sectionTitle(parent,text)
 local wrap=regInst(mk("Frame",{Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,ZIndex=12},parent))
 local bar=mk("Frame",{Size=UDim2.new(0,3,0,14),Position=UDim2.new(0,0,0,6),BackgroundColor3=S.accent,BorderSizePixel=0,ZIndex=13},wrap); reg(bar,"BackgroundColor3")
 mk("UICorner",{CornerRadius=UDim.new(1,0)},bar)
 local t=mk("TextLabel",{Size=UDim2.new(1,-14,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text=text,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=S.accent,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},wrap); reg(t,"TextColor3")
 return addTo(parent,wrap)
end

local function toggleRow(parent,label,key,tbl,cb)
 local row=regInst(mk("Frame",{Size=UDim2.new(1,0,0,34),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,ZIndex=11},parent))
 mk("UICorner",{CornerRadius=UDim.new(0,8)},row)
 mk("TextLabel",{Size=UDim2.new(1,-64,1,0),Position=UDim2.new(0,14,0,0),BackgroundTransparency=1,Text=label,Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.fromRGB(225,230,240),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},row)
 local tr=mk("Frame",{Size=UDim2.new(0,38,0,20),Position=UDim2.new(1,-52,0.5,-10),BackgroundColor3=Color3.fromRGB(28,32,40),BorderSizePixel=0,ZIndex=12},row)
 mk("UICorner",{CornerRadius=UDim.new(0,10)},tr)
 local kn=mk("Frame",{Size=UDim2.new(0,14,0,14),Position=UDim2.new(0,3,0.5,-7),BackgroundColor3=Color3.fromRGB(110,120,140),BorderSizePixel=0,ZIndex=13},tr)
 mk("UICorner",{CornerRadius=UDim.new(0,7)},kn)
 local function refresh()
  if tbl[key] then kn.Position=UDim2.new(1,-17,0.5,-7); kn.BackgroundColor3=S.accent; tr.BackgroundColor3=Color3.fromRGB(16,22,24)
  else kn.Position=UDim2.new(0,3,0.5,-7); kn.BackgroundColor3=Color3.fromRGB(110,120,140); tr.BackgroundColor3=Color3.fromRGB(28,32,40) end
 end
 refresh()
 local b=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=14},tr)
 b.MouseButton1Click:Connect(function() tbl[key]=not tbl[key]; refresh(); if cb then cb(tbl[key]) end end)
 return addTo(parent,row)
end

local function sliderRow(parent,label,mn,mx,def,cb)
 local row=regInst(mk("Frame",{Size=UDim2.new(1,0,0,42),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,ZIndex=11},parent))
 mk("UICorner",{CornerRadius=UDim.new(0,8)},row)
 mk("TextLabel",{Size=UDim2.new(1,-90,0,18),Position=UDim2.new(0,14,0,4),BackgroundTransparency=1,Text=label,Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.fromRGB(225,230,240),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},row)
 local val=mk("TextLabel",{Size=UDim2.new(0,70,0,16),Position=UDim2.new(1,-74,0,4),BackgroundTransparency=1,Text=tostring(def),Font=Enum.Font.GothamBold,TextSize=11,TextColor3=S.accent,TextXAlignment=Enum.TextXAlignment.Right,ZIndex=12},row); reg(val,"TextColor3")
 local tr=mk("Frame",{Size=UDim2.new(1,-28,0,4),Position=UDim2.new(0,14,0,26),BackgroundColor3=Color3.fromRGB(28,32,40),BorderSizePixel=0,ZIndex=12},row)
 mk("UICorner",{CornerRadius=UDim.new(1,0)},tr)
 local fl=mk("Frame",{Size=UDim2.new((def-mn)/(mx-mn),0,1,0),BackgroundColor3=S.accent,BorderSizePixel=0,ZIndex=13},tr); reg(fl,"BackgroundColor3")
 mk("UICorner",{CornerRadius=UDim.new(1,0)},fl)
 local kn=mk("Frame",{Size=UDim2.new(0,12,0,12),Position=UDim2.new(fl.Size.X.Scale,-6,0.5,-6),BackgroundColor3=Color3.fromRGB(245,248,255),BorderSizePixel=0,ZIndex=14},tr)
 mk("UICorner",{CornerRadius=UDim.new(1,0)},kn)
 local hit=mk("TextButton",{Size=UDim2.new(1,0,0,26),Position=UDim2.new(0,0,0,14),BackgroundTransparency=1,Text="",ZIndex=15},row)
 local dragging=false
 local function setX(x)
  local w=tr.AbsoluteSize.X; if w<=0 then return end
  local t=math.clamp((x-tr.AbsolutePosition.X)/w,0,1)
  local v=math.floor(mn+t*(mx-mn)+0.5)
  fl.Size=UDim2.new(t,0,1,0); kn.Position=UDim2.new(t,-6,0.5,-6)
  val.Text=tostring(v); if cb then cb(v) end
 end
 hit.InputBegan:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true; setX(i.Position.X) end
 end)
 hit.InputChanged:Connect(function(i)
  if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then setX(i.Position.X) end
 end)
 hit.InputEnded:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end
 end)
 return addTo(parent,row)
end

local function colorRow(parent,label,init,cb)
 local row=regInst(mk("Frame",{Size=UDim2.new(1,0,0,32),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,ZIndex=11},parent))
 mk("UICorner",{CornerRadius=UDim.new(0,8)},row)
 mk("TextLabel",{Size=UDim2.new(0,120,1,0),Position=UDim2.new(0,14,0,0),BackgroundTransparency=1,Text=label,Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.fromRGB(225,230,240),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},row)
 local pr=mk("Frame",{Size=UDim2.new(0,26,0,12),Position=UDim2.new(1,-34,0.5,-6),BackgroundColor3=init,BorderSizePixel=0,ZIndex=12},row)
 mk("UICorner",{CornerRadius=UDim.new(0,4)},pr)
 local holder=mk("Frame",{Size=UDim2.new(0,150,0,16),Position=UDim2.new(1,-195,0.5,-8),BackgroundTransparency=1,ZIndex=12},row)
 for i,c in ipairs(PAL) do
  local b=mk("TextButton",{Size=UDim2.new(0,14,0,14),Position=UDim2.new(0,(i-1)*16,0,1),BackgroundColor3=c[2],BorderSizePixel=0,Text="",ZIndex=13},holder)
  mk("UICorner",{CornerRadius=UDim.new(0,4)},b)
  b.MouseButton1Click:Connect(function() pr.BackgroundColor3=c[2]; if cb then cb(c[2]) end end)
 end
 return addTo(parent,row)
end

local function cycleRow(parent,label,types,initIdx,cb)
 local row=regInst(mk("Frame",{Size=UDim2.new(1,0,0,32),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,ZIndex=11},parent))
 mk("UICorner",{CornerRadius=UDim.new(0,8)},row)
 mk("TextLabel",{Size=UDim2.new(0,120,1,0),Position=UDim2.new(0,14,0,0),BackgroundTransparency=1,Text=label,Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.fromRGB(225,230,240),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},row)
 local idx=initIdx or 1
 local b=mk("TextButton",{Size=UDim2.new(0,150,0,22),Position=UDim2.new(1,-160,0.5,-11),BackgroundColor3=Color3.fromRGB(20,23,30),BorderSizePixel=0,Text=types[idx],Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=S.accent,ZIndex=12,AutoButtonColor=false},row)
 mk("UICorner",{CornerRadius=UDim.new(0,5)},b); reg(b,"TextColor3")
 b.MouseButton1Click:Connect(function() idx=idx+1; if idx>#types then idx=1 end; b.Text=types[idx]; if cb then cb(types[idx]) end end)
 return addTo(parent,row)
end

local function keyRow(parent,label,key,cb)
 local row=regInst(mk("Frame",{Size=UDim2.new(1,0,0,32),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,ZIndex=11},parent))
 mk("UICorner",{CornerRadius=UDim.new(0,8)},row)
 mk("TextLabel",{Size=UDim2.new(0,120,1,0),Position=UDim2.new(0,14,0,0),BackgroundTransparency=1,Text=label,Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.fromRGB(225,230,240),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},row)
 local b=mk("TextButton",{Size=UDim2.new(0,120,0,22),Position=UDim2.new(1,-130,0.5,-11),BackgroundColor3=Color3.fromRGB(20,23,30),BorderSizePixel=0,Text=(key and key.Name) or "None",Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=S.accent,ZIndex=12,AutoButtonColor=false},row)
 mk("UICorner",{CornerRadius=UDim.new(0,5)},b); reg(b,"TextColor3")
 local listen=false
 b.MouseButton1Click:Connect(function() listen=true; b.Text="..." end)
 regConn(UIS.InputBegan:Connect(function(i,gp)
  if not listen or gp then return end
  local picked=nil
  if i.UserInputType==Enum.UserInputType.MouseButton1 then picked=Enum.UserInputType.MouseButton1
  elseif i.UserInputType==Enum.UserInputType.MouseButton2 then picked=Enum.UserInputType.MouseButton2
  elseif i.UserInputType==Enum.UserInputType.Keyboard then picked=i.KeyCode end
  if not picked then return end
  listen=false; b.Text=picked.Name; if cb then cb(picked) end
 end))
 return addTo(parent,row)
end

-- ================= CORE =================
local function getChar() return LP.Character end
local function getRoot(c)
 c=c or getChar(); if not c then return nil end
 return c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso")
end
local function getHead(c)
 c=c or getChar(); if not c then return nil end
 return c:FindFirstChild("Head") or c:FindFirstChild("head")
end
local function getPart(c,name)
 c=c or getChar(); if not c then return nil end
 if name=="Head" then return c:FindFirstChild("Head") or c:FindFirstChild("head") end
 if name=="Body" then return c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso") or c.PrimaryPart end
 return c:FindFirstChild(name) or c:FindFirstChild("Head") or c:FindFirstChild("head")
end
local function dist3(a,b) return (a-b).Magnitude end
local function scr(p)
 local cam=WS.CurrentCamera; if not cam then return nil end
 local ok,sp,on=pcall(function() return cam:WorldToViewportPoint(p) end)
 if not ok or not on or sp.Z<=0 then return nil end
 return Vector2.new(sp.X,sp.Y),sp.Z
end
local function vis(targetChar)
 local ok,r=pcall(function()
  local hd=getHead(targetChar); local cam=WS.CurrentCamera
  if not hd or not cam then return false end
  local pr=RaycastParams.new()
  pr.FilterType=Enum.RaycastFilterType.Exclude
  pr.FilterDescendantsInstances={getChar(),targetChar}
  local ray=WS:Raycast(cam.CFrame.Position,hd.Position-cam.CFrame.Position,pr)
  if not ray then return true end
  return ray.Instance:IsDescendantOf(targetChar)
 end)
 return ok and r or true
end
local function getAllTargets()
 local list={}
 for _,p in ipairs(Players:GetPlayers()) do
  if p~=LP and p.Character then
   local h=p.Character:FindFirstChildOfClass("Humanoid")
   if h and h.Health>0 then table.insert(list,p.Character) end
  end
 end
 return list
end
local function getTeam(ch)
 local p=Players:GetPlayerFromCharacter(ch); if p then return p.Team end; return nil
end
local function isEnemy(ch,skipTeam)
 if not skipTeam then return true end
 local lpTeam=LP.Team; local t=getTeam(ch)
 if lpTeam and t and lpTeam==t then return false end
 return true
end
local function executorName()
 local names={"Wave","Synapse","ScriptWare","Krnl","Fluxus","Delta","AWP","Oxygen","Zephyr","Comet","Solara","Xeno","Hyperion","Incel","Nihon"}
 for _,n in ipairs(names) do if rawget(_G,n) or (getgenv and getgenv()[n]) then return n end end
 return "Executor"
end

-- ================= HITBOXES =================
local hitboxFolder=regInst(Instance.new("Folder")); hitboxFolder.Name="XT_Hitboxes"; hitboxFolder.Parent=WS
local hitboxParts={}
local function clearHitboxes()
 for _,p in ipairs(hitboxParts) do pcall(function() p:Destroy() end) end
 hitboxParts={}
end
local function applyHitboxes()
 clearHitboxes()
 if not S.hitboxes or unloaded then return end
 for _,ch in ipairs(getAllTargets()) do
  for _,part in ipairs(ch:GetDescendants()) do
   if part:IsA("BasePart") and (part.Name=="Head" or part.Name=="UpperTorso" or part.Name=="Torso" or part.Name=="LowerTorso" or part.Name:match("Leg") or part.Name:match("Arm")) then
    local hb=Instance.new("Part"); hb.Name="XT_Hitbox"
    hb.Size=part.Size*S.hitboxSize; hb.CFrame=part.CFrame
    hb.Color=S.hitboxColor; hb.Transparency=S.hitboxTransparency
    hb.Material=Enum.Material.ForceField; hb.CanCollide=false; hb.CanTouch=false
    hb.CanQuery=true; hb.Massless=true; hb.Anchored=false; hb.Parent=hitboxFolder
    local weld=Instance.new("WeldConstraint"); weld.Part0=hb; weld.Part1=part; weld.Parent=hb
    table.insert(hitboxParts,hb)
   end
  end
 end
end

-- ================= PAGES =================
S.subTabs=S.subTabs or {}

local pageCombat=newPage("Combat")
local secAim=newSection(pageCombat,"aimbot")
local secAnti=newSection(pageCombat,"anti-aim")
S.subTabs["Combat"]={"aimbot","anti-aim"}

sectionTitle(secAim,"AIM ASSIST")
toggleRow(secAim,"Aimbot Enabled","aimbot",S)
toggleRow(secAim,"Visible Only","aimVisibleOnly",S)
toggleRow(secAim,"Skip Teammates","aimSkipTeam",S)
toggleRow(secAim,"Skip Knocked","aimSkipKnocked",S)
toggleRow(secAim,"Rainbow FOV","aimRainbowFov",S)
toggleRow(secAim,"FOV Circle","aimFovCircle",S)
toggleRow(secAim,"Lock Indicator","aimLockIndicator",S)
toggleRow(secAim,"Prediction","aimPrediction",S)
sliderRow(secAim,"FOV Radius",20,600,120,function(v) S.aimFov=v end)
sliderRow(secAim,"Smooth",1,20,2,function(v) S.aimSmooth=v/10 end)
sliderRow(secAim,"Max Distance",50,1000,400,function(v) S.aimMaxDist=v end)
sliderRow(secAim,"Prediction Factor x100",0,50,16,function(v) S.aimPredFactor=v/100 end)
cycleRow(secAim,"Aim Part",{"Head","Neck","UpperTorso","Torso","LowerTorso","RightUpperArm","LeftUpperArm","RightLowerArm","LeftLowerArm","RightUpperLeg","LeftUpperLeg","RightLowerLeg","LeftLowerLeg"},1,function(t) S.aimPart=t end)
sliderRow(secAim,"Hitbox Size x10",5,40,10,function(v) S.aimHitboxSize=v/10 end)
colorRow(secAim,"FOV Color",S.aimFovColor,function(c) S.aimFovColor=c end)
colorRow(secAim,"Lock Color",S.aimLockColor,function(c) S.aimLockColor=c end)
finalizeSection(secAim)

sectionTitle(secAnti,"ANTI-AIM")
toggleRow(secAnti,"Anti-Aim","antiAim",S)
toggleRow(secAnti,"Spin","antiAimSpin",S)
sliderRow(secAnti,"Spin Speed",5,180,30,function(v) S.antiAimSpinSpeed=v end)
finalizeSection(secAnti)

-- Visuals (skeleton merged into ESP)
local pageVisuals=newPage("Visuals")
local secEsp=newSection(pageVisuals,"esp")
local secChams=newSection(pageVisuals,"chams")
local secWorld=newSection(pageVisuals,"world")
local secVisuals=newSection(pageVisuals,"fx")
local secHats=newSection(pageVisuals,"hats")
S.subTabs["Visuals"]={"esp","chams","world","fx","hats"}

sectionTitle(secEsp,"ESP — BOX & INFO")
toggleRow(secEsp,"ESP Enabled","esp",S)
toggleRow(secEsp,"Boxes","espBox",S)
toggleRow(secEsp,"Box Glow","espBoxGlow",S)
toggleRow(secEsp,"Box Corners","espBoxCorners",S)
toggleRow(secEsp,"Box Fill","espBoxFill",S)
toggleRow(secEsp,"Scan Line","espScanLine",S)
toggleRow(secEsp,"Rainbow Box","espRainbowBox",S)
toggleRow(secEsp,"Tracers","espTracer",S)
cycleRow(secEsp,"Tracer Mode",{"Bottom","Top","Center"},1,function(t) S.espTracerMode=t end)
toggleRow(secEsp,"Skeleton ESP","espSkel",S)
toggleRow(secEsp,"Names","espName",S)
toggleRow(secEsp,"Distance","espDist",S)
toggleRow(secEsp,"Health Bar","espHp",S)
toggleRow(secEsp,"Health Text","espHealthText",S)
toggleRow(secEsp,"Head Dot","espShowHeadDot",S)
toggleRow(secEsp,"Visible Dot","espShowVisibleDot",S)
toggleRow(secEsp,"Threat Bar","espShowThreat",S)
toggleRow(secEsp,"Executor Tag","espExecutorTag",S)
toggleRow(secEsp,"Highlight","espHighlight",S)
sliderRow(secEsp,"Highlight Fill x100",0,100,50,function(v) S.espHighlightFill=v/100 end)
sliderRow(secEsp,"Highlight Outline x100",0,100,0,function(v) S.espHighlightOutline=v/100 end)
sliderRow(secEsp,"ESP Distance",100,4000,1500,function(v) S.espMaxDist=v end)
toggleRow(secEsp,"Visible Check","espVisibleCheck",S)
toggleRow(secEsp,"Show Teammates","espShowTeam",S)
sliderRow(secEsp,"Box Scale x10",5,30,10,function(v) S.espBoxScale=v/10 end)
sliderRow(secEsp,"Box Width x100",20,100,50,function(v) S.espBoxWidthMul=v/100 end)
sliderRow(secEsp,"Corner Length",6,24,12,function(v) S.espCornerLen=v end)
colorRow(secEsp,"Box Color",S.espBoxColor,function(c) S.espBoxColor=c end)
colorRow(secEsp,"Skeleton Color",S.espSkelColor,function(c) S.espSkelColor=c end)
colorRow(secEsp,"Name Color",S.espNameColor,function(c) S.espNameColor=c end)
colorRow(secEsp,"Distance Color",S.espDistColor,function(c) S.espDistColor=c end)
colorRow(secEsp,"Health Color",S.espHpColor,function(c) S.espHpColor=c end)
colorRow(secEsp,"Tracer Color",S.espTracerColor,function(c) S.espTracerColor=c end)
finalizeSection(secEsp)

sectionTitle(secChams,"CHAMS")
toggleRow(secChams,"Chams","chams",S)
toggleRow(secChams,"Players Chams","chamsPlayers",S)
toggleRow(secChams,"Own All","chamsOwnAll",S)
toggleRow(secChams,"Own Body","chamsOwnBody",S)
toggleRow(secChams,"Own Head","chamsOwnHead",S)
toggleRow(secChams,"Own Hands","chamsOwnHands",S)
toggleRow(secChams,"Visible Only","chamsVisible",S)
colorRow(secChams,"Chams Color",S.chamsColor,function(c) S.chamsColor=c end)
finalizeSection(secChams)

sectionTitle(secWorld,"WORLD")
toggleRow(secWorld,"World Color","worldColorEnabled",S,applyWorld)
colorRow(secWorld,"World Tint",S.worldColor,function(c) S.worldColor=c; applyWorld() end)
sliderRow(secWorld,"Brightness x10",5,50,15,function(v) S.worldBrightness=v/10; applyWorld() end)
toggleRow(secWorld,"Fog Tint","worldFog",S,applyWorld)
finalizeSection(secWorld)

sectionTitle(secVisuals,"FX / AURAS")
toggleRow(secVisuals,"Neon Aura","auraNeon",S,function(v) if v then S.auraFire=false end; rebuildVisuals() end)
toggleRow(secVisuals,"Fire Aura","auraFire",S,function(v) if v then S.auraNeon=false end; rebuildVisuals() end)
colorRow(secVisuals,"Aura Color",S.auraColor,function(c) S.auraColor=c; rebuildVisuals() end)
sliderRow(secVisuals,"Aura Rate",10,200,60,function(v) S.auraRate=v; rebuildVisuals() end)
toggleRow(secVisuals,"Particles","particles",S,rebuildVisuals)
colorRow(secVisuals,"Particle Color",S.particleColor,function(c) S.particleColor=c; rebuildVisuals() end)
toggleRow(secVisuals,"Trail","trail",S,rebuildVisuals)
colorRow(secVisuals,"Trail Color",S.trailColor,function(c) S.trailColor=c; rebuildVisuals() end)
toggleRow(secVisuals,"Wings","wings",S,rebuildVisuals)
cycleRow(secVisuals,"Wings Style",{"Feather","Star"},1,function(t) S.wingsStyle=t; rebuildVisuals() end)
colorRow(secVisuals,"Wings Color",S.wingsColor,function(c) S.wingsColor=c; rebuildVisuals() end)
toggleRow(secVisuals,"Aura Circle","auraCircle",S,rebuildVisuals)
colorRow(secVisuals,"Circle Color",S.auraCircleColor,function(c) S.auraCircleColor=c; rebuildVisuals() end)
sliderRow(secVisuals,"Circle Radius",2,10,5,function(v) S.auraCircleRadius=v; rebuildVisuals() end)
toggleRow(secVisuals,"Orbit Particles","orbit",S,rebuildVisuals)
colorRow(secVisuals,"Orbit Color",S.orbitColor,function(c) S.orbitColor=c; rebuildVisuals() end)
sliderRow(secVisuals,"Orbit Radius",2,10,4,function(v) S.orbitRadius=v; rebuildVisuals() end)
toggleRow(secVisuals,"Self Ring","selfRing",S,rebuildVisuals)
colorRow(secVisuals,"Self Ring Color",S.selfRingColor,function(c) S.selfRingColor=c; rebuildVisuals() end)
sliderRow(secVisuals,"Self Ring Radius",1,8,3,function(v) S.selfRingRadius=v; rebuildVisuals() end)
toggleRow(secVisuals,"Snow Steps","snowStep",S)
colorRow(secVisuals,"Snow Color",S.snowStepColor,function(c) S.snowStepColor=c end)
finalizeSection(secVisuals)

sectionTitle(secHats,"HATS")
toggleRow(secHats,"Hat","hat",S,rebuildVisuals)
cycleRow(secHats,"Hat Type",{"Santa","Cone","Cap","Crown","TopHat","Headphones"},1,function(t) S.hatType=t; rebuildVisuals() end)
colorRow(secHats,"Hat Color",S.hatColor,function(c) S.hatColor=c; rebuildVisuals() end)
colorRow(secHats,"Hat Color 2",S.hatColor2,function(c) S.hatColor2=c; rebuildVisuals() end)
finalizeSection(secHats)

-- Movement
local pageMove=newPage("Movement")
local secFly=newSection(pageMove,"fly")
local secWalk=newSection(pageMove,"walk")
local secMMisc=newSection(pageMove,"misc")
S.subTabs["Movement"]={"fly","walk","misc"}

sectionTitle(secFly,"FLY")
toggleRow(secFly,"Fly","fly",S,function(v) setFly(v) end)
keyRow(secFly,"Fly Key",S.flyKey,function(k) S.flyKey=k end)
sliderRow(secFly,"Fly Speed",10,200,50,function(v) S.flySpeed=v end)
sliderRow(secFly,"Vertical Speed",10,200,30,function(v) S.flyVert=v end)
toggleRow(secFly,"Fly Wings","flyWings",S,rebuildVisuals)
colorRow(secFly,"Fly Wings Color",S.flyWingsColor,function(c) S.flyWingsColor=c; rebuildVisuals() end)
finalizeSection(secFly)

sectionTitle(secWalk,"WALK / JUMP")
toggleRow(secWalk,"Walk Speed","walkEnabled",S)
sliderRow(secWalk,"Walk Speed",16,230,16,function(v) S.walkSpeed=v end)
toggleRow(secWalk,"Jump Speed","jumpSpeedEnabled",S)
sliderRow(secWalk,"Jump Speed",10,230,50,function(v) S.jumpSpeed=v end)
toggleRow(secWalk,"Jump Power","jumpPowerEnabled",S)
sliderRow(secWalk,"Jump Power",0,360,50,function(v) S.jumpPower=v end)
finalizeSection(secWalk)

sectionTitle(secMMisc,"MISC MOVEMENT")
toggleRow(secMMisc,"Infinite Jump","infJump",S)
toggleRow(secMMisc,"Noclip","noclip",S)
sliderRow(secMMisc,"Speed x",1,5,1,function(v) S.speedMult=v end)
toggleRow(secMMisc,"Bunny Hop","bhop",S)
sliderRow(secMMisc,"Bhop Speed",10,100,22,function(v) S.bhopSpeed=v end)
finalizeSection(secMMisc)

-- Misc
local pageMisc=newPage("Misc")
local secHitboxes=newSection(pageMisc,"hitboxes")
S.subTabs["Misc"]={"hitboxes"}
sectionTitle(secHitboxes,"HITBOXES")
toggleRow(secHitboxes,"Hitboxes Enabled","hitboxes",S,applyHitboxes)
sliderRow(secHitboxes,"Hitbox Size x10",10,30,12,function(v) S.hitboxSize=v/10; applyHitboxes() end)
sliderRow(secHitboxes,"Hitbox Transparency x100",0,100,70,function(v) S.hitboxTransparency=v/100; applyHitboxes() end)
colorRow(secHitboxes,"Hitbox Color",S.hitboxColor,function(c) S.hitboxColor=c; applyHitboxes() end)
finalizeSection(secHitboxes)

-- Configs
local pageConfigs=newPage("Configs")
local secCfg=newSection(pageConfigs,"configs")
S.subTabs["Configs"]={"configs"}
sectionTitle(secCfg,"CONFIGS")
local function ensureFolder()
 if isfolder and not isfolder("XTayConfigs") then makefolder("XTayConfigs") end
end
ensureFolder()
local cfgNameBox=regInst(mk("TextBox",{Size=UDim2.new(1,-110,0,34),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,Text="",PlaceholderText="Config name...",Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.fromRGB(225,230,240),PlaceholderColor3=Color3.fromRGB(100,110,130),ZIndex=12},secCfg))
mk("UICorner",{CornerRadius=UDim.new(0,8)},cfgNameBox)
mk("UIPadding",{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)},cfgNameBox)
addTo(secCfg,cfgNameBox)
local cfgSave=regInst(mk("TextButton",{Size=UDim2.new(0,100,0,34),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,Text="SAVE",Font=Enum.Font.GothamBold,TextSize=11,TextColor3=S.accent,ZIndex=12,AutoButtonColor=false},secCfg))
mk("UICorner",{CornerRadius=UDim.new(0,8)},cfgSave); reg(cfgSave,"TextColor3")
cfgSave.Position=UDim2.new(1,-100,0,cfgNameBox.Position.Y.Offset)
secCfg:SetAttribute("cursorY",(secCfg:GetAttribute("cursorY") or 8)+6)

local function refreshCfgList()
 if not (listfiles and isfile and readfile and writefile) then return end
 for _,ch in ipairs(secCfg:GetChildren()) do if ch:GetAttribute("CfgRow") then ch:Destroy() end end
 local files={}
 pcall(function()
  for _,f in ipairs(listfiles("XTayConfigs")) do
   local n=f:match("([^/\\]+)$"):gsub("%.json$","")
   table.insert(files,n)
  end
 end)
 local baseY=cfgNameBox.Position.Y.Offset+44
 for i,name in ipairs(files) do
  local row=regInst(mk("Frame",{Size=UDim2.new(1,0,0,34),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,ZIndex=12},secCfg))
  row:SetAttribute("CfgRow",true); mk("UICorner",{CornerRadius=UDim.new(0,8)},row)
  mk("TextLabel",{Size=UDim2.new(1,-140,1,0),Position=UDim2.new(0,14,0,0),BackgroundTransparency=1,Text=name,Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.fromRGB(225,230,240),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},row)
  local loadBtn=mk("TextButton",{Size=UDim2.new(0,60,0,24),Position=UDim2.new(1,-136,0.5,-12),BackgroundColor3=Color3.fromRGB(20,23,30),BorderSizePixel=0,Text="LOAD",Font=Enum.Font.GothamBold,TextSize=10,TextColor3=S.accent,ZIndex=13,AutoButtonColor=false},row)
  mk("UICorner",{CornerRadius=UDim.new(0,6)},loadBtn)
  local delBtn=mk("TextButton",{Size=UDim2.new(0,60,0,24),Position=UDim2.new(1,-72,0.5,-12),BackgroundColor3=Color3.fromRGB(30,16,20),BorderSizePixel=0,Text="DELETE",Font=Enum.Font.GothamBold,TextSize=10,TextColor3=Color3.fromRGB(255,90,110),ZIndex=13,AutoButtonColor=false},row)
  mk("UICorner",{CornerRadius=UDim.new(0,6)},delBtn)
  loadBtn.MouseButton1Click:Connect(function()
   local data=readfile("XTayConfigs/"..name..".json")
   local ok,decoded=pcall(function() return Http:JSONDecode(data) end)
   if ok and decoded then
    for k,v in pairs(decoded) do if k~="accent" and k~="visible" then S[k]=v end end
    refreshAccent(); applyWorld(); rebuildVisuals()
   end
  end)
  delBtn.MouseButton1Click:Connect(function() pcall(function() delfile("XTayConfigs/"..name..".json") end); refreshCfgList() end)
  row.Position=UDim2.new(0,0,0,baseY+(i-1)*40)
  secCfg:SetAttribute("cursorY",baseY+i*40)
 end
end
cfgSave.MouseButton1Click:Connect(function()
 local name=cfgNameBox.Text; if name=="" then return end
 local out={}
 for k,v in pairs(S) do if type(v)=="boolean" or type(v)=="number" or type(v)=="string" then out[k]=v end end
 local ok,encoded=pcall(function() return Http:JSONEncode(out) end)
 if ok then pcall(function() writefile("XTayConfigs/"..name..".json",encoded) end); refreshCfgList() end
end)
refreshCfgList()
finalizeSection(secCfg)

-- Settings
local pageSettings=newPage("Settings")
local secMenu=newSection(pageSettings,"menu")
local secSnow=newSection(pageSettings,"snow")
S.subTabs["Settings"]={"menu","snow"}

sectionTitle(secMenu,"MENU")
toggleRow(secMenu,"Menu Visible","visible",S,function(v) frame.Visible=v end)
keyRow(secMenu,"Toggle Key",S.toggleKey,function(k) S.toggleKey=k end)
colorRow(secMenu,"Accent Color",S.accent,function(c) S.accent=c; refreshAccent() end)

local unloadBtn=regInst(mk("TextButton",{Size=UDim2.new(1,-8,0,48),BackgroundColor3=Color3.fromRGB(6,6,8),BorderSizePixel=0,Text="UNLOAD SCRIPT",Font=Enum.Font.GothamBlack,TextSize=17,TextColor3=Color3.fromRGB(255,255,255),ZIndex=14,AutoButtonColor=false},secMenu))
mk("UICorner",{CornerRadius=UDim.new(0,10)},unloadBtn)
local unloadStroke=mk("UIStroke",{Color=S.accent,Thickness=2},unloadBtn); reg(unloadStroke,"Color")
addTo(secMenu,unloadBtn)
unloadBtn.MouseButton1Click:Connect(function()
 if unloaded then return end
 unloaded=true
 for k in pairs(S) do if type(S[k])=="boolean" then S[k]=false end end
 pcall(clearVisuals); pcall(clearHitboxes); pcall(applyWorld)
 for _,c in ipairs(cleanupConns) do pcall(function() c:Disconnect() end) end
 cleanupConns={}
 for _,i in ipairs(cleanupInstances) do pcall(function() i:Destroy() end) end
 cleanupInstances={}
 if getgenv then pcall(function() getgenv().XTayHub=nil end) end
end)
finalizeSection(secMenu)

sectionTitle(secSnow,"SNOW")
toggleRow(secSnow,"Snow Enabled","snow",S)
sliderRow(secSnow,"Snow Count",0,140,80,function(v) S.snowCount=v end)
sliderRow(secSnow,"Snow Size",1,12,3,function(v) S.snowSize=v end)
colorRow(secSnow,"Snow Color",S.snowColor,function(c) S.snowColor=c end)
sliderRow(secSnow,"Snow Speed x10",1,50,10,function(v) S.snowSpeed=v/10 end)
sliderRow(secSnow,"Snow Angle",-45,45,10,function(v) S.snowAngle=v end)
finalizeSection(secSnow)

-- ================= VISUALS =================
local function clearVisuals()
 if unloaded then return end
 local c=getChar()
 if c then
  for _,obj in ipairs(c:GetDescendants()) do if obj.Name:match("^XT_") then pcall(function() obj:Destroy() end) end end
  local vf=c:FindFirstChild("XT_Visuals"); if vf then vf:Destroy() end
 end
end

local visFolder
function rebuildVisuals()
 clearVisuals()
 local c=getChar(); if not c or unloaded then return end
 visFolder=Instance.new("Folder"); visFolder.Name="XT_Visuals"; visFolder.Parent=c
 local root=getRoot(c); local head=getHead(c)

 if (S.auraNeon or S.auraFire) and root then
  local hl=Instance.new("Highlight"); hl.Name="XT_AuraHighlight"
  hl.FillColor=S.auraColor; hl.OutlineColor=S.auraColor
  hl.FillTransparency=S.espHighlightFill; hl.OutlineTransparency=S.espHighlightOutline; hl.Parent=visFolder
  if S.auraFire then
   local att=Instance.new("Attachment"); att.Name="XT_FireAtt"; att.Parent=root
   local fire=Instance.new("Fire"); fire.Name="XT_Fire"; fire.Size=8; fire.Heat=10
   fire.Color=S.auraColor; fire.SecondaryColor=S.auraColor; fire.Parent=att
   local pe=Instance.new("ParticleEmitter"); pe.Name="XT_FireParticles"
   pe.Texture="rbxasset://textures/particles/fire_main.dds"; pe.Rate=S.auraRate; pe.Lifetime=NumberRange.new(0.4,1); pe.Speed=NumberRange.new(1.5,3)
   pe.SpreadAngle=Vector2.new(180,180); pe.Color=ColorSequence.new(S.auraColor); pe.Size=NumberSequence.new(1.2,0); pe.LightEmission=1; pe.Parent=att
  else
   local pl=Instance.new("PointLight"); pl.Name="XT_AuraLight"; pl.Color=S.auraColor; pl.Range=12; pl.Brightness=3; pl.Parent=root
  end
 end

 if S.particles and root then
  local part=Instance.new("Part"); part.Name="XT_ParticlePart"; part.Size=Vector3.new(1,1,1); part.Transparency=1
  part.CanCollide=false; part.Anchored=false; part.Massless=true; part.Parent=visFolder; part.CFrame=root.CFrame
  local w=Instance.new("Weld"); w.Part0=root; w.Part1=part; w.C0=CFrame.new(); w.Parent=part
  local pa=Instance.new("ParticleEmitter"); pa.Name="XT_ParticleEmitter"
  pa.Texture="rbxasset://textures/particles/sparkles_main.dds"; pa.Color=ColorSequence.new(S.particleColor); pa.Rate=S.auraRate
  pa.Lifetime=NumberRange.new(0.6,1.2); pa.Speed=NumberRange.new(4,8); pa.SpreadAngle=Vector2.new(180,180); pa.Size=NumberSequence.new(0.6); pa.Parent=part
 end

 if S.trail and root then
  local a0=Instance.new("Attachment"); a0.Name="XT_TrailA0"; a0.Position=Vector3.new(-0.7,-0.5,0); a0.Parent=root
  local a1=Instance.new("Attachment"); a1.Name="XT_TrailA1"; a1.Position=Vector3.new(0.7,-0.5,0); a1.Parent=root
  local tr=Instance.new("Trail"); tr.Name="XT_Trail"; tr.Attachment0=a0; tr.Attachment1=a1
  tr.Color=ColorSequence.new(S.trailColor); tr.Lifetime=0.5; tr.MinLength=0.1; tr.Parent=visFolder
 end

 if (S.wings or (S.fly and S.flyWings)) and root then
  local folder=Instance.new("Folder"); folder.Name="XT_Wings"; folder.Parent=visFolder
  local wcol=S.wings and S.wingsColor or S.flyWingsColor
  local function feather(side,off,rot)
   local p=Instance.new("Part"); p.Name="XT_Feather"; p.Size=Vector3.new(0.35,1.4,0.08)
   p.Material=Enum.Material.Neon; p.Color=wcol; p.Transparency=0.15
   p.CanCollide=false; p.CanTouch=false; p.CanQuery=false; p.Massless=true; p.Anchored=false; p.Parent=folder
   local w=Instance.new("Weld"); w.Part0=root; w.Part1=p
   w.C0=CFrame.new(side*off.X,off.Y,off.Z)*CFrame.Angles(0,0,math.rad(side*rot)); w.Parent=p
   p.CFrame=root.CFrame*w.C0
  end
  for side=-1,1,2 do
   for i=1,5 do feather(side,Vector3.new(1.2+i*0.25,1.2,0.3+i*0.2),-25+i*10) end
   for i=1,4 do feather(side,Vector3.new(0.9+i*0.2,0.9,0.2+i*0.15),-15+i*10) end
   for i=1,3 do feather(side,Vector3.new(0.6+i*0.15,0.6,0.1+i*0.1),-5+i*10) end
  end
 end

 if S.auraCircle and root then
  local folder=Instance.new("Folder"); folder.Name="XT_AuraCircle"; folder.Parent=visFolder
  for i=1,24 do
   local angle=(i/24)*math.pi*2
   local p=Instance.new("Part"); p.Name="XT_CircleDot"; p.Size=Vector3.new(0.25,0.25,0.25)
   p.Material=Enum.Material.Neon; p.Color=S.auraCircleColor; p.Transparency=0.1
   p.CanCollide=false; p.CanTouch=false; p.CanQuery=false; p.Massless=true; p.Anchored=false; p.Parent=folder
   local w=Instance.new("Weld"); w.Part0=root; w.Part1=p
   w.C0=CFrame.new(math.cos(angle)*S.auraCircleRadius,-2.5,math.sin(angle)*S.auraCircleRadius); w.Parent=p
   p.CFrame=root.CFrame*w.C0
  end
 end

 if S.orbit and root then
  local folder=Instance.new("Folder"); folder.Name="XT_Orbit"; folder.Parent=visFolder
  for i=1,8 do
   local p=Instance.new("Part"); p.Name="XT_OrbitDot"; p.Size=Vector3.new(0.2,0.2,0.2)
   p.Material=Enum.Material.Neon; p.Color=S.orbitColor; p.Transparency=0.05
   p.CanCollide=false; p.CanTouch=false; p.CanQuery=false; p.Massless=true; p.Anchored=true; p.Parent=folder
   table.insert(visFolder:GetChildren(),p)
  end
 end

 if S.selfRing and root then
  local folder=Instance.new("Folder"); folder.Name="XT_SelfRing"; folder.Parent=visFolder
  for i=1,32 do
   local angle=(i/32)*math.pi*2
   local p=Instance.new("Part"); p.Name="XT_RingDot"; p.Size=Vector3.new(0.18,0.18,0.18)
   p.Material=Enum.Material.Neon; p.Color=S.selfRingColor; p.Transparency=0.1
   p.CanCollide=false; p.CanTouch=false; p.CanQuery=false; p.Massless=true; p.Anchored=true; p.Parent=folder
  end
 end

 if S.hat and head then
  local function weld(part,offset,angles)
   local w=Instance.new("Weld"); w.Part0=head; w.Part1=part
   w.C0=offset*(angles or CFrame.new()); w.Parent=part; part.CFrame=head.CFrame*w.C0; return part
  end
  local function newPart(size,color,meshType,shape,transp)
   local p=Instance.new("Part"); p.Name="XT_HatPart"; p.Size=size; p.Color=color; p.Material=Enum.Material.SmoothPlastic
   p.CanCollide=false; p.Massless=true; p.Transparency=transp or 0.05; p.Anchored=false; p.Parent=visFolder
   if meshType then local m=Instance.new("SpecialMesh"); m.MeshType=meshType; if shape then m.Scale=shape end; m.Parent=p end
   return p
  end
  if S.hatType=="Santa" then
   local cone=newPart(Vector3.new(1.35,1.7,1.35),S.hatColor,Enum.MeshType.Cylinder); weld(cone,CFrame.new(0,1.55,-0.15)*CFrame.Angles(math.rad(-18),0,0))
   local rim=newPart(Vector3.new(1.6,0.35,1.6),S.hatColor2,Enum.MeshType.Cylinder); weld(rim,CFrame.new(0,0.78,0))
   local pom=newPart(Vector3.new(0.42,0.42,0.42),S.hatColor2,Enum.MeshType.Sphere); weld(pom,CFrame.new(0,2.42,-0.6))
  elseif S.hatType=="Cone" then
   local base=newPart(Vector3.new(1.6,2.2,1.6),S.hatColor,Enum.MeshType.Cylinder); weld(base,CFrame.new(0,1.1,0))
   local ball=newPart(Vector3.new(0.5,0.5,0.5),S.hatColor2,Enum.MeshType.Sphere); weld(ball,CFrame.new(0,2.3,0))
  elseif S.hatType=="Cap" then
   local base=newPart(Vector3.new(2.2,0.6,2.2),S.hatColor,Enum.MeshType.Cylinder); weld(base,CFrame.new(0,0.6,0))
   local brim=newPart(Vector3.new(1.8,0.15,1.0),S.hatColor); weld(brim,CFrame.new(0,0.55,0.9))
  elseif S.hatType=="Crown" then
   local base=newPart(Vector3.new(1.6,0.6,1.6),S.hatColor,Enum.MeshType.Cylinder); weld(base,CFrame.new(0,0.8,0))
   for i=1,4 do local spike=newPart(Vector3.new(0.35,0.9,0.35),S.hatColor2,Enum.MeshType.Cylinder); local angle=(i-1)*math.pi/2; weld(spike,CFrame.new(math.cos(angle)*0.6,1.3,math.sin(angle)*0.6)) end
  elseif S.hatType=="TopHat" then
   local base=newPart(Vector3.new(1.8,1.6,1.8),S.hatColor,Enum.MeshType.Cylinder); weld(base,CFrame.new(0,1.1,0))
   local brim=newPart(Vector3.new(2.6,0.2,2.6),S.hatColor,Enum.MeshType.Cylinder); weld(brim,CFrame.new(0,0.35,0))
   local band=newPart(Vector3.new(1.85,0.2,1.85),S.hatColor2,Enum.MeshType.Cylinder); weld(band,CFrame.new(0,0.5,0))
  elseif S.hatType=="Headphones" then
   local band=newPart(Vector3.new(2.4,0.25,0.3),S.hatColor); weld(band,CFrame.new(0,1.1,0))
   local left=newPart(Vector3.new(0.4,0.8,0.6),S.hatColor2,Enum.MeshType.Cylinder); weld(left,CFrame.new(-1.1,0.7,0),CFrame.Angles(0,0,math.rad(90)))
   local right=newPart(Vector3.new(0.4,0.8,0.6),S.hatColor2,Enum.MeshType.Cylinder); weld(right,CFrame.new(1.1,0.7,0),CFrame.Angles(0,0,math.rad(90)))
  end
 end
end

-- ================= FLY =================
local flyBV,flyBVvert,flyBG,flyConn,flyActive,flySpeed=0,false
local ctrl={f=0,b=0,l=0,r=0}; local lastctrl={f=0,b=0,l=0,r=0}

local function flyStart()
 if unloaded then return end
 local char=LP.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
 if not hum then return end
 flyActive=true; S.fly=true; flySpeed=0
 if not S._flyCtrlBound then
  S._flyCtrlBound=true
  regConn(UIS.InputBegan:Connect(function(i,gp)
   if gp or not flyActive then return end
   if i.KeyCode==Enum.KeyCode.W then ctrl.f=1 end
   if i.KeyCode==Enum.KeyCode.S then ctrl.b=1 end
   if i.KeyCode==Enum.KeyCode.A then ctrl.l=1 end
   if i.KeyCode==Enum.KeyCode.D then ctrl.r=1 end
  end))
  regConn(UIS.InputEnded:Connect(function(i)
   if i.KeyCode==Enum.KeyCode.W then ctrl.f=0 end
   if i.KeyCode==Enum.KeyCode.S then ctrl.b=0 end
   if i.KeyCode==Enum.KeyCode.A then ctrl.l=0 end
   if i.KeyCode==Enum.KeyCode.D then ctrl.r=0 end
  end))
 end
 local isR6=hum.RigType==Enum.HumanoidRigType.R6
 local part=isR6 and char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
 part=part or char:FindFirstChild("HumanoidRootPart")
 if not part then flyActive=false; S.fly=false; return end
 if flyBV then flyBV:Destroy() end
 if flyBVvert then flyBVvert:Destroy() end
 if flyBG then flyBG:Destroy() end
 flyBG=Instance.new("BodyGyro"); flyBG.P=9e4; flyBG.MaxTorque=Vector3.new(9e9,9e9,9e9); flyBG.CFrame=part.CFrame; flyBG.Parent=part
 flyBV=Instance.new("BodyVelocity"); flyBV.Velocity=Vector3.zero; flyBV.MaxForce=Vector3.new(9e9,0,9e9); flyBV.Parent=part
 flyBVvert=Instance.new("BodyVelocity"); flyBVvert.Velocity=Vector3.zero; flyBVvert.MaxForce=Vector3.new(0,9e9,0); flyBVvert.Parent=part
 hum.PlatformStand=true
 for _,st in ipairs({Enum.HumanoidStateType.Climbing,Enum.HumanoidStateType.FallingDown,Enum.HumanoidStateType.Flying,Enum.HumanoidStateType.Freefall,Enum.HumanoidStateType.GettingUp,Enum.HumanoidStateType.Jumping,Enum.HumanoidStateType.Landed,Enum.HumanoidStateType.Physics,Enum.HumanoidStateType.PlatformStanding,Enum.HumanoidStateType.Ragdoll,Enum.HumanoidStateType.Running,Enum.HumanoidStateType.RunningNoPhysics,Enum.HumanoidStateType.Seated,Enum.HumanoidStateType.StrafingNoPhysics,Enum.HumanoidStateType.Swimming}) do hum:SetStateEnabled(st,false) end
 hum:ChangeState(Enum.HumanoidStateType.Swimming)
 if char:FindFirstChild("Animate") then char.Animate.Disabled=true end
 if flyConn then flyConn:Disconnect() end
 flyConn=regConn(RS.RenderStepped:Connect(function()
  if not flyActive or unloaded then return end
  local c=LP.Character; if not c then return end
  local h=c:FindFirstChildOfClass("Humanoid")
  local p=isR6 and c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso"); p=p or c:FindFirstChild("HumanoidRootPart")
  if not h or not p then return end
  if flyBV.Parent~=p then flyBV.Parent=p end
  if flyBVvert.Parent~=p then flyBVvert.Parent=p end
  if flyBG.Parent~=p then flyBG.Parent=p end
  if ctrl.l+ctrl.r~=0 or ctrl.f+ctrl.b~=0 then flySpeed=flySpeed+0.5+(flySpeed/S.flySpeed); if flySpeed>S.flySpeed then flySpeed=S.flySpeed end
  elseif flySpeed~=0 then flySpeed=flySpeed-1; if flySpeed<0 then flySpeed=0 end end
  local cam=WS.CurrentCamera; if not cam then return end
  local look=cam.CFrame.LookVector
  local horizLook=Vector3.new(look.X,0,look.Z); if horizLook.Magnitude>0.001 then horizLook=horizLook.Unit end
  local right=cam.CFrame.RightVector
  local horizRight=Vector3.new(right.X,0,right.Z); if horizRight.Magnitude>0.001 then horizRight=horizRight.Unit end
  local move=Vector3.zero
  if ctrl.f~=0 or ctrl.b~=0 then move=move+horizLook*(ctrl.f-ctrl.b) end
  if ctrl.r~=0 or ctrl.l~=0 then move=move+horizRight*(ctrl.r-ctrl.l) end
  if move.Magnitude>0.01 then flyBV.Velocity=move.Unit*flySpeed; lastctrl={f=ctrl.f,b=ctrl.b,l=ctrl.l,r=ctrl.r}
  elseif flySpeed>0 then
   local lm=Vector3.zero
   if lastctrl.f~=0 or lastctrl.b~=0 then lm=lm+horizLook*(lastctrl.f-lastctrl.b) end
   if lastctrl.r~=0 or lastctrl.l~=0 then lm=lm+horizRight*(lastctrl.r-lastctrl.l) end
   flyBV.Velocity=(lm.Magnitude>0.01) and (lm.Unit*flySpeed) or Vector3.zero
  else flyBV.Velocity=Vector3.zero end
  local vert=(UIS:IsKeyDown(Enum.KeyCode.Space) and 1 or 0)-(UIS:IsKeyDown(Enum.KeyCode.LeftControl) and 1 or 0)
  flyBVvert.Velocity=Vector3.new(0,vert*S.flyVert,0)
  flyBG.CFrame=CFrame.new(cam.CFrame.Position,cam.CFrame.Position+horizLook)
 end))
end

local function flyStop()
 flyActive=false; S.fly=false
 if flyConn then flyConn:Disconnect(); flyConn=nil end
 if flyBV then flyBV:Destroy(); flyBV=nil end
 if flyBVvert then flyBVvert:Destroy(); flyBVvert=nil end
 if flyBG then flyBG:Destroy(); flyBG=nil end
 ctrl={f=0,b=0,l=0,r=0}; lastctrl={f=0,b=0,l=0,r=0}
 local c=LP.Character; local h=c and c:FindFirstChildOfClass("Humanoid")
 if h then
  h.PlatformStand=false
  for _,st in ipairs({Enum.HumanoidStateType.Climbing,Enum.HumanoidStateType.FallingDown,Enum.HumanoidStateType.Flying,Enum.HumanoidStateType.Freefall,Enum.HumanoidStateType.GettingUp,Enum.HumanoidStateType.Jumping,Enum.HumanoidStateType.Landed,Enum.HumanoidStateType.Physics,Enum.HumanoidStateType.PlatformStanding,Enum.HumanoidStateType.Ragdoll,Enum.HumanoidStateType.Running,Enum.HumanoidStateType.RunningNoPhysics,Enum.HumanoidStateType.Seated,Enum.HumanoidStateType.StrafingNoPhysics,Enum.HumanoidStateType.Swimming}) do h:SetStateEnabled(st,true) end
  h:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
 end
 if c and c:FindFirstChild("Animate") then c.Animate.Disabled=false end
end
function setFly(v) if v then flyStart() else flyStop() end end

task.spawn(function()
 while true do
  task.wait(0.03)
  if unloaded then break end
  local c=getChar(); local h=c and c:FindFirstChildOfClass("Humanoid")
  if h and not S.fly then
   local inAir=h.FloorMaterial==Enum.Material.Air
   local baseWalk=S.walkEnabled and (S.walkSpeed*S.speedMult) or 16
   if S.jumpSpeedEnabled and inAir then h.WalkSpeed=S.jumpSpeed*S.speedMult
   elseif S.bhop and UIS:IsKeyDown(Enum.KeyCode.Space) and inAir then h.WalkSpeed=S.bhopSpeed*S.speedMult
   else h.WalkSpeed=baseWalk end
   if S.jumpPowerEnabled then h.UseJumpPower=true; h.JumpPower=S.jumpPower else h.UseJumpPower=false; h.JumpPower=50 end
   if S.bhop and not inAir and UIS:IsKeyDown(Enum.KeyCode.Space) then h.Jump=true end
  end
 end
end)
regConn(UIS.JumpRequest:Connect(function()
 if unloaded then return end
 if S.infJump then local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end
end))
task.spawn(function()
 while true do
  task.wait(0.2)
  if unloaded then break end
  local c=getChar()
  if c and S.noclip then for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end
 end
end)

function applyWorld()
 if unloaded then return end
 if S.worldColorEnabled then
  Lighting.Ambient=Color3.new(S.worldColor.R*0.6,S.worldColor.G*0.6,S.worldColor.B*0.6)
  Lighting.OutdoorAmbient=Color3.new(S.worldColor.R*0.6,S.worldColor.G*0.6,S.worldColor.B*0.6)
  Lighting.Brightness=S.worldBrightness
  if S.worldFog then Lighting.FogColor=S.worldColor end
 else
  Lighting.Ambient=Color3.fromRGB(128,128,128); Lighting.OutdoorAmbient=Color3.fromRGB(128,128,128); Lighting.Brightness=2
 end
end
applyWorld()

-- Snow steps
local stepFolder=regInst(Instance.new("Folder")); stepFolder.Name="XT_SnowSteps"; stepFolder.Parent=WS
task.spawn(function()
 local lastPos=nil
 while true do
  task.wait(0.15)
  if unloaded then break end
  if S.snowStep then
   local c=getChar(); local root=getRoot(c)
   if root and (not lastPos or (root.Position-lastPos).Magnitude>2) then
    local p=Instance.new("Part"); p.Anchored=true; p.CanCollide=false; p.Transparency=1
    p.Size=Vector3.new(1,0.05,1); p.Position=root.Position-Vector3.new(0,2.8,0); p.Parent=stepFolder
    local att=Instance.new("Attachment"); att.Parent=p
    local pe=Instance.new("ParticleEmitter"); pe.Name="XT_SnowParticle"
    pe.Texture="rbxasset://textures/particles/sparkles_main.dds"; pe.Color=ColorSequence.new(S.snowStepColor)
    pe.Rate=0; pe.Lifetime=NumberRange.new(1.5,2.2); pe.Speed=NumberRange.new(0.5,1.5)
    pe.SpreadAngle=Vector2.new(180,180); pe.Size=NumberSequence.new(0.6,0); pe.Parent=att
    pe:Emit(30); game:GetService("Debris"):AddItem(p,2.2); lastPos=root.Position
   end
  end
 end
end)

-- ================= ESP (V3) =================
local espLayer=regInst(mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=10},gui))
local pool={}
local function entry(p)
 local e=pool[p]; if e then return e end
 e={}
 e.glow=regInst(mk("Frame",{BackgroundTransparency=0.85,BorderSizePixel=0,Visible=false,ZIndex=11},espLayer))
 mk("UICorner",{CornerRadius=UDim.new(0,3)},e.glow)
 e.box=regInst(mk("Frame",{BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=12},espLayer))
 e.fill=regInst(mk("Frame",{BackgroundTransparency=0.92,BorderSizePixel=0,Visible=false,ZIndex=11},e.box))
 e.st=mk("UIStroke",{Color=S.espBoxColor,Thickness=2},e.box)
 e.st2=mk("UIStroke",{Color=Color3.fromRGB(0,0,0),Thickness=4,Transparency=0.55},e.box)
 e.scan=regInst(mk("Frame",{Size=UDim2.new(1,0,0,1),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.65,BorderSizePixel=0,ZIndex=13,Visible=false},e.box))
 local cs=S.espCornerLen
 e.c={}
 for i=1,8 do
  local f=mk("Frame",{BackgroundColor3=S.espBoxColor,BorderSizePixel=0,ZIndex=14},e.box)
  e.c[i]=f
 end
 e.hpB=regInst(mk("Frame",{BackgroundColor3=Color3.fromRGB(10,12,16),BorderSizePixel=0,Visible=false,ZIndex=12},espLayer))
 e.hpF=mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=S.espHpColor,BorderSizePixel=0,ZIndex=13},e.hpB)
 e.hpGlow=mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=0.5,BackgroundColor3=S.espHpColor,BorderSizePixel=0,ZIndex=12},e.hpF)
 e.hpTxt=regInst(mk("TextLabel",{BackgroundTransparency=1,Text="",Font=Enum.Font.GothamBold,TextSize=9,TextColor3=Color3.fromRGB(255,255,255),Visible=false,ZIndex=14,TextStrokeColor3=Color3.fromRGB(0,0,0),TextStrokeTransparency=0.2},espLayer))
 e.threatB=regInst(mk("Frame",{BackgroundColor3=Color3.fromRGB(20,22,28),BorderSizePixel=0,Visible=false,ZIndex=12},espLayer))
 e.threatF=mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(255,60,90),BorderSizePixel=0,ZIndex=13},e.threatB)
 e.nm=regInst(mk("TextLabel",{BackgroundTransparency=1,Text="",Font=Enum.Font.GothamBold,TextSize=11,TextColor3=S.espNameColor,Visible=false,ZIndex=13,TextStrokeColor3=Color3.fromRGB(0,0,0),TextStrokeTransparency=0.2},espLayer))
 e.ds=regInst(mk("TextLabel",{BackgroundTransparency=1,Text="",Font=Enum.Font.GothamMedium,TextSize=10,TextColor3=S.espDistColor,Visible=false,ZIndex=13,TextStrokeColor3=Color3.fromRGB(0,0,0),TextStrokeTransparency=0.3},espLayer))
 e.tr=regInst(mk("Frame",{BackgroundColor3=S.espTracerColor,BorderSizePixel=0,Visible=false,ZIndex=12},espLayer))
 e.trGlow=regInst(mk("Frame",{BackgroundColor3=S.espTracerColor,BorderSizePixel=0,Visible=false,ZIndex=11,BackgroundTransparency=0.7},espLayer))
 e.headDot=regInst(mk("Frame",{Size=UDim2.new(0,5,0,5),BackgroundColor3=S.espBoxColor,BorderSizePixel=0,Visible=false,ZIndex=15,AnchorPoint=Vector2.new(0.5,0.5)},espLayer))
 mk("UICorner",{CornerRadius=UDim.new(1,0)},e.headDot)
 e.visDot=regInst(mk("Frame",{Size=UDim2.new(0,5,0,5),BackgroundColor3=Color3.fromRGB(0,255,80),BorderSizePixel=0,Visible=false,ZIndex=15,AnchorPoint=Vector2.new(0.5,0.5)},espLayer))
 mk("UICorner",{CornerRadius=UDim.new(1,0)},e.visDot)
 e.tag=regInst(mk("TextLabel",{BackgroundTransparency=1,Text="",Font=Enum.Font.GothamBlack,TextSize=9,TextColor3=Color3.fromRGB(255,200,60),Visible=false,ZIndex=14,TextStrokeColor3=Color3.fromRGB(0,0,0),TextStrokeTransparency=0.2},espLayer))
 pool[p]=e; return e
end
local function hide(e)
 for _,o in ipairs({e.glow,e.box,e.hpB,e.hpTxt,e.threatB,e.nm,e.ds,e.tr,e.trGlow,e.headDot,e.visDot,e.tag}) do o.Visible=false end
 e.fill.Visible=false; e.scan.Visible=false
end

local espSegments={}
local function getSegPart(ch,name)
 if name=="Head" then return ch:FindFirstChild("Head") or ch:FindFirstChild("head") end
 if name=="UpperTorso" then return ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") end
 if name=="LowerTorso" then return ch:FindFirstChild("LowerTorso") or ch:FindFirstChild("Torso") end
 if name=="RightUpperArm" then return ch:FindFirstChild("RightUpperArm") or ch:FindFirstChild("Right Arm") end
 if name=="LeftUpperArm" then return ch:FindFirstChild("LeftUpperArm") or ch:FindFirstChild("Left Arm") end
 if name=="RightLowerArm" then return ch:FindFirstChild("RightLowerArm") or ch:FindFirstChild("Right Arm") end
 if name=="LeftLowerArm" then return ch:FindFirstChild("LeftLowerArm") or ch:FindFirstChild("Left Arm") end
 if name=="RightHand" then return ch:FindFirstChild("RightHand") or ch:FindFirstChild("Right Arm") end
 if name=="LeftHand" then return ch:FindFirstChild("LeftHand") or ch:FindFirstChild("Left Arm") end
 if name=="RightUpperLeg" then return ch:FindFirstChild("RightUpperLeg") or ch:FindFirstChild("Right Leg") end
 if name=="LeftUpperLeg" then return ch:FindFirstChild("LeftUpperLeg") or ch:FindFirstChild("Left Leg") end
 if name=="RightLowerLeg" then return ch:FindFirstChild("RightLowerLeg") or ch:FindFirstChild("Right Leg") end
 if name=="LeftLowerLeg" then return ch:FindFirstChild("LeftLowerLeg") or ch:FindFirstChild("Left Leg") end
 if name=="RightFoot" then return ch:FindFirstChild("RightFoot") or ch:FindFirstChild("Right Leg") end
 if name=="LeftFoot" then return ch:FindFirstChild("LeftFoot") or ch:FindFirstChild("Left Leg") end
 return ch:FindFirstChild(name)
end

local function lineAt(x1,y1,x2,y2,thick,color,transp,z)
 local dx,dy=x2-x1,y2-y1; local l=math.sqrt(dx*dx+dy*dy); if l<1 then return end
 local f=mk("Frame",{BackgroundColor3=color,BorderSizePixel=0,Position=UDim2.new(0,x1,0,y1),Size=UDim2.new(0,l,0,thick),Rotation=math.deg(math.atan2(dy,dx)),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=transp or 0,ZIndex=z or 13},espLayer)
 table.insert(espSegments,f); return f
end

local function drawSkeleton(ch,color,visFlag)
 local segs={
  {"Head","UpperTorso"},{"UpperTorso","LowerTorso"},
  {"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},
  {"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},
  {"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},
  {"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},
 }
 local col=visFlag and color or Color3.fromRGB(255,70,90)
 for _,pair in ipairs(segs) do
  local pa=getSegPart(ch,pair[1]); local pb=getSegPart(ch,pair[2])
  if pa and pb then
   local p1=scr(pa.Position); local p2=scr(pb.Position)
   if p1 and p2 then
    lineAt(p1.X,p1.Y,p2.X,p2.Y,4,Color3.fromRGB(0,0,0),0.45,12)
    lineAt(p1.X,p1.Y,p2.X,p2.Y,1.5,col,0,14)
    local dot=mk("Frame",{Size=UDim2.new(0,4,0,4),BackgroundColor3=col,BorderSizePixel=0,Position=UDim2.new(0,p1.X,0,p1.Y),AnchorPoint=Vector2.new(0.5,0.5),ZIndex=15},espLayer)
    mk("UICorner",{CornerRadius=UDim.new(1,0)},dot)
    table.insert(espSegments,dot)
   end
  end
 end
end

local fovC=regInst(mk("Frame",{Size=UDim2.new(0,240,0,240),Position=UDim2.new(0.5,-120,0.5,-120),BackgroundTransparency=1,ZIndex=11,Visible=false},gui))
mk("UICorner",{CornerRadius=UDim.new(1,0)},fovC)
local fovSt=mk("UIStroke",{Color=S.aimFovColor,Thickness=1.5,Transparency=0.2},fovC)

regConn(UIS.InputBegan:Connect(function(i,gp)
 if gp or unloaded then return end
 if i.KeyCode==S.aimKey or i.UserInputType==S.aimKey then S.aimKeyDown=true end
end))
regConn(UIS.InputEnded:Connect(function(i)
 if i.KeyCode==S.aimKey or i.UserInputType==S.aimKey then S.aimKeyDown=false end
end))

-- orbit animation state
local orbitParts={}; local orbitPhase=0

task.spawn(function()
 while true do
  task.wait(1/60)
  if unloaded then break end
  local cam=WS.CurrentCamera; if not cam then task.wait(0.1); continue end
  local vp=cam.ViewportSize or Vector2.new(1280,720); local cen=vp*0.5
  for _,seg in ipairs(espSegments) do pcall(function() seg:Destroy() end) end
  espSegments={}

  -- update orbit/ring parts
  local croot=getRoot(LP.Character)
  if croot and S.orbit then
   orbitPhase=orbitPhase+0.04
   local folder=getChar() and getChar():FindFirstChild("XT_Visuals") and getChar().XT_Visuals:FindFirstChild("XT_Orbit")
   if folder then
    local idx=0
    for _,p in ipairs(folder:GetChildren()) do
     if p:IsA("BasePart") then
      idx=idx+1
      local a=orbitPhase+(idx/8)*math.pi*2
      p.Position=croot.Position+Vector3.new(math.cos(a)*S.orbitRadius,math.sin(a*2)*1.2,math.sin(a)*S.orbitRadius)
     end
    end
   end
  end
  if croot and S.selfRing then
   local folder=getChar() and getChar():FindFirstChild("XT_Visuals") and getChar().XT_Visuals:FindFirstChild("XT_SelfRing")
   if folder then
    local idx=0
    for _,p in ipairs(folder:GetChildren()) do
     if p:IsA("BasePart") then
      idx=idx+1; local a=(idx/32)*math.pi*2
      p.Position=croot.Position+Vector3.new(math.cos(a)*S.selfRingRadius,-2.5,math.sin(a)*S.selfRingRadius)
     end
    end
   end
  end

  fovC.Visible=S.aimbot and S.aimFovCircle
  if fovC.Visible then
   local r=S.aimFov
   fovC.Size=UDim2.new(0,r*2,0,r*2); fovC.Position=UDim2.new(0.5,-r,0.5,-r)
   fovSt.Color=S.aimRainbowFov and Color3.fromHSV((tick()*0.3)%1,1,1) or S.aimFovColor
  end

  local act={}
  if S.esp then
   for _,ch in ipairs(getAllTargets()) do
    local p=Players:GetPlayerFromCharacter(ch)
    if p then
     local h=ch:FindFirstChildOfClass("Humanoid")
     local hd=getHead(ch); local rt=getRoot(ch)
     if h and hd and rt and h.Health>0 then
      local team=(getTeam(ch) and LP.Team and getTeam(ch)==LP.Team)
      if S.espShowTeam or not team then
       local dist=dist3(cam.CFrame.Position,hd.Position)
       if dist<=S.espMaxDist then
        local visible=true
        if S.espVisibleCheck then visible=vis(ch) end
        local e=entry(p)
        if S.espVisibleCheck and not visible then hide(e) else
         act[p]=true
         local hs=scr(hd.Position+Vector3.new(0,0.4,0))
         local rs=scr(rt.Position-Vector3.new(0,3,0))
         if hs and rs then
          local bh=math.abs(rs.Y-hs.Y)*S.espBoxScale
          local bw=bh*S.espBoxWidthMul
          local x0=hs.X-bw*0.5; local y0=hs.Y
          local boxCol = S.espRainbowBox and Color3.fromHSV((tick()*0.35)%1,1,1) or S.espBoxColor

          if S.espBox then
           if S.espBoxGlow then
            e.glow.Visible=true; e.glow.Position=UDim2.new(0,x0-2,0,y0-2); e.glow.Size=UDim2.new(0,bw+4,0,bh+4); e.glow.BackgroundColor3=boxCol
           else e.glow.Visible=false end
           e.box.Visible=true; e.box.Position=UDim2.new(0,x0,0,y0); e.box.Size=UDim2.new(0,bw,0,bh)
           e.st.Color=boxCol; e.st2.Color=Color3.fromRGB(0,0,0)
           if S.espBoxFill then e.fill.Visible=true; e.fill.Size=UDim2.new(1,0,1,0); e.fill.BackgroundColor3=boxCol
           else e.fill.Visible=false end
           if S.espScanLine then
            e.scan.Visible=true
            local sy=(tick()*0.8)%1
            e.scan.Position=UDim2.new(0,0,sy,0); e.scan.BackgroundColor3=boxCol
           else e.scan.Visible=false end
           if S.espBoxCorners then
            local cs=S.espCornerLen
            e.c[1].Position=UDim2.new(0,0,0,0); e.c[1].Size=UDim2.new(0,cs,0,2)
            e.c[2].Position=UDim2.new(0,0,0,0); e.c[2].Size=UDim2.new(0,2,0,cs)
            e.c[3].Position=UDim2.new(1,0,0,0); e.c[3].Size=UDim2.new(0,cs,0,2)
            e.c[4].Position=UDim2.new(1,0,0,1); e.c[4].Size=UDim2.new(0,2,0,cs)
            e.c[5].Position=UDim2.new(0,0,0,1); e.c[5].Size=UDim2.new(0,cs,0,2)
            e.c[6].Position=UDim2.new(0,0,1,1); e.c[6].Size=UDim2.new(0,2,0,cs)
            e.c[7].Position=UDim2.new(1,0,0,1); e.c[7].Size=UDim2.new(0,cs,0,2)
            e.c[8].Position=UDim2.new(1,0,0,0); e.c[8].Size=UDim2.new(0,2,0,cs)
            for i=1,8 do
             local f=e.c[i]
             f.Visible=true; f.BackgroundColor3=boxCol
             f.AnchorPoint=Vector2.new((i==3 or i==4 or i==7 or i==8) and 1 or 0,(i==4 or i==5 or i==6 or i==7) and 1 or 0)
            end
           else for i=1,8 do e.c[i].Visible=false end end
          else e.glow.Visible=false; e.box.Visible=false; e.fill.Visible=false; e.scan.Visible=false; for i=1,8 do e.c[i].Visible=false end end

          if S.espHp then
           local f=math.clamp(h.Health/h.MaxHealth,0,1)
           e.hpB.Visible=true; e.hpB.Position=UDim2.new(0,x0-8,0,y0); e.hpB.Size=UDim2.new(0,4,0,bh)
           e.hpF.Size=UDim2.new(1,0,f,0); e.hpF.Position=UDim2.new(0,0,1-f,0)
           e.hpF.BackgroundColor3=S.espHpColor; e.hpGlow.BackgroundColor3=S.espHpColor
           if S.espHealthText then
            e.hpTxt.Visible=true; e.hpTxt.Text=tostring(math.floor(h.Health))
            e.hpTxt.Position=UDim2.new(0,x0-28,0,y0+bh*0.5-6); e.hpTxt.Size=UDim2.new(0,20,0,12)
            e.hpTxt.TextColor3=Color3.fromRGB(255,255,255)
           else e.hpTxt.Visible=false end
          else e.hpB.Visible=false; e.hpTxt.Visible=false end

          if S.espShowThreat then
           local threat=math.clamp(1-(dist/S.espMaxDist),0,1)
           e.threatB.Visible=true; e.threatB.Position=UDim2.new(0,x0+bw+4,0,y0); e.threatB.Size=UDim2.new(0,3,0,bh)
           e.threatF.Size=UDim2.new(1,0,threat,0); e.threatF.Position=UDim2.new(0,0,1-threat,0)
           e.threatF.BackgroundColor3=Color3.fromRGB(255,60,90)
          else e.threatB.Visible=false end

          if S.espName then
           e.nm.Visible=true; e.nm.Text=p.Name
           e.nm.Position=UDim2.new(0,x0-10,0,y0-18); e.nm.Size=UDim2.new(0,bw+20,0,14)
           e.nm.TextColor3=S.espNameColor
          else e.nm.Visible=false end

          if S.espDist then
           e.ds.Visible=true; e.ds.Text=math.floor(dist).."m"
           e.ds.Position=UDim2.new(0,x0,0,y0+bh+3); e.ds.Size=UDim2.new(0,bw,0,12)
           e.ds.TextColor3=S.espDistColor
          else e.ds.Visible=false end

          if S.espTracer then
           local fx,fy
           if S.espTracerMode=="Top" then fx,fy=cen.X,0
           elseif S.espTracerMode=="Center" then fx,fy=cen.X,cen.Y
           else fx,fy=cen.X,vp.Y end
           local tx,ty=rs.X,rs.Y
           local dx,dy=tx-fx,ty-fy; local l=math.sqrt(dx*dx+dy*dy)
           e.tr.Visible=true; e.tr.Size=UDim2.new(0,l,0,1.5); e.tr.Position=UDim2.new(0,fx,0,fy)
           e.tr.AnchorPoint=Vector2.new(0,0.5); e.tr.Rotation=math.deg(math.atan2(dy,dx))
           e.tr.BackgroundColor3=S.espTracerColor
           e.trGlow.Visible=true; e.trGlow.Size=UDim2.new(0,l,0,5); e.trGlow.Position=UDim2.new(0,fx,0,fy)
           e.trGlow.AnchorPoint=Vector2.new(0,0.5); e.trGlow.Rotation=e.tr.Rotation
           e.trGlow.BackgroundColor3=S.espTracerColor
          else e.tr.Visible=false; e.trGlow.Visible=false end

          if S.espShowHeadDot then e.headDot.Visible=true; e.headDot.Position=UDim2.new(0,hs.X,0,hs.Y); e.headDot.BackgroundColor3=boxCol
          else e.headDot.Visible=false end
          if S.espShowVisibleDot then
           e.visDot.Visible=true; e.visDot.Position=UDim2.new(0,x0-10,0,y0)
           e.visDot.BackgroundColor3=visible and Color3.fromRGB(0,255,80) or Color3.fromRGB(255,60,60)
          else e.visDot.Visible=false end

          if S.espExecutorTag then
           e.tag.Visible=true; e.tag.Text=executorName()
           e.tag.Position=UDim2.new(0,x0,0,y0-30); e.tag.Size=UDim2.new(0,bw,0,12)
          else e.tag.Visible=false end

          if S.espSkel then drawSkeleton(ch,S.espSkelColor,visible) end

          if S.espHighlight then
           local hl=ch:FindFirstChild("XT_EspHighlight")
           if not hl then
            hl=Instance.new("Highlight"); hl.Name="XT_EspHighlight"
            hl.FillColor=S.espBoxColor; hl.OutlineColor=S.espBoxColor
            hl.FillTransparency=S.espHighlightFill; hl.OutlineTransparency=S.espHighlightOutline; hl.Parent=ch
           else
            hl.FillColor=S.espBoxColor; hl.OutlineColor=S.espBoxColor
            hl.FillTransparency=S.espHighlightFill; hl.OutlineTransparency=S.espHighlightOutline
           end
          else
           local hl=ch:FindFirstChild("XT_EspHighlight"); if hl then hl:Destroy() end
          end
         else hide(e) end
        end
       else local e=pool[p]; if e then hide(e) end end
      else local e=pool[p]; if e then hide(e) end end
     end
    end
   end
   for p,e in pairs(pool) do if not act[p] then hide(e) end end
  else
   for _,e in pairs(pool) do hide(e) end
   for _,ch in ipairs(getAllTargets()) do
    local hl=ch:FindFirstChild("XT_EspHighlight"); if hl then hl:Destroy() end
   end
  end
 end
end)

-- ================= CHAMS =================
local function restoreMaterial(p)
 if p:GetAttribute("XT_Chams") then
  p.Material=p:GetAttribute("XT_OrigMat") or Enum.Material.Plastic
  p.Color=p:GetAttribute("XT_OrigColor") or Color3.fromRGB(255,255,255)
  p:SetAttribute("XT_Chams",nil)
 end
end
local function applyChams(p,color)
 if not p:GetAttribute("XT_Chams") then p:SetAttribute("XT_OrigMat",p.Material); p:SetAttribute("XT_OrigColor",p.Color); p:SetAttribute("XT_Chams",true) end
 p.Material=Enum.Material.ForceField; p.Color=color
end
task.spawn(function()
 while true do
  task.wait(0.5)
  if unloaded then break end
  for _,plr in ipairs(Players:GetPlayers()) do
   if plr~=LP and plr.Character then
    local ch=plr.Character; local v=true; if S.chamsVisible then v=vis(ch) end
    local active=S.chams and S.chamsPlayers and v
    for _,part in ipairs(ch:GetDescendants()) do if part:IsA("BasePart") then if active then applyChams(part,S.chamsColor) else restoreMaterial(part) end end end
   end
  end
  local c=LP.Character
  if c then
   for _,part in ipairs(c:GetDescendants()) do
    if part:IsA("BasePart") then
     local nm=part.Name
     local isBody=nm:match("Torso") or nm:match("UpperTorso") or nm:match("LowerTorso") or nm:match("UpperLeg") or nm:match("LowerLeg") or nm:match("Leg")
     local isHead=nm:match("Head"); local isHand=nm:match("Hand") or nm:match("Arm")
     local should=false
     if S.chams and S.chamsOwnAll then should=true
     elseif S.chams and S.chamsOwnBody and isBody then should=true
     elseif S.chams and S.chamsOwnHead and isHead then should=true
     elseif S.chams and S.chamsOwnHands and isHand then should=true end
     if should then applyChams(part,S.chamsColor) else restoreMaterial(part) end
    end
   end
  end
 end
end)

-- ================= AIMBOT =================
local function getAimTarget(fov,maxDist,visOnly,skipTeam,skipKnocked)
 local cam=WS.CurrentCamera; if not cam then return nil end
 local vp=cam.ViewportSize or Vector2.new(1280,720); local cen=vp*0.5
 local best,bd=nil,fov
 for _,ch in ipairs(getAllTargets()) do
  local h=ch:FindFirstChildOfClass("Humanoid")
  local tp=getPart(ch,S.aimPart)
  if h and tp then
   local dist=dist3(cam.CFrame.Position,tp.Position)
   if dist<=maxDist then
    local sp=cam:WorldToViewportPoint(tp.Position)
    if sp.Z>0 then
     local partSize=math.max(tp.Size.X,math.max(tp.Size.Y,tp.Size.Z))
     local eff=fov+partSize*S.aimHitboxSize
     local d=(Vector2.new(sp.X,sp.Y)-cen).Magnitude
     if d<math.min(bd or 1e9,eff) then
      if (not visOnly) or vis(ch) then
       if isEnemy(ch,skipTeam) then
        if (not skipKnocked) or h.Health>10 then best=tp; bd=d end
       end
      end
     end
    end
   end
  end
 end
 return best
end

-- Lock indicator
local lockRing=regInst(mk("Frame",{Size=UDim2.new(0,26,0,26),BackgroundTransparency=1,ZIndex=11,Visible=false},gui))
mk("UICorner",{CornerRadius=UDim.new(1,0)},lockRing)
local lockStroke=mk("UIStroke",{Color=S.aimLockColor,Thickness=2},lockRing)
local lockDot=regInst(mk("Frame",{Size=UDim2.new(0,4,0,4),BackgroundColor3=S.aimLockColor,BorderSizePixel=0,ZIndex=12,AnchorPoint=Vector2.new(0.5,0.5)},lockRing))
mk("UICorner",{CornerRadius=UDim.new(1,0)},lockDot)

regConn(RS.RenderStepped:Connect(function()
 if unloaded then return end
 if not (S.aimbot and S.aimKeyDown) then if lockRing.Visible then lockRing.Visible=false end return end
 local cam=WS.CurrentCamera; if not cam then return end
 local t=getAimTarget(S.aimFov,S.aimMaxDist,S.aimVisibleOnly,S.aimSkipTeam,S.aimSkipKnocked)
 if not t then if lockRing.Visible then lockRing.Visible=false end return end
 if S.aimLockIndicator then
  local sp=cam:WorldToViewportPoint(t.Position)
  if sp.Z>0 then
   lockRing.Visible=true
   lockRing.Position=UDim2.new(0,sp.X-13,0,sp.Y-13)
   lockStroke.Color=S.aimLockColor
   lockDot.BackgroundColor3=S.aimLockColor
   lockDot.Position=UDim2.new(0.5,0,0.5,0)
  end
 end
 local targetPos=t.Position
 if S.aimPrediction then
  local root=getRoot(t.Parent)
  if root and root:IsA("BasePart") then targetPos=targetPos+root.Velocity*S.aimPredFactor end
 end
 cam.CFrame=cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position,targetPos),S.aimSmooth)
end))

-- ================= ANTI-AIM =================
regConn(RS.RenderStepped:Connect(function()
 if unloaded then return end
 if not S.antiAim then return end
 local c=getChar(); local h=c and c:FindFirstChildOfClass("Humanoid"); local root=getRoot(c)
 if not h or not root then return end
 if S.antiAimSpin then
  local spin=(tick()*S.antiAimSpinSpeed)%360
  h.AutoRotate=false; local rp=h.RootPart
  if rp then rp.CFrame=rp.CFrame*CFrame.Angles(0,math.rad(spin),0) end
 end
end))

-- ================= INIT =================
local function hideAllSections(page)
 for _,sec in ipairs(page:GetChildren()) do
  if sec:GetAttribute("Section") then sec.Visible=false; sec.Position=UDim2.new(0,4,0,6) end
 end
end
local function showSection(p,name)
 for _,sec in ipairs(p:GetChildren()) do
  if sec:GetAttribute("Section") and sec.Name==name then sec.Visible=true; sec.Position=UDim2.new(0,4,0,6); break end
 end
end
local subtitles={
 Combat="Aim assist & anti-aim systems",
 Visuals="ESP, chams, skeleton & effects",
 Movement="Fly, speed & movement mods",
 Misc="Hitboxes & utilities",
 Configs="Save & load your presets",
 Settings="Menu, snow & preferences"
}
function selectPage(name)
 local p=right:FindFirstChild(name); if not p then return end
 S.menuPage=name; headerTitle.Text=name; headerSub.Text=subtitles[name] or ""
 for _,ch in ipairs(right:GetChildren()) do if ch:GetAttribute("Page") then ch.Visible=(ch:GetAttribute("Page")==name) end end
 for k,b in pairs(pageBtns) do
  local on=(k==name); b.bar.Visible=on
  b.icon.TextColor3=on and S.accent or Color3.fromRGB(140,150,170)
  b.text.TextColor3=on and Color3.fromRGB(245,248,255) or Color3.fromRGB(170,180,200)
  b.btn.BackgroundColor3=on and Color3.fromRGB(16,19,24) or Color3.fromRGB(12,14,18)
 end
 local subs=S.subTabs[name]
 if subs and #subs>0 then
  subBar.Visible=true
  for _,ch in ipairs(subBar:GetChildren()) do ch:Destroy() end
  local firstSub=subs[1]; S.subActive=firstSub
  hideAllSections(p); showSection(p,firstSub)
  for i,sn in ipairs(subs) do
   local b=mk("TextButton",{Size=UDim2.new(0,112,0,26),Position=UDim2.new(0,(i-1)*118,0,0),BackgroundColor3=Color3.fromRGB(14,16,21),BorderSizePixel=0,Text=sn,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=(sn==firstSub) and S.accent or Color3.fromRGB(140,150,170),ZIndex=13,AutoButtonColor=false},subBar)
   mk("UICorner",{CornerRadius=UDim.new(0,7)},b)
   b.MouseButton1Click:Connect(function()
    S.subActive=sn; hideAllSections(p); showSection(p,sn)
    for _,bb in ipairs(subBar:GetChildren()) do if bb:IsA("TextButton") then bb.TextColor3=(bb.Text==sn) and S.accent or Color3.fromRGB(140,150,170) end end
   end)
  end
 else
  subBar.Visible=false; hideAllSections(p)
  for _,sec in ipairs(p:GetChildren()) do if sec:GetAttribute("Section") then sec.Visible=true; sec.Position=UDim2.new(0,4,0,6) end end
 end
end

regConn(UIS.InputBegan:Connect(function(i,gp)
 if gp or unloaded then return end
 if i.UserInputType==Enum.UserInputType.Keyboard and i.KeyCode==S.toggleKey then S.visible=not S.visible; frame.Visible=S.visible end
 if i.UserInputType==Enum.UserInputType.Keyboard and i.KeyCode==S.flyKey then setFly(not S.fly) end
end))

regConn(LP.CharacterAdded:Connect(function()
 task.wait(0.3)
 if unloaded then return end
 rebuildVisuals(); applyHitboxes()
 if S.fly then task.wait(0.5); flyStart() end
end))

task.defer(function()
 selectPage("Combat")
 rebuildVisuals()
 refreshAccent()
end)

print("X-Tay Hub v3.0 Premium loaded")
