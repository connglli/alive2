define void @src(ptr %fp, ptr %alias) {
  %eq = icmp eq ptr %fp, %alias
  call void @llvm.assume(i1 %eq)
  %callee = select i1 undef, ptr %fp, ptr %alias
  call void %callee() noreturn
  unreachable
}

define void @tgt(ptr initializes((0, 1)) %fp, ptr %alias) {
  %eq = icmp eq ptr %fp, %alias
  call void @llvm.assume(i1 %eq)
  %callee = select i1 undef, ptr %fp, ptr %alias
  call void %callee() noreturn
  unreachable
}

declare void @llvm.assume(i1)
