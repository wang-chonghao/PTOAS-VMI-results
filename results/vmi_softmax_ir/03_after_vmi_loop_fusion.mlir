// -----// IR Dump After PTOVmiLoopFusion (pto-vmi-loop-fusion) //----- //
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
      %32 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %33 = pto.castptr %32 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %34 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : index -> !pto.vmi.mask<64xpred>
      %35 = pto.vmi.vbrc %cst_0 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : f32 -> !pto.vmi.vreg<64xf32>
      %36:4 = scf.for %arg5 = %c0 to %c128 step %c4 iter_args(%arg6 = %35, %arg7 = %35, %arg8 = %35, %arg9 = %35) -> (!pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>) {
        %81 = arith.muli %arg5, %c64 : index
        %82 = pto.vmi.vload %31[%81] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %83 = pto.vmi.vmax %arg6, %82, %34 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        %84 = arith.addi %arg5, %c1 : index
        %85 = arith.muli %84, %c64 : index
        %86 = pto.vmi.vload %31[%85] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %87 = pto.vmi.vmax %arg7, %86, %34 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        %88 = arith.addi %arg5, %c2 : index
        %89 = arith.muli %88, %c64 : index
        %90 = pto.vmi.vload %31[%89] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %91 = pto.vmi.vmax %arg8, %90, %34 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        %92 = arith.addi %arg5, %c3 : index
        %93 = arith.muli %92, %c64 : index
        %94 = pto.vmi.vload %31[%93] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %95 = pto.vmi.vmax %arg9, %94, %34 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        scf.yield %83, %87, %91, %95 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>
      } {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"}
      %37 = pto.vmi.vmax %36#0, %36#1, %34 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %38 = pto.vmi.vmax %37, %36#2, %34 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %39 = pto.vmi.vmax %38, %36#3, %34 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      pto.vmi.vstore %39, %33[%c0], %34 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      %40 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %41 = pto.castptr %40 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %42 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %43 = pto.castptr %42 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %44 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : index -> !pto.vmi.mask<64xpred>
      %45 = pto.vmi.vload %41[%c0] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %46 = pto.vmi.vmuls %45, %cst_1, %44 : !pto.vmi.vreg<64xf32>, f32, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      pto.vmi.vstore %46, %43[%c0], %44 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      %47 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %48 = pto.castptr %47 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %49 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %50 = pto.castptr %49 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %51 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %52 = pto.castptr %51 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %53 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : index -> !pto.vmi.mask<64xpred>
      %54 = pto.vmi.vload %50[%c0] {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %55 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %56 = pto.castptr %55 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %57 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %58 = pto.castptr %57 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %59 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %60 = pto.castptr %59 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %61 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %62 = pto.castptr %61 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %63 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : index -> !pto.vmi.mask<64xpred>
      %64 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %65 = pto.castptr %64 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %66 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %67 = pto.castptr %66 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %68 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : index -> !pto.vmi.mask<64xpred>
      %69 = pto.vmi.vbrc %cst {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : f32 -> !pto.vmi.vreg<64xf32>
      %70 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %71 = pto.castptr %70 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %72 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
      %73 = pto.castptr %72 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
      %74 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} : index -> !pto.vmi.mask<64xpred>
      %75 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
      %76 = pto.castptr %75 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
      %77 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
      %78 = pto.castptr %77 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
      %79 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} : index -> !pto.vmi.mask<64xpred>
      %80:2 = scf.for %arg5 = %c0 to %c128 step %c1 iter_args(%arg6 = %69, %arg7 = %78) -> (!pto.vmi.vreg<64xf32>, !pto.ptr<bf16, ub>) {
        %81 = arith.muli %arg5, %c64 : index
        %82 = pto.vmi.vload %48[%81] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %83 = pto.vmi.vsub %82, %54, %53 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        pto.vmi.vstore %83, %52[%81], %53 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
        %84 = arith.muli %arg5, %c64 : index
        %85 = pto.vmi.vload %56[%84] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %86 = pto.vmi.vmuls %85, %cst_1, %44 : !pto.vmi.vreg<64xf32>, f32, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        pto.vmi.vstore %86, %58[%84], %44 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
        %87 = arith.muli %arg5, %c64 : index
        %88 = pto.vmi.vload %60[%87] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %89 = pto.vmi.vexp %88, %63 : !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        pto.vmi.vstore %89, %62[%87], %63 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
        %90 = arith.muli %arg5, %c64 : index
        %91 = pto.vmi.vload %65[%90] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %92 = pto.vmi.vadd %arg6, %91, %68 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        %93 = arith.muli %arg5, %c64 : index
        %94 = pto.vmi.vload %71[%93] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %95 = pto.vmi.vcvt %94 {saturate = "SAT"} : !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xbf16>
        pto.vmi.vstore %95, %73[%93], %74 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred>
        %96 = arith.muli %arg5, %c64 : index
        %97 = pto.vmi.vload %76[%96] : !pto.ptr<bf16, ub> -> !pto.vmi.vreg<64xbf16>
        %98 = pto.vmi.vstore %97, %arg7[%c0], %c129_i16, %c1_i16, %79 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred> -> !pto.ptr<bf16, ub>
        scf.yield %92, %98 : !pto.vmi.vreg<64xf32>, !pto.ptr<bf16, ub>
      }
      pto.vmi.vstore %80#0, %67[%c0], %68 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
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
