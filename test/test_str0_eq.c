#include <stdio.h>

char *str1 = "Foo";
char *str2 = "Bar";
char *str3 = "lucy";

int str0_eq(char *, char *);

int main() {
    printf("%s == %s? %d\n", str1, str2, str0_eq(str1, str2));
    printf("%s == %s? %d\n", str1, str1, str0_eq(str1, str1));
    printf("%s == %s? %d\n", str1, str3, str0_eq(str1, str3));
    return 0;
}
