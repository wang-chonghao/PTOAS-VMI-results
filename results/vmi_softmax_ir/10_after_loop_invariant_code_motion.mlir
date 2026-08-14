// -----// IR Dump After LoopInvariantCodeMotion (loop-invariant-code-motion) //----- //
module attributes {pto.backend = "vpto", pto.kernel_kind = #pto.kernel_kind<vector>, pto.target_arch = "a5"} {
  func.func @fa_dn_softmax_128x64_rowplusone(%arg0: !pto.ptr<f32, gm>, %arg1: !pto.ptr<bf16, gm>, %arg2: !pto.ptr<f32, gm>, %arg3: !pto.ptr<f32, gm>, %arg4: !pto.ptr<bf16, gm>) attributes {pto.kernel} {
    %false = arith.constant false
    %c49664_i64 = arith.constant 49664 : i64
    %c33280_i64 = arith.constant 33280 : i64
    %c33024_i64 = arith.constant 33024 : i64
    %c32768_i64 = arith.constant 32768 : i64
    %c0_i64 = arith.constant 0 : i64
    %c1 = arith.constant 1 : index
    %c128 = arith.constant 128 : index
    %c64 = arith.constant 64 : index
    %c4 = arith.constant 4 : index
    %cst = arith.constant 1.250000e-01 : f32
    %c0 = arith.constant 0 : index
    %c2 = arith.constant 2 : index
    %c1_i64 = arith.constant 1 : i64
    %c256_i64 = arith.constant 256 : i64
    %c4_i64 = arith.constant 4 : i64
    %c4128_i64 = arith.constant 4128 : i64
    %c4096_i64 = arith.constant 4096 : i64
    %c128_i64 = arith.constant 128 : i64
    %cst_0 = arith.constant 0xFF800000 : f32
    %cst_1 = arith.constant 0.000000e+00 : f32
    %c129_i16 = arith.constant 129 : i16
    %c1_i16 = arith.constant 1 : i16
    %c3 = arith.constant 3 : index
    %0 = pto.castptr %c0_i64 : i64 -> !pto.ptr<f32, ub>
    %1 = pto.addptr %arg0, %c0 : <f32, gm> -> <f32, gm>
    %2 = pto.addptr %0, %c0 : <f32, ub> -> <f32, ub>
    pto.copy_gm_to_ubuf %1, %2, %c0_i64, %c128_i64, %c256_i64, %c0_i64, %c0_i64, %false, %c0_i64, %c256_i64, %c256_i64 : !pto.ptr<f32, gm>, !pto.ptr<f32, ub>, i64, i64, i64, i64, i64, i1, i64, i64, i64
    pto.set_flag[<PIPE_MTE2>, <PIPE_V>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_MTE2>, <PIPE_V>, <EVENT_ID0>]
    %3 = pto.alloc_tile addr = %c32768_i64 : !pto.tile_buf<vec, 1x64xf32>
    %4 = pto.alloc_tile addr = %c33024_i64 : !pto.tile_buf<vec, 1x64xf32>
    %5 = pto.alloc_tile addr = %c33280_i64 : !pto.tile_buf<vec, 128x64xbf16>
    %6 = pto.alloc_tile addr = %c49664_i64 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>
    %7 = pto.castptr %c32768_i64 : i64 -> !pto.ptr<f32, ub>
    %8 = pto.castptr %c33024_i64 : i64 -> !pto.ptr<f32, ub>
    %9 = pto.castptr %c33280_i64 : i64 -> !pto.ptr<bf16, ub>
    %10 = pto.castptr %c49664_i64 : i64 -> !pto.ptr<bf16, ub>
    pto.vecscope {
      %19 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %20 = pto.vdup %cst_0, %19 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
      %21 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %22 = pto.vdup %cst_0, %21 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
      %23 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %24 = pto.vdup %cst_0, %23 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
      %25 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %26 = pto.vdup %cst_0, %25 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
      %27 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %28 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %29 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %30 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %31:4 = scf.for %arg5 = %c0 to %c128 step %c4 iter_args(%arg6 = %26, %arg7 = %24, %arg8 = %22, %arg9 = %20) -> (!pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.vreg<64xf32>) {
        %57 = arith.muli %arg5, %c64 : index
        %result = pto.vlds %0[%57] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
        %58 = pto.vmax %arg6, %result, %27 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
        %59 = arith.addi %arg5, %c1 : index
        %60 = arith.muli %59, %c64 : index
        %result_2 = pto.vlds %0[%60] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
        %61 = pto.vmax %arg7, %result_2, %28 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
        %62 = arith.addi %arg5, %c2 : index
        %63 = arith.muli %62, %c64 : index
        %result_3 = pto.vlds %0[%63] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
        %64 = pto.vmax %arg8, %result_3, %29 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
        %65 = arith.addi %arg5, %c3 : index
        %66 = arith.muli %65, %c64 : index
        %result_4 = pto.vlds %0[%66] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
        %67 = pto.vmax %arg9, %result_4, %30 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
        scf.yield %58, %61, %64, %67 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.vreg<64xf32>
      } {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"}
      %32 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %33 = pto.vmax %31#0, %31#1, %32 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %34 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %35 = pto.vmax %33, %31#2, %34 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %36 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %37 = pto.vmax %35, %31#3, %36 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %38 = pto.pge_b32 "PAT_ALL" : !pto.mask<b32>
      %39 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %40 = pto.vdup %cst, %39 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
      %41 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %42 = pto.vmul %37, %40, %41 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      pto.vsts %42, %7[%c0], %38 : !pto.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.mask<b32>
      %43 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %44 = pto.vdup %cst_1, %43 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
      %45 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %46 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %47 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %48 = pto.vdup %cst, %47 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
      %49 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %50 = pto.pge_b32 "PAT_ALL" : !pto.mask<b32>
      %51 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %52 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %53 = pto.pge_b32 "PAT_ALL" : !pto.mask<b32>
      %54 = pto.pge_b16 "PAT_VL64" : !pto.mask<b16>
      %55:2 = scf.for %arg5 = %c0 to %c128 step %c1 iter_args(%arg6 = %44, %arg7 = %10) -> (!pto.vreg<64xf32>, !pto.ptr<bf16, ub>) {
        %57 = arith.muli %arg5, %c64 : index
        %result = pto.vlds %0[%57] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
        %58 = pto.vsub %result, %42, %45 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
        %59 = pto.vmul %58, %48, %46 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
        %60 = pto.vexp %59, %49 : !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
        pto.vsts %60, %0[%57], %50 : !pto.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.mask<b32>
        %61 = pto.vadd %arg6, %60, %51 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
        %62 = pto.vcvt %60, %52 {part = "EVEN", rnd = "R", sat = "SAT"} : !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<128xbf16>
        pto.vsts %62, %9[%57], %53 {dist = "PK_B32"} : !pto.vreg<128xbf16>, !pto.ptr<bf16, ub>, !pto.mask<b32>
        %63 = pto.vbitcast %62 : !pto.vreg<128xbf16> -> !pto.vreg<64xui32>
        %64 = pto.vpack %63, "LOWER" : !pto.vreg<64xui32> -> !pto.vreg<128xui16>
        %65 = pto.vbitcast %64 : !pto.vreg<128xui16> -> !pto.vreg<128xbf16>
        %66 = pto.addptr %arg7, %c0 : <bf16, ub> -> <bf16, ub>
        %67 = pto.vsstb %65, %66, %c129_i16, %c1_i16, %54 : !pto.vreg<128xbf16>, !pto.ptr<bf16, ub>, i16, i16, !pto.mask<b16> -> !pto.ptr<bf16, ub>
        scf.yield %61, %67 : !pto.vreg<64xf32>, !pto.ptr<bf16, ub>
      }
      %56 = pto.pge_b32 "PAT_ALL" : !pto.mask<b32>
      pto.vsts %55#0, %8[%c0], %56 : !pto.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.mask<b32>
    }
    pto.set_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    %11 = pto.addptr %9, %c0 : <bf16, ub> -> <bf16, ub>
    %12 = pto.addptr %arg1, %c0 : <bf16, gm> -> <bf16, gm>
    pto.copy_ubuf_to_gm %11, %12, %c0_i64, %c128_i64, %c128_i64, %c0_i64, %c128_i64, %c128_i64 : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64, i64
    %13 = pto.addptr %10, %c0 : <bf16, ub> -> <bf16, ub>
    %14 = pto.addptr %arg4, %c0 : <bf16, gm> -> <bf16, gm>
    pto.copy_ubuf_to_gm %13, %14, %c0_i64, %c4_i64, %c4096_i64, %c0_i64, %c4096_i64, %c4128_i64 : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64, i64
    %15 = pto.addptr %7, %c0 : <f32, ub> -> <f32, ub>
    %16 = pto.addptr %arg2, %c0 : <f32, gm> -> <f32, gm>
    pto.copy_ubuf_to_gm %15, %16, %c0_i64, %c1_i64, %c256_i64, %c0_i64, %c0_i64, %c256_i64 : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64, i64
    %17 = pto.addptr %8, %c0 : <f32, ub> -> <f32, ub>
    %18 = pto.addptr %arg3, %c0 : <f32, gm> -> <f32, gm>
    pto.copy_ubuf_to_gm %17, %18, %c0_i64, %c1_i64, %c256_i64, %c0_i64, %c0_i64, %c256_i64 : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64, i64
    return
  }
}
