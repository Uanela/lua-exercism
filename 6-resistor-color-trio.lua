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

local function convert_to_ohms(val)
  local codes = utils.split(val)
  local main_code = codes[1] .. codes[2]
  local third_code = codes[3]
  local zeros_to_concatenate = ''

  for _ = 1, tonumber(third_code) do
    zeros_to_concatenate = zeros_to_concatenate .. 0
  end
  return main_code .. zeros_to_concatenate
end


local function get_code_labeled_in_ohms(code)
  local code_in_ohms = convert_to_ohms(code)
  local main_code = code_in_ohms:sub(1, 2)
  local zeros = code_in_ohms:sub(3, #code_in_ohms)

  local val_to_concatenate = ''
  if #zeros == 1 then
    val_to_concatenate = ' ohms'
  elseif #zeros < 3 then
    val_to_concatenate = zeros .. ' ohms'
  elseif #zeros % 9 < 3 then
    val_to_concatenate = zeros:sub(10, #zeros) .. ' gigaohms'
  elseif #zeros % 6 < 3 then
    val_to_concatenate = zeros:sub(7, #zeros) .. ' megaohms'
  elseif #zeros % 3 < 3 then
    val_to_concatenate = zeros:sub(4, #zeros) .. ' kiloohms'
  end

  return main_code .. val_to_concatenate
end

print("Search the for the 3 colors you want to know the code (must be dash separated). See available colors: ")
for color, _ in pairs(colors) do
  print("- " .. color)
end

local search = io.read()
local matched_colors = utils.split(search, "-")

if #matched_colors < 3 or #matched_colors > 3 then
  return print("\nYou must only input 3 colors dash separated, but you have put " .. #matched_colors .. ".")
end

local counter = 0
local full_searched_code = ""
for _, matched_color in ipairs(matched_colors) do
  if colors[matched_color] == nil then
    return print(matched_color .. " is not a valid color, please use one of: " .. utils.array_to_string(colors))
  end

  for color, code in pairs(colors) do
    if string.lower(color) == string.lower(matched_color) and counter < 3 then
      counter = counter + 1
      full_searched_code = full_searched_code .. code
    end
  end
end

print('Code: ' .. get_code_labeled_in_ohms(full_searched_code))
