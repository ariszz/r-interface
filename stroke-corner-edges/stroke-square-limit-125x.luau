-- r-interface compare --viewport 960x320 --time 0.3 --background 0,0,0
-- Where a Round UIStroke begins to draw past its box, in fine steps, at a device scale of 1.25: reaches of 1.690 to 1.736 GUI px
-- around square frames turned by 11 degrees. Rows: Outer; Outer under a UIScale of 2, the reach on screen the same; Outer
-- under a UIScale of 2, the reach before it the same; Center; Outer around round corners, which have no such limit
return function(Target)
	local Scale = 1.25
	for Row, Kind in { "Plain", "Scaled", "ScaledBefore", "Center", "Round" } do
		for Step = 0, 23 do
			local Reach = 1.69 + Step * 0.002
			local Zoom = if Kind == "Scaled" or Kind == "ScaledBefore" then 2 else 1
			local Holder = Instance.new("Frame")
			Holder.Position = UDim2.fromOffset((24 + Step * 48) / Scale, (24 + (Row - 1) * 64) / Scale)
			Holder.Size = UDim2.fromOffset(24 / Scale, 24 / Scale)
			Holder.BackgroundTransparency = 1
			Holder.Rotation = 11
			Holder.Name = Kind
			if Zoom ~= 1 then
				Holder.Size = UDim2.fromOffset(12 / Scale, 12 / Scale)
				local U = Instance.new("UIScale")
				U.Scale = Zoom
				U.Parent = Holder
			end
			if Kind == "Round" then
				local C = Instance.new("UICorner")
				C.CornerRadius = UDim.new(0, 2)
				C.Parent = Holder
			end
			local S = Instance.new("UIStroke")
			S.Color = Color3.new(1, 1, 1)
			S.Thickness = if Kind == "Scaled" then Reach / 2 elseif Kind == "Center" then Reach * 2 else Reach
			S.BorderStrokePosition = if Kind == "Center" then "Center" else "Outer"
			S.Parent = Holder
			Holder.Parent = Target
		end
	end
end
