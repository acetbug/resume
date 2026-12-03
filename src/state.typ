#import "defaults.typ": default-ctx

#let _update-dict(cur, upd) = {
  for (k, vn) in upd {
    if k in cur and type(cur.at(k)) == dictionary and type(vn) == dictionary {
      cur.at(k) = _update-dict(cur.at(k), vn)
    } else {
      cur.insert(k, vn)
    }
  }
  cur
}
#let _ctx = state("ctx", default-ctx)
#let update-ctx(upd) = _ctx.update(cur => _update-dict(cur, upd))
#let with-ctx(cfg) = f => (..args) => f(_update-dict(cfg(_ctx.get()), args.named()))

// Examples
// In libs for styles or components:
#let card-cfg = with-ctx(ctx => ("color": ctx.theme, "data": none))
#let card = card-cfg(cfg => table(
  [#cfg.color],
  [#cfg.data],
))
#let experience-cfg = with-ctx(ctx => ("lang": ctx.lang))
#let experience1 = experience-cfg(cfg => if cfg.lang == "en" [hello] else [nihao])
#let experience2 = experience-cfg(cfg => if cfg.lang == "en" [wow] else [ok])

// In actual documents:
#update-ctx(("theme": 34, "lang": "en"))
#context {
  card() // 34 none
  card(data: experience1()) // 34 hello
  card(color: 13, data: experience2(lang: "zh")) // 13 ok
}
