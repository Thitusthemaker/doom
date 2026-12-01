require_relative 'truth' #truth is no longer true :(
class Ray 
  attr_reader :distance, :x, :y, :angle
  def initialize(x,y,angle,map,maxDist)
    @x = x
    @y = y
    @angle = angle
    @maxDistance = maxDist # max raycasting distance
    @distance = 0
    @map = map # map object
    @jump = 3 #distance to jump each check, intentionally 3 to make the walls smaller
  end
  def cast
    while @map.collision?(@x,@y) == false && @distance <= @maxDistance #while it has not hit a wall (or hit maxDist), add to distance and move
      @distance += @jump 
      @y += Math.sin(@angle)
      @x += Math.cos(@angle)
      if @distance > @maxDistance
        return [@angle, @distance]
      end
    end 
      
    return [@angle, @distance]
  end
end