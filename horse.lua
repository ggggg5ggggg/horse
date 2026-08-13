local replicatedStorage = game:GetService("ReplicatedStorage")
local callFunction = replicatedStorage:WaitForChild("CallFunction")
local mountEvent = replicatedStorage:WaitForChild("MountEvent")

local button = script.Parent
local myHorse = nil
local isMounted = false

-- Функция, которая срабатывает при нажатии на кнопку на экране
button.MouseButton1Click:Connect(function()
	if not myHorse then
		-- Если лошади нет — призываем её
		myHorse = callFunction:InvokeServer()
		button.Text = "Сесть на лошадь"
	elseif not isMounted then
		-- Если лошадь есть, но мы не верхом — садимся
		mountEvent:FireServer(myHorse, false)
		isMounted = true
		button.Text = "Слезть"
	else
		-- Если мы верхом — слезаем
		mountEvent:FireServer(myHorse, true)
		isMounted = false
		button.Text = "Вызвать лошадь"
	end
end)
