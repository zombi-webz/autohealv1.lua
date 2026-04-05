local player = game.Players.LocalPlayer

local HEAL_THRESHOLD = 81
local TARGET_HEALTH = 100
local CHECK_DELAY = 0.2

local function setupCharacter(character)
    local humanoid = character:WaitForChild("Humanoid")

    while character.Parent and humanoid.Health > 0 do
        if humanoid.Health < HEAL_THRESHOLD then
            humanoid.Health = math.min(TARGET_HEALTH, humanoid.MaxHealth)
        end
        task.wait(CHECK_DELAY)
    end
end

if player.Character then
    setupCharacter(player.Character)
end

player.CharacterAdded:Connect(setupCharacter)
