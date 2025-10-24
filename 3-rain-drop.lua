print("Introduce a number to get some rain drops:")
number = tonumber(io.read())

rain_drops_mapping = {
  [3] = "Pling",
  [5] = "Plang",
  [7] = "Plong",
  [9] = "Plung"
}

rain_drops = ""

for key, value in pairs(rain_drops_mapping) do
  if number % tonumber(key) == 0 then
    rain_drops = rain_drops .. value
  end
end

print(rain_drops)

