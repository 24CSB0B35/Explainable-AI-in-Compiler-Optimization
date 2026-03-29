
        int func_b(int n);
        int func_a(int n) { if (n==0) return 0; return func_b(n-1); }
        int func_b(int n) { if (n==0) return 0; return func_a(n-1); }
        int main() { return func_a(5); }
        