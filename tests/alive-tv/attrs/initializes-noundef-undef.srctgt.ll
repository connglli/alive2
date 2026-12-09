@g = global i8 0

define noundef ptr @src(ptr noundef %p) {
  %eq = icmp eq ptr %p, @g
  call void @llvm.assume(i1 %eq)
  store i8 1, ptr %p
  %q1 = select i1 undef, ptr %p, ptr @g
  call void @llvm.assume(i1 true) ["noundef"(ptr %q1)]
  %q2 = select i1 undef, ptr %p, ptr @g
  ret ptr %q2
}

define noundef ptr @tgt(ptr noundef initializes((0, 1)) %p) {
  %eq = icmp eq ptr %p, @g
  call void @llvm.assume(i1 %eq)
  store i8 1, ptr %p
  %q1 = select i1 undef, ptr %p, ptr @g
  call void @llvm.assume(i1 true) ["noundef"(ptr %q1)]
  %q2 = select i1 undef, ptr %p, ptr @g
  ret ptr %q2
}

declare void @llvm.assume(i1)
