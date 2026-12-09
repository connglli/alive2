@slot = global ptr null

define i8 @src(ptr initializes((0, 1)) %pad, ptr initializes((0, 1)) %p) {
  store i8 0, ptr %pad
  call void @f(ptr %p)
  %q = load ptr, ptr @slot
  store i8 42, ptr %q
  %v = load i8, ptr %p
  ret i8 %v
}

define i8 @tgt(ptr %pad, ptr initializes((0, 1)) %p) {
  store i8 0, ptr %pad
  call void @f(ptr %p)
  %q = load ptr, ptr @slot
  store i8 42, ptr %q
  %v = load i8, ptr %p
  ret i8 %v
}

declare void @f(ptr)
