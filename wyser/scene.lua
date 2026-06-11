---@class Attachable
---@field Draw? fun(self: table)
---@field Update? fun(self: table, dt: number)
---@field Remove? fun(self: table)
---@field OnSignal? fun(self: table, ...)

local scene = {}
scene.__index = scene

---@param name string
function scene.new(name)
   local self = setmetatable({}, scene)
   self.name = name
   self.sprites = {}
   return self
end

---@param instance Attachable
function scene:Attach(instance)
   table.insert(self.sprites, instance)
end

---@param instance Attachable
function scene:Detach(instance)
   for i, sprite in ipairs(self.sprites) do
      if sprite == instance then
         table.remove(self.sprites, i)
         break
      end
   end
end

function scene:Draw()
   for _, sprite in ipairs(self.sprites) do
      if sprite.Draw then
         sprite:Draw()
      end
   end
end

function scene:Update(dt)
   for _, sprite in ipairs(self.sprites) do
      if sprite.Update then
         sprite:Update(dt)
      end
   end
end

function scene:Remove()
   for i = #self.sprites, 1, -1 do
      if self.sprites[i].Remove then
         self.sprites[i]:Remove()
      end
      table.remove(self.sprites, i)
   end
end

return scene