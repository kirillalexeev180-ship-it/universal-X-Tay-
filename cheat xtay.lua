-- x_tay_v23.lua | Real + Delta | Owner: X-Tay | FIXED ORDER + COMPACT
local Players=game:GetService("Players")
local CoreGui=game:GetService("CoreGui")
local UIS=game:GetService("UserInputService")
local Lighting=game:GetService("Lighting")
local WS=workspace
local LP=Players.LocalPlayer

local PAL={
 {"green",Color3.fromRGB(0,255,120)},
 {"purple",Color3.fromRGB(160,80,255)},
 {"cyan",Color3.fromRGB(0,210,255)},
 {"red",Color3.fromRGB(255,70,70)},
 {"yellow",Color3.fromRGB(255,220,50)},
 {"pink",Color3.fromRGB(255,90,170)},
 {"orange",Color3.fromRGB(255,140,40)},
 {"white",Color3.fromRGB(235,235,235)}
}

local S={}
S.visible=true
S.accent=Color3.fromRGB(0,255,120)
S.fly=false
S.flySpeed=100
S.flyKey=Enum.KeyCode.F
S.walkEnabled=true
S.walkSpeed=16
S.jumpSpeedEnabled=true
S.jumpSpeed=50
S.jumpPowerEnabled=true
S.jumpPower=50
S.infJump=false
S.noclip=false
S.aura=false
S.auraColor=Color3.fromRGB(190,80,255)
S.trail=false
S.worldColorEnabled=false
S.worldColor=Color3.fromRGB(120,40,200)
S.worldBrightness=1.5
S.worldFog=true
S.aimbot=false
S.silentAim=false
S.aimKey=Enum.UserInputType.MouseButton2
S.aimKeyDown=false
S.aimFov=120
S.aimSmooth=0.2
S.aimFovColor=Color3.fromRGB(0,255,120)
S.aimRainbow=false
S.esp=false
S.espBox=true
S.espSkeleton=true
S.espName=true
S.espDist=true
S.espHp=true
S.espTracer=true
S.espVisibleCheck=false
S.espBoxColor=Color3.fromRGB(0,255,120)
S.espSkelColor=Color3.fromRGB(255,255,255)
S.espNameColor=Color3.fromRGB(255,255,255)
S.espDistColor=Color3.fromRGB(200,200,200)
S.espHpColor=Color3.fromRGB(0,255,0)
S.espTracerColor=Color3.fromRGB(255,255,255)
S.chams=false
S.chamsColor=Color3.fromRGB(255,0,0)
S.toggleKey=Enum.KeyCode.RightShift

local function bg(a) return Color3.new(a.R*0.035,a.G*0.035,a.B*0.035) end
local function parentGui()
 local ok,h=pcall(function() if gethui then return gethui() end end)
 if ok and h then return h end
 local ok2,cg=pcall(function() return CoreGui end)
 if ok2 and cg then return cg end
 return LP:WaitForChild("PlayerGui")
end
if getgenv and getgenv().XTayGui and getgenv().XTayGui.Destroy then
 pcall(function() getgenv().XTayGui:Destroy() end)
end
local function mk(c,p,par)
 local i=Instance.new(c)
 for k,v in pairs(p or {}) do i[k]=v end
 i.Parent=par
 return i
end

local gui=mk("ScreenGui",{Name="XTayGui",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=999,IgnoreGuiInset=true},parentGui())
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end if protect_gui then protect_gui(gui) end end)
if getgenv then getgenv().XTayGui=gui end

local frame=mk("Frame",{Size=UDim2.new(0,520,0,480),Position=UDim2.new(0.5,-260,0.5,-240),BackgroundColor3=bg(S.accent),BorderSizePixel=0,Active=true,Visible=true,ZIndex=1},gui)
mk("UICorner",{CornerRadius=UDim.new(0,12)},frame)
local frameStroke=mk("UIStroke",{Color=S.accent,Thickness=1.5,Transparency=0.15},frame)

