-- [[ LOLOT HUB V3.1 - RUSTY RAFTS LIST EDITION ]] --
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer

local LolotHub = {}

function LolotHub:CreateUI()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "LolotHub_RustyV3_List"
    ScreenGui.Parent = CoreGui
    ScreenGui.ResetOnSpawn = false

    -- Toggle Icon
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Parent = ScreenGui
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
    ToggleBtn.Position = UDim2.new(0, 20, 0.45, 0)
    ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
    ToggleBtn.Text = "🩸"
    ToggleBtn.TextSize = 25
    Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
    local TStroke = Instance.new("UIStroke", ToggleBtn)
    TStroke.Color = Color3.fromRGB(255, 0, 0)
    TStroke.Thickness = 2

    -- Main Frame
    local MainFrame = Instance.new("Frame")
    MainFrame.Parent = ScreenGui
    MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    MainFrame.Position = UDim2.new(0.5, -250, 0.5, -175)
    MainFrame.Size = UDim2.new(0, 550, 0, 380)
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
    local MStroke = Instance.new("UIStroke", MainFrame)
    MStroke.Color = Color3.fromRGB(200, 0, 0)
    MStroke.Thickness = 2

    -- Sidebar
    local Sidebar = Instance.new("Frame")
    Sidebar.Parent = MainFrame
    Sidebar.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
    Sidebar.Size = UDim2.new(0, 150, 1, 0)
    Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

    local TabContainer = Instance.new("Frame")
    TabContainer.Parent = Sidebar
    TabContainer.Position = UDim2.new(0, 0, 0, 60)
    TabContainer.Size = UDim2.new(1, 0, 1, -60)
    TabContainer.BackgroundTransparency = 1
    Instance.new("UIListLayout", TabContainer).Padding = UDim.new(0, 5)

    local PageContainer = Instance.new("Frame")
    PageContainer.Parent = MainFrame
    PageContainer.Position = UDim2.new(0, 160, 0, 10)
    PageContainer.Size = UDim2.new(1, -170, 1, -20)
    PageContainer.BackgroundTransparency = 1

    local Tabs = {}
    local Pages = {}

    local function CreateTab(name)
        local TabBtn = Instance.new("TextButton")
        TabBtn.Parent = TabContainer
        TabBtn.Size = UDim2.new(1, 0, 0, 35)
        TabBtn.BackgroundTransparency = 1
        TabBtn.Text = name
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        TabBtn.Font = Enum.Font.GothamBold
        TabBtn.TextSize = 14

        local Page = Instance.new("ScrollingFrame")
        Page.Parent = PageContainer
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.BackgroundTransparency = 1
        Page.ScrollBarThickness = 2
        Page.Visible = false
        Instance.new("UIListLayout", Page).Padding = UDim.new(0, 8)

        table.insert(Tabs, TabBtn)
        table.insert(Pages, Page)

        TabBtn.MouseButton1Click:Connect(function()
            for _, p in pairs(Pages) do p.Visible = false end
            Page.Visible = true
        end)
        return Page
    end

    -- Fitur Bring All by Name
    local function BringItems(name)
        for _, v in pairs(workspace:GetDescendants()) do
            if v.Name:lower():match(name:lower()) then
                local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    if v:IsA("Model") and v.PrimaryPart then
                        v:SetPrimaryPartCFrame(root.CFrame * CFrame.new(0, 0, -5))
                    elseif v:IsA("BasePart") then
                        v.CFrame = root.CFrame * CFrame.new(0, 0, -5)
                    end
                end
            end
        end
    end

    local function CreateListButton(page, text)
        local Btn = Instance.new("TextButton")
        Btn.Parent = page
        Btn.Size = UDim2.new(1, -10, 0, 40)
        Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        Btn.Text = "Bring All " .. text
        Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Btn.Font = Enum.Font.GothamBold
        Btn.TextSize = 14
        Instance.new("UICorner", Btn)
        
        Btn.MouseButton1Click:Connect(function()
            BringItems(text)
        end)
    end

    -- UI Setup
    local PageBuild = CreateTab("🛠️ Build")
    local PageESP = CreateTab("👁️ ESP")

    -- List Items (Tinggal tambah di sini kalau kurang)
    CreateListButton(PageBuild, "Wood")
    CreateListButton(PageBuild, "Metal")
    CreateListButton(PageBuild, "Stone")
    CreateListButton(PageBuild, "Barrel")
    CreateListButton(PageBuild, "Tool")
    CreateListButton(PageBuild, "Gun")

    Pages[1].Visible = true
    
    -- Drag & Toggle Logic
    ToggleBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)
end

LolotHub:CreateUI()
