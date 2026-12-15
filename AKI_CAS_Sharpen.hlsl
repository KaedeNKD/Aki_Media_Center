//!MAGPIE EFFECT
//!VERSION 4
//!SORT_NAME CAS Sharpen

//!PARAMETER
//!LABEL Sharpness
//!DEFAULT 0.65
//!MIN 0.0
//!MAX 1.0
//!STEP 0.05
float sharpness;

//!TEXTURE
Texture2D INPUT;

//!TEXTURE
Texture2D OUTPUT;

//!PASS 1
//!DESC FidelityFX CAS Contrast Adaptive Sharpening
//!IN INPUT
//!OUT OUTPUT
//!BLOCK_SIZE 8
//!NUM_THREADS 8, 8, 1

void Pass1(uint2 blockStart, uint3 threadId) {
    uint2 gxy = blockStart + threadId.xy;
    uint2 sz = GetOutputSize();
    if (gxy.x >= sz.x || gxy.y >= sz.y) {
        return;
    }

    int2 p = int2(gxy);
    int2 maxP = int2(sz) - int2(1, 1);

    float3 a = INPUT.Load(int3(clamp(p + int2(-1, -1), int2(0, 0), maxP), 0)).rgb;
    float3 b = INPUT.Load(int3(clamp(p + int2( 0, -1), int2(0, 0), maxP), 0)).rgb;
    float3 c = INPUT.Load(int3(clamp(p + int2( 1, -1), int2(0, 0), maxP), 0)).rgb;
    float3 d = INPUT.Load(int3(clamp(p + int2(-1,  0), int2(0, 0), maxP), 0)).rgb;
    float3 e = INPUT.Load(int3(p, 0)).rgb;
    float3 f = INPUT.Load(int3(clamp(p + int2( 1,  0), int2(0, 0), maxP), 0)).rgb;
    float3 g = INPUT.Load(int3(clamp(p + int2(-1,  1), int2(0, 0), maxP), 0)).rgb;
    float3 h = INPUT.Load(int3(clamp(p + int2( 0,  1), int2(0, 0), maxP), 0)).rgb;
    float3 i = INPUT.Load(int3(clamp(p + int2( 1,  1), int2(0, 0), maxP), 0)).rgb;

    float3 mn = min(min(min(d, e), min(f, b)), h);
    float3 mn2 = min(mn, min(min(a, c), min(g, i)));
    mn += mn2;

    float3 mx = max(max(max(d, e), max(f, b)), h);
    float3 mx2 = max(mx, max(max(a, c), max(g, i)));
    mx += mx2;

    float3 rcpM = rcp(max(mx, 1e-5));
    float3 amp = saturate(min(mn, 2.0 - mx) * rcpM);
    amp = sqrt(amp);

    float peak = -rcp(lerp(8.0, 5.0, saturate(sharpness)));
    float3 w = amp * peak;
    float3 rcpW = rcp(1.0 + 4.0 * w);

    float3 outColor = saturate((b * w + d * w + f * w + h * w + e) * rcpW);
    OUTPUT[gxy] = float4(outColor, 1.0);
}