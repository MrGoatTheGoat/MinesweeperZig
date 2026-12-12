pub extern fn println(s: [*:0]const u8) callconv(.c) void;
extern fn getCellBelow(t: [*] u8, o: usize) callconv(.c) usize;
pub fn checkBelow(target: [*] u8, offset: usize) !u8 {
    const below = getCellBelow(target, offset);
    if (below == 12345) {
        return error.OutOfBounds;
    }
    return below;
}
