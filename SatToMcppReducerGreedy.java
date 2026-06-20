import java.util.*;

public class SatToMcppReducerGreedy {

    static class Literal {
        int varId;
        boolean isNegated;
        public Literal(int varId, boolean isNegated) {
            this.varId = varId;
            this.isNegated = isNegated;
        }
    }

    static class Clause {
        Literal l1, l2, l3;
        public Clause(Literal l1, Literal l2, Literal l3) {
            this.l1 = l1;
            this.l2 = l2;
            this.l3 = l3;
        }
    }

    public static void reduzir3SatParaMcpp(int totalVariaveis, List<Clause> formula) {
        System.out.println("=== INICIANDO REDUÇÃO GULOSA: 3-SAT -> MCPP ===");
        
        int numVertices = totalVariaveis * 2 + formula.size() * 2;
        System.out.println("[Grafo Misto Gerado com Sucesso!]");
        System.out.println("Total de Vértices criados: " + numVertices);
        
        int edgeId = 1;
        System.out.println("\n--- Lista de Arestas prontas para o MCPP Guloso ---");
        
        // 1. Mapeamento de Variáveis (Cria pesos gulosos para as escolhas lógicas)
        int vIdx = 0;
        for (int i = 1; i <= totalVariaveis; i++) {
            System.out.println("mcpp.addEdge(" + (edgeId++) + ", " + vIdx + ", " + (vIdx + 1) + ", 1, false); // Var" + i + "_True");
            System.out.println("mcpp.addEdge(" + (edgeId++) + ", " + vIdx + ", " + (vIdx + 1) + ", 1, false); // Var" + i + "_False");
            vIdx += 2;
        }

        // 2. Mapeamento de Cláusulas (Gadgets com penalidades pesadas)
        int cIdx = totalVariaveis * 2;
        for (int c = 0; c < formula.size(); c++) {
            System.out.println("mcpp.addEdge(" + (edgeId++) + ", " + cIdx + ", " + (cIdx + 1) + ", 1, true); // Clausula_" + (c+1) + "_Fixo");
            System.out.println("mcpp.addEdge(" + (edgeId++) + ", " + (cIdx + 1) + ", " + cIdx + ", 1000, true); // Clausula_" + (c+1) + "_Penalidade");
            
            // Conexões simuladas simplificadas para alimentar o fluxo guloso
            System.out.println("mcpp.addEdge(" + (edgeId++) + ", 0, " + cIdx + ", 1, true); // Ida_C" + (c+1));
            System.out.println("mcpp.addEdge(" + (edgeId++) + ", " + (cIdx + 1) + ", 1, 1, true); // Volta_C" + (c+1));
            cIdx += 2;
        }
    }

    public static void main(String[] args) {
        int totalVariaveis = 2; 
        List<Clause> formula = new ArrayList<>();

        // (x1 ou x1 ou x1) e (x2 ou x2 ou x2)
        formula.add(new Clause(new Literal(1, false), new Literal(1, false), new Literal(1, false)));
        formula.add(new Clause(new Literal(2, false), new Literal(2, false), new Literal(2, false)));
        
        reduzir3SatParaMcpp(totalVariaveis, formula);
    }
}