data modify storage _ raw set value [[],[]]
   #输入
   # 末影箱
   data modify storage _ raw[0] set from storage _ __[1].Ender[]
   data modify storage _ raw[1] set from storage _ __[0].Ender[]
      execute if data storage _ raw[0][0] run data modify storage _ raw[0][].left set value 1b
      execute if data storage _ raw[1][0] run data modify storage _ raw[1][].right set value 1b
      execute if data storage _ raw[0][0] run data modify storage _ raw[0][].part set value "Ender"
      execute if data storage _ raw[1][0] run data modify storage _ raw[1][].part set value "Ender"
   
   #
   function _inv:trace/spec_filter with storage _
      data modify storage _ diff.Ender set from storage _ output
      #
      execute if data storage _ output[0] run data modify storage _ output[].part set value "Ender"
      data modify storage _ diff.Total append from storage _ output[]