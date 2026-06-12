local TextSizeCalculator = {}

function TextSizeCalculator:CalculateSuitableTextSize(Default, mainObject)
	-- Set max size to default text size
	local Size = Default

	-- Loop through each object
	for _, object in pairs(mainObject:GetDescendants()) do
		local Success, Error, MS = pcall(function()
			if not object["TextSize"] then return end
			local AbsoluteSize = mainObject.Size.X.Scale * workspace.Camera.ViewportSize.X

			object.TextSize = Default * AbsoluteSize / 200
		end)
	end
end

return TextSizeCalculator

