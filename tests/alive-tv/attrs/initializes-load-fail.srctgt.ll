; ERROR: Source is more defined than target

define i8 @src(ptr %out) {
  %v = load i8, ptr %out
  store i8 0, ptr %out
  ret i8 %v
}

define i8 @tgt(ptr initializes((0, 1)) %out) {
  %v = load i8, ptr %out
  store i8 0, ptr %out
  ret i8 %v
}
