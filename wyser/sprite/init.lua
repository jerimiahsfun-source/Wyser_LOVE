local LuaAnim = require "wyser.sprite.LuaAnim"

local sprite = {}
sprite.__index = sprite

---@param imagePath string
---@param animations? table
---@param frameWidth? number
---@param frameHeight? number
function sprite.new(imagePath, animations, frameWidth, frameHeight)
   local self = setmetatable({}, sprite)
   self.image = love.graphics.newImage(imagePath)
   self.x = 0
   self.y = 0
   self.width = self.image:getWidth()
   self.height = self.image:getHeight()
   
   if animations then
      self.anim = LuaAnim.new(self.image, frameWidth, frameHeight, animations)
   end
   
   return self
end

function sprite:Draw()
   if self.anim then
      self.anim:draw(self.x, self.y)
   elseif self.image then
      love.graphics.draw(self.image, self.x, self.y)
   end
end

function sprite:Update(dt)
   if self.anim then
      self.anim:update(dt)
   end
end

function sprite:Remove()
   if self.image then
      self.image:release()
      self.image = nil
   end
   self.anim = nil
end

function sprite:setPosition(x, y)
   self.x = x
   self.y = y
end

function sprite:getPosition()
   return self.x, self.y
end

function sprite:setScale(sx, sy)
   self.scaleX = sx or 1
   self.scaleY = sy or self.scaleX
end

return sprite