local topBar=mk("Frame",{Size=UDim2.new(1,0,0,34),BackgroundColor3=Color3.fromRGB(10,10,10),BorderSizePixel=0,ZIndex=30,Active=true},frame)
mk("UICorner",{CornerRadius=UDim.new(0,12)},topBar)
mk("TextLabel",{Size=UDim2.new(0,100,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text="X-Tay",Font=Enum.Font.SourceSansBold,TextSize=18,TextColor3=S.accent,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=31},topBar)
local xBtn=mk("TextButton",{Size=UDim2.new(0,36,1,0),Position=UDim2.new(1,-40,0,0),BackgroundTransparency=1,Text="X",Font=Enum.Font.SourceSansBold,TextSize=18,TextColor3=S.accent,ZIndex=31},topBar)
xBtn.MouseButton1Click:Connect(function() S.visible=false;frame.Visible=false end)

local mDrag=false
local mStart,mPos0
topBar.InputBegan:Connect(function(inp)
 if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
  mDrag=true
  mStart=Vector2.new(inp.Position.X,inp.Position.Y)
  mPos0=frame.Position
 end
end)
topBar.InputEnded:Connect(function(inp)
 if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then mDrag=false end
end)
topBar.InputChanged:Connect(function(inp)
 local isMove=(inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch)
 if mDrag and mStart and mPos0 and isMove then
  local cx=inp.Position.X
  local cy=inp.Position.Y
  local dx=cx-mStart.X
  local dy=cy-mStart.Y
  local nx=mPos0.X.Offset+dx
  local ny=mPos0.Y.Offset+dy
  frame.Position=UDim2.new(mPos0.X.Scale,nx,mPos0.Y.Scale,ny)
 end
end)

mk("TextLabel",{Size=UDim2.new(0,70,0,70),Position=UDim2.new(1,-74,0,-38),BackgroundTransparency=1,Text="\u{1F385}",TextSize=46,Font=Enum.Font.SourceSansBold,TextColor3=Color3.fromRGB(255,255,255),ZIndex=35},frame)

local icon=mk("TextButton",{Size=UDim2.new(0,50,0,50),Position=UDim2.new(1,-62,0,54),BackgroundColor3=Color3.fromRGB(12,8,8),BorderSizePixel=0,Text="X",Font=Enum.Font.SourceSansBold,TextSize=22,TextColor3=S.accent,ZIndex=90,AutoButtonColor=false,Active=true},gui)
mk("UICorner",{CornerRadius=UDim.new(0,10)},icon)
local iconSt=mk("UIStroke",{Color=S.accent,Thickness=1.5},icon)
local iDrag=false
local iMoved=false
local iStart,iPos0
icon.InputBegan:Connect(function(inp)
 if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
  iDrag=true
  iMoved=false
  iStart=Vector2.new(inp.Position.X,inp.Position.Y)
  iPos0=icon.Position
 end
end)
icon.InputChanged:Connect(function(inp)
 local isMove=(inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch)
 if iDrag and iStart and iPos0 and isMove then
  local cx=inp.Position.X
  local cy=inp.Position.Y
  local dx=cx-iStart.X
  local dy=cy-iStart.Y
  if (dx*dx+dy*dy)>36 then iMoved=true end
  if iMoved then
   local nx=iPos0.X.Offset+dx
   local ny=iPos0.Y.Offset+dy
   icon.Position=UDim2.new(0,nx,0,ny)
  end
 end
end)
icon.InputEnded:Connect(function(inp)
 if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
  if iDrag and not iMoved then
   S.visible=not S.visible
   frame.Visible=S.visible
  end
  iDrag=false
 end
end)

local sidebar=mk("Frame",{Size=UDim2.new(0,100,1,-34),Position=UDim2.new(0,0,0,34),BackgroundColor3=Color3.fromRGB(6,6,6),BorderSizePixel=0,ZIndex=3},frame)
mk("UICorner",{CornerRadius=UDim.new(0,12)},sidebar)
local divider=mk("Frame",{Size=UDim2.new(1,-16,0,1),Position=UDim2.new(0,8,0,6),BackgroundColor3=S.accent,BackgroundTransparency=0.6,BorderSizePixel=0,ZIndex=4},sidebar)

local content=mk("ScrollingFrame",{Size=UDim2.new(1,-100,1,-34),Position=UDim2.new(0,100,0,34),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=3,ScrollBarThickness=4,ScrollBarImageColor3=S.accent,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable},frame)

local acc={}
local function reg(o,p) table.insert(acc,{o=o,p=p}) end
local function refreshAccent()
 frame.BackgroundColor3=bg(S.accent)
 frameStroke.Color=S.accent
 iconSt.Color=S.accent
 divider.BackgroundColor3=S.accent
 content.ScrollBarImageColor3=S.accent
 for _,a in ipairs(acc) do pcall(function() a.o[a.p]=S.accent end) end
end

local pages={"player","visual","aimbot","settings"}
local function makeTab(name,y)
 local b=mk("TextButton",{Size=UDim2.new(1,-14,0,30),Position=UDim2.new(0,7,0,y),BackgroundColor3=Color3.fromRGB(14,14,14),BorderSizePixel=0,Text=name,Font=Enum.Font.SourceSansBold,TextSize=13,TextColor3=S.accent,ZIndex=5,AutoButtonColor=false},sidebar)
 mk("UICorner",{CornerRadius=UDim.new(0,0)},b)
 local st=mk("UIStroke",{Color=S.accent,Thickness=1,Transparency=0.6},b)
 reg(st,"Color")
 b.MouseButton1Click:Connect(function()
  for _,n in ipairs(pages) do
   for _,ch in ipairs(content:GetChildren()) do
    if ch:GetAttribute("Page")==n then ch.Visible=(n==name) end
   end
  end
 end)
end
makeTab("player",14)
makeTab("visual",48)
makeTab("aimbot",82)
makeTab("settings",116)

local function labelRow(page,text,y,h)
 local r=mk("Frame",{Size=UDim2.new(1,-16,0,h or 32),Position=UDim2.new(0,8,0,y),BackgroundTransparency=1,ZIndex=4},content)
 r:SetAttribute("Page",page)
 mk("TextLabel",{Size=UDim2.new(1,-70,1,0),BackgroundTransparency=1,Text=text,Font=Enum.Font.SourceSans,TextSize=14,TextColor3=Color3.fromRGB(225,225,225),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=5},r)
 return r
end

local function toggleRow(page,text,y,def,cb)
 local r=labelRow(page,text,y)
 local tr=mk("Frame",{Size=UDim2.new(0,40,0,20),Position=UDim2.new(1,-40,0,6),BackgroundColor3=Color3.fromRGB(28,28,28),BorderSizePixel=0,ZIndex=5},r)
 mk("UICorner",{CornerRadius=UDim.new(0,10)},tr)
 local st=mk("UIStroke",{Color=S.accent,Thickness=1,Transparency=0.5},tr)
 reg(st,"Color")
 local kn=mk("Frame",{Size=UDim2.new(0,14,0,14),Position=UDim2.new(0,3,0.5,-7),BackgroundColor3=Color3.fromRGB(90,90,90),BorderSizePixel=0,ZIndex=6},tr)
 mk("UICorner",{CornerRadius=UDim.new(0,7)},kn)
 local on=def
 local function set(v)
  on=v
  if v then
   kn.Position=UDim2.new(1,-17,0.5,-7)
   kn.BackgroundColor3=S.accent
   st.Transparency=0
  else
   kn.Position=UDim2.new(0,3,0.5,-7)
   kn.BackgroundColor3=Color3.fromRGB(90,90,90)
   st.Transparency=0.5
  end
  pcall(function() cb(v) end)
 end
 local b=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=7},tr)
 b.MouseButton1Click:Connect(function() set(not on) end)
 set(def)
