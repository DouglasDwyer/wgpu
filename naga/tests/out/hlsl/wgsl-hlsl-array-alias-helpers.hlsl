struct Counts {
    uint a[2];
    uint b[2];
};

RWByteAddressBuffer counts : register(u0);

uint total(uint pair[2])
{
    return (pair[0] + pair[1]);
}

typedef uint ret_Constructarray2_uint_[2];
ret_Constructarray2_uint_ Constructarray2_uint_(uint arg0, uint arg1) {
    uint ret[2] = { arg0, arg1 };
    return ret;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

[numthreads(1, 1, 1)]
void main()
{
    uint zero_a[2] = ZeroValuearray2_uint_();
    uint zero_b[2] = ZeroValuearray2_uint_();

    uint _e2[2] = Constructarray2_uint_(asuint(counts.Load(0+0)), asuint(counts.Load(0+4)));
    const uint _e3 = total(_e2);
    uint _e6[2] = Constructarray2_uint_(asuint(counts.Load(8+0)), asuint(counts.Load(8+4)));
    const uint _e7 = total(_e6);
    uint from_storage = (_e3 + _e7);
    uint composed_a[2] = Constructarray2_uint_(from_storage, 1u);
    uint composed_b[2] = Constructarray2_uint_(from_storage, 2u);
    uint _e24 = zero_a[0];
    uint _e27 = zero_b[1];
    counts.Store(0+0, asuint((((composed_a[0] + composed_b[1]) + _e24) + _e27)));
    return;
}
