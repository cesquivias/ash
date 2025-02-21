#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char *trim(char *str, int len)
    ;
/*
{
    int i = 0;
    for (i=0; i<len; i++) {
        if (str[i] == ' ') {
            continue;
        } else {
            break;
        }
    }
    return str + i;
}
*/

char spaces[] = "   foobar";

int main(int argc, char **argv) {
    printf("position: %x\n", spaces);
    char *start = trim(spaces, 8);
    printf("start: %x\n", start);
    printf("str: %s\n", start);

    return 0;
}
