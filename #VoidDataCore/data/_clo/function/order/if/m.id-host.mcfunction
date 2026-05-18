##
# inputs: sto(_,args) { s:id s:host } }
##  
$return run execute if data storage vdc:clo order[{mission:[[{id:"$(id)",args:{host:"$(host)"}}]]}]
return fail