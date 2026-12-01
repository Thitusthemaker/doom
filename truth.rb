#not used
#turns out computing trig functions is faster than grabing them from an hash

# class TrigLookUp
#   def initialize()
#     @tableOfTruth = {"cos" => 2, "sin" => 3}
#     # getwisdom()
    
#   end
#   # def getwisdom()
#   #   # angle = 0
#   #   # angle = (angle - (5 * (Math::PI/180))) % (Math::PI * 2)
#   #   (365/5).times {|time| @tableOfTruth[time  * (Math::PI/180)] = {"cos" => Math.cos(time * 5 * (Math::PI/180)), "sin" => Math.sin(time * 5 * (Math::PI/180))}} # 360 + 5 for the 72 time
#   # end
#   def cos(a)
#     # Math.cos(a)
#     a = a.round(5)
#     if @tableOfTruth.has_key?(a) == false
#       @tableOfTruth[a] = {"cos" => Math.cos(a), "sin" => Math.sin(a)}
#     end
#     @tableOfTruth[a]["cos"]
#   end
#   def sin(a)
#     # Math.sin(a)
#     a = a.round(5)
#     if @tableOfTruth.has_key?(a) == false    
#     @tableOfTruth[a] = {"cos" => Math.cos(a), "sin" => Math.sin(a)}
#     end
#     @tableOfTruth[a]["sin"]
#   end
#   # def shareTruth
#   #   @tableOfTruth
#   # end
  
# end
# # q = TrigLookUp.new()
# # p q.cos(2)
# # p q.cos(2)
