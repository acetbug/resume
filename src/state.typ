#let _update-dict(cur, upd) = {
  for (k, vn) in upd {
    if k in cur and type(cur[k]) == dictionary and type(vn) == dictionary {
      cur[k] = _update-dict(cur[k], vn)
    } else {
      cur[k] = vn
    }
  }
  cur
}

#let get-dict-state(s) = context s.get()

#let set-dict-state(s) = (upd: (:)) => s.update(cur => _update-dict(cur, upd))

#let with-dict-state(s) = f => (..args, upd: (:)) => context f(..args, _update-dict(s.get(), upd))
