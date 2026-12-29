#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <string.h>
#include <fcntl.h>
#include <unistd.h>
/* Count the lines and bytes of a file using only the read() system call.
Returns the number of read() calls made (including the last call, which
returns 0), or -1 if the file cannot be opened. */
long count_file(const char *path, long *lines, long *bytes)
{
 char buf[4096];
 int fd = open(path, O_RDONLY);
 if (fd < 0) return -1;
 long calls = 0;
 ssize_t n;
 *lines = 0;
 *bytes = 0;
 while (1) {
     n = read(fd, buf, sizeof buf);
     calls++;
     if (n <= 0) break;
     *bytes += n;
     for (ssize_t i = 0; i < n; i++)
         if (buf[i] == '\n') (*lines)++;
 }
 close(fd);
 return calls;
}
int main(int argc, char **argv) {
    if (argc != 2) return 1;
    long lines, bytes;
    long calls = count_file(argv[1], &lines, &bytes);
    if (calls < 0) return 1;
    printf("%ld bytes, %ld reads\n", bytes, calls);
    return 0;
}
