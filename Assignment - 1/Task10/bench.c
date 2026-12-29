#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <spawn.h>
#include <pthread.h>
#include <sys/wait.h>
extern char **environ;

static int ordinary(void) { return 1; }
static void *empty_job(void *arg) { return arg; }

int main(int argc, char **argv) {
    if (argc != 2) return 1;
    const char *mode = argv[1];
    volatile long long sum = 0;
    if (!strcmp(mode, "pid") || !strcmp(mode, "ordinary")) {
        int use_pid = !strcmp(mode, "pid");
        for (int i = 0; i < 1000000; i++)
            sum += use_pid ? getpid() : ordinary();
        return sum == 0;
    }
    for (int i = 0; i < 1000; i++) {
        pid_t pid;
        int status;
        if (!strcmp(mode, "thread")) {
            pthread_t t;
            if (pthread_create(&t, NULL, empty_job, NULL)) return 1;
            if (pthread_join(t, NULL)) return 1;
            continue;
        }
        if (!strcmp(mode, "spawn")) {
            char *args[] = {"true", NULL};
            if (posix_spawn(&pid, "/bin/true", NULL, NULL, args, environ))
                return 1;
        } else {
            int run = !strcmp(mode, "exec");
            if (!run && strcmp(mode, "fork")) return 1;
            pid = fork();
            if (pid < 0) return 1;
            if (pid == 0) {
                if (run) execl("/bin/true", "true", (char *)NULL);
                _exit(run ? 127 : 0);
            }
        }
        if (waitpid(pid, &status, 0) < 0 || !WIFEXITED(status)
            || WEXITSTATUS(status) != 0) return 1;
    }
    return 0;
}
