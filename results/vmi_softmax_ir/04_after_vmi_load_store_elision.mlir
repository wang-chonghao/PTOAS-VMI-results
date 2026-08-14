// -----// IR Dump After PTOVmiLoadStoreElision (pto-vmi-load-store-elision) //----- //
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
    %32 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %33 = pto.castptr %32 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %34 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : index -> !pto.vmi.mask<64xpred>
    %35 = pto.vmi.vbrc %cst_0 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : f32 -> !pto.vmi.vreg<64xf32>
    %36:4 = scf.for %arg5 = %c0 to %c128 step %c4 iter_args(%arg6 = %35, %arg7 = %35, %arg8 = %35, %arg9 = %35) -> (!pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>) {
      %79 = arith.muli %arg5, %c64 : index
      %80 = pto.vmi.vload %31[%79] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %81 = pto.vmi.vmax %arg6, %80, %34 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %82 = arith.addi %arg5, %c1 : index
      %83 = arith.muli %82, %c64 : index
      %84 = pto.vmi.vload %31[%83] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %85 = pto.vmi.vmax %arg7, %84, %34 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %86 = arith.addi %arg5, %c2 : index
      %87 = arith.muli %86, %c64 : index
      %88 = pto.vmi.vload %31[%87] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %89 = pto.vmi.vmax %arg8, %88, %34 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %90 = arith.addi %arg5, %c3 : index
      %91 = arith.muli %90, %c64 : index
      %92 = pto.vmi.vload %31[%91] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %93 = pto.vmi.vmax %arg9, %92, %34 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      scf.yield %81, %85, %89, %93 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>
    } {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"}
    %37 = pto.vmi.vmax %36#0, %36#1, %34 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
    %38 = pto.vmi.vmax %37, %36#2, %34 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
    %39 = pto.vmi.vmax %38, %36#3, %34 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
    %40 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %41 = pto.castptr %40 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %42 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %43 = pto.castptr %42 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %44 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : index -> !pto.vmi.mask<64xpred>
    %45 = pto.vmi.vmuls %39, %cst_1, %44 : !pto.vmi.vreg<64xf32>, f32, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
    pto.vmi.vstore %45, %43[%c0], %44 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
    %46 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %47 = pto.castptr %46 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %48 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %49 = pto.castptr %48 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %50 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %51 = pto.castptr %50 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %52 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : index -> !pto.vmi.mask<64xpred>
    %53 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %54 = pto.castptr %53 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %55 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %56 = pto.castptr %55 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %57 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %58 = pto.castptr %57 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %59 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %60 = pto.castptr %59 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %61 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : index -> !pto.vmi.mask<64xpred>
    %62 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %63 = pto.castptr %62 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %64 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
    %65 = pto.castptr %64 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %66 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : index -> !pto.vmi.mask<64xpred>
    %67 = pto.vmi.vbrc %cst {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : f32 -> !pto.vmi.vreg<64xf32>
    %68 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
    %69 = pto.castptr %68 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
    %70 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
    %71 = pto.castptr %70 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %72 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} : index -> !pto.vmi.mask<64xpred>
    %73 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
    %74 = pto.castptr %73 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %75 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
    %76 = pto.castptr %75 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
    %77 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} : index -> !pto.vmi.mask<64xpred>
    %78:2 = scf.for %arg5 = %c0 to %c128 step %c1 iter_args(%arg6 = %67, %arg7 = %76) -> (!pto.vmi.vreg<64xf32>, !pto.ptr<bf16, ub>) {
      %79 = arith.muli %arg5, %c64 : index
      %80 = pto.vmi.vload %47[%79] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %81 = pto.vmi.vsub %80, %45, %52 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %82 = pto.vmi.vmuls %81, %cst_1, %44 : !pto.vmi.vreg<64xf32>, f32, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %83 = pto.vmi.vexp %82, %61 : !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      pto.vmi.vstore %83, %60[%79], %61 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      %84 = pto.vmi.vadd %arg6, %83, %66 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %85 = pto.vmi.vcvt %83 {saturate = "SAT"} : !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xbf16>
      pto.vmi.vstore %85, %71[%79], %72 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred>
      %86 = pto.vmi.vstore %85, %arg7[%c0], %c129_i16, %c1_i16, %77 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred> -> !pto.ptr<bf16, ub>
      scf.yield %84, %86 : !pto.vmi.vreg<64xf32>, !pto.ptr<bf16, ub>
    }
    pto.vmi.vstore %78#0, %65[%c0], %66 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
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
