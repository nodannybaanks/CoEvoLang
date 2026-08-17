#include <stdio.h>
#include <string.h>

static void response(const char *body) {
    printf("{\"ok\":true,\"engine\":\"c\",\"value\":\"%s\"}\n", body);
}

int main(void) {
    char input[4096];
    if (!fgets(input, sizeof(input), stdin)) {
        puts("{\"ok\":false,\"engine\":\"c\",\"error\":\"empty_input\"}");
        return 0;
    }
    if (strstr(input, "\"op\":\"error\"")) {
        puts("{\"ok\":false,\"engine\":\"c\",\"error\":\"requested_error\"}");
        return 0;
    }
    const char *value = strstr(input, "\"value\":\"");
    if (!value || !strstr(input, "\"op\":\"echo\"")) {
        puts("{\"ok\":false,\"engine\":\"c\",\"error\":\"unsupported_operation\"}");
        return 0;
    }
    value += 9;
    char output[1024];
    size_t length = strcspn(value, "\"");
    if (length >= sizeof(output)) length = sizeof(output) - 1;
    memcpy(output, value, length);
    output[length] = '\0';
    response(output);
    return 0;
}
