
# ip: sto(_){ order>cmd_format>sheet:{-order-} }
data modify storage _ order>cmd_format>op set value []
data modify storage _ order>interpret>op set from storage _ order>cmd_format>sheet
function _clo:order/import_/p/cmd_interpret.lop
    data modify storage _ str set from storage _ order>cmd_format>op
    function vdc:built_in/gnr/_string_merge
        data modify storage _ order>interpret>op.cmd set from storage _ a