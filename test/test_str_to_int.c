#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int str_to_int(char *addr, int len);

int main(int argc, char **argv) {
    for (int i=1; i<argc; i++) {
        int num = str_to_int(argv[i], strlen(argv[i]));
        printf("%s == %d?\n", argv[i], num);
    }

    return 0;
}
