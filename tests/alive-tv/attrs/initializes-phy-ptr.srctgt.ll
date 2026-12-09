; TEST-ARGS: -tgt-is-asm

define void @src(ptr initializes((0, 1)) %out) {
  store i8 42, ptr %out
  ret void
}

define void @tgt(ptr initializes((0, 1)) %out) {
  store i8 42, ptr %out
  ret void
}