end

local function sliderRow(page,text,y,mn,mx,def,cb)
 local r=labelRow(page,text,y,48)
 local vl=mk("TextLabel",{Size=UDim2.new(0,60,0,18),Position=UDim2.new(1,-60,0,0),BackgroundTransparency=1,Text=tostring(def),Font=Enum.Font.SourceSans,TextSize=14,TextColor3=S.accent,TextXAlignment=Enum.TextXAlignment.Right,ZIndex=5},r)
 reg(vl,"TextColor3")
 local tr=mk("Frame",{Size=UDim2.new(1,0,0,4),Position=UDim2.new(0,0,0,30),BackgroundColor3=Color3.fromRGB(32,32,32),BorderSizePixel=0,ZIndex=5},r)
 mk("UICorner",{CornerRadius=UDim.new(0,2)},tr)
 local fl=mk("Frame",{Size=UDim2.new((def-mn)/(mx-mn),0,1,0),BackgroundColor3=S.accent,BorderSizePixel=0,ZIndex=6},tr)
 reg(fl,"BackgroundColor3")
 local kn=mk("Frame",{Size=UDim2.new(0,10,0,10),Position=UDim2.new(fl.Size.X.Scale,-5,0.5,-5),BackgroundColor3=S.accent,BorderSizePixel=0,ZIndex=7},tr)
 mk("UICorner",{CornerRadius=UDim.new(0,5)},kn)
 reg(kn,"BackgroundColor3")
 local hit=mk("TextButton",{Size=UDim2.new(1,0,0,28),Position=UDim2.new(0,0,0,18),BackgroundTransparency=1,Text="",ZIndex=8},r)
 local drag=false
 local function setX(x)
  local w=tr.AbsoluteSize.X
  if w<=0 then return end
  local t=math.clamp((x-tr.AbsolutePosition.X)/w,0,1)
  local v=math.floor(mn+t*(mx-mn)+0.5)
  fl.Size=UDim2.new(t,0,1,0)
  kn.Position=UDim2.new(t,-5,0.5,-5)
  vl.Text=tostring(v)
  pcall(function() cb(v) end)
 end
 hit.InputBegan:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then drag=true;setX(inp.Position.X) end end)
 hit.InputChanged:Connect(function(inp)
  local isMove=(inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch)
  if drag and isMove then setX(inp.Position.X) end
 end)
 hit.InputEnded:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then drag=false end end)
 pcall(function() cb(def) end)
end

