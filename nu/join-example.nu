[[job jobindex stat]; [123 0 run] [133 1 pend] [133 2 run]]
| join [[job jobindex name]; [123 0 regr] [134 2 test]] job -i 
# where jobindex == $it.jobindex_
# reject jobindex_
