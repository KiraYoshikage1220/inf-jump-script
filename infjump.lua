-- Бесконечный прыжок с помощью клавиши C
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local infiniteJumpEnabled = false
local originalJumpPower = humanoid.JumpPower

-- Функция для переключения бесконечного прыжка
local function toggleInfiniteJump()
    infiniteJumpEnabled = not infiniteJumpEnabled
    
    if infiniteJumpEnabled then
        print("Бесконечный прыжок ВКЛЮЧЕН")
        -- Увеличиваем силу прыжка для лучшего эффекта
        humanoid.JumpPower = originalJumpPower * 1.5
    else
        print("Бесконечный прыжок ВЫКЛЮЧЕН")
        humanoid.JumpPower = originalJumpPower
    end
end

-- Обработчик нажатия клавиши
game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.C and not gameProcessed then
        toggleInfiniteJump()
    end
end)

-- Позволяем прыгать в воздухе когда включено
game:GetService("UserInputService").JumpRequest:Connect(function()
    if infiniteJumpEnabled and character and character.Parent ~= nil then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Обновление персонажа при респавне
player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = character:WaitForChild("Humanoid")
    originalJumpPower = humanoid.JumpPower
end)
