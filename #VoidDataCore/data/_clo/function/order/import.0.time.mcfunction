## _clo:order/import.0.lower
# input: sto(_,import)[ i:time|times|timeslot ]
# 
## 定时
    # 
    execute if data storage _ import.time run function _clo:order/import/time


#execute if data storage _ import.times run function _clo:order/import/times
