# IR-Aligned Fixed Accumulator Unroll Results

These cases are copied from the original `ir_aligned/*true_vld_lanes*` cases.
The original files are kept unchanged.

The only semantic change is the unrolled reduction accumulator:

- Old form: all unrolled lanes update one `sum`, creating a long dependency chain.
- Fixed form: each unrolled lane has its own `sumN`, followed by a final tree reduction.

All runs use:

```text
-mllvm -cce-aicore-vec-misched=0
```

## Results

| Case | Directory | Check | Total tick | VF start | VF end | VF cycle | VF instr_num |
|---|---|---:|---:|---:|---:|---:|---:|
| u2 fixed acc | `u2_fixed_acc_misched0` | PASS | 4710 | 2612 | 3327 | 715 | `0x33` |
| u4 fixed acc | `u4_fixed_acc_misched0` | PASS | 4767 | 2638 | 3366 | 728 | `0x4a` |
| u8 fixed acc | `u8_fixed_acc_misched0` | PASS | 4808 | 2621 | 3393 | 772 | `0x7a` |

## Original Timing For Reference

| Case | Original VF cycle | Fixed-acc VF cycle |
|---|---:|---:|
| u2 | 724 | 715 |
| u4 | 735 | 728 |
| u8 | 741 | 772 |

The fixed accumulator form removes the artificial serial dependency through one
reused `sum` register. For u8, the extra independent accumulators and final
reduction increase register pressure and instruction count, so the measured
time is higher.