local function colorRow(page,text,y,init,cb)
 local r=labelRow(page,text,y,50)
 local pr=mk("Frame",{Size=UDim2.new(0,26,0,14),Position=UDim2.new(1,-26,0,0),BackgroundColor3=init,BorderSizePixel=0,ZIndex=5},r)
 mk("UICorner",{CornerRadius=UDim.new(0,3)},pr)
 local holder=mk("Frame",{Size=UDim2.new(1,0,0,20),Position=UDim2.new(0,0,0,26),BackgroundTransparency=1,ZIndex=5},r)
 for i,c in ipairs(PAL) do
  local b=mk("TextButton",{Size=UDim2.new(0,14,0,14),Position=UDim2.new(0,(i-1)*18,0,3),BackgroundColor3=c[2],BorderSizePixel=0,Text="",ZIndex=6},holder)
  mk("UICorner",{CornerRadius=UDim.new(0,3)},b)
  b.MouseButton1Click:Connect(function() pr.BackgroundColor3=c[2];pcall(function() cb(c[2]) end) end)
 end
end

local function keyRow(page,text,y,key,cb)
 local r=labelRow(page,text,y)
 local listen=false
 local b=mk("TextButton",{Size=UDim2.new(0,90,0,22),Position=UDim2.new(1,-90,0,5),BackgroundColor3=Color3.fromRGB(24,24,24),BorderSizePixel=0,Text=key.Name,Font=Enum.Font.SourceSans,TextSize=12,TextColor3=S.accent,ZIndex=5},r)
 mk("UICorner",{CornerRadius=UDim.new(0,4)},b)
 reg(b,"TextColor3")
 b.MouseButton1Click:Connect(function() listen=true;b.Text="..." end)
 UIS.InputBegan:Connect(function(inp,gp)
  if not listen or gp then return end
  local picked=nil
  if inp.UserInputType==Enum.UserInputType.MouseButton1 then picked=Enum.UserInputType.MouseButton1
  elseif inp.UserInputType==Enum.UserInputType.MouseButton2 then picked=Enum.UserInputType.MouseButton2
  elseif inp.UserInputType==Enum.UserInputType.Keyboard then picked=inp.KeyCode end
  if not picked then return end
  listen=false
  b.Text=picked.Name
  pcall(function() cb(picked) end)
 end)
end

-- FLY STATE (defined before UI usage)
local flyBV,flyGyro
local function setFly(v)
 S.fly=v
 local c=LP.Character
 local root=c and c:FindFirstChild("HumanoidRootPart")
 if not root then return end
 if v then
  if flyBV then flyBV:Destroy() end
  if flyGyro then flyGyro:Destroy() end
  flyBV=Instance.new("BodyVelocity")
  flyBV.MaxForce=Vector3.new(1e5,1e5,1e5)
  flyBV.Velocity=Vector3.zero
  flyBV.Parent=root
  flyGyro=Instance.new("BodyGyro")
  flyGyro.MaxTorque=Vector3.new(1e5,1e5,1e5)
  flyGyro.P=1e5
  flyGyro.Parent=root
 else
  if flyBV then flyBV:Destroy();flyBV=nil end
  if flyGyro then flyGyro:Destroy();flyGyro=nil end
 end
end

-- PLAYER
toggleRow("player","fly",4,false,function(v) setFly(v) end)
keyRow("player","fly key",38,S.flyKey,function(k) S.flyKey=k end)
sliderRow("player","fly speed",74,30,230,100,function(v) S.flySpeed=v end)
toggleRow("player","walk speed",126,true,function(v)
 S.walkEnabled=v
 if not v then
  local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
  if h then h.WalkSpeed=16 end
 end
end)
sliderRow("player","walk speed",160,30,230,16,function(v)
 S.walkSpeed=v
 local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
 if h and S.walkEnabled then h.WalkSpeed=v end
end)
toggleRow("player","jump speed",212,true,function(v) S.jumpSpeedEnabled=v end)
sliderRow("player","jump speed",246,30,230,50,function(v) S.jumpSpeed=v end)
toggleRow("player","jump power",298,true,function(v) S.jumpPowerEnabled=v end)
sliderRow("player","jump power",332,0,360,50,function(v)
 S.jumpPower=v
 local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
 if h and S.jumpPowerEnabled then h.UseJumpPower=true;h.JumpPower=v end
end)
toggleRow("player","infinite jump",384,false,function(v) S.infJump=v end)
toggleRow("player","noclip",418,false,function(v)
 S.noclip=v
 local c=LP.Character
 if c then
  for _,p in ipairs(c:GetDescendants()) do
   if p:IsA("BasePart") then p.CanCollide=not v end
  end
 end
end)

