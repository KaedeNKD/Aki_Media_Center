//!MAGPIE EFFECT
//!VERSION 4
//!SORT_NAME AKI Anime 2x

//!PARAMETER
//!LABEL Anisotropy Strength
//!DEFAULT 0.78
//!MIN 0.0
//!MAX 1.0
//!STEP 0.05
float anisotropy;

//!PARAMETER
//!LABEL Line Thinning
//!DEFAULT 0.45
//!MIN 0.0
//!MAX 1.0
//!STEP 0.05
float lineThinning;

//!PARAMETER
//!LABEL Line Crispness
//!DEFAULT 0.40
//!MIN 0.0
//!MAX 1.0
//!STEP 0.05
float lineCrispness;

//!PARAMETER
//!LABEL Flat Deband
//!DEFAULT 0.45
//!MIN 0.0
//!MAX 1.0
//!STEP 0.05
float debandStrength;

//!TEXTURE
Texture2D INPUT;

//!TEXTURE
//!WIDTH INPUT_WIDTH
//!HEIGHT INPUT_HEIGHT
//!FORMAT R16G16B16A16_FLOAT
Texture2D texTensor;

//!TEXTURE
//!WIDTH OUTPUT_WIDTH
//!HEIGHT OUTPUT_HEIGHT
//!FORMAT R16_FLOAT
Texture2D texLuma2x;

//!TEXTURE
//!WIDTH OUTPUT_WIDTH
//!HEIGHT OUTPUT_HEIGHT
//!FORMAT R16_FLOAT
Texture2D texThin2x;

//!TEXTURE
//!WIDTH INPUT_WIDTH * 2
//!HEIGHT INPUT_HEIGHT * 2
Texture2D OUTPUT;

//!SAMPLER
//!FILTER LINEAR
//!ADDRESS CLAMP
SamplerState samLinear;

//!COMMON
static const float3 kLuma709 = float3(0.2126, 0.7152, 0.0722);

float rgbToLuma(float3 rgb) {
    return dot(rgb, kLuma709);
}

float3 rgbToYCbCr709(float3 rgb) {
    float y  = dot(rgb, kLuma709);
    float cb = (rgb.b - y) * 0.53890925;
    float cr = (rgb.r - y) * 0.63500127;
    return float3(y, cb, cr);
}

float3 yCbCr709ToRgb(float3 ycc) {
    float r = ycc.x + 1.574800 * ycc.z;
    float g = ycc.x - 0.187324 * ycc.y - 0.468124 * ycc.z;
    float b = ycc.x + 1.855600 * ycc.y;
    return float3(r, g, b);
}

float lanczos2Radius(float r) {
    if (r < 1e-5) return 1.0;
    if (r >= 2.0) return 0.0;
    float px = MP_PI * r;
    return (sin(px) / px) * (sin(px * 0.5) / (px * 0.5));
}

float decodeNormalAndCoherence(float2 v2, out float2 normalDir) {
    float coh = saturate(length(v2));
    if (coh > 1e-4) {
        float2 cs2 = v2 / coh;
        float nx = sqrt(max(0.5 * (1.0 + cs2.x), 0.0));
        float ny = sqrt(max(0.5 * (1.0 - cs2.x), 0.0));
        if (cs2.y < 0.0) {
            ny = -ny;
        }
        normalDir = float2(nx, ny);
    } else {
        normalDir = float2(1.0, 0.0);
    }
    return coh;
}

//!PASS 1
//!DESC BT.709 Luma + Scharr Structure Tensor (LDS Accelerated)
//!IN INPUT
//!OUT texTensor
//!BLOCK_SIZE 8
//!NUM_THREADS 8, 8, 1

groupshared float sLuma[12][12];
groupshared float3 sJ[10][10];

