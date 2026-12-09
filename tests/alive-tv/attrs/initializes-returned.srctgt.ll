@g = global i8 0

define ptr @src(ptr returned %p) {
  %cmp = icmp eq ptr %p, @g
  call void @llvm.assume(i1 %cmp)
  store i8 42, ptr %p
  ret ptr @g
}

define ptr @tgt(ptr returned initializes((0, 1)) %p) {
  %cmp = icmp eq ptr %p, @g
  call void @llvm.assume(i1 %cmp)
  call void @llvm.assume(i1 true) ["dereferenceable"(ptr %p, i64 1)]
  store i8 42, ptr %p
  ret ptr @g
}

declare void @llvm.assume(i1)
