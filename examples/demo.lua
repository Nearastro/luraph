-- Demo program for the Luraph v14.7 replica.
local function fib(n)
  if n < 2 then return n end
  return fib(n - 1) + fib(n - 2)
end

local t = {}
for i = 1, 10 do t[i] = fib(i) end
print("fib:", table.concat(t, ","))

local mt = { __add = function(a, b) return a.v + b.v end }
local a = setmetatable({ v = 20 }, mt)
local b = setmetatable({ v = 22 }, mt)
print("meta add:", a + b)

local words = {}
for w in ("the quick brown fox jumps over the lazy dog"):gmatch("%a+") do
  words[#words + 1] = w:upper()
end
print("words:", #words, table.concat(words, " "))

local co = coroutine.create(function(x)
  local y = coroutine.yield(x * 2)
  return y + 1
end)
print("co:", select(2, coroutine.resume(co, 21)))
print("co:", select(2, coroutine.resume(co, 41)))

print(("float: %.17g"):format(0.1 + 0.2))
print(("string: %s"):format(string.rep("Luraph!", 3)))