void Pass1(uint2 blockStart, uint3 threadId) {
    uint2 inSz = GetInputSize();
    int2 maxIn = int2(inSz) - int2(1, 1);
    uint tid = threadId.y * 8u + threadId.x;

    for (uint idx = tid; idx < 144u; idx += 64u) {
        uint ly = idx / 12u;
        uint lx = idx - ly * 12u;
        int2 p = clamp(int2(blockStart) + int2(int(lx) - 2, int(ly) - 2), int2(0, 0), maxIn);
        sLuma[ly][lx] = rgbToLuma(INPUT.Load(int3(p, 0)).rgb);
    }
    GroupMemoryBarrierWithGroupSync();

    for (uint jIdx = tid; jIdx < 100u; jIdx += 64u) {
        uint jy = jIdx / 10u;
        uint jx = jIdx - jy * 10u;

        float a00 = sLuma[jy + 0u][jx + 0u];
        float a10 = sLuma[jy + 0u][jx + 1u];
        float a20 = sLuma[jy + 0u][jx + 2u];
        float a01 = sLuma[jy + 1u][jx + 0u];
        float a21 = sLuma[jy + 1u][jx + 2u];
        float a02 = sLuma[jy + 2u][jx + 0u];
        float a12 = sLuma[jy + 2u][jx + 1u];
        float a22 = sLuma[jy + 2u][jx + 2u];

        float gx = (3.0 * (a20 - a00) + 10.0 * (a21 - a01) + 3.0 * (a22 - a02)) * 0.03125;
        float gy = (3.0 * (a02 - a00) + 10.0 * (a12 - a10) + 3.0 * (a22 - a20)) * 0.03125;
        sJ[jy][jx] = float3(gx * gx, gy * gy, gx * gy);
    }
    GroupMemoryBarrierWithGroupSync();

    uint2 gxy = blockStart + threadId.xy;
    if (gxy.x >= inSz.x || gxy.y >= inSz.y) {
        return;
    }

    uint tx = threadId.x;
    uint ty = threadId.y;
    float3 J =
        (sJ[ty + 0u][tx + 0u] + sJ[ty + 0u][tx + 2u] + sJ[ty + 2u][tx + 0u] + sJ[ty + 2u][tx + 2u]) * 0.0625 +
        (sJ[ty + 0u][tx + 1u] + sJ[ty + 1u][tx + 0u] + sJ[ty + 1u][tx + 2u] + sJ[ty + 2u][tx + 1u]) * 0.125 +
         sJ[ty + 1u][tx + 1u] * 0.25;

    float tr = J.x + J.y;
    float diff = J.x - J.y;
    float twoJxy = 2.0 * J.z;
    float disc = sqrt(diff * diff + twoJxy * twoJxy);
    float coh = disc / (tr + 1e-5);
    float invDisc = 1.0 / max(disc, 1e-6);

    float2 v2 = float2(diff, twoJxy) * (invDisc * coh);
    float gradMag = sqrt(max(tr, 0.0));
    float yCenter = sLuma[ty + 2u][tx + 2u];

    texTensor[gxy] = float4(yCenter, v2.x, v2.y, gradMag);
}

//!PASS 2
//!DESC Structure-Tensor EWA Anisotropic 2x Luma Reconstruction + Flat Deband
//!IN texTensor
//!OUT texLuma2x
//!BLOCK_SIZE 8
//!NUM_THREADS 8, 8, 1

