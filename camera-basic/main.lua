local screenWidth, screenHeight = love.graphics.getDimensions()

local cameras = require("camera")
local x = screenWidth
local y = screenHeight
local playerVector = cameras.newVector(x * 0.5, y * 0.5) -- center of screen
local camera = cameras.newCamera(playerVector)
local speed = 25

function love.load()
    love.window.setTitle("basic camera example");
end

function love.resize(w, h)
    x = x * w
    y = y * h 
    camera:update(playerVector)
end

function love.update(dt)
    if love.keyboard.isDown("w") then
        playerVector.y = playerVector.y - speed
    end
    if love.keyboard.isDown("s") then
        playerVector.y = playerVector.y + speed
    end
    if love.keyboard.isDown("a") then
        playerVector.x = playerVector.x - speed
    end
    if love.keyboard.isDown("d") then
        playerVector.x = playerVector.x + speed
    end
    camera:update(playerVector)
end

function love.draw()
    camera:apply(function ()
        love.graphics.rectangle("fill", screenWidth, screenHeight, screenWidth * 0.15, screenHeight * 0.15)
    end)
end