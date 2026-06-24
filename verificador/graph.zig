const std = @import("std");

const Edge = @import("edge.zig").Edge;

pub const MixedGraph = struct {
    allocator: std.mem.Allocator,
    adjacency_list: []std.ArrayList(Edge),
    total_edges: usize,

    pub fn init(allocator: std.mem.Allocator, num_vertices: usize) !MixedGraph {
        const list = try allocator.alloc(std.ArrayList(Edge), num_vertices);

        for (list) |*l| {
            l.* = std.ArrayList(Edge).empty;
        }
        return MixedGraph{
            .allocator = allocator,
            .adjacency_list = list,
            .total_edges = 0,
        };
    }
    pub fn addEdge(self: *MixedGraph, id: usize, u: usize, v: usize, weight: u32, is_directed: bool) !void {
        // Agora passamos self.allocator como segundo argumento!
        try self.adjacency_list[u].append(self.allocator, Edge{ .id = id, .target = v, .weight = weight, .is_directed = is_directed });

        if (!is_directed) {
            // E aqui também:
            try self.adjacency_list[v].append(self.allocator, Edge{ .id = id, .target = u, .weight = weight, .is_directed = is_directed });
        }
        self.total_edges += 1;
    }
};
