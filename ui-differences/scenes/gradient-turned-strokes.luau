-- A UIStroke with a white-to-black UIGradient of its own, turned and not, differing in one thing each
-- r-interface compare --viewport 1280x640 --time 0.2 --background 20,20,96
return function(Target)
	local Cases = {
		{}, { Turn = 30 }, { Corner = 20 }, { Turn = 30, Corner = 20 },
		{ Turn = 30, Offset = 0.3 }, { Turn = 30, Corner = 20, Offset = 0.3 }, { Turn = 30, Corner = 20, Offset = -0.3 },
		{ Scale = 0.5 }, { Turn = 30, Scale = 0.5 }, { Turn = 30, Corner = 20, Scale = 0.5 }, { Turn = 30, Corner = 20, Scale = 2 },
		{ Turn = 30, Corner = 20, Angle = 45 }, { Turn = 90, Corner = 20 }, { Turn = 5, Corner = 20 },
		{ Turn = 30, Corner = 20, Position = "Inner" }, { Turn = 30, Corner = 20, Position = "Center" }, { Turn = 30, Join = "Bevel" }, { Turn = 30, Join = "Miter" },
		{ Turn = 30, Corner = 20, Clear = 0.5 }, { Turn = 30, Corner = 20, Fade = true },
	}
	for Index, Case in Cases do
		local Frame = Instance.new("Frame")
		Frame.Name = `C{Index}`
		Frame.Position = UDim2.fromOffset(45 + (Index - 1) % 7 * 178, 45 + (Index - 1) // 7 * 200)
		Frame.Size = UDim2.fromOffset(130, 90)
		Frame.BackgroundColor3 = Color3.fromRGB(60, 60, 160)
		Frame.BorderSizePixel = 0
		Frame.Rotation = Case.Turn or 0
		if Case.Corner then
			local Corner = Instance.new("UICorner")
			Corner.CornerRadius = UDim.new(0, Case.Corner)
			Corner.Parent = Frame
		end
		local Stroke = Instance.new("UIStroke")
		Stroke.Thickness = 12
		Stroke.Color = Color3.new(1, 1, 1)
		Stroke.Transparency = Case.Clear or 0
		if Case.Join then
			Stroke.LineJoinMode = Enum.LineJoinMode[Case.Join]
		end
		if Case.Position then
			Stroke.BorderStrokePosition = Enum.BorderStrokePosition[Case.Position]
		end
		local Gradient = Instance.new("UIGradient")
		Gradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0, 0, 0))
		if Case.Fade then
			Gradient.Transparency = NumberSequence.new(0, 1)
		end
		Gradient.Offset = Vector2.new(Case.Offset or 0, 0)
		Gradient.Scale = Case.Scale or 1
		Gradient.Rotation = Case.Angle or 0
		Gradient.Parent = Stroke
		Stroke.Parent = Frame
		Frame.Parent = Target
	end
end
