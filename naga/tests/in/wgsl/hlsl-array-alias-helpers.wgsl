// An alias gives `array<u32, 2>` a second, named type in the IR. The HLSL helper functions
// for building and zeroing arrays are named after the array's structure, not its type handle,
// so they must be written only once even though both types are used.
alias Pair = array<u32, 2>;

struct Counts {
    a: array<u32, 2>,
    b: Pair,
}

@group(0) @binding(0) var<storage, read_write> counts: Counts;

fn total(pair: array<u32, 2>) -> u32 {
    return pair[0] + pair[1];
}

@compute @workgroup_size(1)
fn main() {
    // Load both types from storage
    let from_storage = total(counts.a) + total(counts.b);

    // Compose both types
    let composed_a = array<u32, 2>(from_storage, 1u);
    let composed_b = Pair(from_storage, 2u);

    // Zero-initialize both types
    var zero_a = array<u32, 2>();
    var zero_b = Pair();

    counts.a[0] = composed_a[0] + composed_b[1] + zero_a[0] + zero_b[1];
}
