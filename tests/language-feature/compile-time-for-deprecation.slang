//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK_LEGACY): -std 2018
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK_DEPRECATED): -std 2025
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK_DEPRECATED): -std 2026
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK_REMOVED): -std 202c

// Slang 2018: compile-time `$for` is accepted without any diagnostics.
// Slang 2025-2026: compile-time `$for` is deprecated in favor of `[ForceUnroll]`.
// Slang 202c: compile-time `$for` has been removed; use `[ForceUnroll]` instead.

RWStructuredBuffer<float4> outputBuffer;

float4 accumulate()
{
    float4 result = 0;
    $for(i in Range(0, 4))
    //CHECK_DEPRECATED: compile-time '$for' is deprecated
    //CHECK_DEPRECATED: use '[ForceUnroll]' on a regular 'for' loop instead
    //CHECK_REMOVED: compile-time '$for' has been removed in Slang 202c
    //CHECK_REMOVED: use '[ForceUnroll]' on a regular 'for' loop instead
    {
        result += float4(i);
    }
    return result;
}

[shader("compute")]
void computeMain(uint3 tid : SV_DispatchThreadID)
{
    outputBuffer[0] = accumulate();
}
