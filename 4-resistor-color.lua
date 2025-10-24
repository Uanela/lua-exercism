local colors = {
    black = 0,
    brown = 1,
    red = 2,
    orange = 3,
    yellow = 4,
    green = 5,
    blue = 6,
    violet = 7,
    grey = 8,
    white = 9
}

print("Search the color you want to know the code (Mnemonic search supported): ")
local search = io.read()

local function starts_with(self, prefix)
    return string.sub(self, 1, string.len(prefix)) == prefix
end

local matched_colors = {}

local index = 0
for key, value in pairs(colors) do
    if starts_with(string.lower(key), string.lower(search)) then
        matched_colors[index] = { [key] = value }
        index = index + 1
    end
end

for i, table in pairs(matched_colors) do
    for key, value in pairs(table) do
        print(i .. ". " .. key .. " - " .. value)
    end
end
