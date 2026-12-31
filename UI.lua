-- Services
local tw = game:GetService("TweenService")
-- Desing Function
local function design(object, Dtype, xvalue, value)
	local obj = Instance.new(object)
	if (Dtype == nil or Dtype == "glass") then
		obj.BackgroundColor3 = Color3.new(1,1,1)
		obj.BackgroundTransparency = 0.75
		obj.BorderSizePixel = 0
		obj.AnchorPoint = Vector2.new(0.5,0.5)
	elseif (Dtype == "transparent") then
		obj.BackgroundTransparency = 1
		obj.BorderSizePixel = 0
		obj.AnchorPoint = Vector2.new(0,0.5)
		obj.Size = UDim2.new(0.5,0,0.9,0)
		obj.Position = UDim2.new(0,0,0.5,0)
		if object == "TextButton" or object == "TextLabel" then
			obj.TextColor3 = Color3.fromRGB(220, 255, 220)
			obj.TextScaled = true
			obj.RichText = true
		
			obj.Text = value
		end
		if xvalue ~= nil and (object == "TextLabel" or object == "TextButton") then
			obj.TextColor3 = xvalue
		end
			
		
	end
		return obj
end
	

-- Background UI
local SUI = Instance.new("ScreenGui")
SUI.Parent = game.CoreGui
SUI.ResetOnSpawn = false
SUI.Name = "xklrzz GUI"
SUI.IgnoreGuiInset = true

local BG = Instance.new("Frame")
BG.Name = "BG"
BG.AnchorPoint = Vector2.new(0.5, 0.5)
BG.Parent = SUI

local BgStroke = Instance.new("UIStroke")
local BgCorner = Instance.new("UICorner")

BgCorner.Parent = BG
BgStroke.Parent = BG

BgCorner.CornerRadius = UDim.new(0, 20)
BgStroke.Color = Color3.new(1, 1, 1)
BgStroke.Thickness = 2
BgStroke.Transparency = 0.4

BG.Size = UDim2.new(0.6, 0, 0.6, 0)
BG.Position = UDim2.new(0.5, 0, 0.5, 0)
BG.BackgroundColor3 = Color3.new(1, 1, 1)
BG.BackgroundTransparency = 0.75
BG.BorderColor3 = Color3.new(1, 1, 1)

-- Bottom Frame
local bottomFrame = design("Frame", "glass")
bottomFrame.Parent = SUI
bottomFrame.BackgroundTransparency = 0.4
bottomFrame.AnchorPoint = Vector2.new(0.5,1)
bottomFrame.Position = UDim2.new(0.5,0,1,0)
bottomFrame.Size = UDim2.new(0.9, 0,0.1,10)
local bottomFrameStroke = BgStroke:Clone()
bottomFrameStroke.Color = Color3.new(0,0,0)
bottomFrameStroke.LineJoinMode = "Bevel"
bottomFrameStroke.Thickness = 3
bottomFrameStroke.Parent = bottomFrame
local FrameThum = design("Frame","transparent")
FrameThum.Parent = bottomFrame
FrameThum.Size = UDim2.new(0.25, 0,0.9,0)
local pic = design("ImageLabel", "transparent")
local corner = Instance.new("UICorner")
pic.BackgroundColor3 = Color3.new(1,1,1)
corner.Parent = pic
pic.Position += UDim2.new(0, 10, 0,0)
corner.CornerRadius = UDim.new(0.3,0)
pic.Parent = FrameThum
local picStroke = BgStroke:Clone()
picStroke.Color = Color3.new(0,0,0)
picStroke.Thickness = 3
picStroke.LineJoinMode = "Bevel"
picStroke.Parent = pic
bottomFrame.Visible = false
pic.Size = UDim2.new(0.2, 0, 0.8, 0)
local player  = game.Players.LocalPlayer
local c, r = game.Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
pic.Image = c
local BT = design("TextLabel", "transparent", Color3.new(0,0,0), "<b> KILLER2.O </b>")
BT.Parent = FrameThum
BT.Font =  Enum.Font.LuckiestGuy
BT.Position = UDim2.new(0.3, 0,0.6,0)
BT.Size = UDim2.new(0.7, 0, 0.8, 0)
-- Scrolling Frame
local bgScroll = Instance.new("ScrollingFrame")
bgScroll.Parent = BG
bgScroll.AnchorPoint = Vector2.new(0.5,0.5)
bgScroll.Position = UDim2.new(0.5,0,0.5,0)
bgScroll.Size = UDim2.new(1,0,0.9,0)
bgScroll.BackgroundTransparency = 1
bgScroll.BorderSizePixel = 0
bgScroll.CanvasSize = UDim2.new(0,0,0,600)
bgScroll.ScrollBarThickness =  3
-- Blur Effect
local blur = Instance.new("BlurEffect")

