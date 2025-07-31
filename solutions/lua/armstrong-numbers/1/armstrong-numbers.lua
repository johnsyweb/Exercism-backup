local ArmstrongNumbers = {}

function ArmstrongNumbers.is_armstrong_number(number)
  local digits = tostring(number)
  local sum = 0
  for d = 1, #digits do
    sum = sum + tonumber(string.sub(digits, d, d)) ^ #digits
  end
  return sum == number
end

return ArmstrongNumbers
