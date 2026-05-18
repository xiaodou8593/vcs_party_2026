# ip: sto(_){ s:a, s:b }
# op: sto(_,str[0]) rm-sto(_,str[1])
$data modify storage _ str[0] set value '$(a)$(b)'
data remove storage _ str[1]