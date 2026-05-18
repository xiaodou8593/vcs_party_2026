# ip: sto(_){ s:a, s:b }
# op: sto(_,a) rm-sto(_,str[0])
$data modify storage _ a set value '$(a)$(b)'
data remove storage _ str[0]