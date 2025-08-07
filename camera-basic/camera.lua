local camera = {}

function camera.newVector(x, y)
    return {
        x = x or 0,
        y = y or 0,
        normalize = function(self)
            local magnitude = math.sqrt((self.x) * (self.x) + (self.y) * (self.y))

            self.x = self.x / magnitude
            self.y = self.y / magnitude
        end,
    }
end

function camera.newCamera(position)
    return {
        position = position,
        update = function(self, newPosition)
            self.position = newPosition
        end,
        apply = function(self, draw)
            love.graphics.push()
            love.graphics.translate(-self.position.x, -self.position.y)
            draw()
            love.graphics.pop()
        end
    }
end

return camera