-- VISUAL
toggleRow("visual","esp enabled",4,false,function(v) S.esp=v end)
toggleRow("visual","box",38,true,function(v) S.espBox=v end)
toggleRow("visual","skeleton",72,true,function(v) S.espSkeleton=v end)
toggleRow("visual","name",106,true,function(v) S.espName=v end)
toggleRow("visual","distance",140,true,function(v) S.espDist=v end)
toggleRow("visual","health bar",174,true,function(v) S.espHp=v end)
toggleRow("visual","tracer",208,true,function(v) S.espTracer=v end)
toggleRow("visual","visible check",242,false,function(v) S.espVisibleCheck=v end)
colorRow("visual","box color",280,S.espBoxColor,function(c) S.espBoxColor=c end)
toggleRow("visual","aura",342,false,function(v) S.aura=v;updateAura() end)
colorRow("visual","aura color",380,S.auraColor,function(c) S.auraColor=c;updateAura() end)
toggleRow("visual","trail",440,false,function(v) S.trail=v;updateAura() end)
toggleRow("visual","chams",474,false,function(v) S.chams=v end)
colorRow("visual","chams color",512,S.chamsColor,function(c) S.chamsColor=c end)
toggleRow("visual","world color",574,false,function(v) S.worldColorEnabled=v;applyWorldColor() end)
colorRow("visual","world tint",612,S.worldColor,function(c) S.worldColor=c;applyWorldColor() end)
sliderRow("visual","brightness x10",670,5,50,15,function(v) S.worldBrightness=v/10;applyWorldColor() end)

-- AIMBOT
toggleRow("aimbot","aimbot enabled",4,false,function(v) S.aimbot=v end)
toggleRow("aimbot","silent aim",38,false,function(v) S.silentAim=v end)
toggleRow("aimbot","rainbow fov",72,false,function(v) S.aimRainbow=v end)
sliderRow("aimbot","fov radius",110,20,400,120,function(v) S.aimFov=v end)
sliderRow("aimbot","smooth",164,1,20,2,function(v) S.aimSmooth=v/10 end)
keyRow("aimbot","aim key",218,S.aimKey,function(k) S.aimKey=k end)
colorRow("aimbot","fov color",258,S.aimFovColor,function(c) S.aimFovColor=c end)

-- SETTINGS
keyRow("settings","toggle menu key",4,S.toggleKey,function(k) S.toggleKey=k end)
colorRow("settings","menu accent",48,S.accent,function(c) S.accent=c;refreshAccent() end)

for _,ch in ipairs(content:GetChildren()) do
 if ch:GetAttribute("Page") then
  ch.Visible=(ch:GetAttribute("Page")=="player")
 end
end

-- SNOW
local snow=mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=2,Active=false},frame)
local flakes={}
for i=1,22 do
 local sz=math.random(6,10)
 local fl=mk("TextLabel",{Size=UDim2.new(0,sz,0,sz),Position=UDim2.new(math.random(),0,math.random(),0),BackgroundTransparency=1,Text="*",Font=Enum.Font.SourceSans,TextSize=sz,TextColor3=Color3.fromRGB(200,255,220),TextTransparency=0.4,ZIndex=2,Active=false},snow)
 flakes[i]={o=fl,x=math.random(),y=math.random(),vy=0.003+math.random()*0.004,sway=math.random()*6.28}
end
task.spawn(function()
 while true do
  local dt=task.wait(1/60)
  for _,f in ipairs(flakes) do
   f.sway=f.sway+dt*2
   f.y=f.y+f.vy*dt*60
   f.x=f.x+math.sin(f.sway)*0.0005
   if f.y>1.05 then f.y=-0.05;f.x=math.random() end
   f.o.Position=UDim2.new(f.x,0,f.y,0)
  end
 end
end)

-- FLY LOOP
task.spawn(function()
 while true do
  local dt=task.wait(1/60)
  if S.fly then
   local c=LP.Character
   local root=c and c:FindFirstChild("HumanoidRootPart")
   local cam=WS.CurrentCamera
   if root and cam and flyBV and flyGyro then
    local mv=Vector3.zero
    if UIS:IsKeyDown(Enum.KeyCode.W) then mv=mv+cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then mv=mv-cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then mv=mv-cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then mv=mv+cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then mv=mv+Vector3.new(0,1,0) end
    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then mv=mv-Vector3.new(0,1,0) end
    if mv.Magnitude>0 then mv=mv.Unit*S.flySpeed else mv=Vector3.zero end
    flyBV.Velocity=mv
    flyGyro.CFrame=CFrame.new(root.Position,root.Position+cam.CFrame.LookVector)
   end
  end
 end
end)
LP.CharacterAdded:Connect(function()
 task.wait(0.3)
 if S.fly then setFly(true) end
end)

-- NOCLIP
task.spawn(function()
 while true do
  task.wait(0.2)
  if S.noclip then
   local c=LP.Character
   if c then
    for _,p in ipairs(c:GetDescendants()) do
     if p:IsA("BasePart") then p.CanCollide=false end
    end
   end
  end
 end
end)

