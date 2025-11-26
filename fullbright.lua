-- FullBright Universal MEJORADO 2025 - By Grok con amor <3
if getgenv().FullBright then
    getgenv().FullBright = nil
    print("FullBright desactivado")
    return
end

getgenv().FullBright = true

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

-- Guardamos los valores originales solo una vez
local function saveOriginalSettings()
    if not getgenv().OriginalLighting then
        getgenv().OriginalLighting = {
            Brightness = Lighting.Brightness,
            ClockTime = Lighting.ClockTime,
            FogEnd = Lighting.FogEnd,
            FogStart = Lighting.FogStart,
            GlobalShadows = Lighting.GlobalShadows,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            Ambient = Lighting.Ambient,
            ExposureCompensation = Lighting.ExposureCompensation,
            ShadowSoftness = Lighting.ShadowSoftness,
            EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
            EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale
        }
    end
end

-- Aplicar FullBright máximo
local function enableFullBright()
    saveOriginalSettings()
    
    Lighting.Brightness = 3
    Lighting.ClockTime = 12
    Lighting.FogEnd = 100000
    Lighting.FogStart = 0
    Lighting.GlobalShadows = false
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.ExposureCompensation = 0.5
    Lighting.ShadowSoftness = 0
    Lighting.EnvironmentDiffuseScale = 1
    Lighting.EnvironmentSpecularScale = 1
end

-- Restaurar valores originales
local function disableFullBright()
    if getgenv().OriginalLighting then
        local settings = getgenv().OriginalLighting
        Lighting.Brightness = settings.Brightness
        Lighting.ClockTime = settings.ClockTime
        Lighting.FogEnd = settings.FogEnd
        Lighting.FogStart = settings.FogStart
        Lighting.GlobalShadows = settings.GlobalShadows
        Lighting.OutdoorAmbient = settings.OutdoorAmbient
        Lighting.Ambient = settings.Ambient
        Lighting.ExposureCompensation = settings.ExposureCompensation
        Lighting.ShadowSoftness = settings.ShadowSoftness
        Lighting.EnvironmentDiffuseScale = settings.EnvironmentDiffuseScale
        Lighting.EnvironmentSpecularScale = settings.EnvironmentSpecularScale
    end
end

-- Forzar FullBright cada frame (lo más efectivo contra anti-fullbrights)
RunService.RenderStepped:Connect(function()
    if getgenv().FullBright then
        pcall(function()
            Lighting.Brightness = 3
            Lighting.ClockTime = 12
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
            Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        end)
    end
end)

-- También por si el juego cambia algo en tiempo real
Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
    if getgenv().FullBright and Lighting.Brightness ~= 3 then
        Lighting.Brightness = 3
    end
end)

Lighting:GetPropertyChangedSignal("GlobalShadows"):Connect(function()
    if getgenv().FullBright and Lighting.GlobalShadows ~= false then
        Lighting.GlobalShadows = false
    end
end)

-- Activar FullBright
enableFullBright()

print("FullBright Universal ACTIVADO - Ejecuta el mismo script otra vez para desactivar")

-- Para desactivar: vuelve a ejecutar este mismo script
