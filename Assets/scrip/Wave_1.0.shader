// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "cokey/Wave"
{
	Properties
	{
		[Enum(Alpha,10,Add,1)]_Float8("混合模式", Float) = 1
		_Float15("软粒子强度", Float) = 0
		_MainTextures("▬▬▬▬▬▬▬ 表面贴图 ▬▬▬▬▬▬▬▬▬", 2D) = "white" {}
		[HDR]_FreiColor1("表面色", Color) = (1,1,1,1)
		[Toggle]_ToggleSwitch0("自身通道", Float) = 1
		[Toggle]_Float2("表面-一次性UV开关", Float) = 0
		_ggqd("高光强度(1)", Float) = 1
		_ggfw("高光范围(1)", Float) = 2
		_ggqd1("渐变强度(1)", Float) = 1
		_ggfw1("渐变范围（不给负数）（1）", Float) = 2
		_Float0("U平移", Float) = 0
		_Float1("V平移", Float) = 0
		[Toggle]_ToggleSwitch5("U贴图重铺关闭", Float) = 0
		[Toggle]_ToggleSwitch6("V贴图重铺关闭", Float) = 0
		_Float27("旋转角度", Float) = 0
		_TextureMask("▬▬▬▬▬暗部质感贴图 ▬▬▬▬▬▬▬▬▬", 2D) = "white" {}
		[Toggle(_KEYWORD0_ON)] _Keyword0("质感贴图开关", Float) = 0
		[Toggle]_ToggleSwitch10("扭曲影响遮罩贴图", Float) = 0
		_Float6311("透明强度（1）", Float) = 1
		_ggfw231("暗部渐变范围（1）", Float) = 1
		_Float6f1("质感饱和度", Float) = 0
		_Float3("U平移-遮罩", Float) = 0
		_Float5("V平移-遮罩", Float) = 0
		_TextureDistor("▬▬▬▬▬▬▬ UV扭曲 ▬▬▬▬▬▬▬▬▬", 2D) = "black" {}
		_Float13("uv扭曲强度", Float) = 0
		_Float11("U平移-扭曲uv", Float) = 0
		_Float12("V平移-扭曲uv", Float) = 0
		[Toggle]_ToggleSwitch11("扭曲影响溶解贴图", Float) = 0
		[Toggle]_ToggleSwitch8ff("CustomY控制扭曲强度(跟模型变形共用)", Float) = 0
		_TextureMask2("▬▬▬▬▬▬▬ 遮罩贴图2 ▬▬▬▬▬▬▬▬▬", 2D) = "white" {}
		_Float162("U平移-遮罩2", Float) = 0
		_Float142("V平移-遮罩2", Float) = 0
		_TextureMask33("▬▬▬▬▬▬▬ 遮罩贴图3 ▬▬▬▬▬▬▬▬▬", 2D) = "white" {}
		_TextureSample0("▬▬▬▬▬▬▬  叠色贴图 ▬▬▬▬▬▬▬▬▬", 2D) = "white" {}
		_DissTextuers("▬▬▬▬▬▬▬ 溶解贴图 ▬▬▬▬▬▬▬▬▬", 2D) = "white" {}
		[Toggle]_ToggleSwitch7("溶解开关", Float) = 1
		_Float10("溶解软边", Range( 0 , 2)) = 0
		_Float7("U平移-溶解", Float) = 0
		_Float9("V平移-溶解", Float) = 0
		[Toggle]_dissPoweror("用下面的数值控制溶解", Float) = 0
		_Float30("溶解值", Float) = 0
		[Enum(UnityEngine.Rendering.CullMode)]_Float4("单双正反面", Float) = 0
		[HideInInspector] _tex4coord4( "", 2D ) = "white" {}
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Transparent+0" "IgnoreProjector" = "True" "IsEmissive" = "true"  }
		Cull [_Float4]
		ZWrite Off
		Blend SrcAlpha [_Float8]
		
		CGPROGRAM
		#include "UnityPBSLighting.cginc"
		#include "UnityShaderVariables.cginc"
		#include "UnityCG.cginc"
		#pragma target 3.0
		#pragma shader_feature_local _KEYWORD0_ON
		#pragma surface surf StandardCustomLighting keepalpha noshadow nofog 
		#undef TRANSFORM_TEX
		#define TRANSFORM_TEX(tex,name) float4(tex.xy * name##_ST.xy + name##_ST.zw, tex.z, tex.w)
		struct Input
		{
			float2 uv_texcoord;
			float4 uv4_tex4coord4;
			float4 vertexColor : COLOR;
			float4 screenPos;
		};

		struct SurfaceOutputCustomLightingCustom
		{
			half3 Albedo;
			half3 Normal;
			half3 Emission;
			half Metallic;
			half Smoothness;
			half Occlusion;
			half Alpha;
			Input SurfInput;
			UnityGIInput GIData;
		};

		uniform float _Float4;
		uniform float _Float8;
		uniform sampler2D _TextureSample0;
		uniform float4 _TextureSample0_ST;
		uniform sampler2D _MainTextures;
		uniform float _ToggleSwitch5;
		uniform float _Float0;
		uniform float _Float1;
		uniform float4 _MainTextures_ST;
		uniform float _Float2;
		uniform float _ToggleSwitch6;
		uniform sampler2D _TextureDistor;
		uniform float _Float11;
		uniform float _Float12;
		uniform float4 _TextureDistor_ST;
		uniform float _ToggleSwitch8ff;
		uniform float _Float13;
		uniform float _Float27;
		uniform float _ggfw;
		uniform float _ggqd;
		uniform float _ggfw1;
		uniform float _ggqd1;
		uniform float4 _FreiColor1;
		uniform sampler2D _TextureMask;
		uniform float _ToggleSwitch10;
		uniform float _Float3;
		uniform float _Float5;
		uniform float4 _TextureMask_ST;
		uniform float _Float6f1;
		uniform float _ToggleSwitch0;
		uniform float _ggfw231;
		uniform float _Float6311;
		uniform float _ToggleSwitch7;
		uniform float _dissPoweror;
		uniform float _Float30;
		uniform float _Float10;
		uniform sampler2D _DissTextuers;
		uniform float _ToggleSwitch11;
		uniform float _Float7;
		uniform float _Float9;
		uniform float4 _DissTextuers_ST;
		UNITY_DECLARE_DEPTH_TEXTURE( _CameraDepthTexture );
		uniform float4 _CameraDepthTexture_TexelSize;
		uniform float _Float15;
		uniform sampler2D _TextureMask2;
		uniform float _Float162;
		uniform float _Float142;
		uniform sampler2D _TextureMask33;
		uniform float4 _TextureMask33_ST;

		inline half4 LightingStandardCustomLighting( inout SurfaceOutputCustomLightingCustom s, half3 viewDir, UnityGI gi )
		{
			UnityGIInput data = s.GIData;
			Input i = s.SurfInput;
			half4 c = 0;
			float2 appendResult9_g28 = (float2(_Float0 , _Float1));
			float2 uv0_MainTextures = i.uv_texcoord * _MainTextures_ST.xy + _MainTextures_ST.zw;
			float2 temp_output_11_0_g28 = uv0_MainTextures;
			float2 panner2_g28 = ( 1.0 * _Time.y * appendResult9_g28 + temp_output_11_0_g28);
			float2 appendResult17_g28 = (float2(i.uv4_tex4coord4.z , i.uv4_tex4coord4.w));
			float2 lerpResult30_g28 = lerp( panner2_g28 , ( temp_output_11_0_g28 + appendResult17_g28 ) , _Float2);
			float2 temp_output_27_0 = lerpResult30_g28;
			float temp_output_169_0 = (temp_output_27_0).x;
			float clampResult167 = clamp( temp_output_169_0 , 0.0 , 1.0 );
			float temp_output_170_0 = (temp_output_27_0).y;
			float clampResult171 = clamp( temp_output_170_0 , 0.0 , 1.0 );
			float2 appendResult172 = (float2((( _ToggleSwitch5 )?( clampResult167 ):( temp_output_169_0 )) , (( _ToggleSwitch6 )?( clampResult171 ):( temp_output_170_0 ))));
			float2 appendResult9_g27 = (float2(_Float11 , _Float12));
			float2 uv0_TextureDistor = i.uv_texcoord * _TextureDistor_ST.xy + _TextureDistor_ST.zw;
			float2 panner2_g27 = ( 1.0 * _Time.y * appendResult9_g27 + uv0_TextureDistor);
			float4 tex2DNode76 = tex2D( _TextureDistor, panner2_g27 );
			float2 appendResult178 = (float2(tex2DNode76.r , tex2DNode76.g));
			float2 UVNiuQu194 = ( appendResult178 * (( _ToggleSwitch8ff )?( i.uv4_tex4coord4.y ):( _Float13 )) );
			float cos149 = cos( ( ( _Float27 * UNITY_PI ) / 180.0 ) );
			float sin149 = sin( ( ( _Float27 * UNITY_PI ) / 180.0 ) );
			float2 rotator149 = mul( ( appendResult172 + UVNiuQu194 ) - float2( 0.5,0.5 ) , float2x2( cos149 , -sin149 , sin149 , cos149 )) + float2( 0.5,0.5 );
			float2 MainTexturesUV69 = rotator149;
			float4 tex2DNode2 = tex2D( _MainTextures, MainTexturesUV69 );
			float2 appendResult9_g37 = (float2(_Float7 , _Float9));
			float2 uv0_DissTextuers = i.uv_texcoord * _DissTextuers_ST.xy + _DissTextuers_ST.zw;
			float2 panner2_g37 = ( 1.0 * _Time.y * appendResult9_g37 + uv0_DissTextuers);
			float smoothstepResult62 = smoothstep( (( _dissPoweror )?( _Float30 ):( ( 1.0 - i.uv4_tex4coord4.x ) )) , ( (( _dissPoweror )?( _Float30 ):( ( 1.0 - i.uv4_tex4coord4.x ) )) + _Float10 ) , tex2D( _DissTextuers, (( _ToggleSwitch11 )?( ( float2( 0,0 ) + UVNiuQu194 ) ):( panner2_g37 )) ).r);
			float4 ase_screenPos = float4( i.screenPos.xyz , i.screenPos.w + 0.00000000001 );
			float4 ase_screenPosNorm = ase_screenPos / ase_screenPos.w;
			ase_screenPosNorm.z = ( UNITY_NEAR_CLIP_VALUE >= 0 ) ? ase_screenPosNorm.z : ase_screenPosNorm.z * 0.5 + 0.5;
			float screenDepth101 = LinearEyeDepth(SAMPLE_DEPTH_TEXTURE( _CameraDepthTexture, ase_screenPosNorm.xy ));
			float distanceDepth101 = saturate( abs( ( screenDepth101 - LinearEyeDepth( ase_screenPosNorm.z ) ) / ( _Float15 ) ) );
			float2 appendResult9_g38 = (float2(_Float162 , _Float142));
			float2 uv0_TextureMask = i.uv_texcoord * _TextureMask_ST.xy + _TextureMask_ST.zw;
			float2 panner2_g38 = ( 1.0 * _Time.y * appendResult9_g38 + uv0_TextureMask);
			float2 uv_TextureMask33 = i.uv_texcoord * _TextureMask33_ST.xy + _TextureMask33_ST.zw;
			c.rgb = 0;
			c.a = saturate( ( (( _ToggleSwitch0 )?( tex2DNode2.a ):( tex2DNode2.r )) * ( pow( tex2DNode2.r , _ggfw231 ) * _Float6311 ) * (( _ToggleSwitch7 )?( smoothstepResult62 ):( 1.0 )) * _FreiColor1.a * i.vertexColor.a * distanceDepth101 * tex2D( _TextureMask2, panner2_g38 ).r * tex2D( _TextureMask33, uv_TextureMask33 ).r ) );
			return c;
		}

		inline void LightingStandardCustomLighting_GI( inout SurfaceOutputCustomLightingCustom s, UnityGIInput data, inout UnityGI gi )
		{
			s.GIData = data;
		}

		void surf( Input i , inout SurfaceOutputCustomLightingCustom o )
		{
			o.SurfInput = i;
			float2 uv_TextureSample0 = i.uv_texcoord * _TextureSample0_ST.xy + _TextureSample0_ST.zw;
			float2 appendResult9_g28 = (float2(_Float0 , _Float1));
			float2 uv0_MainTextures = i.uv_texcoord * _MainTextures_ST.xy + _MainTextures_ST.zw;
			float2 temp_output_11_0_g28 = uv0_MainTextures;
			float2 panner2_g28 = ( 1.0 * _Time.y * appendResult9_g28 + temp_output_11_0_g28);
			float2 appendResult17_g28 = (float2(i.uv4_tex4coord4.z , i.uv4_tex4coord4.w));
			float2 lerpResult30_g28 = lerp( panner2_g28 , ( temp_output_11_0_g28 + appendResult17_g28 ) , _Float2);
			float2 temp_output_27_0 = lerpResult30_g28;
			float temp_output_169_0 = (temp_output_27_0).x;
			float clampResult167 = clamp( temp_output_169_0 , 0.0 , 1.0 );
			float temp_output_170_0 = (temp_output_27_0).y;
			float clampResult171 = clamp( temp_output_170_0 , 0.0 , 1.0 );
			float2 appendResult172 = (float2((( _ToggleSwitch5 )?( clampResult167 ):( temp_output_169_0 )) , (( _ToggleSwitch6 )?( clampResult171 ):( temp_output_170_0 ))));
			float2 appendResult9_g27 = (float2(_Float11 , _Float12));
			float2 uv0_TextureDistor = i.uv_texcoord * _TextureDistor_ST.xy + _TextureDistor_ST.zw;
			float2 panner2_g27 = ( 1.0 * _Time.y * appendResult9_g27 + uv0_TextureDistor);
			float4 tex2DNode76 = tex2D( _TextureDistor, panner2_g27 );
			float2 appendResult178 = (float2(tex2DNode76.r , tex2DNode76.g));
			float2 UVNiuQu194 = ( appendResult178 * (( _ToggleSwitch8ff )?( i.uv4_tex4coord4.y ):( _Float13 )) );
			float cos149 = cos( ( ( _Float27 * UNITY_PI ) / 180.0 ) );
			float sin149 = sin( ( ( _Float27 * UNITY_PI ) / 180.0 ) );
			float2 rotator149 = mul( ( appendResult172 + UVNiuQu194 ) - float2( 0.5,0.5 ) , float2x2( cos149 , -sin149 , sin149 , cos149 )) + float2( 0.5,0.5 );
			float2 MainTexturesUV69 = rotator149;
			float4 tex2DNode2 = tex2D( _MainTextures, MainTexturesUV69 );
			float4 temp_cast_0 = (_ggfw).xxxx;
			float4 temp_cast_1 = (_ggfw1).xxxx;
			float4 lerpResult217 = lerp( ( pow( tex2DNode2 , temp_cast_0 ) * _ggqd ) , ( pow( tex2DNode2 , temp_cast_1 ) * _ggqd1 ) , 0.5);
			float3 temp_cast_2 = (1.0).xxx;
			float2 appendResult9_g36 = (float2(_Float3 , _Float5));
			float2 uv0_TextureMask = i.uv_texcoord * _TextureMask_ST.xy + _TextureMask_ST.zw;
			float2 panner2_g36 = ( 1.0 * _Time.y * appendResult9_g36 + uv0_TextureMask);
			float2 temp_output_37_0 = panner2_g36;
			float3 desaturateInitialColor227 = tex2D( _TextureMask, (( _ToggleSwitch10 )?( ( temp_output_37_0 + UVNiuQu194 ) ):( temp_output_37_0 )) ).rgb;
			float desaturateDot227 = dot( desaturateInitialColor227, float3( 0.299, 0.587, 0.114 ));
			float3 desaturateVar227 = lerp( desaturateInitialColor227, desaturateDot227.xxx, _Float6f1 );
			#ifdef _KEYWORD0_ON
				float3 staticSwitch232 = desaturateVar227;
			#else
				float3 staticSwitch232 = temp_cast_2;
			#endif
			o.Emission = ( tex2D( _TextureSample0, uv_TextureSample0 ) * lerpResult217 * _FreiColor1 * i.vertexColor * float4( staticSwitch232 , 0.0 ) ).rgb;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=17800
2560;46;2178;1325;849.0114;-109.9794;1.3;True;False
Node;AmplifyShaderEditor.CommentaryNode;87;-2978.434,-2788.514;Inherit;False;3116.652;1543.64;MainUV;33;69;149;153;77;155;195;151;154;150;152;173;194;82;171;170;178;182;27;76;83;29;78;3;5;11;4;79;81;80;167;172;169;168;;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;80;-2925.434,-1537.235;Inherit;False;Property;_Float12;V平移-扭曲uv;26;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;79;-2910.434,-1635.235;Inherit;False;Property;_Float11;U平移-扭曲uv;25;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;81;-2929.454,-1794.235;Inherit;False;0;76;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;11;-2809.067,-1968.462;Inherit;False;3;-1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;3;-2793.719,-2342.706;Inherit;False;0;2;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;5;-2651.022,-2046.237;Inherit;False;Property;_Float1;V平移;11;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;29;-2661.115,-2215.826;Inherit;False;Property;_Float2;表面-一次性UV开关;5;1;[Toggle];Create;False;2;Close;0;Open;1;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;78;-2674.369,-1661.364;Inherit;False;UVPanSimple;-1;;27;5938cf4db0f98ca41a6be0775ee84d0e;0;3;11;FLOAT2;0,0;False;6;FLOAT;0;False;7;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;4;-2644.474,-2128.559;Inherit;False;Property;_Float0;U平移;10;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;76;-2360.085,-1869.532;Inherit;True;Property;_TextureDistor;▬▬▬▬▬▬▬ UV扭曲 ▬▬▬▬▬▬▬▬▬;23;0;Create;False;0;0;False;0;-1;None;94cf7ae521b3e1b4bbc2a34aa826f0cf;True;0;False;black;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.FunctionNode;27;-2332.136,-2161.096;Inherit;False;UVPan;-1;;28;1445317dd62ca0c46851686f0caf0003;0;6;11;FLOAT2;0,0;False;31;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;10;FLOAT;0;False;15;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;83;-2181.705,-1616.478;Inherit;False;Property;_Float13;uv扭曲强度;24;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ComponentMaskNode;170;-1960.394,-2382.385;Inherit;False;False;True;True;True;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ComponentMaskNode;169;-2084.442,-2651.072;Inherit;False;True;False;True;True;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;178;-2011.48,-1867.512;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.ToggleSwitchNode;182;-2042.369,-1522.954;Inherit;False;Property;_ToggleSwitch8ff;CustomY控制扭曲强度(跟模型变形共用);28;0;Create;False;0;0;False;0;0;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;167;-1852.722,-2595.009;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;171;-1756.294,-2265.886;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;82;-1860.876,-1802.038;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.PiNode;152;-1437.826,-1672.048;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;194;-1678.278,-1681.389;Inherit;False;UVNiuQu;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;150;-1440.826,-1791.048;Inherit;False;Property;_Float27;旋转角度;14;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ToggleSwitchNode;168;-1658.178,-2696.853;Inherit;False;Property;_ToggleSwitch5;U贴图重铺关闭;12;0;Create;False;0;0;False;0;0;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ToggleSwitchNode;173;-1545.323,-2357.82;Inherit;False;Property;_ToggleSwitch6;V贴图重铺关闭;13;0;Create;False;0;0;False;0;0;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;195;-1616.455,-2008.795;Inherit;False;194;UVNiuQu;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;172;-1424.471,-2600.707;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;151;-1220.826,-1828.048;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;154;-1249.826,-1627.048;Inherit;False;Constant;_Float28;Float 28;39;0;Create;True;0;0;False;0;180;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;77;-1382.664,-2110.848;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;153;-1014.825,-1744.048;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector2Node;155;-1399.826,-1939.049;Inherit;False;Constant;_Vector1;Vector 1;39;0;Create;True;0;0;False;0;0.5,0.5;0,0;0;3;FLOAT2;0;FLOAT;1;FLOAT;2
Node;AmplifyShaderEditor.CommentaryNode;100;-2201.729,7.938636;Inherit;False;1911.311;428.5752;MaskTextures;12;232;227;233;23;228;192;193;37;196;32;34;33;;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;33;-2102.73,286.9385;Inherit;False;Property;_Float5;V平移-遮罩;22;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;61;-1676.397,1072.797;Inherit;False;Property;_Float9;V平移-溶解;38;0;Create;False;0;0;False;0;0;-0.3;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;199;-1469.837,1236.417;Inherit;False;194;UVNiuQu;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;60;-1712.097,936.7971;Inherit;False;Property;_Float7;U平移-溶解;37;0;Create;False;0;0;False;0;0;0.1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RotatorNode;149;-1116.253,-1991.632;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;59;-1860.197,716.2977;Inherit;False;0;57;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;71;-1002.692,1063.831;Inherit;False;3;-1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;32;-1992.728,183.9385;Inherit;False;Property;_Float3;U平移-遮罩;21;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;34;-2192.097,39.54192;Inherit;False;0;23;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.FunctionNode;37;-1812.427,125.451;Inherit;False;UVPanSimple;-1;;36;5938cf4db0f98ca41a6be0775ee84d0e;0;3;11;FLOAT2;0,0;False;6;FLOAT;0;False;7;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.FunctionNode;58;-1413.875,843.8643;Inherit;False;UVPanSimple;-1;;37;5938cf4db0f98ca41a6be0775ee84d0e;0;3;11;FLOAT2;0,0;False;6;FLOAT;0;False;7;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.OneMinusNode;68;-750.8552,1023.385;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;202;-716.0364,1144.736;Inherit;False;Property;_Float30;溶解值;40;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;69;-777.5002,-2077.471;Inherit;True;MainTexturesUV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;198;-1217.167,1179.891;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;196;-1824.663,355.1358;Inherit;False;194;UVNiuQu;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;193;-1571.994,298.6096;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;64;-551.0497,1200.901;Inherit;False;Property;_Float10;溶解软边;36;0;Create;False;0;0;False;0;0;0.034;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.ToggleSwitchNode;197;-1132.867,938.8909;Inherit;False;Property;_ToggleSwitch11;扭曲影响溶解贴图;27;0;Create;False;0;0;False;0;0;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.ToggleSwitchNode;201;-580.0364,1023.736;Inherit;False;Property;_dissPoweror;用下面的数值控制溶解;39;0;Create;False;0;0;False;0;0;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;70;-2682.513,-636.4238;Inherit;False;69;MainTexturesUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;234;95.34717,1331.904;Inherit;False;Property;_Float142;V平移-遮罩2;31;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;235;205.3491,1228.904;Inherit;False;Property;_Float162;U平移-遮罩2;30;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;236;5.980225,1084.508;Inherit;False;0;23;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;223;-1881.848,-109.4026;Inherit;False;Property;_ggfw231;暗部渐变范围（1）;19;0;Create;False;0;0;False;0;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;2;-2235.393,-757.2696;Inherit;True;Property;_MainTextures;▬▬▬▬▬▬▬ 表面贴图 ▬▬▬▬▬▬▬▬▬;2;0;Create;False;0;0;False;0;-1;8df9af7243c20d9408c9d9a2a478689d;ed5fca0feae5e2940a676016931f44ce;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleAddOpNode;65;-307.7604,900.2303;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;208;-909.7097,-1052.904;Inherit;False;Property;_ggfw;高光范围(1);7;0;Create;False;0;0;False;0;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ToggleSwitchNode;192;-1449.994,240.6096;Inherit;False;Property;_ToggleSwitch10;扭曲影响遮罩贴图;17;0;Create;False;0;0;False;0;0;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SamplerNode;57;-899.848,746.7083;Inherit;True;Property;_DissTextuers;▬▬▬▬▬▬▬ 溶解贴图 ▬▬▬▬▬▬▬▬▬;34;0;Create;False;0;0;False;0;-1;36e50c70247a10040bc8a6865a29e58d;ab1a616c35aa46e4f80cb5f09904f0cf;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;216;-1334.168,-675.6299;Inherit;False;Property;_ggfw1;渐变范围（不给负数）（1）;9;0;Create;False;0;0;False;0;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;237;385.6501,1170.417;Inherit;False;UVPanSimple;-1;;38;5938cf4db0f98ca41a6be0775ee84d0e;0;3;11;FLOAT2;0,0;False;6;FLOAT;0;False;7;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SmoothstepOpNode;62;-246.9328,715.3107;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;207;-744.9152,-1203.647;Inherit;True;False;2;0;COLOR;0,0,0,0;False;1;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;215;-673.4743,-539.0905;Inherit;False;Property;_ggqd1;渐变强度(1);8;0;Create;False;0;0;False;0;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;23;-1214.341,75.04929;Inherit;True;Property;_TextureMask;▬▬▬▬▬暗部质感贴图 ▬▬▬▬▬▬▬▬▬;15;0;Create;False;0;0;False;0;-1;None;62b7d44b7e252fb4697591d77299d766;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;228;-1194.916,317.686;Inherit;False;Property;_Float6f1;质感饱和度;20;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;102;384.4069,614.5544;Inherit;False;Property;_Float15;软粒子强度;1;0;Create;False;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;219;-1600.277,-84.90256;Inherit;False;Property;_Float6311;透明强度（1）;18;0;Create;False;0;0;False;0;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;175;-102.7416,613.1182;Inherit;False;Constant;_Float29;Float 29;43;0;Create;True;0;0;False;0;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;220;-1726.591,-295.7513;Inherit;True;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;210;-544.2232,-1007.005;Inherit;False;Property;_ggqd;高光强度(1);6;0;Create;False;0;0;False;0;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;211;-1007.591,-803.4781;Inherit;True;False;2;0;COLOR;0,0,0,0;False;1;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;204;716.4763,1147.808;Inherit;True;Property;_TextureMask2;▬▬▬▬▬▬▬ 遮罩贴图2 ▬▬▬▬▬▬▬▬▬;29;0;Create;False;0;0;False;0;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;238;728.5317,1367.767;Inherit;True;Property;_TextureMask33;▬▬▬▬▬▬▬ 遮罩贴图3 ▬▬▬▬▬▬▬▬▬;32;0;Create;False;0;0;False;0;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;209;-351.2231,-1131.004;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;147;91.52815,-382.0518;Inherit;False;Property;_FreiColor1;表面色;3;1;[HDR];Create;False;0;0;False;0;1,1,1,1;8,8,8,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;218;-315.3621,-606.1017;Inherit;False;Constant;_ggqd2;平衡值;38;0;Create;False;0;0;False;0;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ToggleSwitchNode;53;-1228.934,-475.5714;Inherit;False;Property;_ToggleSwitch0;自身通道;4;0;Create;False;0;0;False;0;1;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DesaturateOpNode;227;-943.5314,181.0829;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.ToggleSwitchNode;174;-2.235535,622.2642;Inherit;False;Property;_ToggleSwitch7;溶解开关;35;0;Create;False;0;0;False;0;1;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;233;-840.5065,336.2841;Inherit;False;Constant;_Float6;Float 6;40;0;Create;True;0;0;False;0;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DepthFade;101;525.959,432.8089;Inherit;False;True;True;True;2;1;FLOAT3;0,0,0;False;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.VertexColorNode;162;129.7329,-182.4483;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;213;-378.5072,-721.0854;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;221;-1441.899,-232.1079;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;217;-131.1611,-794.3652;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;99;78.87495,-1039.893;Inherit;True;Property;_TextureSample0;▬▬▬▬▬▬▬  叠色贴图 ▬▬▬▬▬▬▬▬▬;33;0;Create;False;0;0;False;0;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;232;-636.9434,227.9782;Inherit;False;Property;_Keyword0;质感贴图开关;16;0;Create;False;0;0;False;0;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;9;1;FLOAT3;0,0,0;False;0;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT3;0,0,0;False;5;FLOAT3;0,0,0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;56;739.6442,92.41302;Inherit;False;8;8;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;148;1794.035,-254.5145;Inherit;False;Constant;_Float25;深度模式;43;0;Create;False;3;Open;1;Default;0;Close;2;0;True;0;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;230;-523.416,-434.1804;Inherit;False;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;98;464.7112,-527.2129;Inherit;False;5;5;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;FLOAT3;0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;43;1792.304,-351.5957;Inherit;False;Property;_Float8;混合模式;0;1;[Enum];Create;False;2;Alpha;10;Add;1;0;True;0;1;10;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;40;1800.839,-454.2231;Inherit;False;Property;_Float4;单双正反面;41;1;[Enum];Create;False;0;1;UnityEngine.Rendering.CullMode;True;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;164;1192.923,176.0951;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;224;-34.4488,-529.9775;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT3;0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;55;1702.251,-22.19581;Float;False;True;-1;2;ASEMaterialInspector;0;0;CustomLighting;cokey/Wave;False;False;False;False;False;False;False;False;False;True;False;False;False;False;True;False;False;False;False;False;False;Back;2;False;148;0;False;-1;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;14;all;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;2;5;False;42;10;True;43;0;5;False;-1;10;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;Relative;0;;42;-1;-1;-1;0;False;0;0;True;40;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;78;11;81;0
WireConnection;78;6;79;0
WireConnection;78;7;80;0
WireConnection;76;1;78;0
WireConnection;27;11;3;0
WireConnection;27;31;29;0
WireConnection;27;6;4;0
WireConnection;27;7;5;0
WireConnection;27;10;11;3
WireConnection;27;15;11;4
WireConnection;170;0;27;0
WireConnection;169;0;27;0
WireConnection;178;0;76;1
WireConnection;178;1;76;2
WireConnection;182;0;83;0
WireConnection;182;1;11;2
WireConnection;167;0;169;0
WireConnection;171;0;170;0
WireConnection;82;0;178;0
WireConnection;82;1;182;0
WireConnection;194;0;82;0
WireConnection;168;0;169;0
WireConnection;168;1;167;0
WireConnection;173;0;170;0
WireConnection;173;1;171;0
WireConnection;172;0;168;0
WireConnection;172;1;173;0
WireConnection;151;0;150;0
WireConnection;151;1;152;0
WireConnection;77;0;172;0
WireConnection;77;1;195;0
WireConnection;153;0;151;0
WireConnection;153;1;154;0
WireConnection;149;0;77;0
WireConnection;149;1;155;0
WireConnection;149;2;153;0
WireConnection;37;11;34;0
WireConnection;37;6;32;0
WireConnection;37;7;33;0
WireConnection;58;11;59;0
WireConnection;58;6;60;0
WireConnection;58;7;61;0
WireConnection;68;0;71;1
WireConnection;69;0;149;0
WireConnection;198;1;199;0
WireConnection;193;0;37;0
WireConnection;193;1;196;0
WireConnection;197;0;58;0
WireConnection;197;1;198;0
WireConnection;201;0;68;0
WireConnection;201;1;202;0
WireConnection;2;1;70;0
WireConnection;65;0;201;0
WireConnection;65;1;64;0
WireConnection;192;0;37;0
WireConnection;192;1;193;0
WireConnection;57;1;197;0
WireConnection;237;11;236;0
WireConnection;237;6;235;0
WireConnection;237;7;234;0
WireConnection;62;0;57;1
WireConnection;62;1;201;0
WireConnection;62;2;65;0
WireConnection;207;0;2;0
WireConnection;207;1;208;0
WireConnection;23;1;192;0
WireConnection;220;0;2;1
WireConnection;220;1;223;0
WireConnection;211;0;2;0
WireConnection;211;1;216;0
WireConnection;204;1;237;0
WireConnection;209;0;207;0
WireConnection;209;1;210;0
WireConnection;53;0;2;1
WireConnection;53;1;2;4
WireConnection;227;0;23;0
WireConnection;227;1;228;0
WireConnection;174;0;175;0
WireConnection;174;1;62;0
WireConnection;101;0;102;0
WireConnection;213;0;211;0
WireConnection;213;1;215;0
WireConnection;221;0;220;0
WireConnection;221;1;219;0
WireConnection;217;0;209;0
WireConnection;217;1;213;0
WireConnection;217;2;218;0
WireConnection;232;1;233;0
WireConnection;232;0;227;0
WireConnection;56;0;53;0
WireConnection;56;1;221;0
WireConnection;56;2;174;0
WireConnection;56;3;147;4
WireConnection;56;4;162;4
WireConnection;56;5;101;0
WireConnection;56;6;204;1
WireConnection;56;7;238;1
WireConnection;98;0;99;0
WireConnection;98;1;217;0
WireConnection;98;2;147;0
WireConnection;98;3;162;0
WireConnection;98;4;232;0
WireConnection;164;0;56;0
WireConnection;224;0;217;0
WireConnection;224;1;227;0
WireConnection;55;2;98;0
WireConnection;55;9;164;0
ASEEND*/
//CHKSM=897A2440BA1EFB0B79965C3CA11C74B6A27F1A24