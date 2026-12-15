#include <usdex/core/Core.h>
#include <usdex/rtx/MaterialAlgo.h>
#include <cstring>

int main()
{
    return std::strcmp(usdex::core::version(), USDEX_EXPECTED_VERSION);
}
