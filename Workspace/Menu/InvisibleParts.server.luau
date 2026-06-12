local MenuFolder = script.Parent

for i,part in pairs(MenuFolder:GetDescendants()) do
	if part:IsA("BasePart") then
		if part.Transparency == 0.5 then
			part.Transparency = 1
		end
	end
end