void Pass2(uint2 blockStart, uint3 threadId) {
    uint2 gxy = blockStart + threadId.xy;
    uint2 outSz = GetOutputSize();
    if (gxy.x >= outSz.x || gxy.y >= outSz.y) {
        return;
    }

    uint2 inSz = GetInputSize();
    int2 maxIn = int2(inSz) - int2(1, 1);
    float2 outPt = GetOutputPt();
    float2 inPt = GetInputPt();
    float2 uv = (float2(gxy) + 0.5) * outPt;

    float4 tInfo = texTensor.SampleLevel(samLinear, uv, 0);
    float2 normalDir;
    float coh = decodeNormalAndCoherence(tInfo.gb, normalDir);
    float2 tangentDir = float2(-normalDir.y, normalDir.x);
    float gradMag = tInfo.a;

    float effAniso = saturate(anisotropy) * coh * smoothstep(0.015, 0.085, gradMag);
    float invTangentScale = 1.0 / (1.0 + 0.65 * effAniso);
    float normalScale = 1.0 + 0.55 * effAniso;

    float2 srcCoord = uv * float2(inSz) - 0.5;
    int2 base = int2(floor(srcCoord));
    float2 f = srcCoord - float2(base);

    float ySum = 0.0;
    float wSum = 0.0;
    float min2x2 = 1e9;
    float max2x2 = -1e9;

    [unroll]
    for (int j = -1; j <= 2; ++j) {
        int sy = clamp(base.y + j, 0, maxIn.y);
        [unroll]
        for (int i = -1; i <= 2; ++i) {
            int sx = clamp(base.x + i, 0, maxIn.x);
            float yTap = texTensor.Load(int3(sx, sy, 0)).r;

            float2 d = float2(float(i), float(j)) - f;
            float u = dot(d, tangentDir) * invTangentScale;
            float v = dot(d, normalDir) * normalScale;
            float r = sqrt(u * u + v * v);

            float w = lanczos2Radius(r);
            ySum += yTap * w;
            wSum += w;

            if ((i == 0 || i == 1) && (j == 0 || j == 1)) {
                min2x2 = min(min2x2, yTap);
                max2x2 = max(max2x2, yTap);
            }
        }
    }

    float yEwa = ySum / max(wSum, 1e-5);
    float yClamped = clamp(yEwa, min2x2, max2x2);
    float arBlend = 0.60 + 0.35 * coh;
    float yFinal = lerp(yEwa, yClamped, arBlend);

    float flatMask = (1.0 - smoothstep(0.008, 0.032, gradMag)) * saturate(debandStrength);
    if (flatMask > 0.001) {
        float hash = frac(sin(dot(float2(gxy), float2(12.9898, 78.233))) * 43758.5453);
        float angle = hash * (2.0 * MP_PI);
        float2 d1 = float2(cos(angle), sin(angle)) * (2.25 * inPt);
        float2 d2 = float2(-d1.y, d1.x);

        float s0 = texTensor.SampleLevel(samLinear, uv + d1, 0).r;
        float s1 = texTensor.SampleLevel(samLinear, uv - d1, 0).r;
        float s2 = texTensor.SampleLevel(samLinear, uv + d2, 0).r;
        float s3 = texTensor.SampleLevel(samLinear, uv - d2, 0).r;
        float avgY = 0.25 * (s0 + s1 + s2 + s3);

        float diffY = abs(avgY - yFinal);
        float stepGuard = 1.0 - smoothstep(0.005, 0.018, diffY);
        yFinal = lerp(yFinal, avgY, flatMask * stepGuard);
    }

    texLuma2x[gxy] = saturate(yFinal);
}

//!PASS 3
//!DESC Normal-Direction Anisotropic Line Thinning + Corner-Protected Shock Sharpen
//!IN texLuma2x, texTensor
//!OUT texThin2x
//!BLOCK_SIZE 8
//!NUM_THREADS 8, 8, 1

