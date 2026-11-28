Shader "Custom/HeatVision"
{   
    Properties
    {
        _R ("Vermelho", Range(0, 1)) = 0
        _G ("Verde", Range(0, 1)) = 0
        _B ("Azul", Range(0, 1)) = 0
        _Slider ("Slider", Range(0, 1)) = 0
        _UvX ("Mover Uv em X", Range(0, 1)) = 0
        _UvY ("Mover Uv em Y", Range(0, 1)) = 0
        _MainTex ("Main textura", 2D) = "white" {}
        _EnemyView ("Inimigos", 2D) = "white" {}
        _ScreenTex ("Textura de Tela", 2D) = "white" {}

        [Toggle] _View ("Visualizar Inimigos", Float) = 0
    }
    SubShader
    {
        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.core/Runtime/Utilities/Blit.hlsl"
        ENDHLSL

        Tags { "RenderType"="Transparent" "Queue" = "Transparent" }
        LOD 100
        ZWrite Off Cull Off
        Pass
        {
            Name "HeatVision"

            Blend SrcAlpha OneMinusSrcAlpha
            BlendOp Add

            HLSLPROGRAM
            
            #pragma vertex Vert
            #pragma fragment Frag

            TEXTURE2D(_MainTex);
            SAMPLER(sampler_MainTex);

            TEXTURE2D(_EnemyView);
            SAMPLER(sampler_EnemyView);

            TEXTURE2D(_ScreenTex);
            SAMPLER(sampler_ScreenTex);

            float _R, _G, _B, _Slider, _UvX, _UvY, _View;

            float4 Frag (Varyings input) : SV_Target
            {
                float4 color = SAMPLE_TEXTURE2D(_BlitTexture, sampler_LinearClamp, input.texcoord).rgba;

                float4 eneColor = SAMPLE_TEXTURE2D(_EnemyView, sampler_EnemyView, input.texcoord).rgba;

                float4 circular = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, input.texcoord).rgba;

                float4 screen = SAMPLE_TEXTURE2D(_ScreenTex, sampler_ScreenTex, input.texcoord).rgba;

                float4 col = float4(_R, _G, _B, (1-circular.a));

                if(_View)
                {
                    return col + color + (eneColor * circular);
                }
                else
                {
                    return color;
                }
            }
            
            ENDHLSL
        }
    }
}
