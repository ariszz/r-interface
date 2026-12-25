-- A white-to-black UIGradient on frames that differ in one thing each: Rotation, UICorner, Offset, Scale, UIStroke
-- r-interface compare --viewport 1280x640 --time 0.2 --background 20,20,26
return function(Target)
	local Cases = {
		{}, { Turn = 30 }, { Corner = 20 }, { Turn = 30, Corner = 20 },
		{ Offset = 0.3 }, { Turn = 30, Offset = 0.3 }, { Corner = 20, Offset = 0.3 }, { Turn = 30, Corner = 20, Offset = 0.3 },
		{ Turn = 30, Offset = -0.3 }, { Turn = 30, Corner = 20, Offset = -0.3 }, { Turn = 30, Scale = 2 }, { Turn = 30, Corner = 20, Scale = 2 },
		{ Turn = 30, Corner = 20, Scale = 0.5 }, { Turn = 30, Corner = 20, Offset = 0.3, Stroke = true }, { Turn = 5, Corner = 20, Offset = 0.3 }, { Turn = 90, Corner = 20, Offset = 0.3 },
		{ Turn = 30, Offset = 0.3, Class = "CanvasGroup" }, { Turn = 30, Corner = 20, Offset = 0.3, Class = "CanvasGroup" }, { Turn = 30, Corner = 20, Offset = 0.3, Angle = 45 }, { Turn = 30, Corner = 20, Angle = 45 },
	}
	for Index, Case in Cases do
		local Frame = Instance.new(Case.Class or "Frame")
		Frame.Name = `C{Index}`
		Frame.Position = UDim2.fromOffset(45 + (Index - 1) % 7 * 178, 45 + (Index - 1) // 7 * 200)
		Frame.Size = UDim2.fromOffset(130, 90)
		Frame.BackgroundColor3 = Color3.new(1, 1, 1)
		Frame.BorderSizePixel = 0
		Frame.Rotation = Case.Turn or 0
		if Case.Corner then
			local Corner = Instance.new("UICorner")
			Corner.CornerRadius = UDim.new(0, Case.Corner)
			Corner.Parent = Frame
		end
		if Case.Stroke then
			local Stroke = Instance.new("UIStroke")
			Stroke.Thickness = 6
			Stroke.Parent = Frame
		end
		local Gradient = Instance.new("UIGradient")
		Gradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0, 0, 0))
		Gradient.Offset = Vector2.new(Case.Offset or 0, 0)
		Gradient.Scale = Case.Scale or 1
		Gradient.Rotation = Case.Angle or 0
		Gradient.Parent = Frame
		Frame.Parent = Target
	end
end
