-- Void UI Library v2.0
-- Created by NetErrror

local VoidUI = {}
VoidUI.__index = VoidUI

-- Конфигурация
VoidUI.Themes = {
    Dark = {
        Primary = Color3.fromRGB(0, 255, 136),
        Secondary = Color3.fromRGB(45, 45, 45),
        Background = Color3.fromRGB(26, 26, 26),
        Text = Color3.fromRGB(255, 255, 255),
        Accent = Color3.fromRGB(255, 170, 0)
    },
    Light = {
        Primary = Color3.fromRGB(0, 150, 255),
        Secondary = Color3.fromRGB(240, 240, 240),
        Background = Color3.fromRGB(255, 255, 255),
        Text = Color3.fromRGB(0, 0, 0),
        Accent = Color3.fromRGB(255, 100, 0)
    }
}

VoidUI.Config = {
    DefaultTheme = "Dark",
    KeySystem = true,
    PremiumKeys = {"VOID2024", "PREMIUMVOID", "MASTERVOID"}
}

-- Создание нового интерфейса
function VoidUI.New(options)
    options = options or {}
    local self = setmetatable({}, VoidUI)
    
    self.Title = options.Title or "Void UI"
    self.Subtitle = options.Subtitle or "Premium Interface"
    self.Theme = VoidUI.Themes[options.Theme or VoidUI.Config.DefaultTheme]
    self.KeySystem = options.KeySystem ~= false and VoidUI.Config.KeySystem
    self.Tabs = {}
    self.Sections = {}
    self.Elements = {}
    
    self:InitializeUI()
    return self
end

-- Инициализация UI
function VoidUI:InitializeUI()
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "VoidUI"
    self.ScreenGui.ResetOnSpawn = false
    self.ScreenGui.Parent = game:GetService("CoreGui")

    self.MainFrame = self:CreateFrame("Main", UDim2.new(0, 500, 0, 400), UDim2.new(0.5, -250, 0.5, -200))
    self.MainFrame.BackgroundColor3 = self.Theme.Background
    
    self:CreateHeader()
    self:CreateTabContainer()
    self:CreateContentArea()
    
    if self.KeySystem then
        self:CreateKeySystem()
    end
end

-- Создание хедера
function VoidUI:CreateHeader()
    self.Header = self:CreateFrame("Header", UDim2.new(1, 0, 0, 80), UDim2.new(0, 0, 0, 0))
    self.Header.BackgroundTransparency = 1
    
    self.TitleLabel = self:CreateLabel("Title", self.Title, UDim2.new(1, 0, 0, 40), UDim2.new(0, 0, 0, 10))
    self.TitleLabel.TextColor3 = self.Theme.Primary
    self.TitleLabel.TextSize = 24
    self.TitleLabel.Font = Enum.Font.GothamBold
    
    self.SubtitleLabel = self:CreateLabel("Subtitle", self.Subtitle, UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 0, 50))
    self.SubtitleLabel.TextColor3 = self.Theme.Text
    self.SubtitleLabel.TextTransparency = 0.3
end

-- Создание системы вкладок
function VoidUI:CreateTabContainer()
    self.TabContainer = self:CreateFrame("TabContainer", UDim2.new(1, -40, 0, 30), UDim2.new(0, 20, 0, 90))
    self.TabContainer.BackgroundTransparency = 1
end

-- Создание области контента
function VoidUI:CreateContentArea()
    self.ContentFrame = self:CreateFrame("Content", UDim2.new(1, -40, 1, -130), UDim2.new(0, 20, 0, 130))
    self.ContentFrame.BackgroundTransparency = 1
    self.ContentFrame.ClipsDescendants = true
end

-- Создание системы ключей
function VoidUI:CreateKeySystem()
    self.KeyFrame = self:CreateFrame("KeyAuth", UDim2.new(0, 300, 0, 200), UDim2.new(0.5, -150, 0.5, -100))
    self.KeyFrame.BackgroundColor3 = self.Theme.Secondary
    self.KeyFrame.Visible = true
    self.KeyFrame.ZIndex = 10
    
    local keyTitle = self:CreateLabel("KeyTitle", "Key Authentication", UDim2.new(1, 0, 0, 40), UDim2.new(0, 0, 0, 10))
    keyTitle.TextColor3 = self.Theme.Primary
    keyTitle.Parent = self.KeyFrame
    
    self.KeyBox = self:CreateTextBox("KeyInput", UDim2.new(0.8, 0, 0, 35), UDim2.new(0.1, 0, 0, 60))
    self.KeyBox.PlaceholderText = "Enter your key..."
    self.KeyBox.Parent = self.KeyFrame
    
    self.AuthButton = self:CreateButton("AuthBtn", "Authenticate", UDim2.new(0.6, 0, 0, 35), UDim2.new(0.2, 0, 0, 110))
    self.AuthButton.Parent = self.KeyFrame
    
    self.KeyMessage = self:CreateLabel("KeyMsg", "", UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 0, 160))
    self.KeyMessage.TextColor3 = self.Theme.Accent
    self.KeyMessage.Parent = self.KeyFrame
