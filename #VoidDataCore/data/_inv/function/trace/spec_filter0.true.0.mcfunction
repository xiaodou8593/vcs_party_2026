#> _inv:trace/spec_filter0.true
## 找到变化项后的处理
$data modify storage _ output append value {slot:$(slot),from:{},to:{},action:"change"}
    $data modify storage _ output[-1].from set from storage _ __[1].$(part).[{Slot:$(slot)b}]
    data modify storage _ output[-1].to set from storage _ item
#    say hey
        # 行为类型判断
        function _inv:trace/spec_filter0.true.type