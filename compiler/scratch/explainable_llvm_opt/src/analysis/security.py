from typing import Dict, Any, List

class SecurityAnalyzer:
    """
    Analyzes the potential security impact of optimization decisions.
    """
    
    def analyze(self, features: Dict[str, Any], decision: str) -> List[str]:
        """
        Returns a list of security warnings or notes based on features and decision.
        """
        notes = []
        
        inst_count = features.get('inst_count', 0)
        
        if decision == "Inline":
            # 1. Code Bloom / Side Channel
            # If function is large and we inline, it might pollute cache
            if inst_count > 100:
                notes.append("CAUTION: Inlining large function may increase binary size significantly (ROP surface area expansion).")
            else:
                notes.append("Size Impact: Negligible.")
                
            # 2. ROP Gadget heuristics (mock)
            # Higher density of returns or indirect branches increases gadget availability
            rets = features.get('ret_count', 0)
            indirects = features.get('indirect_br_count', 0)
            
            density = rets / max(1, inst_count)
            if density > 0.1: # High density of returns
                 notes.append(f"WARNING: High ROP gadget density ({density:.2f}). Inlining may proliferate gadgets.")
            
            if features.get('is_recursive', 0):
                notes.append("WARNING: True recursion cycle detected. Potential for unbounded stack depth or complex control flow.")
            else:
                notes.append("No recursion-related control-flow risk.")
                
        else:
            notes.append("Security Impact: Neutral (No code change).")
            
        return notes
