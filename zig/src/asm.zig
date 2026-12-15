pub extern fn println(s: [*:0]const u8) callconv(.c) void;
extern fn intToChar(i: u8) callconv(.c) usize;
extern fn charToInt(i: u8) callconv(.c) usize;
extern fn upperHexToInt(dc: u16) callconv(.c) usize;
// those 4 functions are meant for testing, do not use
extern fn getCellBelow(t: [*] u8, o: usize) callconv(.c) usize;
extern fn getCellAbove(t: [*] u8, o: usize) callconv(.c) usize;
extern fn getCellNext(t: [*] u8, o: usize) callconv(.c) usize;
extern fn getCellPrev(t: [*] u8, o: usize) callconv(.c) usize;
// helper functions
pub fn intAsChar(input: u8) !u8 {
    const val = intToChar(input);
    if (val == 12345) {
        return error.NAN;
    }
    else {
        return @intCast(val);
    }
} 
pub fn charAsInt(input: u8) !u8 {
    const val = charToInt(input);
    if (val == 12345) {
        return error.NAN;
    }
    else {
        return @intCast(val);
    }
}
pub fn checkBelow(target: [*] u8, offset: usize) !u8 {
    if (target.len != 100) {
        return error.IncorrectOperandSize;
    }
    const below = getCellBelow(target, offset);
    if (below == 12345) {
        return error.OutOfBounds;
    }
    return @intCast(below);
}
pub fn checkAbove(target: [*] u8, offset: usize) !u8 {
    if (target.len != 100) {
        return error.IncorrectOperandSize;
    }
    const below = getCellAbove(target, offset);
    if (below == 12345) {
        return error.OutOfBounds;
    }
    return @intCast(below);
}
pub fn checkNext(target: [*] u8, offset: usize) !u8 {
    if (target.len != 100) {
        return error.IncorrectOperandSize;
    }
    const below = getCellNext(target, offset);
    if (below == 12345) {
        return error.OutOfBounds;
    }
    return @intCast(below);
}
pub fn checkPrev(target: [*] u8, offset: usize) !u8 {
    if (target.len != 100) {
        return error.IncorrectOperandSize;
    }
    const below = getCellPrev(target, offset);
    if (below == 12345) {
        return error.OutOfBounds;
    }
    return @intCast(below);
}
pub fn HexToInt(high: u8, low: u8) !u8 {
    const merge = (@as(u16, high) << 8) | low;
    const val = upperHexToInt(merge);
    if (val == 12345) {
        return error.NAN;
    }
    return @intCast(val);
}
