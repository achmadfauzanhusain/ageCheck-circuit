pragma circom 2.0.0;

include "../node_modules/circomlib/circuits/comparators.circom";

template AgeCheck() {
    signal input age;
    signal output isAdult;

    component isGreaterOrEqual = GreaterEqThan(8);
    isGreaterOrEqual.in[0] <== age;
    isGreaterOrEqual.in[1] <== 18;

    isAdult <== isGreaterOrEqual.out;
}

component main = AgeCheck();