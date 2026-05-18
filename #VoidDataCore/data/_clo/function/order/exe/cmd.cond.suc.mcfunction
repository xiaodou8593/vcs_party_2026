    # 成功且收尾为 成功终止，则停止。否则循环。
    execute if data storage _ clo.action{end:"tilsuc"} run return run function cmd with storage _ clo.action
    function cmd with storage _ clo.action
    #
    execute if data storage _ clo.action{end:"drop"} run return 2
    function _clo:order/exe/repeat