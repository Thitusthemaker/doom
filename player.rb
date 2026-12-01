class Player
  attr_reader :tx, :ty, :playerAngle
  def initialize()
    @plInp = {} # hash of players different inputs

    @tx = 0 # Translated X (objects position from map origo)
    @ty = 0 # Translated Y (objects position from map origo)
    
    @sx = 0 # Speed X direction (from players direction)
    @sy = 0 # Speed Y direction
    @playerAngle = 0 # Player dir Facing (radians)

    #speed control
    @maxSpeed = 7
    @acceleration = 1.5 
    @retard = 0.1
  end

  def getPlayerInput() #get the players input
    @plInp["left"] = Gosu.button_down?(Gosu::KB_A)
    @plInp["right"] = Gosu.button_down?(Gosu::KB_D)
    @plInp["up"] = Gosu.button_down?(Gosu::KB_W)
    @plInp["down"] = Gosu.button_down?(Gosu::KB_S)

    @plInp["turn_l"] = Gosu.button_down?(Gosu::KB_LEFT)
    @plInp["turn_r"] = Gosu.button_down?(Gosu::KB_RIGHT)

    @plInp["shoot"] = Gosu.button_down?(Gosu::KB_SPACE)
  end
  def processPlayerInput() #process the inputs and update 

    if @plInp["turn_l"] #look left
      @playerAngle = (@playerAngle - (5 * (Math::PI/180))) % (Math::PI * 2) 
    end
    if @plInp["turn_r"] #look right
      @playerAngle = (@playerAngle + (5 * (Math::PI/180))) % (Math::PI * 2)
    end

    if @plInp["right"] || @plInp["left"]  # handle x axis speed
      @sx += @plInp["right"] ? @acceleration : 0
      @sx -= @plInp["left"] ? @acceleration : 0

      @sx = @maxSpeed if @sx >= @maxSpeed 
      @sx = -@maxSpeed if @sx <= -@maxSpeed 
        
    else #brake x axis playerspeed
      @sx = (-0.2 < @sx) && (@sx < 0.2) ? @retard * @sx : 0 # if player speed is small set it to 0 
    end
    if @plInp["up"] || @plInp["down"]  #handle y axis speed
      @sy += @plInp["up"] ? @acceleration : 0
      @sy -= @plInp["down"] ? @acceleration : 0

      @sy = @maxSpeed if @sy >= @maxSpeed 
      @sy = -@maxSpeed if @sy <= -@maxSpeed 
        
    else #brake y axis playerspeed
      @sy = (-0.2 < @sy) && (@sy < 0.2) ? @retard * @sy : 0 # if player speed is small set it to 0
    end
    
  end
  def movePlayer() #update player's actuall position with its speed
    @ty += @sx * Math.cos(@playerAngle) + @sy * Math.sin(@playerAngle)
    @tx += @sx * -Math.sin(@playerAngle) + @sy * Math.cos(@playerAngle)
  end
end