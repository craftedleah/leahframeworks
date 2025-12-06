local FinisherFramework = {}

--[[
 	  @param player1Character Model: The first character involved in the finisher.
    @param player2Character Model: The second character involved in the finisher.
    @param animationId1 string|number: The asset ID of the animation for player1Character.
    @param animationId2 string|number: The asset ID of the animation for player2Character.
]]
function FinisherFramework.PlayFinisher(player1Character, player2Character, animationId1, animationId2, duration)
    if not player1Character or not player1Character:IsA("Model") then
        warn("FinisherFramework: player1Character is nil or not a model")
        return
    end
    local hrp1 = player1Character:FindFirstChild("HumanoidRootPart")
    local humanoid1 = player1Character:FindFirstChildOfClass("Humanoid")
    local animator1 = humanoid1 and humanoid1:FindFirstChildOfClass("Animator")

    if not hrp1 then warn("FinisherFramework: HumanoidRootPart not found in player1Character:", player1Character.Name); return end
    if not humanoid1 then warn("FinisherFramework: Humanoid not found in player1Character:", player1Character.Name); return end
    if not animator1 then warn("FinisherFramework: Animator not found in player1Character:", player1Character.Name); return end

    if not player2Character or not player2Character:IsA("Model") then
        warn("FinisherFramework: player2Character is nil or not a model")
        return
    end
    local hrp2 = player2Character:FindFirstChild("HumanoidRootPart")
    local humanoid2 = player2Character:FindFirstChildOfClass("Humanoid")
    local animator2 = humanoid2 and humanoid2:FindFirstChildOfClass("Animator")

    if not hrp2 then warn("FinisherFramework: HumanoidRootPart not found in player2Character:", player2Character.Name); return end
    if not humanoid2 then warn("FinisherFramework: Humanoid not found in player2Character:", player2Character.Name); return end
    if not animator2 then warn("FinisherFramework: Animator not found in player2Character:", player2Character.Name); return end

    local currentP2ModelPivotCFrame = player2Character:GetPivot()
    local hrp2CFrameRelativeToP2Pivot = currentP2ModelPivotCFrame:ToObjectSpace(hrp2.CFrame)

    local desiredHrp2WorldCFrame = hrp1.CFrame


    local targetP2ModelPivotCFrame = desiredHrp2WorldCFrame * hrp2CFrameRelativeToP2Pivot:Inverse()

    player2Character:PivotTo(targetP2ModelPivotCFrame)

	hrp1.CanCollide = false
	hrp2.CanCollide = false

    hrp1.Anchored = true
    hrp2.Anchored = true

    humanoid1.AutoRotate = false
    humanoid2.AutoRotate = false

    local motor6D = Instance.new("Motor6D")
    motor6D.Name = "FinisherMotor" 
    motor6D.Part0 = hrp1
    motor6D.Part1 = hrp2
    motor6D.Parent = hrp1 

    local animInstance1 = Instance.new("Animation")
    animInstance1.AnimationId = "rbxassetid://" .. tostring(animationId1)
    animInstance1.Parent = animator1 

    local animationTrack1 = animator1:LoadAnimation(animInstance1)
    animationTrack1:Play()

    local animInstance2 = Instance.new("Animation")
    animInstance2.AnimationId = "rbxassetid://" .. tostring(animationId2)
    animInstance2.Parent = animator2 

    local animationTrack2 = animator2:LoadAnimation(animInstance2)
    animationTrack2:Play()
	if duration then
		task.wait(duration)
		animationTrack1:Stop()
		animationTrack2:Stop()
	end
	-- THIS DOESNT HANDLE UNANCHORING, REENABLING AUTOROTATE, AND COLLISION, YOU NEED TO DO IT YOURSELF
end

return FinisherFramework