void Pass3(uint2 blockStart, uint3 threadId) {
    uint2 gxy = blockStart + threadId.xy;
    uint2 outSz = GetOutputSize();
    if (gxy.x >= outSz.x || gxy.y >= outSz.y) {
        return;
    }

    float2 outPt = GetOutputPt();
    float2 uv = (float2(gxy) + 0.5) * outPt;
    float yC = texLuma2x.Load(int3(gxy, 0)).r;

    float4 tInfo = texTensor.SampleLevel(samLinear, uv, 0);
    float2 normalDir;
    float coh = decodeNormalAndCoherence(tInfo.gb, normalDir);
    float gradMag = tInfo.a;

    float lineGate = smoothstep(0.35, 0.80, coh) * smoothstep(0.025, 0.11, gradMag);
    if (lineGate < 1e-4) {
        texThin2x[gxy] = yC;
        return;
    }

    float2 stepN = normalDir * outPt * 0.85;
    float yP = texLuma2x.SampleLevel(samLinear, uv + stepN, 0).r;
    float yM = texLuma2x.SampleLevel(samLinear, uv - stepN, 0).r;

    float yMax = max(yC, max(yP, yM));
    float yMin = min(yC, min(yP, yM));
    float localSpan = yMax - yMin;

    float d2 = (yP + yM) - 2.0 * yC;
    float crispGain = saturate(lineCrispness) * 0.55 * lineGate;
    float yShock = yC;
    if (d2 < 0.0) {
        float t = saturate((-d2) / max(localSpan, 1e-4));
        yShock = lerp(yC, yMax, t * crispGain);
    } else {
        float t = saturate(d2 / max(localSpan, 1e-4));
        yShock = lerp(yC, yMin, t * crispGain);
    }

    float darkCoreProtect = smoothstep(0.015, 0.12, yC - yMin);
    float thinBias = saturate(lineThinning) * 0.50 * lineGate * darkCoreProtect;
    float shoulderWeight = smoothstep(0.0, 0.55, (yMax - yShock) / max(localSpan, 1e-4));
    float yFinal = lerp(yShock, yMax, thinBias * shoulderWeight);

    texThin2x[gxy] = saturate(clamp(yFinal, yMin, yMax));
}

//!PASS 4
//!DESC Luma-Guided Joint Bilateral Chroma Upscaling + Pure RGBA16F Output
//!IN INPUT, texThin2x
//!OUT OUTPUT
//!BLOCK_SIZE 8
//!NUM_THREADS 8, 8, 1

void Pass4(uint2 blockStart, uint3 threadId) {
    uint2 gxy = blockStart + threadId.xy;
    uint2 outSz = GetOutputSize();
    if (gxy.x >= outSz.x || gxy.y >= outSz.y) {
        return;
    }

    uint2 inSz = GetInputSize();
    int2 maxIn = int2(inSz) - int2(1, 1);
    float2 outPt = GetOutputPt();
    float2 uv = (float2(gxy) + 0.5) * outPt;

    float yHi = texThin2x.Load(int3(gxy, 0)).r;

    float2 srcCoord = uv * float2(inSz) - 0.5;
    int2 base = int2(floor(srcCoord));
    float2 f = srcCoord - float2(base);

    float2 cbcrSum = float2(0.0, 0.0);
    float wSum = 0.0;
    float2 cbcrFallback = float2(0.0, 0.0);
    float wSpatialSum = 0.0;

    [unroll]
    for (int j = -1; j <= 2; ++j) {
        int sy = clamp(base.y + j, 0, maxIn.y);
        [unroll]
        for (int i = -1; i <= 2; ++i) {
            int sx = clamp(base.x + i, 0, maxIn.x);
            float3 yccIn = rgbToYCbCr709(INPUT.Load(int3(sx, sy, 0)).rgb);

            float2 d = float2(float(i), float(j)) - f;
            float wSpatial = exp(-dot(d, d) * 0.85);
            float dy = yccIn.x - yHi;
            float wRange = exp(-(dy * dy) * 85.0);
            float w = wSpatial * wRange;

            cbcrSum += yccIn.yz * w;
            wSum += w;
            cbcrFallback += yccIn.yz * wSpatial;
            wSpatialSum += wSpatial;
        }
    }

    float2 cbcr = (wSum > 1e-4)
                      ? (cbcrSum / wSum)
                      : (cbcrFallback / max(wSpatialSum, 1e-5));

    float3 rgbOut = yCbCr709ToRgb(float3(yHi, cbcr.x, cbcr.y));
    OUTPUT[gxy] = float4(saturate(rgbOut), 1.0);
}
