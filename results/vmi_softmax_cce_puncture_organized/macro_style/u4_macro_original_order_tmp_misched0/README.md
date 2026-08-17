# Macro U4 Original Order Temporary Test

This temporary case is based on:

`organized/macro_style/u4_macro_current_misched0/fa_softmax_macro_dn_init_core.cce`

Only the order of the `vmuls` / `vexpdif` block in the second loop is changed:

```cpp
vmuls(x0, ...);
vmuls(x1, ...);
vmuls(x2, ...);
vmuls(x3, ...);

vexpdif(exp0, ...);
vexpdif(exp1, ...);
vexpdif(exp2, ...);
vexpdif(exp3, ...);
```

The macro four-stream layout is unchanged.

## Result

- Build flag: `-mllvm -cce-aicore-vec-misched=0`
- Total tick: `4084`
- VF start: `2638`
- VF end: `3238`
- VF cycle: `600`
- VF instr_num: `0x47`
- Host check: `PASS` for `new_global_max` and `new_global_sum`

## Comparison

- Original macro u4 current: `604` VF cycles
- Original-order temporary u4: `600` VF cycles
