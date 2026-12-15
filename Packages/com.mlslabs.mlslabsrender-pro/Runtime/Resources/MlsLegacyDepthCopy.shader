Shader "Hidden/MLSLabs/LegacyDepthCopy"
{
    SubShader
    {
        Pass
        {
            ZTest Always ZWrite On Cull Off ColorMask 0
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex Vert
            #pragma fragment Frag

            Texture2D<float> _CameraDepthTexture;

            float4 Vert(uint id : SV_VertexID) : SV_POSITION
            {
                return float4(id == 1 ? 3.0 : -1.0, id == 2 ? 3.0 : -1.0, 0.0, 1.0);
            }

            float Frag(float4 pixel : SV_POSITION) : SV_Depth
            {
                return _CameraDepthTexture.Load(int3(pixel.xy, 0));
            }
            ENDHLSL
        }
    }
}
