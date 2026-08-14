// -----// IR Dump After PTOFlattenFusionRegion (pto-flatten-fusion-region) //----- //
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
  %11 = pto.vmi.broadcast %cst_0 : f32 -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
  %12:4 = scf.for %arg5 = %c0 to %c128 step %c4 iter_args(%arg6 = %11, %arg7 = %11, %arg8 = %11, %arg9 = %11) -> (!pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>) {
    %55 = arith.muli %arg5, %c64 : index
    %56 = pto.vmi.load %10[%55] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %57 = pto.vmi.maxf %arg6, %56 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %58 = arith.addi %arg5, %c1 : index
    %59 = arith.muli %58, %c64 : index
    %60 = pto.vmi.load %10[%59] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %61 = pto.vmi.maxf %arg7, %60 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %62 = arith.addi %arg5, %c2 : index
    %63 = arith.muli %62, %c64 : index
    %64 = pto.vmi.load %10[%63] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %65 = pto.vmi.maxf %arg8, %64 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %66 = arith.addi %arg5, %c3 : index
    %67 = arith.muli %66, %c64 : index
    %68 = pto.vmi.load %10[%67] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %69 = pto.vmi.maxf %arg9, %68 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    scf.yield %57, %61, %65, %69 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
  } {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"}
  %13 = pto.vmi.maxf %12#0, %12#1 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
  %14 = pto.vmi.maxf %13, %12#2 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
  %15 = pto.vmi.maxf %14, %12#3 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
  %16 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
  %17 = pto.castptr %16 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
  %18 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : index -> !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
  %19 = pto.vmi.broadcast %cst_1 : f32 -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
  %20 = pto.vmi.mulf %15, %19 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
  pto.vmi.masked_store %20, %17[%c0], %18 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
  %21 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
  %22 = pto.castptr %21 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
  %23 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
  %24 = pto.castptr %23 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
  %25 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : index -> !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
  %26 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
  %27 = pto.castptr %26 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
  %28 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : index -> !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
  %29 = pto.vmi.broadcast %cst : f32 -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
  %30 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
  %31 = pto.castptr %30 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
  %32 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
  %33 = pto.castptr %32 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
  %34:2 = scf.for %arg5 = %c0 to %c128 step %c1 iter_args(%arg6 = %29, %arg7 = %33) -> (!pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<bf16, ub>) {
    %55 = arith.muli %arg5, %c64 : index
    %56 = pto.vmi.load %22[%55] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %57 = pto.vmi.subf %56, %20 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %58 = pto.vmi.mulf %57, %19 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %59 = pto.vmi.exp %58 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    pto.vmi.masked_store %59, %24[%55], %25 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
    %60 = pto.vmi.addf %arg6, %59 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
    %61 = pto.vmi.truncf %59 {saturate = "SAT"} : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous, lane_stride = 2>>
    %62 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xb16, #pto.vmi.layout<contiguous, lane_stride = 2>>
    pto.vmi.masked_store %61, %31[%55], %62 : !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous, lane_stride = 2>>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xb16, #pto.vmi.layout<contiguous, lane_stride = 2>>
    %63 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xb16, #pto.vmi.layout<contiguous>>
    %64 = pto.vmi.ensure_layout %61 : !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous, lane_stride = 2>> -> !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous>>
    %65 = pto.vmi.stride_store %64, %arg7[%c0], %c129_i16, %c1_i16, %63 : !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous>>, !pto.ptr<bf16, ub>, i16, i16, !pto.vmi.mask<64xb16, #pto.vmi.layout<contiguous>> -> !pto.ptr<bf16, ub>
    scf.yield %60, %65 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<bf16, ub>
  }
  pto.vmi.masked_store %34#0, %27[%c0], %28 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
  pto.set_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
  pto.wait_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
  %35 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
  %36 = pto.castptr %35 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
  %37 = pto.castptr %arg1 : memref<?xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
  %38 = pto.addptr %36, %c0 : <bf16, ub> -> <bf16, ub>
  %39 = pto.addptr %37, %c0 : <bf16, gm> -> <bf16, gm>
  pto.mte_ub_gm %38, %39, %c128_i64 nburst(%c128_i64, %c128_i64, %c128_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
  %40 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
  %41 = pto.castptr %40 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
  %42 = pto.castptr %arg4 : memref<?xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
  %43 = pto.addptr %41, %c0 : <bf16, ub> -> <bf16, ub>
  %44 = pto.addptr %42, %c0 : <bf16, gm> -> <bf16, gm>
  pto.mte_ub_gm %43, %44, %c4096_i64 nburst(%c4_i64, %c4128_i64, %c4096_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
  %45 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
  %46 = pto.castptr %45 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
  %47 = pto.castptr %arg2 : memref<?xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
  %48 = pto.addptr %46, %c0 : <f32, ub> -> <f32, ub>
  %49 = pto.addptr %47, %c0 : <f32, gm> -> <f32, gm>
  pto.mte_ub_gm %48, %49, %c256_i64 nburst(%c1_i64, %c256_i64, %c0_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
  %50 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
  %51 = pto.castptr %50 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
  %52 = pto.castptr %arg3 : memref<?xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
  %53 = pto.addptr %51, %c0 : <f32, ub> -> <f32, ub>
  %54 = pto.addptr %52, %c0 : <f32, gm> -> <f32, gm>
  pto.mte_ub_gm %53, %54, %c256_i64 nburst(%c1_i64, %c256_i64, %c0_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
  return
}