-- INF JUMP
UIS.JumpRequest:Connect(function()
 if S.infJump then
  local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
  if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
 end
end)

-- SPEEDS
task.spawn(function()
 while true do
  task.wait(0.05)
  local c=LP.Character
  local h=c and c:FindFirstChildOfClass("Humanoid")
  if h and not S.fly then
   if S.walkEnabled then
    if S.jumpSpeedEnabled and h.FloorMaterial==Enum.Material.Air then
     h.WalkSpeed=S.jumpSpeed
    else
     h.WalkSpeed=S.walkSpeed
    end
   end
  end
 end
end)

-- AURA
local auraFolder
function updateAura()
 local c=LP.Character
 local root=c and c:FindFirstChild("HumanoidRootPart")
 if not root then return end
 if auraFolder then auraFolder:Destroy();auraFolder=nil end
 if S.aura then
  auraFolder=Instance.new("Folder")
  auraFolder.Name="XT_Aura"
  auraFolder.Parent=c
  local hl=Instance.new("Highlight")
  hl.FillColor=S.auraColor
  hl.OutlineColor=S.auraColor
  hl.FillTransparency=0.5
  hl.OutlineTransparency=0
  hl.Parent=auraFolder
  local part=Instance.new("Part")
  part.Size=Vector3.new(6,6,6)
  part.Transparency=1
  part.CanCollide=false
  part.Anchored=false
  part.Massless=true
  part.Parent=auraFolder
  local weld=Instance.new("WeldConstraint")
  weld.Part0=part
  weld.Part1=root
  weld.Parent=part
  local pa=Instance.new("ParticleEmitter")
  pa.Texture="rbxasset://textures/particles/sparkles_main.dds"
  pa.Color=ColorSequence.new(S.auraColor)
  pa.Rate=60
  pa.Lifetime=NumberRange.new(0.5,1)
  pa.Speed=NumberRange.new(4,8)
  pa.SpreadAngle=Vector2.new(180,180)
  pa.Size=NumberSequence.new(0.5)
  pa.Parent=part
 end
 if S.trail then
  local att=Instance.new("Attachment")
  att.Parent=root
  local tr=Instance.new("Trail")
  tr.Attachment0=att
  tr.Attachment1=att
  tr.Color=ColorSequence.new(S.auraColor)
  tr.Lifetime=0.5
  tr.Parent=root
 end
end
LP.CharacterAdded:Connect(function()
 task.wait(0.4)
 updateAura()
end)

-- WORLD COLOR
function applyWorldColor()
 if S.worldColorEnabled then
  Lighting.Ambient=Color3.new(S.worldColor.R*0.6,S.worldColor.G*0.6,S.worldColor.B*0.6)
  Lighting.OutdoorAmbient=Color3.new(S.worldColor.R*0.6,S.worldColor.G*0.6,S.worldColor.B*0.6)
  Lighting.Brightness=S.worldBrightness
  if S.worldFog then Lighting.FogColor=S.worldColor end
 else
  Lighting.Ambient=Color3.fromRGB(128,128,128)
  Lighting.OutdoorAmbient=Color3.fromRGB(128,128,128)
  Lighting.Brightness=2
 end
end

-- ESP/AIMBOT
local espLayer=mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=10},gui)
local fovC=mk("Frame",{Size=UDim2.new(0,240,0,240),Position=UDim2.new(0.5,-120,0.5,-120),BackgroundTransparency=1,ZIndex=11,Visible=false},gui)
mk("UICorner",{CornerRadius=UDim.new(1,0)},fovC)
local fovSt=mk("UIStroke",{Color=S.aimFovColor,Thickness=1.5},fovC)
UIS.InputBegan:Connect(function(inp,gp)
 if gp then return end
 if inp.KeyCode==S.aimKey or inp.UserInputType==S.aimKey then S.aimKeyDown=true end
end)
UIS.InputEnded:Connect(function(inp)
 if inp.KeyCode==S.aimKey or inp.UserInputType==S.aimKey then S.aimKeyDown=false end
end)

local pool={}
local function entry(p)
 local e=pool[p]
 if e then return e end
 e={}
 e.box=mk("Frame",{BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=12},espLayer)
 e.st=mk("UIStroke",{Color=S.espBoxColor,Thickness=1.5},e.box)
 e.hpB=mk("Frame",{BackgroundColor3=Color3.fromRGB(20,20,20),BorderSizePixel=0,Visible=false,ZIndex=12},espLayer)
 e.hpF=mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=S.espHpColor,BorderSizePixel=0,ZIndex=13},e.hpB)
 e.nm=mk("TextLabel",{BackgroundTransparency=1,Text="",Font=Enum.Font.SourceSans,TextSize=12,TextColor3=S.espNameColor,Visible=false,ZIndex=13},espLayer)
 e.ds=mk("TextLabel",{BackgroundTransparency=1,Text="",Font=Enum.Font.SourceSans,TextSize=11,TextColor3=S.espDistColor,Visible=false,ZIndex=13},espLayer)
 e.tr=mk("Frame",{BackgroundColor3=S.espTracerColor,BorderSizePixel=0,Visible=false,ZIndex=12},espLayer)
 e.sk={}
 for i=1,14 do e.sk[i]=mk("Frame",{BackgroundColor3=S.espSkelColor,BorderSizePixel=0,Visible=false,ZIndex=12},espLayer) end
 pool[p]=e
 return e
