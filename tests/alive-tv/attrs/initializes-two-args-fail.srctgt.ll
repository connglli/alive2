; ERROR: Source is more defined than target

define noundef i8 @src(ptr initializes((0, 1)) %p, ptr %q) {
  %eq = icmp eq ptr %p, %q
  call void @llvm.assume(i1 %eq)
  store i8 1, ptr %p
  %v = load i8, ptr %q
  store i8 2, ptr %q
  ret i8 %v
}

define noundef i8 @tgt(ptr initializes((0, 1)) %p, ptr initializes((0, 1)) %q) {
  %eq = icmp eq ptr %p, %q
  call void @llvm.assume(i1 %eq)
  store i8 1, ptr %p
  %v = load i8, ptr %q
  store i8 2, ptr %q
  ret i8 %v
}

declare void @llvm.assume(i1)
