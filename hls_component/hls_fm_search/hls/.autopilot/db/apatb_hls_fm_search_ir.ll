; ModuleID = 'C:/Users/Nathan/Documents/SANDS/hls_component/hls_fm_search/hls/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%struct.HwFMIndexData = type { i32, [5 x i32], [50000000 x [5 x i32]] }

; Function Attrs: noinline
define i64 @apatb_hls_fm_search_ir(%struct.HwFMIndexData* noalias nocapture nonnull readonly "maxi" %idx_data, i8* noalias nocapture nonnull readonly "maxi" %pattern, i32 %pattern_len) local_unnamed_addr #0 {
entry:
  %0 = bitcast %struct.HwFMIndexData* %idx_data to [1 x %struct.HwFMIndexData]*
  %1 = call i8* @malloc(i64 1000000024)
  %idx_data_copy = bitcast i8* %1 to [1 x %struct.HwFMIndexData]*
  %2 = getelementptr inbounds [1 x %struct.HwFMIndexData], [1 x %struct.HwFMIndexData]* %idx_data_copy, i64 0, i64 0
  %3 = bitcast i8* %pattern to [128 x i8]*
  %pattern_copy = alloca [128 x i8], align 512
  call fastcc void @copy_in([1 x %struct.HwFMIndexData]* nonnull %0, [1 x %struct.HwFMIndexData]* %idx_data_copy, [128 x i8]* nonnull %3, [128 x i8]* nonnull align 512 %pattern_copy)
  %4 = call i64 @apatb_hls_fm_search_hw(%struct.HwFMIndexData* %2, [128 x i8]* %pattern_copy, i32 %pattern_len)
  call void @copy_back([1 x %struct.HwFMIndexData]* %0, [1 x %struct.HwFMIndexData]* %idx_data_copy, [128 x i8]* %3, [128 x i8]* %pattern_copy)
  tail call void @free(i8* %1)
  ret i64 %4
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_in([1 x %struct.HwFMIndexData]* readonly, [1 x %struct.HwFMIndexData]*, [128 x i8]* readonly, [128 x i8]* align 512) unnamed_addr #1 {
entry:
  call fastcc void @onebyonecpy_hls.p0a1struct.HwFMIndexData([1 x %struct.HwFMIndexData]* %1, [1 x %struct.HwFMIndexData]* %0)
  call fastcc void @onebyonecpy_hls.p0a128i8([128 x i8]* align 512 %3, [128 x i8]* %2)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0a1struct.HwFMIndexData([1 x %struct.HwFMIndexData]* %dst, [1 x %struct.HwFMIndexData]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [1 x %struct.HwFMIndexData]* %dst, null
  %1 = icmp eq [1 x %struct.HwFMIndexData]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @arraycpy_hls.p0a1struct.HwFMIndexData([1 x %struct.HwFMIndexData]* nonnull %dst, [1 x %struct.HwFMIndexData]* nonnull %src, i64 1)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a1struct.HwFMIndexData([1 x %struct.HwFMIndexData]* %dst, [1 x %struct.HwFMIndexData]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [1 x %struct.HwFMIndexData]* %src, null
  %1 = icmp eq [1 x %struct.HwFMIndexData]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.01 = getelementptr [1 x %struct.HwFMIndexData], [1 x %struct.HwFMIndexData]* %src, i64 0, i64 %for.loop.idx8, i32 0
  %dst.addr.02 = getelementptr [1 x %struct.HwFMIndexData], [1 x %struct.HwFMIndexData]* %dst, i64 0, i64 %for.loop.idx8, i32 0
  %3 = load i32, i32* %src.addr.01, align 4
  store i32 %3, i32* %dst.addr.02, align 4
  %src.addr.13 = getelementptr [1 x %struct.HwFMIndexData], [1 x %struct.HwFMIndexData]* %src, i64 0, i64 %for.loop.idx8, i32 1
  %dst.addr.14 = getelementptr [1 x %struct.HwFMIndexData], [1 x %struct.HwFMIndexData]* %dst, i64 0, i64 %for.loop.idx8, i32 1
  call void @arraycpy_hls.p0a5i32([5 x i32]* %dst.addr.14, [5 x i32]* %src.addr.13, i64 5)
  %src.addr.25 = getelementptr [1 x %struct.HwFMIndexData], [1 x %struct.HwFMIndexData]* %src, i64 0, i64 %for.loop.idx8, i32 2
  %dst.addr.26 = getelementptr [1 x %struct.HwFMIndexData], [1 x %struct.HwFMIndexData]* %dst, i64 0, i64 %for.loop.idx8, i32 2
  call void @arraycpy_hls.p0a50000000a5i32([50000000 x [5 x i32]]* %dst.addr.26, [50000000 x [5 x i32]]* %src.addr.25, i64 50000000)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a5i32([5 x i32]* %dst, [5 x i32]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [5 x i32]* %src, null
  %1 = icmp eq [5 x i32]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [5 x i32], [5 x i32]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [5 x i32], [5 x i32]* %src, i64 0, i64 %for.loop.idx2
  %3 = load i32, i32* %src.addr, align 4
  store i32 %3, i32* %dst.addr, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a50000000a5i32([50000000 x [5 x i32]]* %dst, [50000000 x [5 x i32]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [50000000 x [5 x i32]]* %src, null
  %1 = icmp eq [50000000 x [5 x i32]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [50000000 x [5 x i32]], [50000000 x [5 x i32]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [50000000 x [5 x i32]], [50000000 x [5 x i32]]* %src, i64 0, i64 %for.loop.idx2
  call void @arraycpy_hls.p0a5i32([5 x i32]* %dst.addr, [5 x i32]* %src.addr, i64 5)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0a128i8([128 x i8]* align 512 %dst, [128 x i8]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [128 x i8]* %dst, null
  %1 = icmp eq [128 x i8]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @arraycpy_hls.p0a128i8([128 x i8]* nonnull %dst, [128 x i8]* nonnull %src, i64 128)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a128i8([128 x i8]* %dst, [128 x i8]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [128 x i8]* %src, null
  %1 = icmp eq [128 x i8]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [128 x i8], [128 x i8]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [128 x i8], [128 x i8]* %src, i64 0, i64 %for.loop.idx2
  %3 = load i8, i8* %src.addr, align 1
  store i8 %3, i8* %dst.addr, align 1
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_out([1 x %struct.HwFMIndexData]*, [1 x %struct.HwFMIndexData]* readonly, [128 x i8]*, [128 x i8]* readonly align 512) unnamed_addr #4 {
entry:
  call fastcc void @onebyonecpy_hls.p0a1struct.HwFMIndexData([1 x %struct.HwFMIndexData]* %0, [1 x %struct.HwFMIndexData]* %1)
  call fastcc void @onebyonecpy_hls.p0a128i8([128 x i8]* %2, [128 x i8]* align 512 %3)
  ret void
}

declare i8* @malloc(i64) local_unnamed_addr

declare void @free(i8*) local_unnamed_addr

declare i64 @apatb_hls_fm_search_hw(%struct.HwFMIndexData*, [128 x i8]*, i32)

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_back([1 x %struct.HwFMIndexData]*, [1 x %struct.HwFMIndexData]* readonly, [128 x i8]*, [128 x i8]* readonly align 512) unnamed_addr #4 {
entry:
  ret void
}

declare i64 @hls_fm_search_hw_stub(%struct.HwFMIndexData* noalias nocapture nonnull readonly, i8* noalias nocapture nonnull readonly, i32)

define i64 @hls_fm_search_hw_stub_wrapper(%struct.HwFMIndexData*, [128 x i8]*, i32) #5 {
entry:
  %3 = bitcast %struct.HwFMIndexData* %0 to [1 x %struct.HwFMIndexData]*
  call void @copy_out([1 x %struct.HwFMIndexData]* null, [1 x %struct.HwFMIndexData]* %3, [128 x i8]* null, [128 x i8]* %1)
  %4 = bitcast [1 x %struct.HwFMIndexData]* %3 to %struct.HwFMIndexData*
  %5 = bitcast [128 x i8]* %1 to i8*
  %6 = call i64 @hls_fm_search_hw_stub(%struct.HwFMIndexData* %4, i8* %5, i32 %2)
  call void @copy_in([1 x %struct.HwFMIndexData]* null, [1 x %struct.HwFMIndexData]* %3, [128 x i8]* null, [128 x i8]* %1)
  ret i64 %6
}

attributes #0 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #1 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyin" }
attributes #2 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #3 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="arraycpy_hls" }
attributes #4 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyout" }
attributes #5 = { "fpga.wrapper.func"="stub" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
