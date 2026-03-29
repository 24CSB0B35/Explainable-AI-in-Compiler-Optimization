from core.architecture import FeatureExtractor
from typing import Dict, Any
import re

try:
    import llvmlite.binding as llvm
    HAS_LLVM = True
except ImportError:
    HAS_LLVM = False

class LLVMInliningFeatureExtractor(FeatureExtractor):
    def __init__(self):
        if HAS_LLVM:
            pass # Auto-initialized in newer llvmlite versions

        
    def extract_features(self, ir_content: str) -> Dict[str, Any]:
        """
        Parses LLVM IR and extracts features for inlining decisions.
        Expects `ir_content` to be the string content of an LLVM IR file.
        Returns a dictionary of features keyed by function name.
        """
    def extract_features(self, ir_content: str) -> Dict[str, Any]:
        """
        Parses LLVM IR, builds a Call Graph, and extracts features.
        """
        if HAS_LLVM:
            try:
                mod = llvm.parse_assembly(ir_content)
                # 1. Build partial feature map (metrics) and Call Graph
                call_graph = {}
                features = {}
                
                # First pass: Parse basic metrics and identify callees
                for func in mod.functions:
                    if func.is_declaration:
                        continue
                    fname = func.name
                    if fname not in call_graph:
                        call_graph[fname] = set()

                    inst_count = 0
                    blocks = list(func.blocks)
                    cfg_edges = 0
                    func_str = str(func)
                    
                    # Linkage & Entry
                    # llvmlite ValueRef usually exposes linkage in string representation or property
                    # Naive check for 'main'
                    is_entry = 1 if fname == 'main' else 0
                    # Linkage string parsing from first line e.g. "define internal ..."
                    linkage_type = "external"
                    first_line = func_str.splitlines()[0]
                    if "internal " in first_line:
                        linkage_type = "internal"
                    elif "private " in first_line:
                        linkage_type = "private"
                    
                    # Naive instruction scanning for calls in llvmlite
                    callees = re.findall(r'call .*? @([\w\.]+)', func_str)
                    for callee in callees:
                         call_graph[fname].add(callee)

                    for block in blocks:
                        block_str = str(block)
                        lines = [l.strip() for l in block_str.splitlines() if l.strip() and not l.strip().startswith(';')]
                        inst_count += max(0, len(lines) - 1) 
                        if 'br ' in block_str or 'switch ' in block_str:
                            cfg_edges += 1 
                
                    ret_count = func_str.count('ret ')
                    indirect_br_count = func_str.count('indirectbr ')
                    
                    # Loop Depth Analysis via CFG
                    loop_depth = self._calculate_loop_depth(func)

                    features[fname] = {
                        'inst_count': inst_count,
                        'block_count': len(blocks),
                        'cyclomatic_complexity': cfg_edges - len(blocks) + 2, 
                        'calls_external': 1 if 'call ' in func_str else 0,
                        'ret_count': ret_count, 
                        'indirect_br_count': indirect_br_count,
                        # Semantic Features
                        'is_entry_function': is_entry,
                        'linkage_internal': 1 if linkage_type in ['internal', 'private'] else 0, # One-hot-ish
                        'loop_depth': loop_depth
                    }

                # 2. SCC Analysis for Recursion
                recursive_funcs = self._analyze_recursion(call_graph)
                
                for fname in features:
                    features[fname]['is_recursive'] = 1 if fname in recursive_funcs else 0
                    
                return features
            except Exception as e:
                print(f"Warning: llvmlite parse failed ({e}), using fallback.")
                return self._fallback_extraction(ir_content)
        else:
            return self._fallback_extraction(ir_content)

    def _analyze_recursion(self, graph: Dict[str, set]) -> set:
        """
        Uses Tarjan's algorithm to find SCCs.
        Returns a set of function names that are recursive.
        Recursive = Part of SCC > 1 OR (Part of SCC=1 AND has self-edge)
        """
        index_counter = [0]
        stack = []
        lowlink = {}
        index = {}
        result = []
        
        def strongconnect(node):
            index[node] = index_counter[0]
            lowlink[node] = index_counter[0]
            index_counter[0] += 1
            stack.append(node)
            
            successors = graph.get(node, [])
            for successor in successors:
                # Only follow edges to nodes we know about (in the graph/module)
                # If we call an external library function, it's not part of the recursion cycle usually
                if successor not in graph: 
                    continue
                    
                if successor not in index:
                    strongconnect(successor)
                    lowlink[node] = min(lowlink[node], lowlink[successor])
                elif successor in stack:
                    lowlink[node] = min(lowlink[node], index[successor])

            if lowlink[node] == index[node]:
                connected_component = []
                while True:
                    successor = stack.pop()
                    connected_component.append(successor)
                    if successor == node: break
                result.append(connected_component)
        
        for node in graph:
            if node not in index:
                strongconnect(node)
        
        recursive_funcs = set()
        for scc in result:
            if len(scc) > 1:
                # Cycle involves multiple nodes -> all mutual recursive
                for node in scc:
                    recursive_funcs.add(node)
            elif len(scc) == 1:
                # Single node Cycle -> only if it calls itself
                node = scc[0]
                if node in graph.get(node, []):
                    recursive_funcs.add(node)
                    
        return recursive_funcs

    def _calculate_loop_depth(self, func) -> int:
        """
        Estimates maximum loop depth using CFG back-edge analysis.
        """
        # 1. Build Local CFG
        cfg = {}
        
        # Helper to get block name/label
        def get_name(b):
            name = b.name
            if not name:
                # Fallback: try to finding label in string
                m = re.match(r'(\w+):', str(b).strip())
                if m:
                    return m.group(1)
                return "unnamed"
            return name
            
        blocks = list(func.blocks)
        name_map = {get_name(b): b for b in blocks}
        names = list(name_map.keys())
        
        # Manual regex parsing for successors is safer than llvmlite binding quirks
        for b in blocks:
            name = get_name(b)
            cfg[name] = []
            b_str = str(b)
            # Targets in 'br', 'switch', 'indirectbr'
            # "br label %target"
            # "br i1 %c, label %true, label %false"
            # "switch ... [ ... label %dest ... ]"
            
            # Find all %label tokens that appear after a terminator opcode?
            # Simpler: Find all matches of `label %(\w+)` in the whole block string
            # Be careful not to match phi nodes, but phi nodes typically use `label %src`.
            # Successors are usually targets.
            # But wait, phi: `[%val, %pred]` - %pred is a block label.
            # We want successors. 
            # Terminators are at the end.
            
            # Refined approach: look at the last line/instruction (terminator)
            lines = [l.strip() for l in b_str.splitlines() if l.strip()]
            if not lines: continue
            terminator = lines[-1]
            
            # Find targets in terminator
            targets = re.findall(r'label %([\w\.]+)', terminator)
            for t in targets:
                # If target is in our function, it's an edge
                if t in name_map:
                    cfg[name].append(t)
        
        # 2. Detect Back-edges (DFS)
        visited = set()
        recursion_stack = set()
        back_edges = []
        
        def dfs(u):
            visited.add(u)
            recursion_stack.add(u)
            for v in cfg.get(u, []):
                if v in recursion_stack:
                    back_edges.append((u, v))
                elif v not in visited:
                    dfs(v)
            recursion_stack.remove(u)
            
        if names:
            dfs(names[0])
            
        if not back_edges:
            return 0

        # 3. Calculate Nesting Depth
        # A simple robust way: for each basic block, count how many "natural loops" it is part of.
        # Natural loop defined by back-edge (u, v): header v. 
        # Loop nodes: v + all nodes that can reach u without passing v.
        
        # Map: loop_header -> set of nodes in loop
        loop_bodies = []
        
        for (u, v) in back_edges:
            header = v
            body = set([header])
            stack = [u]
            seen = set([u])
            
            # Reverse reachability from u to header
            # We need predecessors map
            preds = {n: [] for n in names}
            for src in cfg:
                for dst in cfg[src]:
                    preds[dst].append(src)
            
            while stack:
                curr = stack.pop()
                if curr not in body:
                    body.add(curr)
                
                for p in preds.get(curr, []):
                    if p not in seen and p != header: # Don't cross header backwards
                        seen.add(p)
                        stack.append(p)
                    # if p == header, we closed the loop, fine.
            
            # Add u (tail) explicitly if not added
            body.add(u)
            loop_bodies.append(body)
            
        # Max nesting is the max number of loops any single block belongs to
        max_depth = 0
        for name in names:
            depth = 0
            for body in loop_bodies:
                if name in body:
                    depth += 1
            if depth > max_depth:
                max_depth = depth
                
        return max_depth


