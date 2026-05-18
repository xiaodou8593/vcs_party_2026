# 获取参数
function vdc:built_in/gnr/_get_selector
data modify storage _ import.args.host set from storage _ selector
# 拼合参数
function _clo:order/args/as-at.splice with storage _ import.args