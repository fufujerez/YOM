To get that exact geometric dark aesthetic in Roblox, we will use an ImageLabel for the background and apply some styling to the buttons to match the "dark mode" theme.

Since I cannot host the image for you on Roblox's servers, you will need to upload the image you shared to Roblox as a Decal and replace the YOUR_IMAGE_ID_HERE text in the script with the ID Roblox gives you.

Roblox UI Script (Geometric Dark Theme)
Lua
local Player = game.Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

-- Cleanup
if CoreGui:FindFirstChild("GeometricMenu") then CoreGui.GeometricMenu:Destroy() end

-- 1. Main Container
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "GeometricMenu"

-- 2. Background Image (The Geometric Design)
local MainFrame = Instance.new("ImageLabel", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 200, 0, 300)
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -150)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
-- REPLACE THE ID BELOW WITH YOUR UPLOADED ASSET ID
MainFrame.Image = "rbxassetid://YOUR_IMAGE_ID_HERE" 
MainFrame.ScaleType = Enum.ScaleType.Crop
MainFrame.Active = true
MainFrame.Draggable = true

-- Adding a dark overlay to make text readable
local Overlay = Instance.new("Frame", MainFrame)
Overlay.Size = UDim2.new(1, 0, 1, 0)
Overlay.BackgroundColor3 = Color3.new(0, 0, 0)
Overlay.BackgroundTransparency = 0.4
Overlay.BorderSizePixel = 0

-- 3. Title
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "WAYPOINT HUB"
Title.Font = Enum.Font.GothamBold
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundTransparency = 1
Title.TextSize = 16

-- 4. Button Layout
local Layout = Instance.new("UIListLayout", MainFrame)
Layout.Padding = UDim.new(0, 8)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
Layout.SortOrder = Enum.SortOrder.LayoutOrder

local Padding = Instance.new("UIPadding", MainFrame)
Padding.PaddingTop = UDim.new(0, 45)

-- 5. Logic
local waypoint = nil

local function createStyledBtn(text, func)
    local b = Instance.new("TextButton", MainFrame)
    b.Size = UDim2.new(0.85, 0, 0, 35)
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    b.BackgroundTransparency = 0.2
    b.Text = text
    b.TextColor3 = Color3.new(0.9, 0.9, 0.9)
    b.Font = Enum.Font.Gotham
    b.TextSize = 13
    
    local corner = Instance.new("UICorner", b)
    corner.CornerRadius = UDim.new(0, 4)
    
    local stroke = Instance.new("UIStroke", b)
    stroke.Color = Color3.fromRGB(60, 60, 60)
    stroke.Thickness = 1
    
    b.MouseButton1Click:Connect(func)
end

-- Create the 5 Buttons
createStyledBtn("SET WAYPOINT", function()
    local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
    if root then waypoint = root.Position print("Saved!") end
end)

createStyledBtn("GO TO WAYPOINT", function()
    local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
    if root and waypoint then root.CFrame = CFrame.new(waypoint + Vector3.new(0, 2, 0)) end
end)

createStyledBtn("SPEED HACK", function()
    if Player.Character:FindFirstChild("Humanoid") then 
        Player.Character.Humanoid.WalkSpeed = 100 
    end
end)

createStyledBtn("INFINITE JUMP", function()
    -- Simple Inf Jump logic
    game:GetService("UserInputService").JumpRequest:Connect(function()
        Player.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end)
end)

createStyledBtn("MINIMIZE", function()
    MainFrame.Visible = false
    -- You can add the toggle logic here from the previous step
end)
