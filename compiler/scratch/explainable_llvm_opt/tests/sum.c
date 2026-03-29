
        int sum_loop(int n) {
            int s = 0;
            for(int i=0; i<n; i++) s += i;
            return s;
        }
        int main() { return sum_loop(10); }
        