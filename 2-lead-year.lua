print("Introduce a year to know if it is leap or not:")
year = io.read()
if tonumber(year) % 4 == 0 then
  print(year .. " is indeed a leap year :)")
else
  print(year .. " is not a leap year :(")
end
