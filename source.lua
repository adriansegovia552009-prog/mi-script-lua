local Players = game:GetService("Players")
local Debris = game:GetService("Debris")

-- CONFIGURACIÓN
local MAX_FORCE = 100000
local MIN_FORCE = 1000
local COOLDOWN = 3 -- segundos entre usos

local cooldowns = {}

local function flingPlayer(targetName, force)
	local target = Players:FindFirstChild(targetName)
	if not target or not target.Character then return end

	local root = target.Character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	force = math.clamp(force, MIN_FORCE, MAX_FORCE)

	local bv = Instance.new("BodyVelocity")
	bv.Velocity = Vector3.new(
		math.random(-1, 1),
		1,
		math.random(-1, 1)
	).Unit * force

	bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
	bv.Parent = root

	Debris:AddItem(bv, 0.3)
end

Players.PlayerAdded:Connect(function(player)
	player.Chatted:Connect(function(msg)
		local now = os.time()

		-- cooldown
		if cooldowns[player.UserId] and now - cooldowns[player.UserId] < COOLDOWN then
			return
		end

		local args = string.split(msg, " ")

		-- Comando: !fling jugador fuerza
		if args[1] == "!fling" then
			local targetName = args[2]
			local force = tonumber(args[3]) or 30000

			if targetName then
				flingPlayer(targetName, force)
				cooldowns[player.UserId] = now
			end
		end
	end)
end)
