-- SCRIPT LOADER PARA ROBLOX AIMLOCK ESP - VERSÃO OTIMIZADA (RÁPIDA)
-- Aimlock ultra-responsivo com suavização ajustável

local function LoadAimlockESP()
    -- Serviços do Roblox
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local CoreGui = game:GetService("CoreGui")

    -- Variáveis do Jogador e Ambiente
    local LocalPlayer = Players.LocalPlayer
    local Camera = workspace.CurrentCamera
    local Mouse = LocalPlayer:GetMouse()

    -- Configurações e Estados do Script
    local AimlockEnabled = false
    local ESPEnabled = false
    local IsShooting = false
    local TargetPlayer = nil
    local TargetPartName = "Head"

    -- Configuração do FOV Dinâmico
    local FOVRadius = 150 
    local MaxFOV = 500
    local MinFOV = 50
    local Smoothing = 0.8  -- AUMENTADO PARA MAIS RESPONSIVIDADE

    -- Tabela para rastrear e limpar os Highlights do ESP
    local ActiveHighlights = {}

    ----------------------------------------------------------------
    -- Criação do Círculo Visual do FOV (Desenho em Tela)
    ----------------------------------------------------------------
    local FOVCircle = Drawing.new("Circle")
    FOVCircle.Visible = false
    FOVCircle.Color = Color3.fromRGB(255, 255, 255)
    FOVCircle.Thickness = 1.5
    FOVCircle.NumSides = 64
    FOVCircle.Radius = FOVRadius
    FOVCircle.Filled = false
    FOVCircle.Transparency = 0.5

    ----------------------------------------------------------------
    -- SISTEMA DE ESP (HIGHLIGHTS NATIVOS)
    ----------------------------------------------------------------

    local function ClearESP()
        for char, hl in pairs(ActiveHighlights) do
            if hl then hl:Destroy() end
        end
        table.clear(ActiveHighlights)
    end

    local function ApplyHighlight(character)
        if not ESPEnabled then return end
        if character:FindFirstChild("ESPHighlight") then return end
        
        local Highlight = Instance.new("Highlight")
        Highlight.Name = "ESPHighlight"
        Highlight.FillColor = Color3.fromRGB(255, 0, 85)
        Highlight.FillTransparency = 0.5
        Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        Highlight.OutlineTransparency = 0
        Highlight.Adornee = character
        Highlight.Parent = character
        
        ActiveHighlights[character] = Highlight
    end

    local function MonitorPlayerESP(player)
        if player == LocalPlayer then return end
        
        player.CharacterAdded:Connect(function(char)
            if ESPEnabled then
                task.wait(0.1)
                ApplyHighlight(char)
            end
        end)
        
        if player.Character then
            ApplyHighlight(player.Character)
        end
    end

    for _, p in ipairs(Players:GetPlayers()) do MonitorPlayerESP(p) end
    Players.PlayerAdded:Connect(MonitorPlayerESP)

    local function ToggleESP(state)
        ESPEnabled = state
        if ESPEnabled then
            for _, p in ipairs(Players:GetPlayers()) do
                if p.Character then ApplyHighlight(p.Character) end
            end
        else
            ClearESP()
        end
    end

    ----------------------------------------------------------------
    -- CRIAÇÃO DA INTERFACE GRÁFICA (UI)
    ----------------------------------------------------------------

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "CustomGameMenuUI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui", 5) or CoreGui

    -- Botão Flutuante "M"
    local MenuToggleButton = Instance.new("TextButton")
    MenuToggleButton.Name = "MenuToggleButton"
    MenuToggleButton.Size = UDim2.new(0, 50, 0, 50)
    MenuToggleButton.Position = UDim2.new(0.05, 0, 0.15, 0)
    MenuToggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    MenuToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    MenuToggleButton.Font = Enum.Font.SourceSansBold
    MenuToggleButton.TextSize = 22
    MenuToggleButton.Text = "M"
    MenuToggleButton.BorderSizePixel = 0
    MenuToggleButton.Parent = ScreenGui

    local MenuToggleCorner = Instance.new("UICorner")
    MenuToggleCorner.CornerRadius = UDim.new(0, 12)
    MenuToggleCorner.Parent = MenuToggleButton

    -- Painel Principal
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 380, 0, 360)
    MainFrame.Position = UDim2.new(0.35, 0, 0.3, 0)
    MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    MainFrame.BorderSizePixel = 0
    MainFrame.Visible = false
    MainFrame.Parent = ScreenGui

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = MainFrame

    -- Barra Superior
    local TopBar = Instance.new("Frame")
    TopBar.Name = "TopBar"
    TopBar.Size = UDim2.new(1, 0, 0, 40)
    TopBar.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
    TopBar.BorderSizePixel = 0
    TopBar.Parent = MainFrame

    local TopBarCorner = Instance.new("UICorner")
    TopBarCorner.CornerRadius = UDim.new(0, 10)
    TopBarCorner.Parent = TopBar

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Size = UDim2.new(1, -20, 1, 0)
    TitleLabel.Position = UDim2.new(0, 15, 0, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = "PAINEL DE FUNÇÕES"
    TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.Font = Enum.Font.SourceSansBold
    TitleLabel.TextSize = 16
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = TopBar

    -- Barra Lateral de Abas
    local TabBar = Instance.new("Frame")
    TabBar.Name = "TabBar"
    TabBar.Size = UDim2.new(0, 100, 1, -40)
    TabBar.Position = UDim2.new(0, 0, 0, 40)
    TabBar.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    TabBar.BorderSizePixel = 0
    TabBar.Parent = MainFrame

    local AimTabButton = Instance.new("TextButton")
    AimTabButton.Size = UDim2.new(1, 0, 0, 45)
    AimTabButton.BackgroundTransparency = 1
    AimTabButton.Text = "MIRA"
    AimTabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    AimTabButton.Font = Enum.Font.SourceSansBold
    AimTabButton.TextSize = 14
    AimTabButton.Parent = TabBar

    local VisualsTabButton = Instance.new("TextButton")
    VisualsTabButton.Size = UDim2.new(1, 0, 0, 45)
    VisualsTabButton.Position = UDim2.new(0, 0, 0, 45)
    VisualsTabButton.BackgroundTransparency = 1
    VisualsTabButton.Text = "VISUAIS"
    VisualsTabButton.TextColor3 = Color3.fromRGB(150, 150, 160)
    VisualsTabButton.Font = Enum.Font.SourceSansBold
    VisualsTabButton.TextSize = 14
    VisualsTabButton.Parent = TabBar

    -- Área de Conteúdo
    local ContentArea = Instance.new("Frame")
    ContentArea.Name = "ContentArea"
    ContentArea.Size = UDim2.new(1, -100, 1, -40)
    ContentArea.Position = UDim2.new(0, 100, 0, 40)
    ContentArea.BackgroundTransparency = 1
    ContentArea.Parent = MainFrame

    local AimPage = Instance.new("Frame")
    AimPage.Size = UDim2.new(1, 0, 1, 0)
    AimPage.BackgroundTransparency = 1
    AimPage.Visible = true
    AimPage.Parent = ContentArea

    local VisualsPage = Instance.new("Frame")
    VisualsPage.Size = UDim2.new(1, 0, 1, 0)
    VisualsPage.BackgroundTransparency = 1
    VisualsPage.Visible = false
    VisualsPage.Parent = ContentArea

    ----------------------------------------------------------------
    -- ELEMENTOS DE CONFIGURAÇÃO DA INTERFACE
    ----------------------------------------------------------------

    local AimlockToggle = Instance.new("TextButton")
    AimlockToggle.Size = UDim2.new(0, 240, 0, 40)
    AimlockToggle.Position = UDim2.new(0, 20, 0, 15)
    AimlockToggle.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
    AimlockToggle.Text = "Aimlock: DESATIVADO"
    AimlockToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    AimlockToggle.Font = Enum.Font.SourceSansBold
    AimlockToggle.TextSize = 14
    AimlockToggle.Parent = AimPage

    local AimlockCorner = Instance.new("UICorner")
    AimlockCorner.CornerRadius = UDim.new(0, 6)
    AimlockCorner.Parent = AimlockToggle

    local SliderLabel = Instance.new("TextLabel")
    SliderLabel.Size = UDim2.new(0, 240, 0, 20)
    SliderLabel.Position = UDim2.new(0, 20, 0, 65)
    SliderLabel.BackgroundTransparency = 1
    SliderLabel.Text = "Raio do FOV: " .. FOVRadius .. "px"
    SliderLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    SliderLabel.Font = Enum.Font.SourceSans
    SliderLabel.TextSize = 14
    SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
    SliderLabel.Parent = AimPage

    local SliderTrack = Instance.new("Frame")
    SliderTrack.Name = "SliderTrack"
    SliderTrack.Size = UDim2.new(0, 240, 0, 6)
    SliderTrack.Position = UDim2.new(0, 20, 0, 95)
    SliderTrack.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    SliderTrack.BorderSizePixel = 0
    SliderTrack.Parent = AimPage

    local SliderTrackCorner = Instance.new("UICorner")
    SliderTrackCorner.CornerRadius = UDim.new(0, 3)
    SliderTrackCorner.Parent = SliderTrack

    local SliderButton = Instance.new("TextButton")
    SliderButton.Name = "SliderButton"
    SliderButton.Size = UDim2.new(0, 16, 0, 16)
    SliderButton.Position = UDim2.new((FOVRadius - MinFOV) / (MaxFOV - MinFOV), -8, 0.5, -8)
    SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SliderButton.Text = ""
    SliderButton.BorderSizePixel = 0
    SliderButton.Parent = SliderTrack

    local SliderBtnCorner = Instance.new("UICorner")
    SliderBtnCorner.CornerRadius = UDim.new(1, 0)
    SliderBtnCorner.Parent = SliderButton

    local AimModeButton = Instance.new("TextButton")
    AimModeButton.Name = "AimModeButton"
    AimModeButton.Size = UDim2.new(0, 240, 0, 40)
    AimModeButton.Position = UDim2.new(0, 20, 0, 120)
    AimModeButton.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    AimModeButton.Text = "Alvo: CABEÇA (RÁPIDO)"
    AimModeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    AimModeButton.Font = Enum.Font.SourceSansBold
    AimModeButton.TextSize = 14
    AimModeButton.Parent = AimPage

    local AimModeCorner = Instance.new("UICorner")
    AimModeCorner.CornerRadius = UDim.new(0, 6)
    AimModeCorner.Parent = AimModeButton

    local SmoothLabel = Instance.new("TextLabel")
    SmoothLabel.Size = UDim2.new(0, 240, 0, 20)
    SmoothLabel.Position = UDim2.new(0, 20, 0, 175)
    SmoothLabel.BackgroundTransparency = 1
    SmoothLabel.Text = "Velocidade de Aim: 80%"
    SmoothLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    SmoothLabel.Font = Enum.Font.SourceSans
    SmoothLabel.TextSize = 14
    SmoothLabel.TextXAlignment = Enum.TextXAlignment.Left
    SmoothLabel.Parent = AimPage

    local SmoothTrack = Instance.new("Frame")
    SmoothTrack.Name = "SmoothTrack"
    SmoothTrack.Size = UDim2.new(0, 240, 0, 6)
    SmoothTrack.Position = UDim2.new(0, 20, 0, 205)
    SmoothTrack.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    SmoothTrack.BorderSizePixel = 0
    SmoothTrack.Parent = AimPage

    local SmoothTrackCorner = Instance.new("UICorner")
    SmoothTrackCorner.CornerRadius = UDim.new(0, 3)
    SmoothTrackCorner.Parent = SmoothTrack

    local SmoothButton = Instance.new("TextButton")
    SmoothButton.Name = "SmoothButton"
    SmoothButton.Size = UDim2.new(0, 16, 0, 16)
    SmoothButton.Position = UDim2.new(Smoothing, -8, 0.5, -8)
    SmoothButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SmoothButton.Text = ""
    SmoothButton.BorderSizePixel = 0
    SmoothButton.Parent = SmoothTrack

    local SmoothBtnCorner = Instance.new("UICorner")
    SmoothBtnCorner.CornerRadius = UDim.new(1, 0)
    SmoothBtnCorner.Parent = SmoothButton

    local LockSpeedLabel = Instance.new("TextLabel")
    LockSpeedLabel.Size = UDim2.new(0, 240, 0, 15)
    LockSpeedLabel.Position = UDim2.new(0, 20, 0, 235)
    LockSpeedLabel.BackgroundTransparency = 1
    LockSpeedLabel.Text = "🔴 AIMLOCK: NÃO TRAVA"
    LockSpeedLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    LockSpeedLabel.Font = Enum.Font.SourceSans
    LockSpeedLabel.TextSize = 12
    LockSpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
    LockSpeedLabel.Parent = AimPage

    local ESPToggle = Instance.new("TextButton")
    ESPToggle.Size = UDim2.new(0, 240, 0, 45)
    ESPToggle.Position = UDim2.new(0, 20, 0, 20)
    ESPToggle.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
    ESPToggle.Text = "ESP: DESATIVADO"
    ESPToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    ESPToggle.Font = Enum.Font.SourceSansBold
    ESPToggle.TextSize = 15
    ESPToggle.Parent = VisualsPage

    local ESPCorner = Instance.new("UICorner")
    ESPCorner.CornerRadius = UDim.new(0, 6)
    ESPCorner.Parent = ESPToggle

    ----------------------------------------------------------------
    -- INTERAÇÃO DOS SLIDERS INDEPENDENTES
    ----------------------------------------------------------------
    local SliderDragging = false
    local SmoothDragging = false

    SliderButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            SliderDragging = true
        end
    end)

    SmoothButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            SmoothDragging = true
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            SliderDragging = false
            SmoothDragging = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if SliderDragging then
                local MousePos = input.Position.X
                local TrackPos = SliderTrack.AbsolutePosition.X
                local TrackWidth = SliderTrack.AbsoluteSize.X
                local Percentage = math.clamp((MousePos - TrackPos) / TrackWidth, 0, 1)
                
                SliderButton.Position = UDim2.new(Percentage, -8, 0.5, -8)
                FOVRadius = math.round(MinFOV + (Percentage * (MaxFOV - MinFOV)))
                SliderLabel.Text = "Raio do FOV: " .. FOVRadius .. "px"
                FOVCircle.Radius = FOVRadius
            elseif SmoothDragging then
                local MousePos = input.Position.X
                local TrackPos = SmoothTrack.AbsolutePosition.X
                local TrackWidth = SmoothTrack.AbsoluteSize.X
                local Percentage = math.clamp((MousePos - TrackPos) / TrackWidth, 0, 1)
                
                SmoothButton.Position = UDim2.new(Percentage, -8, 0.5, -8)
                Smoothing = math.clamp(Percentage, 0.3, 1.0)  -- MÍNIMO 0.3 PARA MAIS VELOCIDADE
                SmoothLabel.Text = "Velocidade de Aim: " .. math.round(Percentage * 100) .. "%"
            end
        end
    end)

    ----------------------------------------------------------------
    -- INTERRUPTORES DO PAINEL GRÁFICO
    ----------------------------------------------------------------

    AimModeButton.MouseButton1Click:Connect(function()
        if TargetPartName == "Head" then
            TargetPartName = "HumanoidRootPart"
            AimModeButton.Text = "Alvo: PEITO (INSTANTÂNEO)"
            SmoothLabel.Visible = false
            SmoothTrack.Visible = false
        else
            TargetPartName = "Head"
            AimModeButton.Text = "Alvo: CABEÇA (RÁPIDO)"
            SmoothLabel.Visible = true
            SmoothTrack.Visible = true
        end
    end)

    AimTabButton.MouseButton1Click:Connect(function()
        AimPage.Visible = true
        VisualsPage.Visible = false
        AimTabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        VisualsTabButton.TextColor3 = Color3.fromRGB(150, 150, 160)
    end)

    VisualsTabButton.MouseButton1Click:Connect(function()
        AimPage.Visible = false
        VisualsPage.Visible = true
        AimTabButton.TextColor3 = Color3.fromRGB(150, 150, 160)
        VisualsTabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)

    MenuToggleButton.MouseButton1Click:Connect(function()
        MainFrame.Visible = not MainFrame.Visible
    end)

    local Dragging, DragInput, DragStart, StartPosition
    local function UpdateInput(input)
        local Delta = input.Position - DragStart
        MainFrame.Position = UDim2.new(StartPosition.X.Scale, StartPosition.X.Offset + Delta.X, StartPosition.Y.Scale, StartPosition.Y.Offset + Delta.Y)
    end

    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            Dragging = true
            DragStart = input.Position
            StartPosition = MainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then Dragging = false end
            end)
        end
    end)

    TopBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            DragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == DragInput and Dragging then UpdateInput(input) end
    end)

    AimlockToggle.MouseButton1Click:Connect(function()
        AimlockEnabled = not AimlockEnabled
        if AimlockEnabled then
            AimlockToggle.Text = "Aimlock: ATIVADO"
            AimlockToggle.BackgroundColor3 = Color3.fromRGB(40, 180, 40)
            FOVCircle.Visible = true
            LockSpeedLabel.Text = "🟢 AIMLOCK: TRAVANDO"
            LockSpeedLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
        else
            TargetPlayer = nil
            AimlockToggle.Text = "Aimlock: DESATIVADO"
            AimlockToggle.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
            FOVCircle.Visible = false
            LockSpeedLabel.Text = "🔴 AIMLOCK: NÃO TRAVA"
            LockSpeedLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        end
    end)

    ESPToggle.MouseButton1Click:Connect(function()
        local NewState = not ESPEnabled
        ToggleESP(NewState)
        if ESPEnabled then
            ESPToggle.Text = "ESP: ATIVADO"
            ESPToggle.BackgroundColor3 = Color3.fromRGB(40, 180, 40)
        else
            ESPToggle.Text = "ESP: DESATIVADO"
            ESPToggle.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        end
    end)

    ----------------------------------------------------------------
    -- SISTEMA DE FILTRAGEM, VISIBILIDADE E VALIDAÇÃO DE ALVO
    ----------------------------------------------------------------

    local function IsPlayerVisible(targetCharacter, targetPart)
        if not LocalPlayer.Character then return false end
        local Origin = Camera.CFrame.Position
        local Destination = targetPart.Position
        local Direction = Destination - Origin
        
        local RaycastParamsEx = RaycastParams.new()
        RaycastParamsEx.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
        RaycastParamsEx.FilterType = Enum.RaycastFilterType.Exclude
        RaycastParamsEx.IgnoreWater = true
        
        local RaycastResult = workspace:Raycast(Origin, Direction, RaycastParamsEx)
        if not RaycastResult then return true end
        if RaycastResult.Instance:IsDescendantOf(targetCharacter) then return true end
        
        return false
    end

    local function IsValidTarget(player)
        if player and player ~= LocalPlayer and player.Character then
            local Character = player.Character
            local TargetPart = Character:FindFirstChild(TargetPartName)
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            
            if TargetPart and Humanoid and Humanoid.Health > 0 then
                local ScreenPos, OnScreen = Camera:WorldToViewportPoint(TargetPart.Position)
                if OnScreen and IsPlayerVisible(Character, TargetPart) then
                    local CameraMousePos = UserInputService:GetMouseLocation()
                    local Distance = (Vector2.new(ScreenPos.X, ScreenPos.Y) - CameraMousePos).Magnitude
                    if Distance <= FOVRadius then
                        return true
                    end
                end
            end
        end
        return false
    end

    local function GetClosestPlayerInFOV()
        local ClosestPlayer = nil
        local ShortestDistance = math.huge
        local CameraMousePos = UserInputService:GetMouseLocation()

        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local Character = player.Character
                local TargetPart = Character:FindFirstChild(TargetPartName)
                local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                
                if TargetPart and Humanoid and Humanoid.Health > 0 then
                    local ScreenPos, OnScreen = Camera:WorldToViewportPoint(TargetPart.Position)
                    if OnScreen then
                        if IsPlayerVisible(Character, TargetPart) then
                            local Distance = (Vector2.new(ScreenPos.X, ScreenPos.Y) - CameraMousePos).Magnitude
                            if Distance < ShortestDistance and Distance <= FOVRadius then
                                ShortestDistance = Distance
                                ClosestPlayer = player
                            end
                        end
                    end
                end
            end
        end
        return ClosestPlayer
    end

    ----------------------------------------------------------------
    -- ENTRADAS DE TIRO (SÓ ATIVA QUANDO ESTIVER ATIRANDO)
    ----------------------------------------------------------------

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            IsShooting = true
            if AimlockEnabled then
                TargetPlayer = GetClosestPlayerInFOV()
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            IsShooting = false
            TargetPlayer = nil 
        end
    end)

    ----------------------------------------------------------------
    -- SISTEMA DE AIMLOCK ULTRA-RÁPIDO (VERSÃO OTIMIZADA)
    ----------------------------------------------------------------
    RunService.RenderStepped:Connect(function()
        if FOVCircle.Visible then
            FOVCircle.Position = UserInputService:GetMouseLocation()
        end

        if AimlockEnabled and IsShooting then
            if not IsValidTarget(TargetPlayer) then
                TargetPlayer = GetClosestPlayerInFOV()
            end

            if TargetPlayer and TargetPlayer.Character then
                local TargetPart = TargetPlayer.Character:FindFirstChild(TargetPartName)
                if TargetPart then
                    local TargetPosition = TargetPart.Position
                    local CurrentCFrame = Camera.CFrame
                    local CameraPosition = CurrentCFrame.Position
                    
                    -- Calcula a direção para o alvo
                    local DirectionToTarget = (TargetPosition - CameraPosition).Unit
                    local CurrentDirection = CurrentCFrame.LookVector
                    
                    -- OTIMIZAÇÃO: Velocidade de movimento adaptativa
                    local MovementFactor = Smoothing
                    
                    if TargetPartName == "Head" then
                        -- Modo CABEÇA: Rápido com interpolação
                        -- Quanto maior o Smoothing, mais rápido gruda (0.3 a 1.0)
                        local NewDirection = (CurrentDirection:Lerp(DirectionToTarget, MovementFactor)).Unit
                        Camera.CFrame = CFrame.new(CameraPosition, CameraPosition + NewDirection)
                    else
                        -- Modo PEITO: Instantâneo, trava o alvo imediatamente
                        Camera.CFrame = CFrame.new(CameraPosition, TargetPosition)
                    end
                end
            end
        end
    end)

    print("✅ Script Aimlock ESP Carregado com Sucesso!")
    print("🎯 Aimlock Ultra-Rápido ativado!")
    print("💡 Dica: Aumentar 'Velocidade de Aim' para mais responsividade")
end

-- Executa o loader
LoadAimlockESP()
