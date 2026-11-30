require_relative 'truth'

class Ray 
  attr_reader :distance, :x, :y, :angle
  def initialize(x,y,angle,map,maxDist,truth)
    @x = x
    @y = y
    @angle = angle
    @maxDistance = maxDist
    @distance = 0
    @map = map
    @jump = 3
    @truth = truth
  end
  def cast
    # if @truth.has_key?(@angle)
    #   cos = @truth[@angle]["cos"]
    #   sin = @truth[@angle]["sin"]
    #   while @map.collision?(@x,@y) == false && @distance <= @maxDistance
    #     @distance += @jump
    #     @y += sin
    #     @x += cos
    #   end
    # else
      while @map.collision?(@x,@y) == false && @distance <= @maxDistance
        @distance += @jump
        @y += Math.sin(@angle)
        @x += Math.cos(@angle)
      end 
    # end
    # [@angle,@distance]    
    
    if @distance < @maxDistance
      return [@angle, @distance]
    else
      return [@angle, @maxDistance+1]
    end
  end
end