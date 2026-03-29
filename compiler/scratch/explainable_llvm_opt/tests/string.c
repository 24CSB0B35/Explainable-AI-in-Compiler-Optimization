
        int strlen_simple(const char *s) {
            int len = 0;
            while (*s++) len++;
            return len;
        }
        int main() { return strlen_simple("test"); }
        