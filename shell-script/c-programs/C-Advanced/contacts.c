#include <stdio.h>
#include <string.h>

struct Person {
    char name[50];
    int age;
};

int main() {
    struct Person p;
    printf("Enter name: ");
    scanf("%49s", p.name);
    printf("Enter age: ");
    scanf("%d", &p.age);

    FILE *file = fopen("contacts.txt", "a");
    if (!file) {
        perror("fopen failed");
        return 1;
    }
    fprintf(file, "%s %d\n", p.name, p.age);
    fclose(file);

    printf("Contact saved: %s, %d\n", p.name, p.age);
    return 0;
}
