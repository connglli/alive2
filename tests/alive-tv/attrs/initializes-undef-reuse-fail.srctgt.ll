; ERROR: Source is more defined than target

@g = global i8 0

define noundef i8 @src(ptr noundef %p) {
  %eq = icmp eq ptr %p, @g
  call void @llvm.assume(i1 %eq)
  %q = select i1 undef, ptr %p, ptr @g
  store i8 7, ptr %q
  %v = load i8, ptr %q
  store i8 7, ptr %p
  ret i8 %v
}

define noundef i8 @tgt(ptr noundef initializes((0, 1)) %p) {
  %eq = icmp eq ptr %p, @g
  call void @llvm.assume(i1 %eq)
  %q = select i1 undef, ptr %p, ptr @g
  store i8 7, ptr %q
  %v = load i8, ptr %q
  store i8 7, ptr %p
  ret i8 %v
}

declare void @llvm.assume(i1)
