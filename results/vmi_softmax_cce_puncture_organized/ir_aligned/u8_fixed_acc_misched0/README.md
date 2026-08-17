# U8 Fixed Accumulator

Copied from `u8_true_vld_lanes_misched0` without modifying the original file.

The reduction accumulator is split into `sum0..sum7`, then reduced after the
loop.

- Check: PASS
- Total tick: `4808`
- VF start: `2621`
- VF end: `3393`
- VF cycle: `772`
- VF instr_num: `0x7a`