end

local function hide(e)
 e.box.Visible=false
 e.hpB.Visible=false
 e.nm.Visible=false
 e.ds.Visible=false
 e.tr.Visible=false
 for _,l in ipairs(e.sk) do l.Visible=false end
end

local function scr(p)
 local cam=WS.CurrentCamera
 if not cam then return nil end
 local ok,sp,on=pcall(function() return cam:WorldToViewportPoint(p) end)
 if not ok or not on or sp.Z<=0 then return nil end
 return Vector2.new(sp.X,sp.Y)
end

local function vis(p)
 local ok,r=pcall(function()
  local ch=p.Character
  local hd=ch and ch:FindFirstChild("Head")
  local cam=WS.CurrentCamera
  if not hd or not cam then return false end
  local pr=RaycastParams.new()
  pr.FilterType=Enum.RaycastFilterType.Exclude
  pr.FilterDescendantsInstances={LP.Character,ch}
  local ray=WS:Raycast(cam.CFrame.Position,hd.Position-cam.CFrame.Position,pr)
  if not ray then return true end
  return ray.Instance:IsDescendantOf(ch)
 end)
 return ok and r or true
end

local JN={{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}}

local function line(a,b,c,idx,e)
 local dx,dy=b.X-a.X,b.Y-a.Y
 local l=math.sqrt(dx*dx+dy*dy)
 if l<1 then return end
 local m=(a+b)*0.5
 local ln=e.sk[idx]
 if not ln then return end
 ln.Visible=true
 ln.Size=UDim2.new(0,l,0,1.5)
 ln.Position=UDim2.new(0,m.X,0,m.Y)
 ln.AnchorPoint=Vector2.new(0.5,0.5)
 ln.Rotation=math.deg(math.atan2(dy,dx))
 ln.BackgroundColor3=c
end

local function nearestHead()
 local cam=WS.CurrentCamera
 if not cam then return nil end
 local vp=cam.ViewportSize
 local cen=vp*0.5
 local best,bd=nil,S.aimFov
 for _,p in ipairs(Players:GetPlayers()) do
  if p~=LP and p.Character then
   local hd=p.Character:FindFirstChild("Head")
   local h=p.Character:FindFirstChildOfClass("Humanoid")
   if hd and h and h.Health>0 then
    local sp=cam:WorldToViewportPoint(hd.Position)
    if sp.Z>0 then
     local d=(Vector2.new(sp.X,sp.Y)-cen).Magnitude
     if d<bd then
      if (not S.espVisibleCheck) or vis(p) then
       best=hd
       bd=d
      end
     end
    end
   end
  end
 end
 return best
end

pcall(function()
 if not hookmetamethod or not newcclosure then return end
 local old
 old=hookmetamethod(game,"__index",newcclosure(function(self,key)
  if not checkcaller() and S.silentAim and S.aimbot and key=="Hit" and typeof(self)=="Instance" and self:IsA("Mouse") then
   local hd=nearestHead()
   if hd then return hd.Position end
  end
  return old(self,key)
 end))
end)