blur.Size = 25
blur.Parent = game.Lighting
blur.Name = "BlurUI"


-- MENU OPEN/CLOSE
local MenuUI = Instance.new("Frame")
MenuUI.Name = "Menu"
MenuUI.AnchorPoint = Vector2.new(0.5, 0)
MenuUI.Parent = SUI
local MenuBUTTON = Instance.new("TextButton")
MenuBUTTON.Parent = MenuUI
MenuBUTTON.Size = UDim2.new(1, 0, 1, 0)
MenuBUTTON.Text = "OPEN"
MenuBUTTON.BackgroundTransparency = 1
MenuBUTTON.BorderSizePixel = 0
MenuBUTTON.TextColor3 = Color3.new(1, 1, 1)

MenuUI.Size = UDim2.new(0.1, 0, 0.05, 0)
MenuUI.Position = UDim2.new(0.5, 0, 0, 0)
MenuUI.BackgroundColor3 = Color3.new(1, 1, 1)
MenuUI.BackgroundTransparency = 0.75
MenuUI.BorderSizePixel = 0

local visBG = BG.Visible

MenuBUTTON.MouseButton1Click:Connect(function()
	if not visBG then
		MenuBUTTON.Text = "CLOSE"
		tw:Create(
			BG,
			TweenInfo.new(0.5),
			{Size = UDim2.new(0.6, 0, 0.6, 0)}
		):Play()

		blur.Size = 25
		visBG = true
	else
		MenuBUTTON.Text = "OPEN"
		tw:Create(
			BG,
			TweenInfo.new(0.3),
			{Size = UDim2.new(0, 0, 0, 0)}
		):Play()

		blur.Size = 0
		visBG = false
	end
end)


-- BUTTONS GUI
-- Switch
local F = Instance.new("Frame")
F.AnchorPoint = Vector2.new(0.5, 0.5)
F.BackgroundTransparency = 0.60
F.BackgroundColor3 = Color3.new(1, 1, 1)
F.Size = UDim2.new(0.9, 0, 0, 40)
local FC = BgCorner:Clone()
FC.Parent = F

local F_TEXT = Instance.new("TextLabel")
F_TEXT.Parent = F
F_TEXT.TextXAlignment = Enum.TextXAlignment.Left
F_TEXT.Position = UDim2.new(0.1, 0, 0.5, 0)
F_TEXT.TextSize = 16
F_TEXT.TextColor3 = Color3.new(1, 1, 1)
F_TEXT.TextScaled = true
F_TEXT.BackgroundTransparency = 1
F_TEXT.BorderSizePixel = 0
F_TEXT.Size = UDim2.new(0.9, 0,0.5,0)
F_TEXT.AnchorPoint = Vector2.new(0.05,0.5)
F_TEXT.RichText = true
F_TEXT.Font = Enum.Font.Cartoon
F_TEXT.TextColor3 = Color3.fromRGB(220, 255, 220)
local sw = Instance.new("TextButton")

sw.Text = ""
sw.Size = UDim2.new(0.10, 7, 0.8, 0)
sw.AnchorPoint = Vector2.new(0.5, 0.5)
sw.Position = UDim2.new(0.9, 0, 0.5, 0)
sw.BackgroundColor3 = Color3.new(1, 1, 1)
sw.BorderColor3 = Color3.new(1, 0, 0)
sw.BorderSizePixel = 2
sw.BackgroundTransparency = 0
sw.Parent = F

local swF = Instance.new("Frame")

swF.Parent = sw
swF.BackgroundColor3 = Color3.new(0, 0, 0)
swF.AnchorPoint = Vector2.new(0, 0.5)
swF.Size = UDim2.new(0.5, 1, 0.8, 0)
swF.Position = UDim2.new(0.1, 0, 0.5, 0)

local swC = Instance.new("UICorner")

