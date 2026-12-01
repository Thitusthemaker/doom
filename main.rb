require 'gosu'
require 'gosu_more_drawables'
# require_relative 'gameSettings'   
require_relative 'player'   
require_relative 'map'
require_relative 'raycaster'
require 'thread'
require_relative 'Cores'


class Game < Gosu::Window
  def initialize(width,height,debug)
    super(width,height, fullscreen: true)
    @height = height 
    @width = width
    @player = Player.new 
    @map = Map.new
    @workers = RayCores.new(8) #8 cores for rays, we only have 10 cores total :(
    @xRays = 570 
    @fov = Math::PI/2 #Field of view
    @rayMaxDist = 3000 #Max raycasting distance
    @DEBUG = debug #debug mode
    
  end
  def raycast()
    plx = @player.tx 
    ply = @player.ty
    pla = @player.playerAngle

    @workers.work(plx,ply,pla,@fov,@xRays,@rayMaxDist) # make the cores work

  end

  def update # gameLoop
    raycast() #start raycasting to give the workers more time, drawback a very small inc in input delay 
    @player.getPlayerInput() # get Input
    @player.processPlayerInput() # process
    @player.movePlayer() # move
    self.caption = "#{Gosu.fps}" #show fps
  end
  
  def draw
    rays = @workers.grab # get the casted rays from our cores
    render3D(rays)
    
    if @DEBUG # if debug mode is on shows the map, player and rays on a 2d view
      plx = @player.tx
      ply = @player.ty
      pla = @player.playerAngle
      blocks = @map.paint

      blocks.each {|block| Gosu.draw_rect(block[1]*3,block[0]*3, @map.blocksize*3, @map.blocksize*3, Gosu::Color::BLUE, 3)}
      rays.each {|ray| draw_line(plx,ply, Gosu::Color::GREEN, ray[1] * Math.cos(ray[0]) , ray[1] * Math.sin(ray[0]) , Gosu::Color::GREEN,3)}  #outdated but looks cool
      Gosu.draw_circle(plx, ply, 15, 36, Gosu::Color::RED, 3)
    end
  end

  def render3D(rays)
    dx = (@width /@xRays.to_f).ceil #width of every ray
  
    rays.each_with_index do |ray,pos| # loop through 
      
      a = ray[0] #ray angle
      r = ray[1] #ray distance
      z = r * Math.cos(a - @player.playerAngle) # fix fisheye effect

      if (r != 0) && (r <= @rayMaxDist) # to not paint rays at render distance
        y1 = (@height/2) - 99999/z #y axis draw points
        y2 = (@height/2) - -99999/z
        dy = y2-y1
        x = pos * dx # x pos on screen
        fade = (400/r.to_f).abs  # want to use the actual distance for fading
        fade = fade >= 1 ? 1 : fade # dont want to brighten
        
        draw_rect(x,y1,dx,dy,Gosu::Color.rgb(100*fade, 80*fade, 80*fade),1)
        draw_line(x,y1,Gosu::Color::BLACK,x,y2,Gosu::Color::BLACK,1) #not necessary but looks better
      end
    end
  end
end

q = Game.new(1920,1080,false).show #width height debug