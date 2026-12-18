#include <MiniFB.h>
#include <vector>
#include <cstdint>

int main() {
    //awudauwbfwiabf
    const int W = 800, H = 600;
    std::vector<uint32_t> fb(W * H);
    mfb_window* win = mfb_open_ex("Renderer", W, H, 0);
    if (!win) return 1;

    int t = 0;
    do {
        for (int y = 0; y < H; ++y)
            for (int x = 0; x < W; ++x)
                fb[y * W + x] = MFB_RGB(x ^ y, (x + t) & 255, y & 255);
        ++t;
    } while (mfb_update_ex(win, fb.data(), W, H) >= 0 && mfb_wait_sync(win));
}