swC.CornerRadius = UDim.new(1, 0)
swC:Clone().Parent = swF
swC.Parent = sw

local FB = F

local startPOS = UDim2.new(0.5, 0, 0, -20)


-- Switch Function
function add_switch(Txt, trueCode, falseCode)
	local Switch = FB:Clone()

	Switch.TextLabel.Text = "<b>" .. Txt .. "</b>"
	Switch.Position = startPOS + UDim2.new(0, 0, 0, 45)
	Switch.Parent = bgScroll
	startPOS = Switch.Position
	bgScroll.CanvasSize = UDim2.new(0,0,0,startPOS.Y.Offset  + Switch.Size.Y.Offset/2 + 5)
	local button = Switch.TextButton
	local OnSw = false
	
	button.MouseButton1Click:Connect(function()
		OnSw = not OnSw

		if OnSw then
			local CodeError, result = true, nil
			task.spawn(function()
			CodeError, result = pcall(function() 
				return trueCode() end) end)
			if CodeError then
				tw:Create(
					button,
					TweenInfo.new(0.3),
					{BackgroundColor3 = Color3.new(0, 0, 0)}
				):Play()

				tw:Create(
					button.Frame,
					TweenInfo.new(0.3),
					{Position = UDim2.new(0.40, 0, 0.5, 0), BackgroundColor3 = Color3.new(1,1,1)}
				):Play()
			else
				OnSw = false
				task.spawn(function()
					button.BackgroundColor3 = Color3.new(1,0,0.2)
					task.wait(1)
					button.BackgroundColor3 = Color3.new(1,1,1)
				end)
			end

		else
			local codeError, result = true, nil
			task.spawn(function()
			codeError, result = pcall(function()
				return falseCode() end) end)
			if codeError then
				tw:Create(
					button,
					TweenInfo.new(0.3),
					{BackgroundColor3 = Color3.new(1, 1, 1)}
				):Play()

				tw:Create(
					button.Frame,
					TweenInfo.new(0.3),
					{Position = UDim2.new(0.1, 0, 0.5, 0), BackgroundColor3 = Color3.new(0,0,0)}
				):Play()
			else
				OnSw = true
				task.spawn(function()
					button.BackgroundColor3 = Color3.new(1,0,0.2)
					task.wait(1)
					button.BackgroundColor3 = Color3.new(1,1,1)
				end)
			end
		end
	end)
end
-- End Switch UI/FUNCTION
-- Text Label
local TextFrame = Instance.new("Frame")
TextFrame.Name = "Label"
TextFrame.AnchorPoint = Vector2.new(0.5,0.5)
TextFrame.Position = UDim2.new(0.5, 0,0,0)
TextFrame.Size = UDim2.new(1, 0,0, 30)
TextFrame.BackgroundTransparency = 1
TextFrame.BorderSizePixel = 0
local TextL = Instance.new("TextLabel")
TextL.AnchorPoint = Vector2.new(0.5,0.5)
TextL.Position = UDim2.new(0.5,0,0.5,0)
TextL.Size = UDim2.new(0.8,0,1,0)
TextL.BackgroundTransparency = 1
TextL.TextColor3 = Color3.new(1,1,1)
TextL.BorderSizePixel = 0
TextL.TextScaled = true
TextL.Text = "xklrzz"
TextL.Font = Enum.Font.Cartoon
TextL.RichText = true
TextL.Parent = TextFrame
local TFrame = TextFrame
local LenLabel = 0
function add_label(txt)
	local TL = TFrame:Clone()
	TL.Position = startPOS + UDim2.new(0,0,0,40)
	startPOS += UDim2.new(0,0,0,30)
	TL.Parent = bgScroll
	LenLabel += 1
	if not (txt == nil) then
		TL.TextLabel.Text = txt
	else
		TL.TextLabel.Text = "Label".. LenLabel
	end
end
-- END Text Label
-- Buttons
local buttonFrame = Instance.new("Frame")
buttonFrame.AnchorPoint = Vector2.new(0.5,0.5)
buttonFrame.Size = UDim2.new(0.9,0,0,40)
buttonFrame.BackgroundColor3 = Color3.new(1,1,1)
buttonFrame.BackgroundTransparency = 0.60
BgCorner:Clone().Parent = buttonFrame
buttonFrame.BorderSizePixel = 0

