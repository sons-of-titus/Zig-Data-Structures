const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Create executables and tests for each exercise
    const exercises = [_][]const u8{
        "001_array",
        "002_linked_list",
        "003_stack",
        "004_queue",
        "005_binary_search_tree",
        "006_hash_table",
        "007_heap",
        "008_graph",
        "009_trie",
        "010_set",
        "011_map",
        "012_deque",
        "013_circular_buffer",
        "014_avl_tree",
        "015_red_black_tree",
        "016_doubly_linked_list",
        "017_disjoint_set",
        "018_skip_list",
        "019_bloom_filter",
        "020_segment_tree",
        "021_fenwick_tree",
        "022_splay_tree",
        "023_treap",
        "024_b_tree",
        "025_interval_tree",
        "026_suffix_array",
        "027_rope",
        "028_sparse_table",
        "029_radix_tree",
        "030_b_plus_tree",
    };

    var test_step = b.step("test", "Run all data structure tests");
    var run_step = b.step("run", "Run all exercises");

    for (exercises) |exercise_name| {
        const exe = b.addExecutable(.{
            .name = exercise_name,
            .root_module = b.createModule(.{
                .root_source_file = b.path(b.fmt("exercises/{s}/src/main.zig", .{exercise_name})),
                .target = target,
                .optimize = optimize,
            }),
        });
        b.installArtifact(exe);

        const run_cmd = b.addRunArtifact(exe);
        run_cmd.step.dependOn(b.getInstallStep());
        const run_exercise_step = b.step(b.fmt("run-{s}", .{exercise_name}), b.fmt("Run {s}", .{exercise_name}));
        run_exercise_step.dependOn(&run_cmd.step);
        run_step.dependOn(run_exercise_step);

        const tests = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path(b.fmt("exercises/{s}/src/tests.zig", .{exercise_name})),
                .target = target,
                .optimize = optimize,
            }),
        });

        const run_tests = b.addRunArtifact(tests);
        const test_exercise_step = b.step(b.fmt("test-{s}", .{exercise_name}), b.fmt("Test {s}", .{exercise_name}));
        test_exercise_step.dependOn(&run_tests.step);
        test_step.dependOn(test_exercise_step);
    }

    // Add problems
    const problems = [_]struct { []const u8, []const u8 }{
        .{ "basic", "001_valid_parentheses" },
        .{ "basic", "002_reverse_linked_list" },
        .{ "basic", "003_two_sum" },
        .{ "trees", "001_binary_tree_level_order" },
        .{ "hash", "001_group_anagrams" },
        .{ "advanced", "001_lru_cache" },
    };

    var problem_test_step = b.step("test-problems", "Run all problem tests");
    var problem_run_step = b.step("run-problems", "Run all problems");

    for (problems) |problem| {
        const problem_name = b.fmt("{s}_{s}", .{ problem[0], problem[1] });
        const problem_path = b.fmt("problems/{s}/{s}", .{ problem[0], problem[1] });

        const problem_exe = b.addExecutable(.{
            .name = problem_name,
            .root_module = b.createModule(.{
                .root_source_file = b.path(b.fmt("{s}/src/main.zig", .{problem_path})),
                .target = target,
                .optimize = optimize,
            }),
        });
        b.installArtifact(problem_exe);

        const run_problem_cmd = b.addRunArtifact(problem_exe);
        run_problem_cmd.step.dependOn(b.getInstallStep());
        const run_problem_step = b.step(b.fmt("run-{s}", .{problem_name}), b.fmt("Run {s}", .{problem_name}));
        run_problem_step.dependOn(&run_problem_cmd.step);
        problem_run_step.dependOn(run_problem_step);

        const problem_tests = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path(b.fmt("{s}/src/tests.zig", .{problem_path})),
                .target = target,
                .optimize = optimize,
            }),
        });

        const run_problem_tests = b.addRunArtifact(problem_tests);
        const test_problem_step = b.step(b.fmt("test-{s}", .{problem_name}), b.fmt("Test {s}", .{problem_name}));
        test_problem_step.dependOn(&run_problem_tests.step);
        problem_test_step.dependOn(test_problem_step);
    }
}
