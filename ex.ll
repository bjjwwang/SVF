; ModuleID = 'ex.ll'
source_filename = "ex.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@g = global i32 0, align 4

; Function Attrs: noinline nounwind ssp uwtable(sync)
define void @set(ptr noundef %p, ptr noundef %q) #0 {
entry:
  store ptr %q, ptr %p, align 8
  ret void
}

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @get(ptr noundef %p) #0 {
entry:
  %0 = load ptr, ptr %p, align 8
  ret ptr %0
}

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 {
entry:
  %a = alloca i32, align 4
  %y = alloca ptr, align 8
  call void @set(ptr noundef %y, ptr noundef %a)
  %call = call ptr @get(ptr noundef %y)
  store i32 1, ptr %call, align 4
  %0 = load i32, ptr %call, align 4
  store i32 %0, ptr @g, align 4
  ret i32 0
}

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 4}
!5 = !{!"Homebrew clang version 22.1.8"}
