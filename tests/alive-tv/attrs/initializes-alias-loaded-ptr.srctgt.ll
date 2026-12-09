define void @src(ptr %out, ptr %in_ptr) {
  %in = load ptr, ptr %in_ptr
  %v = load i8, ptr %in
  store i8 %v, ptr %out
  ret void
}

define void @tgt(ptr initializes((0, 1)) %out, ptr %in_ptr) {
  %in = load ptr, ptr %in_ptr
  %v = load i8, ptr %in
  store i8 %v, ptr %out
  ret void
}
