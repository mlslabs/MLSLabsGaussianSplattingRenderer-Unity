Shader "Hidden/MLSLabs/EmptyCameraLogo"
{
 SubShader { Pass {
 Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
 Cull Off ZTest Always ZWrite Off
 HLSLPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #pragma target 3.5
 #include "UnityCG.cginc"
 sampler2D _MainTex;
 float4 _LogoScale;
 float _LogoFlipY;
 struct V {float4 pos:SV_POSITION; float2 uv:TEXCOORD0;};
 V vert(uint id:SV_VertexID) {
   uint i = id == 3 ? 2 : id == 4 ? 1 : id == 5 ? 3 : id;
   V o;
   o.uv = float2(i & 1, i >> 1);
   o.pos = float4((o.uv * 2 - 1) * _LogoScale.xy, 0, 1);
   o.uv.y = lerp(o.uv.y, 1 - o.uv.y, _LogoFlipY);
   return o;
 }
 float4 frag(V i):SV_Target {return tex2D(_MainTex,i.uv);}
 ENDHLSL
 } }
}
