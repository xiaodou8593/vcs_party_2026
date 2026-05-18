

data modify storage _ order>cmd_format>op append from storage _ order>cmd_format>sheet.cmd_format[0]
data remove storage _ order>cmd_format>sheet.cmd_format[0]

execute unless data storage _ order>cmd_format>sheet.cmd_format[0] run return 0
execute unless data storage _ order>cmd_format>sheet.cmd_format[0].var unless data storage _ order>cmd_format>sheet.cmd_format[0].iter run function _clo:order/import_/p/cmd_interpret.str.lop