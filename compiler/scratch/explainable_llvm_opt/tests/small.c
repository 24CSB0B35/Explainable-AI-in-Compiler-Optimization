
        static int helper(int a, int b) { return a + b; }
        int main() {
            int x = 0;
            for(int i=0; i<100; i++) x += helper(i, i+1);
            return x;
        }
        