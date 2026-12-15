#include <stdio.h>
#include <string.h>
#include <unistd.h>

int main(int argc, char *argv[])
{
    char little_array[512];

    if (argc > 1)
    {
        printf(argv[1]);
        fflush(stdout);
    }

    read(STDIN_FILENO, little_array, 1024);

    return 0;
}