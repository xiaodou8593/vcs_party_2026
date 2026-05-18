$data modify storage _ import set value {target:"$(host)",mode:1,cmd:"function _clo:order/lost/--found"}
data modify storage _ import.mission set from storage _ clo.action
function vdc:built_in/retriever/_m.find-str with storage _ import
say finding