local hue=0
task.spawn(function()
 while true do
  local dt=task.wait(1/60)
  hue=(hue+dt*0.4)%1
  fovC.Visible=S.aimbot or S.aimRainbow
  if fovC.Visible then
   local r=S.aimFov
   fovC.Size=UDim2.new(0,r*2,0,r*2)
   fovC.Position=UDim2.new(0.5,-r,0.5,-r)
   fovSt.Color=S.aimRainbow and Color3.fromHSV(hue,1,1) or S.aimFovColor
  end
  local act={}
  if S.esp then
   local cam=WS.CurrentCamera
   local vp=cam and cam.ViewportSize or Vector2.new(1280,720)
   local cen=vp*0.5
   for _,p in ipairs(Players:GetPlayers()) do
    if p~=LP and p.Character then
     local ch=p.Character
     local h=ch:FindFirstChildOfClass("Humanoid")
     local hd=ch:FindFirstChild("Head")
     local rt=ch:FindFirstChild("HumanoidRootPart")
     if h and hd and rt and h.Health>0 then
      local v=true
      if S.espVisibleCheck then v=vis(p) end
      local e=entry(p)
      if not v then
       hide(e)
      else
       act[p]=true
       local hs=scr(hd.Position+Vector3.new(0,0.4,0))
       local rs=scr(rt.Position-Vector3.new(0,3,0))
       if hs and rs then
        local bh=math.abs(rs.Y-hs.Y)
        local bw=bh*0.45
        local x0=rs.X-bw*0.5
        local y0=hs.Y
        if S.espBox then
         e.box.Visible=true
         e.box.Position=UDim2.new(0,x0,0,y0)
         e.box.Size=UDim2.new(0,bw,0,bh)
         e.st.Color=S.espBoxColor
        else e.box.Visible=false end
        if S.espHp then
         local f=math.clamp(h.Health/h.MaxHealth,0,1)
         e.hpB.Visible=true
         e.hpB.Position=UDim2.new(0,x0-6,0,y0)
         e.hpB.Size=UDim2.new(0,4,0,bh)
         e.hpF.Size=UDim2.new(1,0,f,0)
         e.hpF.Position=UDim2.new(0,0,1-f,0)
        else e.hpB.Visible=false end
        if S.espName then
         e.nm.Visible=true
         e.nm.Text=p.Name
         e.nm.Position=UDim2.new(0,x0,0,y0-16)
         e.nm.Size=UDim2.new(0,bw,0,14)
         e.nm.TextColor3=S.espNameColor
        else e.nm.Visible=false end
        if S.espDist then
         e.ds.Visible=true
         local d=(rt.Position-cam.CFrame.Position).Magnitude
         e.ds.Text=math.floor(d).."m"
         e.ds.Position=UDim2.new(0,x0,0,y0+bh+2)
         e.ds.Size=UDim2.new(0,bw,0,12)
         e.ds.TextColor3=S.espDistColor
        else e.ds.Visible=false end
        if S.espTracer then
         e.tr.Visible=true
         local tx,ty=rs.X,rs.Y
         local fx,fy=cen.X,vp.Y
         local dx,dy=tx-fx,ty-fy
         local l=math.sqrt(dx*dx+dy*dy)
         e.tr.Size=UDim2.new(0,l,0,1)
         e.tr.Position=UDim2.new(0,fx,0,fy)
         e.tr.AnchorPoint=Vector2.new(0,0.5)
         e.tr.Rotation=math.deg(math.atan2(dy,dx))
         e.tr.BackgroundColor3=S.espTracerColor
        else e.tr.Visible=false end
        if S.espSkeleton then
         for i,pr in ipairs(JN) do
          local a=ch:FindFirstChild(pr[1])
          local b=ch:FindFirstChild(pr[2])
          if a and b then
           local sa=scr(a.Position)
           local sb=scr(b.Position)
           if sa and sb then
            line(sa,sb,S.espSkelColor,i,e)
           else
            if e.sk[i] then e.sk[i].Visible=false end
           end
          else
           if e.sk[i] then e.sk[i].Visible=false end
          end
         end
        else
         for _,l in ipairs(e.sk) do l.Visible=false end
        end
       else
        hide(e)
       end
      end
     else
      local e=pool[p]
      if e then hide(e) end
     end
    end
   end
   for p,e in pairs(pool) do
    if not act[p] then hide(e) end
   end
  else
   for _,e in pairs(pool) do hide(e) end
  end

  if S.aimbot and S.aimKeyDown then
   local cam=WS.CurrentCamera
   if cam then
    local best=nearestHead()
    if best then
     if S.silentAim then
      local old=cam.CFrame
      cam.CFrame=CFrame.new(old.Position,best.Position)
      task.wait(0)
      cam.CFrame=old
     else
      cam.CFrame=cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position,best.Position),S.aimSmooth)
     end
    end
   end
  end
 end
end)

-- CHAMS
task.spawn(function()
 while true do
  task.wait(0.5)
  for _,p in ipairs(Players:GetPlayers()) do
   if p~=LP and p.Character then
    for _,part in ipairs(p.Character:GetDescendants()) do
     if part:IsA("BasePart") then
      if S.chams then
       part.Material=Enum.Material.ForceField
       part.Color=S.chamsColor
      elseif part.Material==Enum.Material.ForceField then
       part.Material=Enum.Material.Plastic
       part.Color=Color3.fromRGB(255,255,255)
      end
     end
    end
   end
  end
 end
end)

UIS.InputBegan:Connect(function(inp,gp)
 if gp then return end
 if inp.UserInputType==Enum.UserInputType.Keyboard and inp.KeyCode==S.flyKey then
  setFly(not S.fly)
 end
 if inp.KeyCode==S.toggleKey then
  S.visible=not S.visible
  frame.Visible=S.visible
 end
end)

applyWorldColor()
updateAura()
print("X-Tay v23 loaded")