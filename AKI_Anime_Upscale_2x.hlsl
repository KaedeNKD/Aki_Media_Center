//!MAGPIE EFFECT
//!VERSION 4
//!SORT_NAME AKI Anime 2x

//!PARAMETER
//!LABEL Line Crispness
//!DEFAULT 0.55
//!MIN 0.0
//!MAX 1.0
//!STEP 0.05
float lineCrispness;

//!TEXTURE
Texture2D INPUT;

//!TEXTURE
//!WIDTH INPUT_WIDTH * 2
//!HEIGHT INPUT_HEIGHT * 2
//!FORMAT R16G16B16A16_FLOAT
Texture2D texUpscaled;

//!TEXTURE
//!WIDTH INPUT_WIDTH * 2
//!HEIGHT INPUT_HEIGHT * 2
Texture2D OUTPUT;

//!COMMON
float lanczos2Weight(float x) {
    float ax = abs(x);
    if (ax < 1e-5) return 1.0;
    if (ax >= 2.0) return 0.0;
    float px = MP_PI * ax;
    return (sin(px) / px) * (sin(px * 0.5) / (px * 0.5));
}

static const float kDither8x8[64] = {
     0.0, 32.0,  8.0, 40.0,  2.0, 34.0, 10.0, 42.0,
    48.0, 16.0, 56.0, 24.0, 50.0, 18.0, 58.0, 26.0,
    12.0, 44.0,  4.0, 36.0, 14.0, 46.0,  6.0, 38.0,
    60.0, 28.0, 52.0, 20.0, 62.0, 30.0, 54.0, 22.0,
     3.0, 35.0, 11.0, 43.0,  1.0, 33.0,  9.0, 41.0,
    51.0, 19.0, 59.0, 27.0, 49.0, 17.0, 57.0, 25.0,
    15.0, 47.0,  7.0, 39.0, 13.0, 45.0,  5.0, 37.0,
    63.0, 31.0, 55.0, 23.0, 61.0, 29.0, 53.0, 21.0
};

//!PASS 1
//!DESC 2x Anti-Ringing Lanczos2 Upscale to RGBA16F
//!IN INPUT
//!OUT texUpscaled
//!BLOCK_SIZE 8
//!NUM_THREADS 8, 8, 1

void Pass1(uint2 blockStart, uint3 threadId) {
    uint2 gxy = blockStart + threadId.xy;
    uint2 outSz = GetOutputSize();
    if (gxy.x >= outSz.x || gxy.y >= outSz.y) {
        return;
    }

    uint2 inSz = GetInputSize();
    int2 maxIn = int2(inSz) - int2(1, 1);

    float2 srcCoord = (float2(gxy) + 0.5) * (float2(inSz) / float2(outSz)) - 0.5;
    int2 base = int2(floor(srcCoord));
    float2 f = srcCoord - float2(base);

    float wx[4];
    float wy[4];
    [unroll]
    for (int k = 0; k < 4; ++k) {
        wx[k] = lanczos2Weight(float(k - 1) - f.x);
        wy[k] = lanczos2Weight(float(k - 1) - f.y);
    }

    float3 sum = float3(0.0, 0.0, 0.0);
    float wSum = 0.0;
    float3 min2x2 = float3(1e9, 1e9, 1e9);
    float3 max2x2 = float3(-1e9, -1e9, -1e9);

    [unroll]
    for (int j = 0; j < 4; ++j) {
        int sy = clamp(base.y + j - 1, 0, maxIn.y);
        [unroll]
        for (int i = 0; i < 4; ++i) {
            int sx = clamp(base.x + i - 1, 0, maxIn.x);
            float3 c = INPUT.Load(int3(sx, sy, 0)).rgb;
            float w = wx[i] * wy[j];
            sum += c * w;
            wSum += w;
            if ((i == 1 || i == 2) && (j == 1 || j == 2)) {
                min2x2 = min(min2x2, c);
                max2x2 = max(max2x2, c);
            }
        }
    }

    float3 lanczosRgb = sum / max(wSum, 1e-5);
    float3 clampedRgb = clamp(lanczosRgb, min2x2, max2x2);
    float3 finalRgb = saturate(lerp(lanczosRgb, clampedRgb, 0.78));
    texUpscaled[gxy] = float4(finalRgb, 1.0);
}

//!PASS 2
//!DESC Edge-Aware Anime Line Sharpen + Bayer8x8 Output
//!IN texUpscaled
//!OUT OUTPUT
//!BLOCK_SIZE 8
//!NUM_THREADS 8, 8, 1

void Pass2(uint2 blockStart, uint3 threadId) {
    uint2 gxy = blockStart + threadId.xy;
    uint2 sz = GetOutputSize();
    if (gxy.x >= sz.x || gxy.y >= sz.y) {
        return;
    }

    int2 p = int2(gxy);
    int2 maxP = int2(sz) - int2(1, 1);

    float3 c00 = texUpscaled.Load(int3(clamp(p + int2(-1, -1), int2(0, 0), maxP), 0)).rgb;
    float3 c10 = texUpscaled.Load(int3(clamp(p + int2( 0, -1), int2(0, 0), maxP), 0)).rgb;
    float3 c20 = texUpscaled.Load(int3(clamp(p + int2( 1, -1), int2(0, 0), maxP), 0)).rgb;
    float3 c01 = texUpscaled.Load(int3(clamp(p + int2(-1,  0), int2(0, 0), maxP), 0)).rgb;
    float3 c11 = texUpscaled.Load(int3(p, 0)).rgb;
    float3 c21 = texUpscaled.Load(int3(clamp(p + int2( 1,  0), int2(0, 0), maxP), 0)).rgb;
    float3 c02 = texUpscaled.Load(int3(clamp(p + int2(-1,  1), int2(0, 0), maxP), 0)).rgb;
    float3 c12 = texUpscaled.Load(int3(clamp(p + int2( 0,  1), int2(0, 0), maxP), 0)).rgb;
    float3 c22 = texUpscaled.Load(int3(clamp(p + int2( 1,  1), int2(0, 0), maxP), 0)).rgb;

    float3 mn = min(min(min(c01, c11), min(c21, c10)), c12);
    float3 mx = max(max(max(c01, c11), max(c21, c10)), c12);

    float3 lumaW = float3(0.2126, 0.7152, 0.0722);
    float gx = dot(-c00 - 2.0 * c01 - c02 + c20 + 2.0 * c21 + c22, lumaW);
    float gy = dot(-c00 - 2.0 * c10 - c20 + c02 + 2.0 * c12 + c22, lumaW);
    float edgeMag = saturate(sqrt(gx * gx + gy * gy) * 1.6);

    float3 blurCross = 0.25 * (c10 + c01 + c21 + c12);
    float3 detail = c11 - blurCross;
    float3 sharpened = clamp(c11 + detail * (0.45 + 0.85 * saturate(lineCrispness)) * edgeMag, mn, mx);

    int bx = int(gxy.x) & 7;
    int by = int(gxy.y) & 7;
    float dither = (kDither8x8[(by << 3) | bx] - 31.5) / (64.0 * 255.0);

    OUTPUT[gxy] = float4(saturate(sharpened + dither), 1.0);
}