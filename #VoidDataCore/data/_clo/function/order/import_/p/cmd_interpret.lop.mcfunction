execute unless data storage _ order>cmd_format>sheet.cmd_format[0] run return 0
execute unless data storage _ order>cmd_format>sheet.cmd_format[0].var unless data storage _ order>cmd_format>sheet.cmd_format[0].iter run function _clo:order/import_/p/cmd_interpret.str.lop
execute if function _clo:order/import_/p/cmd_interpret.var run function _clo:order/import_/p/cmd_interpret.iter with storage _ order>cmd_format>sheet.cmd_format[0]
data remove storage _ order>cmd_format>sheet.cmd_format[0]
function _clo:order/import_/p/cmd_interpret.lop