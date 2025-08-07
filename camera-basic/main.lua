local screenWidth, screenHeight = love.graphics.getDimensions()
_G.screenWidth = screenWidth
_G.screenHeight = screenHeight

local cameras = require("camera")
local x = screenWidth
local y = screenHeight
local playerVector = cameras.newVector(x * 0.5, y * 0.5) -- center of screen
local camera = cameras.newCamera(playerVector)
local speed = 350

function love.load()
    love.window.setTitle("basic camera example");
end

function love.resize(w, h)
    screenWidth =  w
    screenHeight = h 
    camera:update(playerVector)
end

function love.update(dt)
    if love.keyboard.isDown("w") then
        playerVector.y = playerVector.y - speed * dt
    end
    if love.keyboard.isDown("s") then
        playerVector.y = playerVector.y + speed * dt
    end
    if love.keyboard.isDown("a") then
        playerVector.x = playerVector.x - speed * dt
    end
    if love.keyboard.isDown("d") then
        playerVector.x = playerVector.x + speed * dt
    end
    camera:update(playerVector)
end

function love.draw()
    camera:apply(function ()
        love.graphics.rectangle("fill", screenWidth * 0.5, screenHeight * 0.5, screenWidth * 0.15, screenHeight * 0.15)
    end)
end