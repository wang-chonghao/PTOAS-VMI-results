// -----// IR Dump After VMILayoutAssignment (vmi-layout-assignment) //----- //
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
      %32 = pto.vmi.broadcast %cst_0 : f32 -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
      %33:4 = scf.for %arg5 = %c0 to %c128 step %c4 iter_args(%arg6 = %32, %arg7 = %32, %arg8 = %32, %arg9 = %32) -> (!pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>) {
        %58 = arith.muli %arg5, %c64 : index
        %59 = pto.vmi.load %31[%58] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %60 = pto.vmi.maxf %arg6, %59 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %61 = arith.addi %arg5, %c1 : index
        %62 = arith.muli %61, %c64 : index
        %63 = pto.vmi.load %31[%62] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %64 = pto.vmi.maxf %arg7, %63 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %65 = arith.addi %arg5, %c2 : index
        %66 = arith.muli %65, %c64 : index
        %67 = pto.vmi.load %31[%66] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %68 = pto.vmi.maxf %arg8, %67 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %69 = arith.addi %arg5, %c3 : index
        %70 = arith.muli %69, %c64 : index
        %71 = pto.vmi.load %31[%70] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %72 = pto.vmi.maxf %arg9, %71 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        scf.yield %60, %64, %68, %72 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
      } {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"}
      %34 = pto.vmi.maxf %33#0, %33#1 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
      %35 = pto.vmi.maxf %34, %33#2 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
      %36 = pto.vmi.maxf %35, %33#3 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
      %37 = pto.pointer_cast(%c32768_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %38 = pto.castptr %37 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %39 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : index -> !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
      %40 = pto.vmi.broadcast %cst_1 : f32 -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
      %41 = pto.vmi.mulf %36, %40 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
      pto.vmi.masked_store %41, %38[%c0], %39 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
      %42 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %43 = pto.castptr %42 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %44 = pto.pointer_cast(%c0_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xf32, #pto.address_space<vec>>
      %45 = pto.castptr %44 : memref<128x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %46 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : index -> !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
      %47 = pto.pointer_cast(%c33024_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<1x64xf32, #pto.address_space<vec>>
      %48 = pto.castptr %47 : memref<1x64xf32, #pto.address_space<vec>> -> !pto.ptr<f32, ub>
      %49 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : index -> !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
      %50 = pto.vmi.broadcast %cst : f32 -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
      %51 = pto.pointer_cast(%c33280_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<row_major>, slayout=#pto.slayout<none_box>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<null>>} : memref<128x64xbf16, #pto.address_space<vec>>
      %52 = pto.castptr %51 : memref<128x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
      %53 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} : index -> !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
      %54 = pto.pointer_cast(%c49664_i64) {config = #pto.tile_buf_config<blayout=#pto.blayout<col_major>, slayout=#pto.slayout<row_major>, s_fractal_size=512, pad=#pto.pad_value<null>, compact=#pto.compact_mode<row_plus_one>>} : memref<129x64xbf16, #pto.address_space<vec>>
      %55 = pto.castptr %54 : memref<129x64xbf16, #pto.address_space<vec>> -> !pto.ptr<bf16, ub>
      %56 = pto.vmi.create_mask %c64 {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} : index -> !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
      %57:2 = scf.for %arg5 = %c0 to %c128 step %c1 iter_args(%arg6 = %50, %arg7 = %55) -> (!pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<bf16, ub>) {
        %58 = arith.muli %arg5, %c64 : index
        %59 = pto.vmi.load %43[%58] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %60 = pto.vmi.subf %59, %41 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %61 = pto.vmi.mulf %60, %40 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %62 = pto.vmi.exp %61 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        pto.vmi.masked_store %62, %45[%58], %46 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
        %63 = pto.vmi.addf %arg6, %62 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>
        %64 = pto.vmi.truncf %62 {saturate = "SAT"} : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>> -> !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous, lane_stride = 2>>
        %65 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xb16, #pto.vmi.layout<contiguous, lane_stride = 2>>
        pto.vmi.masked_store %64, %52[%58], %65 : !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous, lane_stride = 2>>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xb16, #pto.vmi.layout<contiguous, lane_stride = 2>>
        %66 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xb16, #pto.vmi.layout<contiguous>>
        %67 = pto.vmi.ensure_layout %64 : !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous, lane_stride = 2>> -> !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous>>
        %68 = pto.vmi.stride_store %67, %arg7[%c0], %c129_i16, %c1_i16, %66 : !pto.vmi.vreg<64xbf16, #pto.vmi.layout<contiguous>>, !pto.ptr<bf16, ub>, i16, i16, !pto.vmi.mask<64xb16, #pto.vmi.layout<contiguous>> -> !pto.ptr<bf16, ub>
        scf.yield %63, %68 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<bf16, ub>
      }
      pto.vmi.masked_store %57#0, %48[%c0], %49 : !pto.vmi.vreg<64xf32, #pto.vmi.layout<contiguous>>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xb32, #pto.vmi.layout<contiguous>>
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
