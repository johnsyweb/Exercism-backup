local PopCount = {}

function PopCount.egg_count(number)
  local eggs = 0

  while number > 0 do
      if number % 2 == 1 then
          eggs = eggs + 1
      end

      number = number // 2
  end

  return eggs
end

return PopCount
