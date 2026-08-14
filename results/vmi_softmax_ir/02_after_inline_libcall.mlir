// -----// IR Dump After PTOInlineLibCall (pto-inline-libcall) //----- //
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
    %2 = pto.tile_valid_rows %0 {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} : !pto.tile_buf<vec, 128x64xf32> -> index
    %3 = pto.tile_valid_cols %0 {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} : !pto.tile_buf<vec, 128x64xf32> -> index
    %4 = pto.tensor_view_addr %1 {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} : memref<1x1x1x128x64xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %5 = pto.tile_buf_addr %0 {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} : !pto.tile_buf<vec, 128x64xf32> -> !pto.ptr<f32, ub>
    %c0 = arith.constant {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} 0 : index
    %c1_8 = arith.constant {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} 1 : index
    %c1_9 = arith.constant {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"} 1 : index
    scf.for %arg5 = %c0 to %c1_8 step %c1_9 {
      %c8192_24 = arith.constant 8192 : index
      %32 = arith.muli %arg5, %c8192_24 : index
      %33 = pto.addptr %4, %32 : <f32, gm> -> <f32, gm>
      %c8192_25 = arith.constant 8192 : index
      %34 = arith.muli %arg5, %c8192_25 : index
      %35 = pto.addptr %5, %34 : <f32, ub> -> <f32, ub>
      %c128_i64 = arith.constant 128 : i64
      %c256_i64 = arith.constant 256 : i64
      %c256_i64_26 = arith.constant 256 : i64
      %c0_i64_27 = arith.constant 0 : i64
      %c256_i64_28 = arith.constant 256 : i64
      pto.mte_gm_ub %33, %35, %c0_i64_27, %c256_i64_28 nburst(%c128_i64, %c256_i64, %c256_i64_26) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0>} : !pto.ptr<f32, gm>, !pto.ptr<f32, ub>, i64, i64, i64, i64, i64
    } {pto.tilelib.candidate = "template_tload_nd2nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tload"}
    pto.set_flag[<PIPE_MTE2>, <PIPE_V>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_MTE2>, <PIPE_V>, <EVENT_ID0>]
    %6:4 = pto.fusion_region {
      %32 = pto.alloc_tile addr = %c32768_i64 : !pto.tile_buf<vec, 1x64xf32>
      %33 = pto.alloc_tile addr = %c33024_i64 : !pto.tile_buf<vec, 1x64xf32>
      %34 = pto.alloc_tile addr = %c33280_i64 : !pto.tile_buf<vec, 128x64xbf16>
      %35 = pto.alloc_tile addr = %c49664_i64 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>
      %36 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %37 = builtin.unrealized_conversion_cast %32 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      %38 = pto.tile_buf_addr %36 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %39 = pto.tile_buf_addr %37 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %c64_24 = arith.constant {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} 64 : index
      %40 = pto.vmi.create_mask %c64_24 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : index -> !pto.vmi.mask<64xpred>
      %cst_25 = arith.constant {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} 0xFF800000 : f32
      %41 = pto.vmi.vbrc %cst_25 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : f32 -> !pto.vmi.vreg<64xf32>
      %cst_26 = arith.constant {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} 0xFF800000 : f32
      %42 = pto.vmi.vbrc %cst_26 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : f32 -> !pto.vmi.vreg<64xf32>
      %cst_27 = arith.constant {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} 0xFF800000 : f32
      %43 = pto.vmi.vbrc %cst_27 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : f32 -> !pto.vmi.vreg<64xf32>
      %cst_28 = arith.constant {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} 0xFF800000 : f32
      %44 = pto.vmi.vbrc %cst_28 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : f32 -> !pto.vmi.vreg<64xf32>
      %c0_29 = arith.constant {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} 0 : index
      %c128_30 = arith.constant {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} 128 : index
      %c4_31 = arith.constant {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} 4 : index
      %45:4 = scf.for %arg5 = %c0_29 to %c128_30 step %c4_31 iter_args(%arg6 = %41, %arg7 = %42, %arg8 = %43, %arg9 = %44) -> (!pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>) {
        %c1_60 = arith.constant 1 : index
        %90 = arith.muli %arg5, %c1_60 : index
        %91 = arith.addi %arg5, %c0_29 : index
        %92 = arith.muli %91, %c1_60 : index
        %93 = arith.muli %92, %c64_24 : index
        %94 = pto.vmi.vload %38[%93] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %95 = pto.vmi.vmax %arg6, %94, %40 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        %96 = arith.addi %arg5, %c1_60 : index
        %97 = arith.muli %96, %c1_60 : index
        %98 = arith.muli %97, %c64_24 : index
        %99 = pto.vmi.vload %38[%98] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %100 = pto.vmi.vmax %arg7, %99, %40 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        %c2_61 = arith.constant 2 : index
        %101 = arith.addi %arg5, %c2_61 : index
        %102 = arith.muli %101, %c1_60 : index
        %103 = arith.muli %102, %c64_24 : index
        %104 = pto.vmi.vload %38[%103] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %105 = pto.vmi.vmax %arg8, %104, %40 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        %c3 = arith.constant 3 : index
        %106 = arith.addi %arg5, %c3 : index
        %107 = arith.muli %106, %c1_60 : index
        %108 = arith.muli %107, %c64_24 : index
        %109 = pto.vmi.vload %38[%108] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %110 = pto.vmi.vmax %arg9, %109, %40 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        scf.yield %95, %100, %105, %110 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>
      } {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"}
      %46 = pto.vmi.vmax %45#0, %45#1, %40 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %47 = pto.vmi.vmax %46, %45#2, %40 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      %48 = pto.vmi.vmax %47, %45#3, %40 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
      pto.vmi.vstore %48, %39[%c0_29], %40 {pto.tilelib.candidate = "vmi_tcolmax", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolmax"} : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      %49 = builtin.unrealized_conversion_cast %32 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      %50 = builtin.unrealized_conversion_cast %32 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      %51 = pto.tile_buf_addr %49 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %52 = pto.tile_buf_addr %50 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %c64_32 = arith.constant {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} 64 : index
      %53 = pto.vmi.create_mask %c64_32 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : index -> !pto.vmi.mask<64xpred>
      %c0_33 = arith.constant {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} 0 : index
      %c1_34 = arith.constant {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} 1 : index
      scf.for %arg5 = %c0_33 to %c1_34 step %c1_34 {
        %90 = arith.muli %arg5, %c64_32 : index
        %91 = pto.vmi.vload %51[%90] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %92 = pto.vmi.vmuls %91, %cst, %53 : !pto.vmi.vreg<64xf32>, f32, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        pto.vmi.vstore %92, %52[%90], %53 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      } {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"}
      %54 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %55 = builtin.unrealized_conversion_cast %32 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      %56 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %57 = pto.tile_buf_addr %54 {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %58 = pto.tile_buf_addr %55 {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %59 = pto.tile_buf_addr %56 {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %c64_35 = arith.constant {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} 64 : index
      %60 = pto.vmi.create_mask %c64_35 {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : index -> !pto.vmi.mask<64xpred>
      %c0_36 = arith.constant {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} 0 : index
      %61 = pto.vmi.vload %58[%c0_36] {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
      %c128_37 = arith.constant {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} 128 : index
      %c1_38 = arith.constant {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"} 1 : index
      scf.for %arg5 = %c0_36 to %c128_37 step %c1_38 {
        %90 = arith.muli %arg5, %c1_38 : index
        %91 = arith.muli %90, %c64_35 : index
        %92 = pto.vmi.vload %57[%91] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %93 = pto.vmi.vsub %92, %61, %60 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        pto.vmi.vstore %93, %59[%91], %60 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      } {pto.tilelib.candidate = "vmi_tcolexpandsub", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolexpandsub"}
      %62 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %63 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %64 = pto.tile_buf_addr %62 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %65 = pto.tile_buf_addr %63 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %c64_39 = arith.constant {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} 64 : index
      %66 = pto.vmi.create_mask %c64_39 {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} : index -> !pto.vmi.mask<64xpred>
      %c0_40 = arith.constant {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} 0 : index
      %c128_41 = arith.constant {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} 128 : index
      %c1_42 = arith.constant {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"} 1 : index
      scf.for %arg5 = %c0_40 to %c128_41 step %c1_42 {
        %90 = arith.muli %arg5, %c64_39 : index
        %91 = pto.vmi.vload %64[%90] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %92 = pto.vmi.vmuls %91, %cst, %66 : !pto.vmi.vreg<64xf32>, f32, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        pto.vmi.vstore %92, %65[%90], %66 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      } {pto.tilelib.candidate = "vmi_tmuls", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmuls"}
      %67 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %68 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %69 = pto.tile_buf_addr %67 {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %70 = pto.tile_buf_addr %68 {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %c64_43 = arith.constant {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} 64 : index
      %71 = pto.vmi.create_mask %c64_43 {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} : index -> !pto.vmi.mask<64xpred>
      %c0_44 = arith.constant {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} 0 : index
      %c128_45 = arith.constant {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} 128 : index
      %c1_46 = arith.constant {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"} 1 : index
      scf.for %arg5 = %c0_44 to %c128_45 step %c1_46 {
        %90 = arith.muli %arg5, %c64_43 : index
        %91 = pto.vmi.vload %69[%90] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %92 = pto.vmi.vexp %91, %71 : !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        pto.vmi.vstore %92, %70[%90], %71 : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      } {pto.tilelib.candidate = "vmi_texp_block64", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "texp"}
      %72 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %73 = builtin.unrealized_conversion_cast %33 : !pto.tile_buf<vec, 1x64xf32> to !pto.tile_buf<vec, 1x64xf32, compact=1>
      %74 = pto.tile_buf_addr %72 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %75 = pto.tile_buf_addr %73 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : !pto.tile_buf<vec, 1x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %c64_47 = arith.constant {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} 64 : index
      %76 = pto.vmi.create_mask %c64_47 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : index -> !pto.vmi.mask<64xpred>
      %cst_48 = arith.constant {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} 0.000000e+00 : f32
      %77 = pto.vmi.vbrc %cst_48 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : f32 -> !pto.vmi.vreg<64xf32>
      %c0_49 = arith.constant {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} 0 : index
      %c128_50 = arith.constant {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} 128 : index
      %c1_51 = arith.constant {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} 1 : index
      %78 = scf.for %arg5 = %c0_49 to %c128_50 step %c1_51 iter_args(%arg6 = %77) -> (!pto.vmi.vreg<64xf32>) {
        %90 = arith.muli %arg5, %c1_51 : index
        %91 = arith.muli %90, %c64_47 : index
        %92 = pto.vmi.vload %74[%91] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %93 = pto.vmi.vadd %arg6, %92, %76 : !pto.vmi.vreg<64xf32>, !pto.vmi.vreg<64xf32>, !pto.vmi.mask<64xpred> -> !pto.vmi.vreg<64xf32>
        scf.yield %93 : !pto.vmi.vreg<64xf32>
      } {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"}
      pto.vmi.vstore %78, %75[%c0_49], %76 {pto.tilelib.candidate = "vmi_tcolsum", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcolsum"} : !pto.vmi.vreg<64xf32>, !pto.ptr<f32, ub>, !pto.vmi.mask<64xpred>
      %79 = builtin.unrealized_conversion_cast %0 : !pto.tile_buf<vec, 128x64xf32> to !pto.tile_buf<vec, 128x64xf32, compact=1>
      %80 = builtin.unrealized_conversion_cast %34 : !pto.tile_buf<vec, 128x64xbf16> to !pto.tile_buf<vec, 128x64xbf16, compact=1>
      %81 = pto.tile_buf_addr %79 {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} : !pto.tile_buf<vec, 128x64xf32, compact=1> -> !pto.ptr<f32, ub>
      %82 = pto.tile_buf_addr %80 {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} : !pto.tile_buf<vec, 128x64xbf16, compact=1> -> !pto.ptr<bf16, ub>
      %c64_52 = arith.constant {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} 64 : index
      %83 = pto.vmi.create_mask %c64_52 {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} : index -> !pto.vmi.mask<64xpred>
      %c0_53 = arith.constant {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} 0 : index
      %c128_54 = arith.constant {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} 128 : index
      %c1_55 = arith.constant {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"} 1 : index
      scf.for %arg5 = %c0_53 to %c128_54 step %c1_55 {
        %90 = arith.muli %arg5, %c64_52 : index
        %91 = pto.vmi.vload %81[%90] : !pto.ptr<f32, ub> -> !pto.vmi.vreg<64xf32>
        %92 = pto.vmi.vcvt %91 {saturate = "SAT"} : !pto.vmi.vreg<64xf32> -> !pto.vmi.vreg<64xbf16>
        pto.vmi.vstore %92, %82[%90], %83 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred>
      } {pto.tilelib.candidate = "vmi_tcvt", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tcvt"}
      %84 = builtin.unrealized_conversion_cast %34 : !pto.tile_buf<vec, 128x64xbf16> to !pto.tile_buf<vec, 128x64xbf16, compact=1>
      %85 = builtin.unrealized_conversion_cast %35 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2> to !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, compact=2>
      %86 = pto.tile_buf_addr %84 {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} : !pto.tile_buf<vec, 128x64xbf16, compact=1> -> !pto.ptr<bf16, ub>
      %87 = pto.tile_buf_addr %85 {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, compact=2> -> !pto.ptr<bf16, ub>
      %c64_56 = arith.constant {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} 64 : index
      %88 = pto.vmi.create_mask %c64_56 {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} : index -> !pto.vmi.mask<64xpred>
      %c0_57 = arith.constant {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} 0 : index
      %c128_58 = arith.constant {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} 128 : index
      %c1_59 = arith.constant {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"} 1 : index
      %89 = scf.for %arg5 = %c0_57 to %c128_58 step %c1_59 iter_args(%arg6 = %87) -> (!pto.ptr<bf16, ub>) {
        %90 = arith.muli %arg5, %c64_56 : index
        %91 = pto.vmi.vload %86[%90] : !pto.ptr<bf16, ub> -> !pto.vmi.vreg<64xbf16>
        %c0_60 = arith.constant 0 : index
        %c129_i16 = arith.constant 129 : i16
        %c1_i16 = arith.constant 1 : i16
        %92 = pto.vmi.vstore %91, %arg6[%c0_60], %c129_i16, %c1_i16, %88 : !pto.vmi.vreg<64xbf16>, !pto.ptr<bf16, ub>, !pto.vmi.mask<64xpred> -> !pto.ptr<bf16, ub>
        scf.yield %92 : !pto.ptr<bf16, ub>
      } {pto.tilelib.candidate = "vmi_tmov", pto.tilelib.impl = "vmi", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tmov"}
      pto.yield(%32, %33, %34, %35) : (!pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 128x64xbf16>, !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>) -> ()
    } {pto.fusion.group_id = 0 : i64} : !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 1x64xf32>, !pto.tile_buf<vec, 128x64xbf16>, !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2>
    pto.set_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    pto.wait_flag[<PIPE_V>, <PIPE_MTE3>, <EVENT_ID0>]
    %7 = builtin.unrealized_conversion_cast %subview_3 : memref<1x1x1x128x64xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x128x64xbf16, #pto.address_space<gm>>
    %8 = pto.tile_valid_rows %6#2 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 128x64xbf16> -> index
    %9 = pto.tile_valid_cols %6#2 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 128x64xbf16> -> index
    %c2 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 2 : index
    %10 = arith.muli %9, %c2 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : index
    %11 = pto.tile_buf_addr %6#2 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 128x64xbf16> -> !pto.ptr<bf16, ub>
    %12 = pto.tensor_view_addr %7 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : memref<1x1x1x128x64xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
    %c0_10 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 0 : index
    %c1_11 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 1 : index
    %c1_12 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 1 : index
    scf.for %arg5 = %c0_10 to %c1_11 step %c1_12 {
      %c8192_24 = arith.constant 8192 : index
      %32 = arith.muli %arg5, %c8192_24 : index
      %33 = pto.addptr %11, %32 : <bf16, ub> -> <bf16, ub>
      %c8192_25 = arith.constant 8192 : index
      %34 = arith.muli %arg5, %c8192_25 : index
      %35 = pto.addptr %12, %34 : <bf16, gm> -> <bf16, gm>
      %c128_i64 = arith.constant 128 : i64
      %c128_i64_26 = arith.constant 128 : i64
      %c128_i64_27 = arith.constant 128 : i64
      %c0_i64_28 = arith.constant 0 : i64
      %36 = arith.index_cast %10 : index to i64
      pto.mte_ub_gm %33, %35, %36 nburst(%c128_i64, %c128_i64_26, %c128_i64_27) l2_cache_ctl(%c0_i64_28) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
    } {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"}
    %13 = builtin.unrealized_conversion_cast %6#3 : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major, compact=2> to !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major>
    %14 = builtin.unrealized_conversion_cast %subview_7 : memref<1x4x8x16x16xbf16, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x4x8x16x16xbf16, #pto.address_space<gm>>
    %15 = pto.tile_valid_rows %13 {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major> -> index
    %16 = pto.tile_valid_cols %13 {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major> -> index
    %c32 = arith.constant {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 32 : index
    %17 = arith.muli %15, %c32 {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : index
    %18 = pto.tile_buf_addr %13 {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 129x64xbf16, valid=128x64, blayout=col_major, slayout=row_major> -> !pto.ptr<bf16, ub>
    %19 = pto.tensor_view_addr %14 {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : memref<1x4x8x16x16xbf16, #pto.address_space<gm>> -> !pto.ptr<bf16, gm>
    %c0_13 = arith.constant {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 0 : index
    %c1_14 = arith.constant {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 1 : index
    %c1_15 = arith.constant {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 1 : index
    scf.for %arg5 = %c0_13 to %c1_14 step %c1_15 {
      %c8256 = arith.constant 8256 : index
      %32 = arith.muli %arg5, %c8256 : index
      %33 = pto.addptr %18, %32 : <bf16, ub> -> <bf16, ub>
      %c8192_24 = arith.constant 8192 : index
      %34 = arith.muli %arg5, %c8192_24 : index
      %35 = pto.addptr %19, %34 : <bf16, gm> -> <bf16, gm>
      %c4_i64 = arith.constant 4 : i64
      %c4128_i64 = arith.constant 4128 : i64
      %c4096_i64 = arith.constant 4096 : i64
      %c0_i64_25 = arith.constant 0 : i64
      %36 = arith.index_cast %17 : index to i64
      pto.mte_ub_gm %33, %35, %36 nburst(%c4_i64, %c4128_i64, %c4096_i64) l2_cache_ctl(%c0_i64_25) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<bf16, ub>, !pto.ptr<bf16, gm>, i64, i64, i64, i64, i64
    } {pto.tilelib.candidate = "template_tstore_nz", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"}
    %20 = builtin.unrealized_conversion_cast %subview_4 : memref<1x1x1x1x64xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x1x64xf32, #pto.address_space<gm>>
    %21 = pto.tile_valid_rows %6#0 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 1x64xf32> -> index
    %22 = pto.tile_valid_cols %6#0 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 1x64xf32> -> index
    %c4_16 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 4 : index
    %23 = arith.muli %22, %c4_16 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : index
    %24 = pto.tile_buf_addr %6#0 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 1x64xf32> -> !pto.ptr<f32, ub>
    %25 = pto.tensor_view_addr %20 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : memref<1x1x1x1x64xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %c0_17 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 0 : index
    %c1_18 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 1 : index
    %c1_19 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 1 : index
    scf.for %arg5 = %c0_17 to %c1_18 step %c1_19 {
      %c64_24 = arith.constant 64 : index
      %32 = arith.muli %arg5, %c64_24 : index
      %33 = pto.addptr %24, %32 : <f32, ub> -> <f32, ub>
      %c64_25 = arith.constant 64 : index
      %34 = arith.muli %arg5, %c64_25 : index
      %35 = pto.addptr %25, %34 : <f32, gm> -> <f32, gm>
      %c1_i64 = arith.constant 1 : i64
      %c256_i64 = arith.constant 256 : i64
      %c0_i64_26 = arith.constant 0 : i64
      %c0_i64_27 = arith.constant 0 : i64
      %36 = arith.index_cast %23 : index to i64
      pto.mte_ub_gm %33, %35, %36 nburst(%c1_i64, %c256_i64, %c0_i64_26) l2_cache_ctl(%c0_i64_27) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
    } {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"}
    %26 = builtin.unrealized_conversion_cast %subview_5 : memref<1x1x1x1x64xf32, strided<[?, ?, ?, ?, ?], offset: ?>, #pto.address_space<gm>> to memref<1x1x1x1x64xf32, #pto.address_space<gm>>
    %27 = pto.tile_valid_rows %6#1 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 1x64xf32> -> index
    %28 = pto.tile_valid_cols %6#1 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 1x64xf32> -> index
    %c4_20 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 4 : index
    %29 = arith.muli %28, %c4_20 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : index
    %30 = pto.tile_buf_addr %6#1 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : !pto.tile_buf<vec, 1x64xf32> -> !pto.ptr<f32, ub>
    %31 = pto.tensor_view_addr %26 {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} : memref<1x1x1x1x64xf32, #pto.address_space<gm>> -> !pto.ptr<f32, gm>
    %c0_21 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 0 : index
    %c1_22 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 1 : index
    %c1_23 = arith.constant {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"} 1 : index
    scf.for %arg5 = %c0_21 to %c1_22 step %c1_23 {
      %c64_24 = arith.constant 64 : index
      %32 = arith.muli %arg5, %c64_24 : index
      %33 = pto.addptr %30, %32 : <f32, ub> -> <f32, ub>
      %c64_25 = arith.constant 64 : index
      %34 = arith.muli %arg5, %c64_25 : index
      %35 = pto.addptr %31, %34 : <f32, gm> -> <f32, gm>
      %c1_i64 = arith.constant 1 : i64
      %c256_i64 = arith.constant 256 : i64
      %c0_i64_26 = arith.constant 0 : i64
      %c0_i64_27 = arith.constant 0 : i64
      %36 = arith.index_cast %29 : index to i64
      pto.mte_ub_gm %33, %35, %36 nburst(%c1_i64, %c256_i64, %c0_i64_26) l2_cache_ctl(%c0_i64_27) {operandSegmentSizes = array<i32: 1, 1, 1, 1, 1, 1, 1, 0, 0, 0>} : !pto.ptr<f32, ub>, !pto.ptr<f32, gm>, i64, i64, i64, i64, i64
    } {pto.tilelib.candidate = "template_tstore_nd", pto.tilelib.impl = "ptodsl", pto.vmi.fusion.boundary = "hard", pto.vmi.fusion.boundary_reason = "non_vmi_hard_boundary_fallback", pto.vmi.fusion.source = "tilelib", pto.vmi.fusion.tileop = "tstore"}
    return
  }
}
