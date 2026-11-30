require 'ractor'
require_relative 'raycaster'
require_relative 'map'
class RayCores
  def initialize(xCores)
    @xCores = xCores
    @cores = []
    @result_port = Ractor::Port.new
    # @truth = TrigLookUp.new().shareTruth
    start()
  end
  def start()
    (0...@xCores).each do
      @cores << Ractor.new(@result_port) do |result_port|
        map = Map.new()
        truth = TrigLookUp.new().shareTruth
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
          workload.each {|i| output << Ray.new(x,y,startAngle+(step*i),map,maxDist,truth).cast}
          
          result_port.send(output)
          
        end
      end
    end
  end

  def work(x,y,angle,fov,xRays,maxDist) 
    startAngle = angle - fov/2.0
    
    step = fov/xRays.to_f
    workload = []
    (0..@xCores).map.each {|core| workload << []}
    (0..xRays).map.each {|core| workload[core % @xCores] << core}
    @cores.each_index {|core| @cores[core].send([workload[core],x,y,startAngle,step,maxDist])}
    

  end  
  def grab()
    output = []

    @xCores.times do
      output << @result_port.receive
    end
    
    output.flatten(1).sort()
  end
end