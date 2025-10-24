--- @class M
local M = {}

--- Checks if a string starts with a given prefix.
--- @param str string The full string.
--- @param prefix string The prefix to compare.
--- @return boolean True if the string starts with the prefix.
function M.starts_with(str, prefix)
  return string.sub(str, 1, string.len(prefix)) == prefix
end

--- Splits a string using the specified delimiter.
--- @param str string The string to split.
--- @param delimiter? string The delimiter.
--- @return string[] A table containing the parts of the string.
function M.split(str, delimiter)
  local pattern = delimiter and string.format("([^%s]+)", delimiter) or '.'
  local matches = {}
  for match in string.gmatch(str, pattern) do
    table.insert(matches, match)
  end
  return matches
end

--- Converts an array to a string joined by a separator.
--- @param array string[] The array to convert.
--- @param separator string|nil The separator. Defaults to ", ".
--- @return string The resulting string.
function M.array_to_string(array, separator)
  local converted_str = ""
  separator = separator or ', '
  for i, value in ipairs(array) do
    if i < #array then
      converted_str = converted_str .. value .. separator
    else
      converted_str = converted_str .. value
    end
  end
  return converted_str
end

--- Returns a slice of an array.
--- @param array table The original array.
--- @param from number|nil The start index (default = 1).
--- @param to number|nil The end index (default = #array).
--- @return table A sliced copy of the array.
function M.slice_array(array, from, to)
  from = from or 1
  to = to or #array
  local sliced_array = {}
  for i, value in ipairs(array) do
    if i >= tonumber(from) and i <= tonumber(to) then
      table.insert(sliced_array, value)
    end
  end
  return sliced_array
end

--- Returns the string converted to array
--- @param str string the original string
--- @return table A table of the string as array
function M.string_to_array(str)
  local array = {}
  for i = 1, #str do
    table.insert(array, str:sub(i, i))
  end
  return array
end

return M
