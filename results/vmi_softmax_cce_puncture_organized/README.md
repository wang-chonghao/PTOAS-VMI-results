# VMI Softmax CCE Puncture Results

This directory is the organized view of `results/vmi_softmax_cce_puncture`. Prefer files under `organized/` for analysis. The parent directory keeps intermediate experiments for traceability.

Build/run condition for reported results: `-mllvm -cce-aicore-vec-misched=0`, CANN 9.0.0 beta local native sim, A5/dav-c310-vec. VF cycle is computed as `instr_log VF timestamp - instr_popped_log VF timestamp`.

## Valid Results

| Group | Case | Directory | Check | Total tick | VF cycle | VF instr_num | Recommended | Notes |
|---|---|---|---:|---:|---:|---:|---:|---|
| IR-aligned | u1 baseline | `ir_aligned/u1_baseline_misched0` | PASS (legacy log missing check) | ? | 725 | 0x27 | yes | 原始 IR-aligned 128 次循环，vld/vst + vag，未展开 |
| IR-aligned | u2 true vld lanes | `ir_aligned/u2_true_vld_lanes_misched0` | PASS | 4719 | 724 | 0x31 | yes | 真实流式 u2 展开，2 个独立 lane 指针，vag 步长=2*row_stride |
| IR-aligned | u4 true vld lanes | `ir_aligned/u4_true_vld_lanes_misched0` | PASS | 4773 | 735 | 0x44 | yes | 真实流式 u4 展开，4 个独立 lane 指针，vag 步长=4*row_stride |
| IR-aligned | u8 true vld lanes | `ir_aligned/u8_true_vld_lanes_misched0` | PASS | 4778 | 741 | 0x6c | yes | 真实流式 u8 展开，8 个独立 lane 指针，vag 步长=8*row_stride |
| Macro-style | u1 explicit offset | `macro_style/u1_explicit_offset_misched0` | PASS | 4173 | 713 | 0x29 | limited | macro 计算链路的单路显式 offset 对照；不用 vsstb POST_UPDATE stream |
| Macro-style | u4 macro current | `macro_style/u4_macro_current_misched0` | PASS | 4087 | 604 | 0x47 | yes | 来自 pto_macro_fa_dn_softmax.hpp 风格的四路 stream；vexpdif/vmulscvt/四条 sum 链/NZ store |

## Interpretation

- `ir_aligned/*` keeps the same high-level IR-aligned compute chain: `vsub -> vmul -> vexp -> vcvt -> vpack/vsstb`, with row-major semantics for `x_exp`. These are the right cases for evaluating simple loop unroll on the current IR shape.
- `macro_style/u4_macro_current_misched0` is not just loop unroll. It also changes the algorithmic instruction shape to `vexpdif/vmulscvt`, uses four independent sum chains, and writes an NZ-style stream. It should not be compared as a pure unroll-only transformation.
- `macro_style/u1_explicit_offset_misched0` is a sanity-check baseline for macro compute with explicit offsets. It does not preserve the macro `vsstb POST_UPDATE` stream layout exactly.

## Invalid Or Obsolete Experiments

| Path | Reason |
|---|---|
| `invalid_or_obsolete/ir_aligned_u4_true_vld_shared_ptr_invalid/` | Shared one `score_ptr/x_exp_ptr` across four unrolled `vld/vst` operations. Camodel reported RV_VST overlap and precision failed. |
| `../fa_softmax_prepare_ir_aligned_u4_true_vld.cce` | Same invalid shared-pointer attempt. Do not use for reported data. |
| `invalid_or_obsolete/macro_u1_single_invalid/` | Forced macro four-stream layout into one 128-iteration stream. Camodel reported VLD/VSSTB overlap and sum check failed. |
| `../prepare_ir_aligned_run_u4_aabbcc_misched0` and `../prepare_ir_aligned_run_u4_aabbcc_clean_misched0` | Explicit-offset `vlds/vsts` experiments. Useful for debugging, but not the final true `vld/vst + vag` unroll comparison. |

## Source Mapping

- Current recommended IR-aligned unroll comparison: `ir_aligned/u1_baseline_misched0`, `u2_true_vld_lanes_misched0`, `u4_true_vld_lanes_misched0`, `u8_true_vld_lanes_misched0`.
- Current macro-style reference: `macro_style/u4_macro_current_misched0`.
- Each case directory contains the CCE source, host main, sim executable, mix.o binary, `instr_popped_log.dump`, `instr_log.dump`, and `IDU.dump` when available.
