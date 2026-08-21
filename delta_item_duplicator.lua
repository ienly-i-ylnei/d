-- ============================================
-- Delta Executor | Дублирование предмета в руке
-- ============================================
-- Как использовать:
-- 1. Возьми нужный предмет в руки (экипируй его)
-- 2. Запусти этот скрипт через Delta Executor
-- 3. В инвентаре появится точная копия предмета
-- 4. Оригинал останется в руке
-- ============================================

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Ждём персонажа
local character = player.Character or player.CharacterAdded:Wait()
if not character then
    player.CharacterAdded:Wait()
    character = player.Character
end

local backpack = player:WaitForChild("Backpack")

-- Ищем Tool, который игрок держит в руке
local toolInHand = character:FindFirstChildOfClass("Tool")

if toolInHand then
    -- Клонируем предмет
    local clonedTool = toolInHand:Clone()

    -- Помещаем копию в инвентарь
    clonedTool.Parent = backpack

    -- Уведомление в консоль
    print("[Delta] Предмет '" .. toolInHand.Name .. "' успешно продублирован!")
    print("[Delta] Копия помещена в инвентарь. Оригинал остался в руке.")
else
    warn("[Delta] Ошибка: в руках нет предмета (Tool).")
    warn("[Delta] Возьми предмет в руки и запусти скрипт снова.")
end
