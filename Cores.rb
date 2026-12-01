require 'ractor'
require_relative 'raycaster'
require_relative 'map'
class RayCores
  def initialize(xCores)
    @xCores = xCores #amount of cores
    @cores = [] # array containing all the cores
    @result_port = Ractor::Port.new
    # @truth = TrigLookUp.new() no longer used
    start()
  end
  def start() # starting up each core
    (0...@xCores).each do 
      @cores << Ractor.new(@result_port) do |result_port|
        map = Map.new() # grab the map for collision detection
        loop do
          values = Ractor.receive
          break if values == :stop
          output = []
          workload = values[0]
          x = values[1]
          y = values[2]
          startAngle = values[3]
          step = values[4]
          maxDist = values[5]
          workload.each {|i| output << Ray.new(x,y,startAngle+(step*i),map,maxDist).cast} #cast all rays in its worload
    
          result_port.send(output) # send back its output
          
        end
      end
    end
  end

  def work(x,y,angle,fov,xRays,maxDist) 
    startAngle = angle - fov/2.0
    
    step = fov/xRays.to_f
    workload = []
    (0..@xCores).map.each {|core| workload << []} #create an worload array for each core
    (0..xRays).map.each {|ray| workload[ray % @xCores] << ray} # distrobute all rays evenly across cores
    @cores.each_index {|core| @cores[core].send([workload[core],x,y,startAngle,step,maxDist])} # send the cores their workload
  end  
  def grab()
    output = []
    @xCores.times {output << @result_port.receive} # grab all cores output 
    
    output.flatten(1).sort() # return all rays sorted in order (left to right)
  end
end