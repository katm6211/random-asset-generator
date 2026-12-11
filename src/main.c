#include <stdio.h>
#include <stdint.h>
#include <string.h>

typedef struct asset {
    uint32_t id;
} asset;

static void get_random_asset(asset *pAsset) {
    pAsset->id = 7;
    return;
}

int main(void) {
    asset a;
    memset(&a, 0, sizeof(a)); // initialize asset structure
    a.id = 1;

    printf("[%u] prepared a bucket for new asset\n", a.id);
    get_random_asset(&a);
    printf("[%u] got new asset\n", a.id);

    return 0;
}