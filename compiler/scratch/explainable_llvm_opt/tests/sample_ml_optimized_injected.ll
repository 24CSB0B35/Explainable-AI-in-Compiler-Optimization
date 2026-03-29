; ModuleID = 'example.c'
source_filename = "example.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

define dso_local i32 @small_function(i32 %a, i32 %b)  noinline {
entry:
  %add = add nsw i32 %b, %a
  ret i32 %add
}

define dso_local i32 @large_recursive_function(i32 %n)  noinline {
entry:
  %cmp = icmp eq i32 %n, 0
  br i1 %cmp, label %return, label %recurse

recurse:
  %sub = sub nsw i32 %n, 1
  %call = call i32 @large_recursive_function(i32 %sub)
  %add = add nsw i32 %call, %n
  br label %return

return:
  %retval.0 = phi i32 [ 0, %entry ], [ %add, %recurse ]
  ret i32 %retval.0
}