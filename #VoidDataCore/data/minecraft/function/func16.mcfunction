# 初始化
data modify storage _ func16_ set value {0:"return 1",1:"return 1",2:"return 1",3:"return 1",4:"return 1",5:"return 1",6:"return 1",7:"return 1",8:"return 1",9:"return 1",10:"return 1",11:"return 1",12:"return 1",13:"return 1",14:"return 1",15:"return 1",}
    # 导入
    data modify storage _ func16_.0 set from storage _ func16[0]
    data modify storage _ func16_.1 set from storage _ func16[1]
    data modify storage _ func16_.2 set from storage _ func16[2]
    data modify storage _ func16_.3 set from storage _ func16[3]
    data modify storage _ func16_.4 set from storage _ func16[4]
    data modify storage _ func16_.5 set from storage _ func16[5]
    data modify storage _ func16_.6 set from storage _ func16[6]
    data modify storage _ func16_.7 set from storage _ func16[7]
    data modify storage _ func16_.8 set from storage _ func16[8]
    data modify storage _ func16_.9 set from storage _ func16[9]
    data modify storage _ func16_.10 set from storage _ func16[10]
    data modify storage _ func16_.11 set from storage _ func16[11]
    data modify storage _ func16_.12 set from storage _ func16[12]
    data modify storage _ func16_.13 set from storage _ func16[13]
    data modify storage _ func16_.14 set from storage _ func16[14]
    data modify storage _ func16_.15 set from storage _ func16[15]
execute if data storage _ func16[0] run function vdc:built_in/func16 with storage _ func16_