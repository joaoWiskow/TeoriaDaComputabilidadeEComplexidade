const std = @import("std");

const MixedGraph = @import("graph.zig").MixedGraph;

pub fn verifyRoute(graph: *MixedGraph, allocator: std.mem.Allocator, path: []const usize, max_cost: u32) !bool {
    if (path.len < 2) return false;

    var visited_edges = std.AutoHashMap(usize, void).init(allocator);
    defer visited_edges.deinit();

    var total_cost: u32 = 0;
    var i: usize = 0;

    while (i < path.len - 1) : (i += 1) {
        const current_node = path[i];
        const next_node = path[i + 1];
        var valid_move = false;

        for (graph.adjacency_list[current_node].items) |edge| {
            if (edge.target == next_node) {
                valid_move = true;
                total_cost += edge.weight;
                try visited_edges.put(edge.id, {});
                break;
            }
        }

        if (!valid_move) {
            std.debug.print("[-] Movimento Inválido: O carteiro tentou ir de {d} para {d}, mas a rua não existe ou é contramão.\n", .{ current_node, next_node });
            return false;
        }
    }

    if (visited_edges.count() < graph.total_edges) {
        std.debug.print("[-] Rota Incompleta: Faltaram visitar {d} rua(s).\n", .{graph.total_edges - visited_edges.count()});
        return false;
    }

    if (total_cost > max_cost) {
        std.debug.print("[-] Custo Excedido: O limite era {d}, mas a rota custou {d}.\n", .{ max_cost, total_cost });
        return false;
    }

    std.debug.print("[+] Certificado Aceite! A rota é válida e o custo foi de {d}.\n", .{total_cost});
    return true;
}

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();

    const allocator = arena.allocator();

    var mcpp = try MixedGraph.init(allocator, 4);

    try mcpp.addEdge(1, 0, 1, 1, false);
    try mcpp.addEdge(2, 1, 2, 1, true);
    try mcpp.addEdge(3, 2, 3, 1, false);
    try mcpp.addEdge(4, 3, 0, 1, true);

    const certificado = [_]usize{ 0, 1, 2, 3, 0 };
    const custo_alvo = 4;

    std.debug.print("iniciando verificação do Certificado do Carteiro\n", .{});

    const is_valid = try verifyRoute(&mcpp, allocator, &certificado, custo_alvo);

    if (is_valid) {
        std.debug.print("SATISFAZIVEL.\n", .{});
    } else {
        std.debug.print("REJEITADO.\n", .{});
    }
}