end

-- Метод для создания вкладки
function VoidUI:CreateTab(name)
    local tab = {
        Name = name,
        Buttons = {},
        Sections = {}
    }
    
    local tabButton = self:CreateButton("Tab_" .. name, name, UDim2.new(0, 100, 1, 0), UDim2.new(#self.Tabs * 110, 0, 0, 0))
    tabButton.BackgroundColor3 = self.Theme.Secondary
    tabButton.Parent = self.TabContainer
    
    local tabContent = self:CreateFrame("Content_" .. name, UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0))
    tabContent.BackgroundTransparency = 1
    tabContent.Visible = false
    tabContent.Parent = self.ContentFrame
    
    tab.Button = tabButton
    tab.Content = tabContent
    table.insert(self.Tabs, tab)
    
    if #self.Tabs == 1 then
        self:SwitchTab(1)
    end
    
    return tab
end

-- Переключение вкладок
function VoidUI:SwitchTab(index)
    for i, tab in ipairs(self.Tabs) do
        tab.Content.Visible = (i == index)
        tab.Button.BackgroundColor3 = (i == index) and self.Theme.Primary or self.Theme.Secondary
    end
    self.CurrentTab = index
end

-- Создание секции
function VoidUI:CreateSection(tabIndex, title)
    local tab = self.Tabs[tabIndex]
    if not tab then return end
    
    local section = {
        Title = title,
        Elements = {}
    }
    
    local sectionFrame = self:CreateFrame("Section_" .. title, UDim2.new(1, -20, 0, 40), UDim2.new(0, 10, 0, #tab.Sections * 50 + 10))
    sectionFrame.BackgroundColor3 = self.Theme.Secondary
    
    local titleLabel = self:CreateLabel("SecTitle_" .. title, title, UDim2.new(1, -20, 1, 0), UDim2.new(10, 0, 0, 0))
    titleLabel.TextColor3 = self.Theme.Primary
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = sectionFrame
    
    section.Frame = sectionFrame
    table.insert(tab.Sections, section)
    sectionFrame.Parent = tab.Content
    
    return section
end

-- Создание кнопки
function VoidUI:CreateButton(name, text, size, position)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = self.Theme.Secondary
    button.TextColor3 = self.Theme.Text
    button.Text = text
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    button.AutoButtonColor = false
    
    -- Ховер эффекты
    button.MouseEnter:Connect(function()
        game:GetService("TweenService"):Create(button, TweenInfo.new(0.2), {BackgroundColor3 = self.Theme.Primary}):Play()
    end)
    
    button.MouseLeave:Connect(function()
        game:GetService("TweenService"):Create(button, TweenInfo.new(0.2), {BackgroundColor3 = self.Theme.Secondary}):Play()
    end)
    
    return button
end

-- Создание переключателя
function VoidUI:CreateToggle(section, name, text, callback)
    local toggle = {
        Name = name,
        Value = false
    }
    
    local toggleFrame = self:CreateFrame("Toggle_" .. name, UDim2.new(1, -30, 0, 30), UDim2.new(0, 15, 0, #section.Elements * 35 + 10))
    toggleFrame.BackgroundTransparency = 1
    
    local label = self:CreateLabel("ToggleLabel_" .. name, text, UDim2.new(0.7, 0, 1, 0), UDim2.new(0, 0, 0, 0))
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = toggleFrame
    
    local toggleButton = self:CreateButton("ToggleBtn_" .. name, "OFF", UDim2.new(0.2, 0, 0.8, 0), UDim2.new(0.8, 0, 0.1, 0))
    toggleButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    toggleButton.Parent = toggleFrame
    
    toggleButton.MouseButton1Click:Connect(function()
        toggle.Value = not toggle.Value
        toggleButton.Text = toggle.Value and "ON" or "OFF"
        toggleButton.BackgroundColor3 = toggle.Value and self.Theme.Primary or Color3.fromRGB(100, 100, 100)
        
        if callback then
            callback(toggle.Value)
        end
    end)
    
    toggle.Frame = toggleFrame
    table.insert(section.Elements, toggle)
    toggleFrame.Parent = section.Frame
    
    return toggle
end

-- Создание слайдера
function VoidUI:CreateSlider(section, name, text, min, max, defaultValue, callback)
    local slider = {
        Name = name,
        Value = defaultValue or min
    }
    
    local sliderFrame = self:CreateFrame("Slider_" .. name, UDim2.new(1, -30, 0, 50), UDim2.new(0, 15, 0, #section.Elements * 55 + 10))
    sliderFrame.BackgroundTransparency = 1
    
    local label = self:CreateLabel("SliderLabel_" .. name, text .. ": " .. defaultValue, UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 0, 0))
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = sliderFrame
    
    local track = self:CreateFrame("SliderTrack", UDim2.new(1, 0, 0, 5), UDim2.new(0, 0, 0, 30))
    track.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    track.Parent = sliderFrame
    
    local fill = self:CreateFrame("SliderFill", UDim2.new(0, 0, 1, 0), UDim2.new(0, 0, 0, 0))
    fill.BackgroundColor3 = self.Theme.Primary
    fill.Parent = track
    
    local button = self:CreateButton("SliderBtn", "", UDim2.new(0, 15, 0, 15), UDim2.new(0, 0, 0, -5))
    button.BackgroundColor3 = self.Theme.Accent
    button.Parent = track
    
    -- Логика слайдера
    local function updateSlider(value)
        local percent = (value - min) / (max - min)
        fill.Size = UDim2.new(percent, 0, 1, 0)
        button.Position = UDim2.new(percent, -7, 0, -5)
        label.Text = text .. ": " .. value
        slider.Value = value
        
        if callback then
            callback(value)
        end
    end
    
    updateSlider(defaultValue)
    
    slider.Frame = sliderFrame
    table.insert(section.Elements, slider)
    sliderFrame.Parent = section.Frame
    
    return slider
end

-- Создание выпадающего списка
function VoidUI:CreateDropdown(section, name, text, options, callback)
    local dropdown = {
        Name = name,
        Options = options,
        Selected = options[1]
    }
    
    local dropdownFrame = self:CreateFrame("Dropdown_" .. name, UDim2.new(1, -30, 0, 30), UDim2.new(0, 15, 0, #section.Elements * 35 + 10))
    dropdownFrame.BackgroundTransparency = 1
    
    local label = self:CreateLabel("DropdownLabel", text, UDim2.new(0.5, 0, 1, 0), UDim2.new(0, 0, 0, 0))
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = dropdownFrame
    
    local button = self:CreateButton("DropdownBtn", options[1], UDim2.new(0.4, 0, 1, 0), UDim2.new(0.6, 0, 0, 0))
    button.Parent = dropdownFrame
    
    local optionsFrame = self:CreateFrame("DropdownOptions", UDim2.new(0.4, 0, 0, 0), UDim2.new(0.6, 0, 1, 5))
    optionsFrame.BackgroundColor3 = self.Theme.Secondary
    optionsFrame.Visible = false
    optionsFrame.ClipsDescendants = true
    optionsFrame.Parent = dropdownFrame
    
    button.MouseButton1Click:Connect(function()
        optionsFrame.Visible = not optionsFrame.Visible
        optionsFrame.Size = optionsFrame.Visible and UDim2.new(0.4, 0, 0, #options * 30) or UDim2.new(0.4, 0, 0, 0)
    end)
    
    for i, option in ipairs(options) do
        local optionButton = self:CreateButton("Option_" .. option, option, UDim2.new(1, 0, 0, 30), UDim2.new(0, 0, 0, (i-1)*30))
        optionButton.BackgroundColor3 = self.Theme.Secondary
        optionButton.MouseButton1Click:Connect(function()
            dropdown.Selected = option
            button.Text = option
            optionsFrame.Visible = false
            optionsFrame.Size = UDim2.new(0.4, 0, 0, 0)
            
            if callback then
                callback(option)
            end
        end)
        optionButton.Parent = optionsFrame
    end
    
    dropdown.Frame = dropdownFrame
    table.insert(section.Elements, dropdown)
    dropdownFrame.Parent = section.Frame
    
    return dropdown
end

-- Утилиты для создания элементов
function VoidUI:CreateFrame(name, size, position)
    local frame = Instance.new("Frame")
    frame.Name = name
    frame.Size = size
    frame.Position = position
    frame.BackgroundColor3 = self.Theme.Secondary
    frame.BorderSizePixel = 0
    return frame
end

function VoidUI:CreateLabel(name, text, size, position)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Size = size
    label.Position = position
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = self.Theme.Text
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    return label
end

function VoidUI:CreateTextBox(name, size, position)
    local textBox = Instance.new("TextBox")
    textBox.Name = name
    textBox.Size = size
    textBox.Position = position
    textBox.BackgroundColor3 = self.Theme.Secondary
    textBox.TextColor3 = self.Theme.Text
    textBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
    textBox.TextSize = 14
    textBox.Font = Enum.Font.Gotham
    return textBox
end

-- Показать/скрыть интерфейс
function VoidUI:Toggle()
    self.MainFrame.Visible = not self.MainFrame.Visible
end

function VoidUI:Show()
    self.MainFrame.Visible = true
end

function VoidUI:Hide()
    self.MainFrame.Visible = false
end

-- Уничтожение интерфейса
function VoidUI:Destroy()
    if self.ScreenGui then
        self.ScreenGui:Destroy()
    end
end

return VoidUI
