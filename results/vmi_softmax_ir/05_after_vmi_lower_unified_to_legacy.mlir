// -----// IR Dump After VMILowerUnifiedToLegacy (vmi-lower-unified-to-legacy) //----- //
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
    %5:4 = pto.fusion_region {
      %26 = pto.alloc_tile addr = %c32768_i64 : !pto.tile_buf<vec, 1x64xf32>
      %27 = pto.alloc_tile addr = %c33024_i64 : !pto.tile_buf<vec, 1x64xf32>
      %28 = pto.alloc_tile addr = %c33280_i64 : !pto.tile_buf<vec, 128x64xbf16>
      %29 = pto.alloc_tile addr = %c49664_i64 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>
      %30 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %31 = pto.castptr %30 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %32 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : index -> !pto.vmi.mask<64xpred>
      %33 = pto.vmi.broadcast %cst_0 : f32 -> !pto.vmi.vreg<64xf32>
      %34:4 = scf.for %arg5 = %c0 to %c128 step %c4 iter_args(%arg6 = %33, %arg7 = %33, %arg8 = %33, %arg9 = %33) -> (!pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>) {
        %60 = arith.muli %arg5, %c64 : index
        %61 = pto.vmi.load %31[%60] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %62 = pto.vmi.maxf %arg6, %61 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
        %63 = arith.addi %arg5, %c1 : index
        %64 = arith.muli %63, %c64 : index
        %65 = pto.vmi.load %31[%64] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %66 = pto.vmi.maxf %arg7, %65 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
        %67 = arith.addi %arg5, %c2 : index
        %68 = arith.muli %67, %c64 : index
        %69 = pto.vmi.load %31[%68] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %70 = pto.vmi.maxf %arg8, %69 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
        %71 = arith.addi %arg5, %c3 : index
        %72 = arith.muli %71, %c64 : index
        %73 = pto.vmi.load %31[%72] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %74 = pto.vmi.maxf %arg9, %73 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
        scf.yield %62, %66, %70, %74 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>
      } {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"}
      %35 = pto.vmi.maxf %34#0, %34#1 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
      %36 = pto.vmi.maxf %35, %34#2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
      %37 = pto.vmi.maxf %36, %34#3 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
      %38 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %39 = pto.castptr %38 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %40 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : index -> !pto.vmi.mask<64xpred>
      %41 = pto.vmi.broadcast %cst_1 : f32 -> !pto.vmi.vreg<64xf32>
      %42 = pto.vmi.mulf %37, %41 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
      pto.vmi.masked_store %42, %39[%c0], %40 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      %43 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %44 = pto.castptr %43 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %45 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : index -> !pto.vmi.mask<64xpred>
      %46 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %47 = pto.castptr %46 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %48 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : index -> !pto.vmi.mask<64xpred>
      %49 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %50 = pto.castptr %49 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %51 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : index -> !pto.vmi.mask<64xpred>
      %52 = pto.vmi.broadcast %cst : f32 -> !pto.vmi.vreg<64xf32>
      %53 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
      %54 = pto.castptr %53 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
      %55 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} : index -> !pto.vmi.mask<64xpred>
      %56 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
      %57 = pto.castptr %56 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
      %58 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} : index -> !pto.vmi.mask<64xpred>
      %59:2 = scf.for %arg5 = %c0 to %c128 step %c1 iter_args(%arg6 = %52, %arg7 = %57) -> (!pto.vmi.vreg<64xf32>, !pto.ptr<bf16, ub>) {
        %60 = arith.muli %arg5, %c64 : index
        %61 = pto.vmi.load %44[%60] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %62 = pto.vmi.subf %61, %42 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
        %63 = pto.vmi.broadcast %cst_1 : f32 -> !pto.vmi.vreg<64xf32>
        %64 = pto.vmi.mulf %62, %63 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
        %65 = pto.vmi.exp %64 : !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
        pto.vmi.masked_store %65, %47[%60], %48 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
        %66 = pto.vmi.addf %arg6, %65 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xf32>
        %67 = pto.vmi.truncf %65 {saturate = "SAT"} : !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xbf16>
        pto.vmi.masked_store %67, %54[%60], %55 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred>
        %68 = pto.vmi.stride_store %67, %arg7[%c0], %c129_i16, %c1_i16, %58 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, i16, i16, !pto.vmi.mask<64xpred> -> !pto.ptr<bf16, ub>
        scf.yield %66, %68 : !pto.vmi.vreg<64xf32>, !pto.ptr<bf16, ub>
      }
      pto.vmi.masked_store %59#0, %50[%c0], %51 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      pto.yield(%26, %27, %28, %29) : (!pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 128x64xbf16>, !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>) -> ()
    } {pto.fusion.group_id = 0 : i64} : !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 128x64xbf16>, !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>
    pto.set_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    %6 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
    %7 = pto.castptr %6 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %8 = pto.castptr %arg1 : memref<?xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
    %9 = pto.addptr %7, %c0 : <bf16, ub> -> <bf16, ub>
    %10 = pto.addptr %8, %c0 : <bf16, gm> -> <bf16, gm>
    pto.mte_ub_gm %9, %10, %c128_i64 nburst(%c128_i64, %c128_i64, %c128_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
    %11 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
    %12 = pto.castptr %11 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %13 = pto.castptr %arg4 : memref<?xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
    %14 = pto.addptr %12, %c0 : <bf16, ub> -> <bf16, ub>
    %15 = pto.addptr %13, %c0 : <bf16, gm> -> <bf16, gm>
    pto.mte_ub_gm %14, %15, %c4096_i64 nburst(%c4_i64, %c4128_i64, %c4096_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
    %16 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %17 = pto.castptr %16 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %18 = pto.castptr %arg2 : memref<?xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %19 = pto.addptr %17, %c0 : <f32, ub> -> <f32, ub>
    %20 = pto.addptr %18, %c0 : <f32, gm> -> <f32, gm>
    pto.mte_ub_gm %19, %20, %c256_i64 nburst(%c1_i64, %c256_i64, %c0_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
    %21 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %22 = pto.castptr %21 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %23 = pto.castptr %arg3 : memref<?xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %24 = pto.addptr %22, %c0 : <f32, ub> -> <f32, ub>
    %25 = pto.addptr %23, %c0 : <f32, gm> -> <f32, gm>
    pto.mte_ub_gm %24, %25, %c256_i64 nburst(%c1_i64, %c256_i64, %c0_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
    return
  }
}
