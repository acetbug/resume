#import "state.typ": get-dict-state, set-dict-state, with-dict-state

#let _formatter-state = state("formatter-state")
#let get-formatter = get-dict-state(_formatter-state)
#let set-formatter = set-dict-state(_formatter-state)
#let formatter = with-dict-state(_formatter-state)
