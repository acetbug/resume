#import "state.typ": get-dict-state, set-dict-state, with-dict-state

#let _data-state = state("data-state")
#let get-data = get-dict-state(_data-state)
#let set-data = set-dict-state(_data-state)
#let data = with-dict-state(_data-state)
