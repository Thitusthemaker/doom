class TrigLookUp
  def initialize()
    @tableOfTruth = {}
    getwisdom()
    
  end
  def getwisdom()
    # angle = 0
    # angle = (angle - (5 * (Math::PI/180))) % (Math::PI * 2)
    (365/5).times {|time| @tableOfTruth[time  * (Math::PI/180)] = {"cos" => Math.cos(time * 5 * (Math::PI/180)), "sin" => Math.sin(time * 5 * (Math::PI/180))}} # 360 + 5 for the 72 time
  end
  def shareTruth
    @tableOfTruth
  end
  
end
# q = TrigLookUp.new()
