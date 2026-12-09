define i8 @src(ptr %out) {
  %ap = getelementptr i8, ptr %out, i64 32
  %p = va_arg ptr %ap, ptr
  %v = load i8, ptr %p
  store i8 %v, ptr %out
  ret i8 %v
}

define i8 @tgt(ptr initializes((0, 1)) %out) {
  %ap = getelementptr i8, ptr %out, i64 32
  %p = va_arg ptr %ap, ptr
  %v = load i8, ptr %p
  store i8 %v, ptr %out
  ret i8 %v
}
