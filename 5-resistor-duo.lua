local utils = require("utils")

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

print("Search the colors you want to know the code (must be dash separated): ")
local search = io.read()

local matched_colors = utils.split(search, "-")

local counter = 0
local full_searched_code = ""
for _, value in ipairs(matched_colors) do
  for color, code in pairs(colors) do
    if string.lower(color) == string.lower(value) and counter < 2 then
      counter = counter + 1
      full_searched_code = full_searched_code .. code
    end
  end
end

print("Code: " .. full_searched_code)
