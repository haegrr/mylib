---Top-level module docs.
---@class mylib
---@field map fun(self: mylib, xs: table, f: function): table
---@field open fun(path: string): boolean
---@field resolve fun(path: string, opts: table): boolean
---@field VERSION string
---@field util mylib.util
local mylib = {}

---@class mylib
---@field resolve fun(path: string): boolean

---Apply a function to each element.
---@param self mylib
---@param xs table
---@param f function mapping function
---@return table result
function mylib.map(self, xs, f)
  local out = {}
  for i, value in ipairs(xs) do
    out[i] = f(value)
  end
  return out
end

---Open a path.
---@overload fun(path: string, opts: table): boolean
---@param path string
---@return boolean ok
function mylib.open(path)
  return path ~= ""
end

---Resolve a path, optionally with options.
---@overload fun(path: string, opts: table): boolean
---@param path string
---@return boolean ok
function mylib.resolve(path)
  return path ~= ""
end

---@class mylib.util
mylib.util = {}

---Join path parts.
---@param left string
---@param right string
---@return string joined
function mylib.util.join(left, right)
  return left .. "/" .. right
end

---Library version.
---@type string
mylib.VERSION = "1.0.0"

return mylib
