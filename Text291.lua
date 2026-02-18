local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

-------------------------------------------------
-- ROOT
-------------------------------------------------
local function getRoot()
	local char = player.Character or player.CharacterAdded:Wait()
	return char:WaitForChild("HumanoidRootPart")
end

-------------------------------------------------
-- TELEPORT + ACTIVATE
-------------------------------------------------
local function teleportAndActivate(prompt, part)
	local root = getRoot()
	root.CFrame = part.CFrame + Vector3.new(0,3,0)
	task.wait(0.2)

	pcall(function()
		fireproximityprompt(prompt)
	end)
end

-------------------------------------------------
-- DETECTAR SI ES POPCAN
-------------------------------------------------
local function isPopcan(name)
	return string.match(string.lower(name), "^popcan%d*$") ~= nil
end

-------------------------------------------------
-- LOOP GLOBAL
-------------------------------------------------
while true do
	
	for _, obj in pairs(Workspace:GetDescendants()) do
		
		if obj:IsA("MeshPart") and isPopcan(obj.Name) then
			
			local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
			
			if prompt and prompt.Enabled then
				
				while prompt and prompt.Parent and prompt.Enabled do
					teleportAndActivate(prompt, obj)
					task.wait(0.5)
				end
				
			end
		end
		
	end
	
	task.wait(0.5)
end
