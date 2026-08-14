// -----// IR Dump After VMIToVPTO (vmi-to-vpto) //----- //
module attributes {pto.backend = "vpto", pto.kernel_kind = #pto.kernel_kind<vector>, pto.target_arch = "a5"} {
  func.func @fa_dn_softmax_128x64_rowplusone(%arg0: memref<?xf32, #pto.address_space<gm>>, %arg1: memref<?xbf16, #pto.address_space<gm>>, %arg2: memref<?xf32, #pto.address_space<gm>>, %arg3: memref<?xf32, #pto.address_space<gm>>, %arg4: memref<?xbf16, #pto.address_space<gm>>) attributes {pto.kernel} {
    %c3 = arith.constant 3 : index
    %c1_i16 = arith.constant 1 : i16
    %c129_i16 = arith.constant 129 : i16
    %cst = arith.constant 0.000000e+00 : f32
    %cst_0 = arith.constant 0xFF800000 : f32
    %c128_i64 = arith.constant 128 : i64
    %c4096_i64 = arith.constant 4096 : i64
    %c4128_i64 = arith.constant 4128 : i64
    %c4_i64 = arith.constant 4 : i64
    %c256_i64 = arith.constant 256 : i64
    %c1_i64 = arith.constant 1 : i64
    %c2 = arith.constant 2 : index
    %c0 = arith.constant 0 : index
    %cst_1 = arith.constant 1.250000e-01 : f32
    %c4 = arith.constant 4 : index
    %c64 = arith.constant 64 : index
    %c128 = arith.constant 128 : index
    %c1 = arith.constant 1 : index
    %c0_i64 = arith.constant 0 : i64
    %c32768_i64 = arith.constant 32768 : i64
    %c33024_i64 = arith.constant 33024 : i64
    %c33280_i64 = arith.constant 33280 : i64
    %c49664_i64 = arith.constant 49664 : i64
    %0 = pto.castptr %arg0 : memref<?xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %1 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %2 = pto.castptr %1 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %3 = pto.addptr %0, %c0 : <f32, gm> -> <f32, gm>
    %4 = pto.addptr %2, %c0 : <f32, ub> -> <f32, ub>
    pto.mte_gm_ub %3, %4, %c0_i64, %c256_i64 nburst(%c128_i64, %c256_i64, %c256_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0>} : !pto.ptr<f32, gm>, !pto.ptr<f32, ub>, i64, i64, i64, i64, i64
    pto.set_flag[<PIPE_MTE2>, <PIPE_V>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_MTE2>, <PIPE_V>, <EVENT_ID0>]
    %5 = pto.alloc_tile addr = %c32768_i64 : !pto.tile_buf<vec, 1x64xf32>
    %6 = pto.alloc_tile addr = %c33024_i64 : !pto.tile_buf<vec, 1x64xf32>
    %7 = pto.alloc_tile addr = %c33280_i64 : !pto.tile_buf<vec, 128x64xbf16>
    %8 = pto.alloc_tile addr = %c49664_i64 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>
    %9 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %10 = pto.castptr %9 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %11 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
    %12 = pto.vdup %cst_0, %11 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
    %13:4 = scf.for %arg5 = %c0 to %c128 step %c4 iter_args(%arg6 = %12, %arg7 = %12, %arg8 = %12, %arg9 = %12) -> (!pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.vreg<64xf32>) {
      %62 = arith.muli %arg5, %c64 : index
      %result = pto.vlds %10[%62] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
      %63 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %64 = pto.vmax %arg6, %result, %63 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %65 = arith.addi %arg5, %c1 : index
      %66 = arith.muli %65, %c64 : index
      %result_2 = pto.vlds %10[%66] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
      %67 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %68 = pto.vmax %arg7, %result_2, %67 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %69 = arith.addi %arg5, %c2 : index
      %70 = arith.muli %69, %c64 : index
      %result_3 = pto.vlds %10[%70] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
      %71 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %72 = pto.vmax %arg8, %result_3, %71 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %73 = arith.addi %arg5, %c3 : index
      %74 = arith.muli %73, %c64 : index
      %result_4 = pto.vlds %10[%74] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
      %75 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %76 = pto.vmax %arg9, %result_4, %75 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      scf.yield %64, %68, %72, %76 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.vreg<64xf32>
    } {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"}
    %14 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
    %15 = pto.vmax %13#0, %13#1, %14 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
    %16 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
    %17 = pto.vmax %15, %13#2, %16 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
    %18 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
    %19 = pto.vmax %17, %13#3, %18 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
    %20 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %21 = pto.castptr %20 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %22 = pto.pge_b32 "PAT_ALL" : !pto.mask<b32>
    %23 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
    %24 = pto.vdup %cst_1, %23 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
    %25 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
    %26 = pto.vmul %19, %24, %25 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
    pto.vsts %26, %21[%c0], %22 : !pto.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.mask<b32>
    %27 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %28 = pto.castptr %27 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %29 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %30 = pto.castptr %29 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %31 = pto.pge_b32 "PAT_ALL" : !pto.mask<b32>
    %32 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %33 = pto.castptr %32 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %34 = pto.pge_b32 "PAT_ALL" : !pto.mask<b32>
    %35 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
    %36 = pto.vdup %cst, %35 : f32, !pto.mask<b32> -> !pto.vreg<64xf32>
    %37 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
    %38 = pto.castptr %37 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %39 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
    %40 = pto.castptr %39 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %41:2 = scf.for %arg5 = %c0 to %c128 step %c1 iter_args(%arg6 = %36, %arg7 = %40) -> (!pto.vreg<64xf32>, !pto.ptr<bf16, ub>) {
      %62 = arith.muli %arg5, %c64 : index
      %result = pto.vlds %28[%62] : !pto.ptr<f32, ub> -> !pto.vreg<64xf32>
      %63 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %64 = pto.vsub %result, %26, %63 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %65 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %66 = pto.vmul %64, %24, %65 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %67 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %68 = pto.vexp %66, %67 : !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      pto.vsts %68, %30[%62], %31 : !pto.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.mask<b32>
      %69 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %70 = pto.vadd %arg6, %68, %69 : !pto.vreg<64xf32>, !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<64xf32>
      %71 = pto.pset_b32 "PAT_ALL" : !pto.mask<b32>
      %72 = pto.vcvt %68, %71 {part = "EVEN", rnd = "R", sat = "SAT"} : !pto.vreg<64xf32>, !pto.mask<b32> -> !pto.vreg<128xbf16>
      %73 = pto.pge_b32 "PAT_ALL" : !pto.mask<b32>
      pto.vsts %72, %38[%62], %73 {dist = "PK_B32"} : !pto.vreg<128xbf16>, !pto.ptr<bf16, ub>, !pto.mask<b32>
      %74 = pto.pge_b16 "PAT_VL64" : !pto.mask<b16>
      %75 = pto.vbitcast %72 : !pto.vreg<128xbf16> -> !pto.vreg<64xui32>
      %76 = pto.vpack %75, "LOWER" : !pto.vreg<64xui32> -> !pto.vreg<128xui16>
      %77 = pto.vbitcast %76 : !pto.vreg<128xui16> -> !pto.vreg<128xbf16>
      %78 = pto.addptr %arg7, %c0 : <bf16, ub> -> <bf16, ub>
      %79 = pto.vsstb %77, %78, %c129_i16, %c1_i16, %74 : !pto.vreg<128xbf16>, !pto.ptr<bf16, ub>, i16, i16, !pto.mask<b16> -> !pto.ptr<bf16, ub>
      scf.yield %70, %79 : !pto.vreg<64xf32>, !pto.ptr<bf16, ub>
    }
    pto.vsts %41#0, %33[%c0], %34 : !pto.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.mask<b32>
    pto.set_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    %42 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
    %43 = pto.castptr %42 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %44 = pto.castptr %arg1 : memref<?xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
    %45 = pto.addptr %43, %c0 : <bf16, ub> -> <bf16, ub>
    %46 = pto.addptr %44, %c0 : <bf16, gm> -> <bf16, gm>
    pto.mte_ub_gm %45, %46, %c128_i64 nburst(%c128_i64, %c128_i64, %c128_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
    %47 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
    %48 = pto.castptr %47 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %49 = pto.castptr %arg4 : memref<?xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
    %50 = pto.addptr %48, %c0 : <bf16, ub> -> <bf16, ub>
    %51 = pto.addptr %49, %c0 : <bf16, gm> -> <bf16, gm>
    pto.mte_ub_gm %50, %51, %c4096_i64 nburst(%c4_i64, %c4128_i64, %c4096_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
    %52 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %53 = pto.castptr %52 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %54 = pto.castptr %arg2 : memref<?xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %55 = pto.addptr %53, %c0 : <f32, ub> -> <f32, ub>
    %56 = pto.addptr %54, %c0 : <f32, gm> -> <f32, gm>
    pto.mte_ub_gm %55, %56, %c256_i64 nburst(%c1_i64, %c256_i64, %c0_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
    %57 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %58 = pto.castptr %57 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %59 = pto.castptr %arg3 : memref<?xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %60 = pto.addptr %58, %c0 : <f32, ub> -> <f32, ub>
    %61 = pto.addptr %59, %c0 : <f32, gm> -> <f32, gm>
    pto.mte_ub_gm %60, %61, %c256_i64 nburst(%c1_i64, %c256_i64, %c0_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
    return
  }
}
