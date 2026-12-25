return {
	cmd = { vim.fn.expand("/usr/bin/zig-analyzer") },
	filetypes = { "zig", "zon" },
	root_markers = { "build.zig", "build.zig.zon", ".git" },
}
