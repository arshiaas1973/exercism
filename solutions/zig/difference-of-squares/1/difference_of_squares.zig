const std = @import("std");

pub fn squareOfSum(number: usize) usize {
    // @compileError("compute the sum of i from 0 to n then square it");
    var sum: usize = 0;
    for (0..(number+1)) |value| {
        sum += value;
    }
    return std.math.pow(usize, sum, 2);
}

pub fn sumOfSquares(number: usize) usize {
    // @compileError("compute the sum of i^2 from 0 to n");
    var sum: usize = 0;
    for (0..(number+1)) |value| {
        sum += std.math.pow(usize, value, 2);
    }
    return sum;
}

pub fn differenceOfSquares(number: usize) usize {
    // _ = number;
    // @compileError("compute the difference between the square of sum and sum of squares");
    return @abs(squareOfSum(number) - sumOfSquares(number));
}
