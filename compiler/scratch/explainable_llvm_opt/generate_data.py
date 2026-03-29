import os
import glob
import subprocess
import re
import pandas as pd
import json
import sys

# Assume Feature Extractor is available
sys.path.append(os.path.join(os.path.dirname(__file__), 'src'))
from llvm.feature_extractor import LLVMInliningFeatureExtractor

def compile_to_ir(c_file, ir_file):
    """Compile C to LLVM IR, stripping optimization-preventing attributes."""
    # -disable-O0-optnone essential so opt passes can run
    cmd = [
        "clang", "-S", "-emit-llvm", "-O0", 
        "-Xclang", "-disable-O0-optnone", 
        c_file, "-o", ir_file
    ]
    subprocess.run(cmd, check=True, stderr=subprocess.DEVNULL)
    
    # Strip 'noinline' and 'optnone' attributes manually
    with open(ir_file, 'r') as f:
        content = f.read()
    
    # Simple replace
    content = content.replace(" noinline ", " ").replace(" optnone ", " ")
    # Also sometimes attributes are at bottom: attributes #0 = { noinline ... }
    content = re.sub(r'attributes #\d+ = \{.*?noinline.*?\}', '', content, flags=re.DOTALL)
    
    with open(ir_file, 'w') as f:
        f.write(content)

def get_inlining_labels(ir_file):
    """
    Runs opt with inlining and captures remarks to determine labels.
    """
    cmd = [
        "opt", "-passes=inline", 
        "-pass-remarks=inline", 
        "-pass-remarks-missed=inline",
        ir_file, "-o", "/dev/null"
    ]
    
    result = subprocess.run(cmd, capture_output=True, text=True)
    stderr = result.stderr
    print(f"DEBUG: opt output for {ir_file}:\n{stderr}")
    
    inlined_funcs = set()
    not_inlined_funcs = set()
    
    # Remove ANSI codes just in case
    ansi_escape = re.compile(r'\x1B(?:[@-Z\\-_]|\[[0-?]*[ -/]*[@-~])')
    
    for line in stderr.splitlines():
        line = ansi_escape.sub('', line)
        
        if "inlined into" in line and "not inlined into" not in line:
            # Positive
            m = re.search(r"'([^']+)' inlined into", line)
            if m:
                inlined_funcs.add(m.group(1))
            else:
                 print(f"DEBUG: Failed match positive: {repr(line)}")
                 
        elif "not inlined into" in line:
            # Negative
            # Try to be flexible: 'name' ...
            m = re.search(r"'([^']+)' not inlined into", line)
            if m:
                not_inlined_funcs.add(m.group(1))
            else:
                print(f"DEBUG: Failed match negative: {repr(line)}")
                
    labels = {}
    for f in inlined_funcs:
        labels[f] = 1
    for f in not_inlined_funcs:
        if f not in labels:
            labels[f] = 0
            
    return labels

def generate_dataset(source_dir, output_csv):
    c_files = glob.glob(os.path.join(source_dir, "*.c"))
    extractor = LLVMInliningFeatureExtractor()
    
    data = []
    
    for c_start in c_files:
        print(f"Processing {c_start}...")
        ir_file = c_start.replace('.c', '.ll')
        try:
            compile_to_ir(c_start, ir_file)
            
            # Extract Features
            with open(ir_file, 'r') as f:
                content = f.read()
            features_map = extractor.extract_features(content)
            
            # Get Labels
            labels = get_inlining_labels(ir_file)
            
            # Merge
            # print(f"DEBUG: Features found: {list(features_map.keys())}")
            # print(f"DEBUG: Labels found: {labels}")
            
            for fname, feats in features_map.items():
                if fname in labels:
                    row = feats.copy()
                    row['label'] = labels[fname]
                    row['function_name'] = fname
                    row['source_file'] = c_start
                    data.append(row)
                else:
                    # If not mentioned by inliner, it wasn't inlined.
                    # This includes 'main' (entry) and dead code.
                    # We should assume 0 (NoInline) for 'main' specifically to teach the model.
                    # For others, it's safer to include as 0 too if we want robustness,
                    # but let's prioritize 'main' or semantic entry points.
                    if feats.get('is_entry_function', 0) == 1:
                         row = feats.copy()
                         row['label'] = 0 # Forced negative for entry
                         row['function_name'] = fname
                         row['source_file'] = c_start
                         data.append(row)
                    
        except Exception as e:
            print(f"Error processing {c_start}: {e}")
            
    df = pd.DataFrame(data)
    df.to_csv(output_csv, index=False)
    print(f"Dataset generated with {len(df)} samples at {output_csv}")

if __name__ == "__main__":
    if not os.path.exists("tests"):
        os.makedirs("tests")
        
    # 1. Recursion (Should NOT inline)
    with open("tests/recursion.c", "w") as f:
        f.write("""
        int func_b(int n);
        int func_a(int n) { if (n==0) return 0; return func_b(n-1); }
        int func_b(int n) { if (n==0) return 0; return func_a(n-1); }
        int main() { return func_a(5); }
        """)

    # 2. Sum (Loop Depth = 1) - Should Inline if small
    with open("tests/sum.c", "w") as f:
        f.write("""
        int sum_loop(int n) {
            int s = 0;
            for(int i=0; i<n; i++) s += i;
            return s;
        }
        int main() { return sum_loop(10); }
        """)
        
    # 3. Sort (Loop Depth = 2) - Bubble Sort
    with open("tests/sort.c", "w") as f:
        f.write("""
        void bubble_sort(int *arr, int n) {
            for (int i = 0; i < n-1; i++) {
                for (int j = 0; j < n-i-1; j++) {
                    if (arr[j] > arr[j+1]) {
                        int temp = arr[j];
                        arr[j] = arr[j+1];
                        arr[j+1] = temp;
                    }
                }
            }
        }
        int main() { int a[5]={5,4,3,2,1}; bubble_sort(a, 5); return 0; }
        """)
        
    # 4. String (Loop Depth = 1)
    with open("tests/string.c", "w") as f:
        f.write("""
        int strlen_simple(const char *s) {
            int len = 0;
            while (*s++) len++;
            return len;
        }
        int main() { return strlen_simple("test"); }
        """)
        
    # 5. Math (Misc)
    with open("tests/math.c", "w") as f:
        f.write("""
        int square(int x) { return x*x; }
        int cube(int x) { return x*x*x; }
        int compute(int x) { return square(x) + cube(x); }
        int main() { return compute(5); }
        """)

    # 3. Large Function (Should NOT Inline usually)
    with open("tests/large.c", "w") as f:
        # Use simple python loop to generate C
        lines = []
        lines.append("int big_func(int n) {")
        lines.append("    int sum = 0;")
        for i in range(500):
            lines.append(f"    sum += {i};")
        lines.append("    return sum + n;")
        lines.append("}")
        lines.append("int main() { return big_func(42); }")
        f.write("\n".join(lines))
            
    generate_dataset("tests", "inlining_dataset.csv")
