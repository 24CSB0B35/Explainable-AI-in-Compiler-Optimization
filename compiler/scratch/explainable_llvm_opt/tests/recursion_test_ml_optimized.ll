; ModuleID = '/Users/jaswanth/Documents/CD_project/compiler/scratch/explainable_llvm_opt/src/analysis/../../tests/recursion_test_ml_optimized_injected.ll'
source_filename = "recursion_test.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline
define dso_local i32 @func_a(i32 %n) #0 {
entry:
  %cmp = icmp eq i32 %n, 0
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %sub = sub nsw i32 %n, 1
  %call = call i32 @func_b(i32 %sub)
  br label %return

return:                                           ; preds = %if.end, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ %call, %if.end ]
  ret i32 %retval.0
}

; Function Attrs: noinline
define dso_local i32 @func_b(i32 %n) #0 {
entry:
  %cmp = icmp eq i32 %n, 0
  br i1 %cmp, label %return, label %if.end

if.end:                                           ; preds = %entry
  %sub = sub nsw i32 %n, 1
  %call = call i32 @func_a(i32 %sub)
  br label %return

return:                                           ; preds = %if.end, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ %call, %if.end ]
  ret i32 %retval.0
}

; Function Attrs: noinline
define dso_local i32 @main_non_rec() #0 {
entry:
  %call = call i32 @func_a(i32 5)
  ret i32 %call
}

attributes #0 = { noinline }
