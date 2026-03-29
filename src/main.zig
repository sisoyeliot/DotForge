const std = @import("std");
const clap = @import("clap");


pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const global_params = comptime clap.parseParamsComptime(
        \\-v, --verbose Enable detailed logs
        \\-h, --help    Prints out help
        \\<COMMAND>     The subcommand to execute
        \\<ARGS>...     Arguments
        );
    
    var res = clap.parse(clap.Help, &global_params, .{
        .COMMAND = clap.parsers.string,
        .ARGS = clap.parsers.string,
    }, .{ .allocator = allocator }) catch return;
    defer res.deinit();

    if (res.positionals.len == 0) {
        std.debug.print("Error: A subcommand is required, use 'help' to learn more");
        return;
    }

    const command = res.positionals[0] orelse "";

    if (std.mem.eql(u8, command, "hello")) {
        std.debug.print("Hello World\n", .{});
        return;
    }
}


