local wyser = require "wyser"

local sprite = wyser.sprite
local scene  = wyser.scene
local signal = wyser.signal

local mySprite = sprite.new("assets/staticImage.png")
local myScene = scene.new("game")
local mySignal = signal.new("testing")

mySignal:Connect(function(...)
    print(...)
end)

function love.load()
    myScene:Attach(mySprite)
    mySignal:Emit("Hello", 1, {})
end

function love.draw()
    myScene:Draw()
end