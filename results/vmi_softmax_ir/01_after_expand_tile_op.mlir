// -----// IR Dump After ExpandTileOp (pto-expand-tile-op) //----- //
module attributes {pto.backend = "vpto", pto.kernel_kind = #pto.kernel_kind<vector>, pto.target_arch = "a5"} {
  func.func @fa_dn_softmax_128x64_rowplusone(%arg0: memref<?xf32, #pto.address_space<gm>>, %arg1: memref<?xbf16, #pto.address_space<gm>>, %arg2: memref<?xf32, #pto.address_space<gm>>, %arg3: memref<?xf32, #pto.address_space<gm>>, %arg4: memref<?xbf16, #pto.address_space<gm>>) attributes {pto.kernel} {
    %c49664_i64 = arith.constant 49664 : i64
    %c33280_i64 = arith.constant 33280 : i64
    %c33024_i64 = arith.constant 33024 : i64
    %c32768_i64 = arith.constant 32768 : i64
    %c0_i64 = arith.constant 0 : i64
    %c1 = arith.constant 1 : index
    %c128 = arith.constant 128 : index
    %c64 = arith.constant 64 : index
    %c4 = arith.constant 4 : index
    %c8 = arith.constant 8 : index
    %c16 = arith.constant 16 : index
    %c256 = arith.constant 256 : index
    %c2048 = arith.constant 2048 : index
    %c8192 = arith.constant 8192 : index
    %cst = arith.constant 1.250000e-01 : f32
    %reinterpret_cast = memref.reinterpret_cast %arg0 to offset: [0], sizes: [%c1, %c1, %c1, %c128, %c64], strides: [%c8192, %c8192, %c8192, %c64, %c1] {layout = #pto.layout<nd>} : memref<?xf32, #pto.address_space<gm>> to memref<?x?x?x?x?xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %reinterpret_cast_0 = memref.reinterpret_cast %arg1 to offset: [0], sizes: [%c1, %c1, %c1, %c128, %c64], strides: [%c8192, %c8192, %c8192, %c64, %c1] {layout = #pto.layout<nd>} : memref<?xbf16, #pto.address_space<gm>> to memref<?x?x?x?x?xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %reinterpret_cast_1 = memref.reinterpret_cast %arg2 to offset: [0], sizes: [%c1, %c1, %c1, %c1, %c64], strides: [%c64, %c64, %c64, %c64, %c1] {layout = #pto.layout<nd>} : memref<?xf32, #pto.address_space<gm>> to memref<?x?x?x?x?xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %reinterpret_cast_2 = memref.reinterpret_cast %arg3 to offset: [0], sizes: [%c1, %c1, %c1, %c1, %c64], strides: [%c64, %c64, %c64, %c64, %c1] {layout = #pto.layout<nd>} : memref<?xf32, #pto.address_space<gm>> to memref<?x?x?x?x?xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %subview = memref.subview %reinterpret_cast[0, 0, 0, 0, 0] [1, 1, 1, 128, 64] [1, 1, 1, 1, 1] {layout = #pto.layout<nd>} : memref<?x?x?x?x?xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x128x64xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %subview_3 = memref.subview %reinterpret_cast_0[0, 0, 0, 0, 0] [1, 1, 1, 128, 64] [1, 1, 1, 1, 1] {layout = #pto.layout<nd>} : memref<?x?x?x?x?xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x128x64xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %subview_4 = memref.subview %reinterpret_cast_1[0, 0, 0, 0, 0] [1, 1, 1, 1, 64] [1, 1, 1, 1, 1] {layout = #pto.layout<nd>} : memref<?x?x?x?x?xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x1x64xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %subview_5 = memref.subview %reinterpret_cast_2[0, 0, 0, 0, 0] [1, 1, 1, 1, 64] [1, 1, 1, 1, 1] {layout = #pto.layout<nd>} : memref<?x?x?x?x?xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x1x64xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %reinterpret_cast_6 = memref.reinterpret_cast %arg4 to offset: [0], sizes: [%c1, %c4, %c8, %c16, %c16], strides: [%c8192, %c2048, %c256, %c16, %c1] {layout = #pto.layout<nd>} : memref<?xbf16, #pto.address_space<gm>> to memref<?x?x?x?x?xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %subview_7 = memref.subview %reinterpret_cast_6[0, 0, 0, 0, 0] [1, 4, 8, 16, 16] [1, 1, 1, 1, 1] {layout = #pto.layout<nd>} : memref<?x?x?x?x?xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x4x8x16x16xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>>
    %0 = pto.alloc_tile addr = %c0_i64 : !pto.tile_buf<vec, 128x64xf32>
    %1 = builtin.unrealized_conversion_cast %subview : memref<1x1x1x128x64xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x128x64xf32, #pto.address_space<gm>>
    call @__pto_tilelang_a5_tload_view_f32_ms_gm_shape_1_1_1_128_64_strides_8192_8192_8192_64_1_vl_nd_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0__template_tload_nd2nd(%1, %0) {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} : (memref<1x1x1x128x64xf32, #pto.address_space<gm>>, !pto.tile_buf<vec, 128x64xf32>) -> ()
    pto.set_flag[<PIPE_MTE2>, <PIPE_V>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_MTE2>, <PIPE_V>, <EVENT_ID0>]
    %2:4 = pto.fusion_region {
      %8 = pto.alloc_tile addr = %c32768_i64 : !pto.tile_buf<vec, 1x64xf32>
      %9 = pto.alloc_tile addr = %c33024_i64 : !pto.tile_buf<vec, 1x64xf32>
      %10 = pto.alloc_tile addr = %c33280_i64 : !pto.tile_buf<vec, 128x64xbf16>
      %11 = pto.alloc_tile addr = %c49664_i64 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>
      %12 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %13 = builtin.unrealized_conversion_cast %8 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      func.call @__pto_ptodsl_vmi_a5_tcolmax_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0__vmi_tcolmax(%12, %13) {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : (!pto.tile_buf<vec, 128x64xf32, compact=1>, !pto.tile_buf<vec, 1x64xf32, compact=1>) -> ()
      %14 = builtin.unrealized_conversion_cast %8 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      %15 = builtin.unrealized_conversion_cast %8 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      func.call @__pto_ptodsl_vmi_a5_tmuls_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0_scalar_f32_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0__vmi_tmuls(%14, %cst, %15) {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : (!pto.tile_buf<vec, 1x64xf32, compact=1>, f32, !pto.tile_buf<vec, 1x64xf32, compact=1>) -> ()
      %16 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %17 = builtin.unrealized_conversion_cast %8 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      %18 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      func.call @__pto_ptodsl_vmi_a5_tcolexpandsub_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0__vmi_tcolexpandsub(%16, %17, %18) {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : (!pto.tile_buf<vec, 128x64xf32, compact=1>, !pto.tile_buf<vec, 1x64xf32, compact=1>, !pto.tile_buf<vec, 128x64xf32, compact=1>) -> ()
      %19 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %20 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      func.call @__pto_ptodsl_vmi_a5_tmuls_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_scalar_f32_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0__vmi_tmuls(%19, %cst, %20) {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : (!pto.tile_buf<vec, 128x64xf32, compact=1>, f32, !pto.tile_buf<vec, 128x64xf32, compact=1>) -> ()
      %21 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %22 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      func.call @__pto_ptodsl_vmi_a5_texp_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_ctx_precisionType_default__vmi_texp_block64(%21, %22) {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : (!pto.tile_buf<vec, 128x64xf32, compact=1>, !pto.tile_buf<vec, 128x64xf32, compact=1>) -> ()
      %23 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %24 = builtin.unrealized_conversion_cast %9 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      func.call @__pto_ptodsl_vmi_a5_tcolsum_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0__vmi_tcolsum(%23, %24) {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : (!pto.tile_buf<vec, 128x64xf32, compact=1>, !pto.tile_buf<vec, 1x64xf32, compact=1>) -> ()
      %25 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %26 = builtin.unrealized_conversion_cast %10 : !pto.tile_buf<vec, 128x64xbf16> to !pto.tile_buf<vec, 128x64xbf16, compact=1>
      func.call @__pto_ptodsl_vmi_a5_tcvt_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_bf16_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_ctx_round_mode_RINT__vmi_tcvt(%25, %26) {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} : (!pto.tile_buf<vec, 128x64xf32, compact=1>, !pto.tile_buf<vec, 128x64xbf16, compact=1>) -> ()
      %27 = builtin.unrealized_conversion_cast %10 : !pto.tile_buf<vec, 128x64xbf16> to !pto.tile_buf<vec, 128x64xbf16, compact=1>
      %28 = builtin.unrealized_conversion_cast %11 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2> to !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, compact=2>
      func.call @__pto_ptodsl_vmi_a5_tmov_tile_bf16_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_bf16_129_64_v128_v64_bl1_sl1_fr512_pd0_cm2__vmi_tmov(%27, %28) {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} : (!pto.tile_buf<vec, 128x64xbf16, compact=1>, !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, compact=2>) -> ()
      pto.yield(%8, %9, %10, %11) : (!pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 128x64xbf16>, !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>) -> ()
    } {pto.fusion.group_id = 0 : i64} : !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 128x64xbf16>, !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>
    pto.set_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    %3 = builtin.unrealized_conversion_cast %subview_3 : memref<1x1x1x128x64xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x128x64xbf16, #pto.address_space<gm>>
    call @__pto_tilelang_a5_tstore_tile_bf16_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_view_bf16_ms_gm_shape_1_1_1_128_64_strides_8192_8192_8192_64_1_vl_nd__template_tstore_nd(%2#2, %3) {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : (!pto.tile_buf<vec, 128x64xbf16>, memref<1x1x1x128x64xbf16, #pto.address_space<gm>>) -> ()
    %4 = builtin.unrealized_conversion_cast %2#3 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2> to !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major>
    %5 = builtin.unrealized_conversion_cast %subview_7 : memref<1x4x8x16x16xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x4x8x16x16xbf16, #pto.address_space<gm>>
    call @__pto_tilelang_a5_tstore_tile_bf16_129_64_v128_v64_bl1_sl1_fr512_pd0_cm2_view_bf16_ms_gm_shape_1_4_8_16_16_strides_8192_2048_256_16_1_vl_nd__template_tstore_nz(%4, %5) {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : (!pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major>, memref<1x4x8x16x16xbf16, #pto.address_space<gm>>) -> ()
    %6 = builtin.unrealized_conversion_cast %subview_4 : memref<1x1x1x1x64xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x1x64xf32, #pto.address_space<gm>>
    call @__pto_tilelang_a5_tstore_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0_view_f32_ms_gm_shape_1_1_1_1_64_strides_64_64_64_64_1_vl_nd__template_tstore_nd(%2#0, %6) {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : (!pto.tile_buf<vec, 1x64xf32>, memref<1x1x1x1x64xf32, #pto.address_space<gm>>) -> ()
    %7 = builtin.unrealized_conversion_cast %subview_5 : memref<1x1x1x1x64xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x1x64xf32, #pto.address_space<gm>>
    call @__pto_tilelang_a5_tstore_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0_view_f32_ms_gm_shape_1_1_1_1_64_strides_64_64_64_64_1_vl_nd__template_tstore_nd(%2#1, %7) {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : (!pto.tile_buf<vec, 1x64xf32>, memref<1x1x1x1x64xf32, #pto.address_space<gm>>) -> ()
    return
  }
  func.func private @__pto_tilelang_a5_tload_view_f32_ms_gm_shape_1_1_1_128_64_strides_8192_8192_8192_64_1_vl_nd_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0__template_tload_nd2nd(%arg0: memref<1x1x1x128x64xf32, #pto.address_space<gm>>, %arg1: !pto.tile_buf<vec, 128x64xf32>) attributes {pto.kernel_kind = #pto.kernel_kind<vector>, pto.tilelang.instance, pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} {
    %0 = pto.tile_valid_rows %arg1 : !pto.tile_buf<vec, 128x64xf32> -> index
    %1 = pto.tile_valid_cols %arg1 : !pto.tile_buf<vec, 128x64xf32> -> index
    %2 = pto.tensor_view_addr %arg0 : memref<1x1x1x128x64xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %3 = pto.tile_buf_addr %arg1 : !pto.tile_buf<vec, 128x64xf32> -> !pto.ptr<f32, ub>
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c1_0 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %c1 step %c1_0 {
      %c8192 = arith.constant 8192 : index
      %4 = arith.muli %arg2, %c8192 : index
      %5 = pto.addptr %2, %4 : <f32, gm> -> <f32, gm>
      %c8192_1 = arith.constant 8192 : index
      %6 = arith.muli %arg2, %c8192_1 : index
      %7 = pto.addptr %3, %6 : <f32, ub> -> <f32, ub>
      %c128_i64 = arith.constant 128 : i64
      %c256_i64 = arith.constant 256 : i64
      %c256_i64_2 = arith.constant 256 : i64
      %c0_i64 = arith.constant 0 : i64
      %c256_i64_3 = arith.constant 256 : i64
      pto.mte_gm_ub %5, %7, %c0_i64, %c256_i64_3 nburst(%c128_i64, %c256_i64, %c256_i64_2) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0>} : !pto.ptr<f32, gm>, !pto.ptr<f32, ub>, i64, i64, i64, i64, i64
    }
    return
  }
  func.func private @__pto_ptodsl_vmi_a5_tcolmax_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0__vmi_tcolmax(%arg0: !pto.tile_buf<vec, 128x64xf32, compact=1>, %arg1: !pto.tile_buf<vec, 1x64xf32, compact=1>) attributes {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.tileop.instance = "ptodsl", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} {
    %0 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %1 = pto.tile_buf_addr %arg1 : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %c64 = arith.constant 64 : index
    %2 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xpred>
    %cst = arith.constant 0xFF800000 : f32
    %3 = pto.vmi.vbrc %cst : f32 -> !pto.vmi.vreg<64xf32>
    %cst_0 = arith.constant 0xFF800000 : f32
    %4 = pto.vmi.vbrc %cst_0 : f32 -> !pto.vmi.vreg<64xf32>
    %cst_1 = arith.constant 0xFF800000 : f32
    %5 = pto.vmi.vbrc %cst_1 : f32 -> !pto.vmi.vreg<64xf32>
    %cst_2 = arith.constant 0xFF800000 : f32
    %6 = pto.vmi.vbrc %cst_2 : f32 -> !pto.vmi.vreg<64xf32>
    %c0 = arith.constant 0 : index
    %c128 = arith.constant 128 : index
    %c4 = arith.constant 4 : index
    %7:4 = scf.for %arg2 = %c0 to %c128 step %c4 iter_args(%arg3 = %3, %arg4 = %4, %arg5 = %5, %arg6 = %6) -> (!pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>) {
      %c1 = arith.constant 1 : index
      %11 = arith.muli %arg2, %c1 : index
      %12 = arith.addi %arg2, %c0 : index
      %13 = arith.muli %12, %c1 : index
      %14 = arith.muli %13, %c64 : index
      %15 = pto.vmi.vload %0[%14] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %16 = pto.vmi.vmax %arg3, %15, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %17 = arith.addi %arg2, %c1 : index
      %18 = arith.muli %17, %c1 : index
      %19 = arith.muli %18, %c64 : index
      %20 = pto.vmi.vload %0[%19] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %21 = pto.vmi.vmax %arg4, %20, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %c2 = arith.constant 2 : index
      %22 = arith.addi %arg2, %c2 : index
      %23 = arith.muli %22, %c1 : index
      %24 = arith.muli %23, %c64 : index
      %25 = pto.vmi.vload %0[%24] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %26 = pto.vmi.vmax %arg5, %25, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %c3 = arith.constant 3 : index
      %27 = arith.addi %arg2, %c3 : index
      %28 = arith.muli %27, %c1 : index
      %29 = arith.muli %28, %c64 : index
      %30 = pto.vmi.vload %0[%29] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %31 = pto.vmi.vmax %arg6, %30, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      scf.yield %16, %21, %26, %31 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>
    }
    %8 = pto.vmi.vmax %7#0, %7#1, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
    %9 = pto.vmi.vmax %8, %7#2, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
    %10 = pto.vmi.vmax %9, %7#3, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
    pto.vmi.vstore %10, %1[%c0], %2 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
    return
  }
  func.func private @__pto_ptodsl_vmi_a5_tmuls_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0_scalar_f32_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0__vmi_tmuls(%arg0: !pto.tile_buf<vec, 1x64xf32, compact=1>, %arg1: f32, %arg2: !pto.tile_buf<vec, 1x64xf32, compact=1>) attributes {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.tileop.instance = "ptodsl", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} {
    %0 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %1 = pto.tile_buf_addr %arg2 : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %c64 = arith.constant 64 : index
    %2 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xpred>
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %c1 step %c1 {
      %3 = arith.muli %arg3, %c64 : index
      %4 = pto.vmi.vload %0[%3] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %5 = pto.vmi.vmuls %4, %arg1, %2 : !pto.vmi.vreg<64xf32>, f32, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      pto.vmi.vstore %5, %1[%3], %2 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
    }
    return
  }
  func.func private @__pto_ptodsl_vmi_a5_tcolexpandsub_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0__vmi_tcolexpandsub(%arg0: !pto.tile_buf<vec, 128x64xf32, compact=1>, %arg1: !pto.tile_buf<vec, 1x64xf32, compact=1>, %arg2: !pto.tile_buf<vec, 128x64xf32, compact=1>) attributes {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.tileop.instance = "ptodsl", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} {
    %0 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %1 = pto.tile_buf_addr %arg1 : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %2 = pto.tile_buf_addr %arg2 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %c64 = arith.constant 64 : index
    %3 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xpred>
    %c0 = arith.constant 0 : index
    %4 = pto.vmi.vload %1[%c0] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
    %c128 = arith.constant 128 : index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %c128 step %c1 {
      %5 = arith.muli %arg3, %c1 : index
      %6 = arith.muli %5, %c64 : index
      %7 = pto.vmi.vload %0[%6] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %8 = pto.vmi.vsub %7, %4, %3 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      pto.vmi.vstore %8, %2[%6], %3 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
    }
    return
  }
  func.func private @__pto_ptodsl_vmi_a5_tmuls_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_scalar_f32_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0__vmi_tmuls(%arg0: !pto.tile_buf<vec, 128x64xf32, compact=1>, %arg1: f32, %arg2: !pto.tile_buf<vec, 128x64xf32, compact=1>) attributes {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.tileop.instance = "ptodsl", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} {
    %0 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %1 = pto.tile_buf_addr %arg2 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %c64 = arith.constant 64 : index
    %2 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xpred>
    %c0 = arith.constant 0 : index
    %c128 = arith.constant 128 : index
    %c1 = arith.constant 1 : index
    scf.for %arg3 = %c0 to %c128 step %c1 {
      %3 = arith.muli %arg3, %c64 : index
      %4 = pto.vmi.vload %0[%3] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %5 = pto.vmi.vmuls %4, %arg1, %2 : !pto.vmi.vreg<64xf32>, f32, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      pto.vmi.vstore %5, %1[%3], %2 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
    }
    return
  }
  func.func private @__pto_ptodsl_vmi_a5_texp_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_ctx_precisionType_default__vmi_texp_block64(%arg0: !pto.tile_buf<vec, 128x64xf32, compact=1>, %arg1: !pto.tile_buf<vec, 128x64xf32, compact=1>) attributes {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.tileop.instance = "ptodsl", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} {
    %0 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %1 = pto.tile_buf_addr %arg1 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %c64 = arith.constant 64 : index
    %2 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xpred>
    %c0 = arith.constant 0 : index
    %c128 = arith.constant 128 : index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %c128 step %c1 {
      %3 = arith.muli %arg2, %c64 : index
      %4 = pto.vmi.vload %0[%3] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %5 = pto.vmi.vexp %4, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      pto.vmi.vstore %5, %1[%3], %2 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
    }
    return
  }
  func.func private @__pto_ptodsl_vmi_a5_tcolsum_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0__vmi_tcolsum(%arg0: !pto.tile_buf<vec, 128x64xf32, compact=1>, %arg1: !pto.tile_buf<vec, 1x64xf32, compact=1>) attributes {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.tileop.instance = "ptodsl", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} {
    %0 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %1 = pto.tile_buf_addr %arg1 : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %c64 = arith.constant 64 : index
    %2 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xpred>
    %cst = arith.constant 0.000000e+00 : f32
    %3 = pto.vmi.vbrc %cst : f32 -> !pto.vmi.vreg<64xf32>
    %c0 = arith.constant 0 : index
    %c128 = arith.constant 128 : index
    %c1 = arith.constant 1 : index
    %4 = scf.for %arg2 = %c0 to %c128 step %c1 iter_args(%arg3 = %3) -> (!pto.vmi.vreg<64xf32>) {
      %5 = arith.muli %arg2, %c1 : index
      %6 = arith.muli %5, %c64 : index
      %7 = pto.vmi.vload %0[%6] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %8 = pto.vmi.vadd %arg3, %7, %2 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      scf.yield %8 : !pto.vmi.vreg<64xf32>
    }
    pto.vmi.vstore %4, %1[%c0], %2 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
    return
  }
  func.func private @__pto_ptodsl_vmi_a5_tcvt_tile_f32_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_bf16_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_ctx_round_mode_RINT__vmi_tcvt(%arg0: !pto.tile_buf<vec, 128x64xf32, compact=1>, %arg1: !pto.tile_buf<vec, 128x64xbf16, compact=1>) attributes {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.tileop.instance = "ptodsl", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} {
    %0 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
    %1 = pto.tile_buf_addr %arg1 : !pto.tile_buf<vec, 128x64xbf16, compact=1> -> !pto.ptr<bf16, ub>
    %c64 = arith.constant 64 : index
    %2 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xpred>
    %c0 = arith.constant 0 : index
    %c128 = arith.constant 128 : index
    %c1 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %c128 step %c1 {
      %3 = arith.muli %arg2, %c64 : index
      %4 = pto.vmi.vload %0[%3] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %5 = pto.vmi.vcvt %4 {saturate = "SAT"} : !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xbf16>
      pto.vmi.vstore %5, %1[%3], %2 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred>
    }
    return
  }
  func.func private @__pto_ptodsl_vmi_a5_tmov_tile_bf16_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_tile_bf16_129_64_v128_v64_bl1_sl1_fr512_pd0_cm2__vmi_tmov(%arg0: !pto.tile_buf<vec, 128x64xbf16, compact=1>, %arg1: !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, compact=2>) attributes {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.tileop.instance = "ptodsl", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} {
    %0 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 128x64xbf16, compact=1> -> !pto.ptr<bf16, ub>
    %1 = pto.tile_buf_addr %arg1 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, compact=2> -> !pto.ptr<bf16, ub>
    %c64 = arith.constant 64 : index
    %2 = pto.vmi.create_mask %c64 : index -> !pto.vmi.mask<64xpred>
    %c0 = arith.constant 0 : index
    %c128 = arith.constant 128 : index
    %c1 = arith.constant 1 : index
    %3 = scf.for %arg2 = %c0 to %c128 step %c1 iter_args(%arg3 = %1) -> (!pto.ptr<bf16, ub>) {
      %4 = arith.muli %arg2, %c64 : index
      %5 = pto.vmi.vload %0[%4] : !pto.ptr<bf16, ub> -> !pto.vmi.vreg<64xbf16>
      %c0_0 = arith.constant 0 : index
      %c129_i16 = arith.constant 129 : i16
      %c1_i16 = arith.constant 1 : i16
      %6 = pto.vmi.vstore %5, %arg3[%c0_0], %c129_i16, %c1_i16, %2 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred> -> !pto.ptr<bf16, ub>
      scf.yield %6 : !pto.ptr<bf16, ub>
    }
    return
  }
  func.func private @__pto_tilelang_a5_tstore_tile_bf16_128_64_v128_v64_bl0_sl0_fr512_pd0_cm0_view_bf16_ms_gm_shape_1_1_1_128_64_strides_8192_8192_8192_64_1_vl_nd__template_tstore_nd(%arg0: !pto.tile_buf<vec, 128x64xbf16>, %arg1: memref<1x1x1x128x64xbf16, #pto.address_space<gm>>) attributes {pto.kernel_kind = #pto.kernel_kind<vector>, pto.tilelang.instance, pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} {
    %0 = pto.tile_valid_rows %arg0 : !pto.tile_buf<vec, 128x64xbf16> -> index
    %1 = pto.tile_valid_cols %arg0 : !pto.tile_buf<vec, 128x64xbf16> -> index
    %c2 = arith.constant 2 : index
    %2 = arith.muli %1, %c2 : index
    %3 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 128x64xbf16> -> !pto.ptr<bf16, ub>
    %4 = pto.tensor_view_addr %arg1 : memref<1x1x1x128x64xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c1_0 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %c1 step %c1_0 {
      %c8192 = arith.constant 8192 : index
      %5 = arith.muli %arg2, %c8192 : index
      %6 = pto.addptr %3, %5 : <bf16, ub> -> <bf16, ub>
      %c8192_1 = arith.constant 8192 : index
      %7 = arith.muli %arg2, %c8192_1 : index
      %8 = pto.addptr %4, %7 : <bf16, gm> -> <bf16, gm>
      %c128_i64 = arith.constant 128 : i64
      %c128_i64_2 = arith.constant 128 : i64
      %c128_i64_3 = arith.constant 128 : i64
      %c0_i64 = arith.constant 0 : i64
      %9 = arith.index_cast %2 : index to i64
      pto.mte_ub_gm %6, %8, %9 nburst(%c128_i64, %c128_i64_2, %c128_i64_3) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
    }
    return
  }
  func.func private @__pto_tilelang_a5_tstore_tile_bf16_129_64_v128_v64_bl1_sl1_fr512_pd0_cm2_view_bf16_ms_gm_shape_1_4_8_16_16_strides_8192_2048_256_16_1_vl_nd__template_tstore_nz(%arg0: !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major>, %arg1: memref<1x4x8x16x16xbf16, #pto.address_space<gm>>) attributes {pto.kernel_kind = #pto.kernel_kind<vector>, pto.tilelang.instance, pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} {
    %0 = pto.tile_valid_rows %arg0 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major> -> index
    %1 = pto.tile_valid_cols %arg0 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major> -> index
    %c32 = arith.constant 32 : index
    %2 = arith.muli %0, %c32 : index
    %3 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major> -> !pto.ptr<bf16, ub>
    %4 = pto.tensor_view_addr %arg1 : memref<1x4x8x16x16xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c1_0 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %c1 step %c1_0 {
      %c8256 = arith.constant 8256 : index
      %5 = arith.muli %arg2, %c8256 : index
      %6 = pto.addptr %3, %5 : <bf16, ub> -> <bf16, ub>
      %c8192 = arith.constant 8192 : index
      %7 = arith.muli %arg2, %c8192 : index
      %8 = pto.addptr %4, %7 : <bf16, gm> -> <bf16, gm>
      %c4_i64 = arith.constant 4 : i64
      %c4128_i64 = arith.constant 4128 : i64
      %c4096_i64 = arith.constant 4096 : i64
      %c0_i64 = arith.constant 0 : i64
      %9 = arith.index_cast %2 : index to i64
      pto.mte_ub_gm %6, %8, %9 nburst(%c4_i64, %c4128_i64, %c4096_i64) l2_cache_ctl(%c0_i64) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
    }
    return
  }
  func.func private @__pto_tilelang_a5_tstore_tile_f32_1_64_v1_v64_bl0_sl0_fr512_pd0_cm0_view_f32_ms_gm_shape_1_1_1_1_64_strides_64_64_64_64_1_vl_nd__template_tstore_nd(%arg0: !pto.tile_buf<vec, 1x64xf32>, %arg1: memref<1x1x1x1x64xf32, #pto.address_space<gm>>) attributes {pto.kernel_kind = #pto.kernel_kind<vector>, pto.tilelang.instance, pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} {
    %0 = pto.tile_valid_rows %arg0 : !pto.tile_buf<vec, 1x64xf32> -> index
    %1 = pto.tile_valid_cols %arg0 : !pto.tile_buf<vec, 1x64xf32> -> index
    %c4 = arith.constant 4 : index
    %2 = arith.muli %1, %c4 : index
    %3 = pto.tile_buf_addr %arg0 : !pto.tile_buf<vec, 1x64xf32> -> !pto.ptr<f32, ub>
    %4 = pto.tensor_view_addr %arg1 : memref<1x1x1x1x64xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    %c1_0 = arith.constant 1 : index
    scf.for %arg2 = %c0 to %c1 step %c1_0 {
      %c64 = arith.constant 64 : index
      %5 = arith.muli %arg2, %c64 : index
      %6 = pto.addptr %3, %5 : <f32, ub> -> <f32, ub>
      %c64_1 = arith.constant 64 : index
      %7 = arith.muli %arg2, %c64_1 : index
      %8 = pto.addptr %4, %7 : <f32, gm> -> <f32, gm>
      %c1_i64 = arith.constant 1 : i64
      %c256_i64 = arith.constant 256 : i64
      %c0_i64 = arith.constant 0 : i64
      %c0_i64_2 = arith.constant 0 : i64
      %9 = arith.index_cast %2 : index to i64
      pto.mte_ub_gm %6, %8, %9 nburst(%c1_i64, %c256_i64, %c0_i64) l2_cache_ctl(%c0_i64_2) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
    }
    return
  }
}
