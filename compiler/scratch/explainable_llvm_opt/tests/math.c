
        int square(int x) { return x*x; }
        int cube(int x) { return x*x*x; }
        int compute(int x) { return square(x) + cube(x); }
        int main() { return compute(5); }
        