-- Gui Teleport Checkpoint dengan keybind ON/OFF
local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Status = Instance.new("TextLabel") -- untuk menampilkan status ON/OFF

ScreenGui.Parent = player:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.Position = UDim2.new(0.3, 0, 0.3, 0)
Frame.Size = UDim2.new(0, 250, 0, 100)
Frame.Active = true
Frame.Draggable = true

Title.Parent = Frame
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 0.5, 0)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "👑 KING BERLIAN 👑"
Title.TextColor3 = Color3.fromRGB(0, 0, 255)
Title.TextStrokeTransparency = 0
Title.TextScaled = true

Status.Parent = Frame
Status.BackgroundTransparency = 1
Status.Position = UDim2.new(0, 0, 0.5, 0)
Status.Size = UDim2.new(1, 0, 0.5, 0)
Status.Font = Enum.Font.SourceSansBold
Status.TextColor3 = Color3.fromRGB(0, 255, 255)
Status.TextScaled = true
Status.Text = "OFF"

-- fungsi ambil posisi checkpoint yang aman
local function getCheckpointPos(checkpoint)
	if checkpoint:IsA("Model") then
		if checkpoint.PrimaryPart then
			return checkpoint.PrimaryPart.Position + Vector3.new(0, 5, 0)
		else
			local part = checkpoint:FindFirstChildWhichIsA("BasePart")
			if part then
				return part.Position + Vector3.new(0, 5, 0)
			end
		end
	elseif checkpoint:IsA("BasePart") then
		return checkpoint.Position + Vector3.new(0, 5, 0)
	end
	return nil
end

-- ambil semua checkpoint dan urutkan
local checkpoints = workspace:WaitForChild("Checkpoints"):GetChildren()
table.sort(checkpoints, function(a, b) return tonumber(a.Name) < tonumber(b.Name) end)

local enabled = false

-- toggle dengan tombol E
UIS.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.E then
		enabled = not enabled
		Status.Text = enabled and "ON" or "OFF"
		if enabled then
			spawn(function()
				for _, checkpoint in ipairs(checkpoints) do
					if not enabled then break end
					local character = player.Character or player.CharacterAdded:Wait()
					local hrp = character:WaitForChild("HumanoidRootPart")

					local pos = getCheckpointPos(checkpoint)
					if pos then
						hrp.CFrame = CFrame.new(pos)
					end
					wait(2) -- delay antar checkpoint
				end
			end)
		end
	end
end)
