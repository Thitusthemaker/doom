
class Map
  attr_reader :map, :blocksize
  def initialize()
    @blocksize = 50 # tile size
    @map = [
      [0,0,0,1,0],
      [0,0,0,1,0],
      [0,0,1,1,0],
      [0,1,1,1,0],
      [1,1,0,1,0]
    ]  #the map :O
  end
  def collision?(x,y) # check for collision in x and y
    
    blockX = (x/@blocksize).floor()
    blockY = (y/@blocksize).floor()
    
    if blockX < (@map[0].length) && blockX >= 0 && blockY < @map.length && blockY >= 0
      return @map[blockY][blockX] == 1 ? true : false # return true or false depending if that tile is an 1 or 0
    end
      
    false #if outside map return false
  end
  
  def paint # returns the map in a easy way to paint
    blocks = []
    @map.each_index {|r| @map[r].each_index { |c| @map[r][c] == 1 ? blocks << [r*@blocksize,c*@blocksize] : 0}} # r - row; c - column 

    blocks
  end
end