local btn = Instance.new("TextButton")
btn.Parent = buttonFrame
BgCorner:Clone().Parent = btn
btn.AnchorPoint = Vector2.new(0.5,0.5)
btn.Size = UDim2.new(0.15, 0,0.8,0)
btn.Position = UDim2.new(0.90, 0,0.5,0)
btn.BackgroundColor3 = Color3.new(1,1,1)
btn.BackgroundTransparency = 0.55
btn.BorderSizePixel = 0
btn.Text = ''
local click = design("ImageLabel", "transparent")
click.Parent = btn
click.AnchorPoint = Vector2.new(0.5,0.5)
click.Position = UDim2.new(0.5,0,0.5,0)
click.Size = UDim2.new(0.9, 0,0.7,0)
click.Image = "rbxassetid" .. 86703477464126
local B_TEXT = F_TEXT:Clone()
B_TEXT.Parent = buttonFrame
local BF = buttonFrame
function add_button(txt, code)
	local btn = BF:Clone()
   local im = btn.TextButton.ImageLabel
   im.Image = "rbxassetid://"..108041905793702
   im.ScaleType = "Fit"
	btn.Parent = bgScroll
	btn.Position = startPOS + UDim2.new(0,0,0,45)
	startPOS = btn.Position
	bgScroll.CanvasSize = UDim2.new(0,0,0,startPOS.Y.Offset + btn.Size.Y.Offset/2 +5)
	if txt ~= nil then
		btn.TextLabel.Text = "<b>"..txt.."</b>"
	else
		btn.TextLabel.Text = "Button"
	end
	local buttonEvent = btn.TextButton
	buttonEvent.MouseButton1Click:Connect(function()
		local s, r = pcall(function()
			return code() end)
		if not s then
			task.spawn(function()
				buttonEvent.BackgroundColor3 = Color3.new(1,0,0)
				task.wait(0.5)
				buttonEvent.BackgroundColor3 = Color3.new(1,1,1)
			end)
			print("Erorr: ", r)
		end
	end)
	end

-- Text Input 
local f_input = design("Frame", "glass")
f_input.Size = F.Size
local corner = BgCorner:Clone()
corner.Parent = f_input
local f_input_title = F_TEXT:Clone()
f_input_title.Name = "Title"
f_input_title.Parent = f_input
local text_input = design("TextBox", "glass")
text_input.Name = "TextBox"
corner:Clone().Parent = text_input
text_input.Parent = f_input
text_input.AnchorPoint = Vector2.new(1, 0.5)
text_input.Size = UDim2.new(0.15, 0,0.8, 0)
text_input.Position = UDim2.new(0.95, 0,0.5,0)
text_input.PlaceholderText = "Text Input"
text_input.Text = ""
text_input.Font = Enum.Font.GothamBlack
f_input.Position = UDim2.new(0.5, 0, 0.1, 0.0)
local input = f_input
function add_textbox(txt, placeholder, defaultText, Code)
	local CloneInput = input:Clone()
	local title = CloneInput.Title
	title.Text = txt
	local textbox = CloneInput.TextBox
	-- PlaceHoder nil check
	if not (placeholder == nil) then
	textbox.PlaceholderText  = placeholder
	else
		textbox.PlaceholderText = "Value"
	end
	textbox:GetPropertyChangedSignal("Text"):Connect(function()
	textbox.TextSize = 15 - #textbox.Text/1.8
		local s, r = pcall(function() Code(textbox.Text) end)
		if s then
			task.spawn(function()
			textbox.BackgroundColor3 = Color3.new(0,1,0)
        task.wait(0.3)
				textbox.BackgroundColor3 = Color3.new(1,1,1)
			end)
			else
				task.spawn(function()
			textbox.BackgroundColor3 = Color3.new(1,0,0)
         task.wait(0.3)
				       textbox.BackgroundColor3 = Color3.new(1,1,1)
				end)
				end
	end)
textbox.Text = defaultText
	if not (textbox.Text == nil) then
		pcall(function() Code(textbox.Text) end)
	end
	
	
	CloneInput.Parent = bgScroll
	startPOS += UDim2.new(0,0,0,45)
	CloneInput.Position = startPOS
	bgScroll.CanvasSize = UDim2.new(0,0,0, startPOS.Y.Offset + CloneInput.Size.Y.Offset/2+5)
	return textbox
end

-- Switches