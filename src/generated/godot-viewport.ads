--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
with Interfaces;
limited with Godot.AudioListener2D;
limited with Godot.AudioListener3D;
limited with Godot.Camera2D;
limited with Godot.Camera3D;
limited with Godot.Control;
limited with Godot.InputEvent;
limited with Godot.Texture2D;
limited with Godot.ViewportTexture;
limited with Godot.World2D;
limited with Godot.World3D;

package Godot.Viewport is

   type Viewport is new Godot.Node.Node with null record;

   type PositionalShadowAtlasQuadrantSubdiv is
     (SHADOW_ATLAS_QUADRANT_SUBDIV_DISABLED,
      SHADOW_ATLAS_QUADRANT_SUBDIV_1,
      SHADOW_ATLAS_QUADRANT_SUBDIV_4,
      SHADOW_ATLAS_QUADRANT_SUBDIV_16,
      SHADOW_ATLAS_QUADRANT_SUBDIV_64,
      SHADOW_ATLAS_QUADRANT_SUBDIV_256,
      SHADOW_ATLAS_QUADRANT_SUBDIV_1024,
      SHADOW_ATLAS_QUADRANT_SUBDIV_MAX);
   for PositionalShadowAtlasQuadrantSubdiv use
     (SHADOW_ATLAS_QUADRANT_SUBDIV_DISABLED => 0,
      SHADOW_ATLAS_QUADRANT_SUBDIV_1 => 1,
      SHADOW_ATLAS_QUADRANT_SUBDIV_4 => 2,
      SHADOW_ATLAS_QUADRANT_SUBDIV_16 => 3,
      SHADOW_ATLAS_QUADRANT_SUBDIV_64 => 4,
      SHADOW_ATLAS_QUADRANT_SUBDIV_256 => 5,
      SHADOW_ATLAS_QUADRANT_SUBDIV_1024 => 6,
      SHADOW_ATLAS_QUADRANT_SUBDIV_MAX => 7);
   for PositionalShadowAtlasQuadrantSubdiv'Size use 64;

   type Scaling3DMode is
     (SCALING_3D_MODE_BILINEAR,
      SCALING_3D_MODE_FSR,
      SCALING_3D_MODE_FSR2,
      SCALING_3D_MODE_METALFX_SPATIAL,
      SCALING_3D_MODE_METALFX_TEMPORAL,
      SCALING_3D_MODE_NEAREST,
      SCALING_3D_MODE_MAX);
   for Scaling3DMode use
     (SCALING_3D_MODE_BILINEAR => 0,
      SCALING_3D_MODE_FSR => 1,
      SCALING_3D_MODE_FSR2 => 2,
      SCALING_3D_MODE_METALFX_SPATIAL => 3,
      SCALING_3D_MODE_METALFX_TEMPORAL => 4,
      SCALING_3D_MODE_NEAREST => 5,
      SCALING_3D_MODE_MAX => 6);
   for Scaling3DMode'Size use 64;

   type MSAA is
     (MSAA_DISABLED,
      MSAA_2X,
      MSAA_4X,
      MSAA_8X,
      MSAA_MAX);
   for MSAA use
     (MSAA_DISABLED => 0,
      MSAA_2X => 1,
      MSAA_4X => 2,
      MSAA_8X => 3,
      MSAA_MAX => 4);
   for MSAA'Size use 64;

   type AnisotropicFiltering is
     (ANISOTROPY_DISABLED,
      ANISOTROPY_2X,
      ANISOTROPY_4X,
      ANISOTROPY_8X,
      ANISOTROPY_16X,
      ANISOTROPY_MAX);
   for AnisotropicFiltering use
     (ANISOTROPY_DISABLED => 0,
      ANISOTROPY_2X => 1,
      ANISOTROPY_4X => 2,
      ANISOTROPY_8X => 3,
      ANISOTROPY_16X => 4,
      ANISOTROPY_MAX => 5);
   for AnisotropicFiltering'Size use 64;

   type ScreenSpaceAA is
     (SCREEN_SPACE_AA_DISABLED,
      SCREEN_SPACE_AA_FXAA,
      SCREEN_SPACE_AA_SMAA,
      SCREEN_SPACE_AA_MAX);
   for ScreenSpaceAA use
     (SCREEN_SPACE_AA_DISABLED => 0,
      SCREEN_SPACE_AA_FXAA => 1,
      SCREEN_SPACE_AA_SMAA => 2,
      SCREEN_SPACE_AA_MAX => 3);
   for ScreenSpaceAA'Size use 64;

   type RenderInfo is
     (RENDER_INFO_OBJECTS_IN_FRAME,
      RENDER_INFO_PRIMITIVES_IN_FRAME,
      RENDER_INFO_DRAW_CALLS_IN_FRAME,
      RENDER_INFO_MAX);
   for RenderInfo use
     (RENDER_INFO_OBJECTS_IN_FRAME => 0,
      RENDER_INFO_PRIMITIVES_IN_FRAME => 1,
      RENDER_INFO_DRAW_CALLS_IN_FRAME => 2,
      RENDER_INFO_MAX => 3);
   for RenderInfo'Size use 64;

   type RenderInfoType is
     (RENDER_INFO_TYPE_VISIBLE,
      RENDER_INFO_TYPE_SHADOW,
      RENDER_INFO_TYPE_CANVAS,
      RENDER_INFO_TYPE_MAX);
   for RenderInfoType use
     (RENDER_INFO_TYPE_VISIBLE => 0,
      RENDER_INFO_TYPE_SHADOW => 1,
      RENDER_INFO_TYPE_CANVAS => 2,
      RENDER_INFO_TYPE_MAX => 3);
   for RenderInfoType'Size use 64;

   type DebugDraw is
     (DEBUG_DRAW_DISABLED,
      DEBUG_DRAW_UNSHADED,
      DEBUG_DRAW_LIGHTING,
      DEBUG_DRAW_OVERDRAW,
      DEBUG_DRAW_WIREFRAME,
      DEBUG_DRAW_NORMAL_BUFFER,
      DEBUG_DRAW_VOXEL_GI_ALBEDO,
      DEBUG_DRAW_VOXEL_GI_LIGHTING,
      DEBUG_DRAW_VOXEL_GI_EMISSION,
      DEBUG_DRAW_SHADOW_ATLAS,
      DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS,
      DEBUG_DRAW_SCENE_LUMINANCE,
      DEBUG_DRAW_SSAO,
      DEBUG_DRAW_SSIL,
      DEBUG_DRAW_PSSM_SPLITS,
      DEBUG_DRAW_DECAL_ATLAS,
      DEBUG_DRAW_SDFGI,
      DEBUG_DRAW_SDFGI_PROBES,
      DEBUG_DRAW_GI_BUFFER,
      DEBUG_DRAW_DISABLE_LOD,
      DEBUG_DRAW_CLUSTER_OMNI_LIGHTS,
      DEBUG_DRAW_CLUSTER_SPOT_LIGHTS,
      DEBUG_DRAW_CLUSTER_DECALS,
      DEBUG_DRAW_CLUSTER_REFLECTION_PROBES,
      DEBUG_DRAW_OCCLUDERS,
      DEBUG_DRAW_MOTION_VECTORS,
      DEBUG_DRAW_INTERNAL_BUFFER,
      DEBUG_DRAW_CLUSTER_AREA_LIGHTS,
      DEBUG_DRAW_AREA_LIGHT_ATLAS);
   for DebugDraw use
     (DEBUG_DRAW_DISABLED => 0,
      DEBUG_DRAW_UNSHADED => 1,
      DEBUG_DRAW_LIGHTING => 2,
      DEBUG_DRAW_OVERDRAW => 3,
      DEBUG_DRAW_WIREFRAME => 4,
      DEBUG_DRAW_NORMAL_BUFFER => 5,
      DEBUG_DRAW_VOXEL_GI_ALBEDO => 6,
      DEBUG_DRAW_VOXEL_GI_LIGHTING => 7,
      DEBUG_DRAW_VOXEL_GI_EMISSION => 8,
      DEBUG_DRAW_SHADOW_ATLAS => 9,
      DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS => 10,
      DEBUG_DRAW_SCENE_LUMINANCE => 11,
      DEBUG_DRAW_SSAO => 12,
      DEBUG_DRAW_SSIL => 13,
      DEBUG_DRAW_PSSM_SPLITS => 14,
      DEBUG_DRAW_DECAL_ATLAS => 15,
      DEBUG_DRAW_SDFGI => 16,
      DEBUG_DRAW_SDFGI_PROBES => 17,
      DEBUG_DRAW_GI_BUFFER => 18,
      DEBUG_DRAW_DISABLE_LOD => 19,
      DEBUG_DRAW_CLUSTER_OMNI_LIGHTS => 20,
      DEBUG_DRAW_CLUSTER_SPOT_LIGHTS => 21,
      DEBUG_DRAW_CLUSTER_DECALS => 22,
      DEBUG_DRAW_CLUSTER_REFLECTION_PROBES => 23,
      DEBUG_DRAW_OCCLUDERS => 24,
      DEBUG_DRAW_MOTION_VECTORS => 25,
      DEBUG_DRAW_INTERNAL_BUFFER => 26,
      DEBUG_DRAW_CLUSTER_AREA_LIGHTS => 27,
      DEBUG_DRAW_AREA_LIGHT_ATLAS => 28);
   for DebugDraw'Size use 64;

   type DefaultCanvasItemTextureFilter is
     (DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_PARENT_NODE,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_MAX);
   for DefaultCanvasItemTextureFilter use
     (DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST => 0,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR => 1,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS => 2,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS => 3,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_PARENT_NODE => 4,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_MAX => 5);
   for DefaultCanvasItemTextureFilter'Size use 64;

   type DefaultCanvasItemTextureRepeat is
     (DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_DISABLED,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_ENABLED,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MIRROR,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_PARENT_NODE,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MAX);
   for DefaultCanvasItemTextureRepeat use
     (DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_DISABLED => 0,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_ENABLED => 1,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MIRROR => 2,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_PARENT_NODE => 3,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MAX => 4);
   for DefaultCanvasItemTextureRepeat'Size use 64;

   type SDFOversize is
     (SDF_OVERSIZE_100_PERCENT,
      SDF_OVERSIZE_120_PERCENT,
      SDF_OVERSIZE_150_PERCENT,
      SDF_OVERSIZE_200_PERCENT,
      SDF_OVERSIZE_MAX);
   for SDFOversize use
     (SDF_OVERSIZE_100_PERCENT => 0,
      SDF_OVERSIZE_120_PERCENT => 1,
      SDF_OVERSIZE_150_PERCENT => 2,
      SDF_OVERSIZE_200_PERCENT => 3,
      SDF_OVERSIZE_MAX => 4);
   for SDFOversize'Size use 64;

   type SDFScale is
     (SDF_SCALE_100_PERCENT,
      SDF_SCALE_50_PERCENT,
      SDF_SCALE_25_PERCENT,
      SDF_SCALE_MAX);
   for SDFScale use
     (SDF_SCALE_100_PERCENT => 0,
      SDF_SCALE_50_PERCENT => 1,
      SDF_SCALE_25_PERCENT => 2,
      SDF_SCALE_MAX => 3);
   for SDFScale'Size use 64;

   type VRSMode is
     (VRS_DISABLED,
      VRS_TEXTURE,
      VRS_XR,
      VRS_MAX);
   for VRSMode use
     (VRS_DISABLED => 0,
      VRS_TEXTURE => 1,
      VRS_XR => 2,
      VRS_MAX => 3);
   for VRSMode'Size use 64;

   type VRSUpdateMode is
     (VRS_UPDATE_DISABLED,
      VRS_UPDATE_ONCE,
      VRS_UPDATE_ALWAYS,
      VRS_UPDATE_MAX);
   for VRSUpdateMode use
     (VRS_UPDATE_DISABLED => 0,
      VRS_UPDATE_ONCE => 1,
      VRS_UPDATE_ALWAYS => 2,
      VRS_UPDATE_MAX => 3);
   for VRSUpdateMode'Size use 64;

   procedure Set_World_2d (Self : Godot.Viewport.Viewport; World_2d : Godot.World2D.World2D'Class);

   function Get_World_2d (Self : Godot.Viewport.Viewport) return Godot.World2D.World2D'Class;

   function Find_World_2d (Self : Godot.Viewport.Viewport) return Godot.World2D.World2D'Class;

   procedure Set_Canvas_Transform (Self : Godot.Viewport.Viewport; Xform : Godot.Transform2D);

   function Get_Canvas_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   procedure Set_Global_Canvas_Transform (Self : Godot.Viewport.Viewport; Xform : Godot.Transform2D);

   function Get_Global_Canvas_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   function Get_Stretch_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   function Get_Final_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   function Get_Screen_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   function Get_Visible_Rect (Self : Godot.Viewport.Viewport) return Godot.Rect2;

   procedure Set_Transparent_Background (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Has_Transparent_Background (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Use_Hdr_2d (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Using_Hdr_2d (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Msaa_2d (Self : Godot.Viewport.Viewport; Msaa_Value : Godot.Viewport.MSAA);

   function Get_Msaa_2d (Self : Godot.Viewport.Viewport) return Godot.Viewport.MSAA;

   procedure Set_Msaa_3d (Self : Godot.Viewport.Viewport; Msaa_Value : Godot.Viewport.MSAA);

   function Get_Msaa_3d (Self : Godot.Viewport.Viewport) return Godot.Viewport.MSAA;

   procedure Set_Screen_Space_Aa (Self : Godot.Viewport.Viewport; Screen_Space_Aa : Godot.Viewport.ScreenSpaceAA);

   function Get_Screen_Space_Aa (Self : Godot.Viewport.Viewport) return Godot.Viewport.ScreenSpaceAA;

   procedure Set_Use_Taa (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Using_Taa (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Use_Debanding (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Using_Debanding (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Use_Occlusion_Culling (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Using_Occlusion_Culling (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Debug_Draw (Self : Godot.Viewport.Viewport; Debug_Draw : Godot.Viewport.DebugDraw);

   function Get_Debug_Draw (Self : Godot.Viewport.Viewport) return Godot.Viewport.DebugDraw;

   procedure Set_Use_Oversampling (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Using_Oversampling (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Oversampling_Override (Self : Godot.Viewport.Viewport; Oversampling : Float);

   function Get_Oversampling_Override (Self : Godot.Viewport.Viewport) return Float;

   function Get_Oversampling (Self : Godot.Viewport.Viewport) return Float;

   function Get_Render_Info
     (Self       : Godot.Viewport.Viewport;
      Type_Value : Godot.Viewport.RenderInfoType;
      Info       : Godot.Viewport.RenderInfo) return Integer;

   function Get_Texture (Self : Godot.Viewport.Viewport) return Godot.ViewportTexture.ViewportTexture'Class;

   procedure Set_Physics_Object_Picking (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Get_Physics_Object_Picking (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Physics_Object_Picking_Sort (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Get_Physics_Object_Picking_Sort (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Physics_Object_Picking_First_Only (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Get_Physics_Object_Picking_First_Only (Self : Godot.Viewport.Viewport) return Boolean;

   function Get_Viewport_Rid (Self : Godot.Viewport.Viewport) return Godot.RID;

   procedure Push_Text_Input (Self : Godot.Viewport.Viewport; Text : Godot.GString);

   procedure Push_Input
     (Self            : Godot.Viewport.Viewport;
      Event           : Godot.InputEvent.InputEvent'Class;
      In_Local_Coords : Boolean := False);

   procedure Push_Unhandled_Input
     (Self            : Godot.Viewport.Viewport;
      Event           : Godot.InputEvent.InputEvent'Class;
      In_Local_Coords : Boolean := False);

   procedure Notify_Mouse_Entered (Self : Godot.Viewport.Viewport);

   procedure Notify_Mouse_Exited (Self : Godot.Viewport.Viewport);

   function Get_Mouse_Position (Self : Godot.Viewport.Viewport) return Godot.Vector2;

   procedure Warp_Mouse (Self : Godot.Viewport.Viewport; Position : Godot.Vector2);

   procedure Update_Mouse_Cursor_State (Self : Godot.Viewport.Viewport);

   procedure Gui_Cancel_Drag (Self : Godot.Viewport.Viewport);

   function Gui_Get_Drag_Data (Self : Godot.Viewport.Viewport) return Godot.Variant;

   function Gui_Get_Drag_Description (Self : Godot.Viewport.Viewport) return Godot.GString;

   procedure Gui_Set_Drag_Description (Self : Godot.Viewport.Viewport; Description : Godot.GString);

   function Gui_Is_Dragging (Self : Godot.Viewport.Viewport) return Boolean;

   function Gui_Is_Drag_Successful (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Gui_Release_Focus (Self : Godot.Viewport.Viewport);

   function Gui_Get_Focus_Owner (Self : Godot.Viewport.Viewport) return Godot.Control.Control'Class;

   function Gui_Get_Hovered_Control (Self : Godot.Viewport.Viewport) return Godot.Control.Control'Class;

   procedure Set_Disable_Input (Self : Godot.Viewport.Viewport; Disable : Boolean);

   function Is_Input_Disabled (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Positional_Shadow_Atlas_Size (Self : Godot.Viewport.Viewport; Size : Integer);

   function Get_Positional_Shadow_Atlas_Size (Self : Godot.Viewport.Viewport) return Integer;

   procedure Set_Positional_Shadow_Atlas_16_Bits (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Get_Positional_Shadow_Atlas_16_Bits (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Snap_Controls_To_Pixels (Self : Godot.Viewport.Viewport; Enabled : Boolean);

   function Is_Snap_Controls_To_Pixels_Enabled (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Snap_2d_Transforms_To_Pixel (Self : Godot.Viewport.Viewport; Enabled : Boolean);

   function Is_Snap_2d_Transforms_To_Pixel_Enabled (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Snap_2d_Vertices_To_Pixel (Self : Godot.Viewport.Viewport; Enabled : Boolean);

   function Is_Snap_2d_Vertices_To_Pixel_Enabled (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Positional_Shadow_Atlas_Quadrant_Subdiv
     (Self     : Godot.Viewport.Viewport;
      Quadrant : Integer;
      Subdiv   : Godot.Viewport.PositionalShadowAtlasQuadrantSubdiv);

   function Get_Positional_Shadow_Atlas_Quadrant_Subdiv
     (Self     : Godot.Viewport.Viewport;
      Quadrant : Integer) return Godot.Viewport.PositionalShadowAtlasQuadrantSubdiv;

   procedure Set_Input_As_Handled (Self : Godot.Viewport.Viewport);

   function Is_Input_Handled (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Handle_Input_Locally (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Handling_Input_Locally (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Default_Canvas_Item_Texture_Filter
     (Self : Godot.Viewport.Viewport;
      Mode : Godot.Viewport.DefaultCanvasItemTextureFilter);

   function Get_Default_Canvas_Item_Texture_Filter
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.DefaultCanvasItemTextureFilter;

   procedure Set_Embedding_Subwindows (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Embedding_Subwindows (Self : Godot.Viewport.Viewport) return Boolean;

   --  Godot types: the result is Array[Window].
   function Get_Embedded_Subwindows (Self : Godot.Viewport.Viewport) return Godot.GArray;

   procedure Set_Drag_Threshold (Self : Godot.Viewport.Viewport; Threshold : Integer);

   function Get_Drag_Threshold (Self : Godot.Viewport.Viewport) return Integer;

   procedure Set_Canvas_Cull_Mask (Self : Godot.Viewport.Viewport; Mask : Interfaces.Unsigned_32);

   function Get_Canvas_Cull_Mask (Self : Godot.Viewport.Viewport) return Interfaces.Unsigned_32;

   procedure Set_Canvas_Cull_Mask_Bit
     (Self   : Godot.Viewport.Viewport;
      Layer  : Interfaces.Unsigned_32;
      Enable : Boolean);

   function Get_Canvas_Cull_Mask_Bit (Self : Godot.Viewport.Viewport; Layer : Interfaces.Unsigned_32) return Boolean;

   procedure Set_Default_Canvas_Item_Texture_Repeat
     (Self : Godot.Viewport.Viewport;
      Mode : Godot.Viewport.DefaultCanvasItemTextureRepeat);

   function Get_Default_Canvas_Item_Texture_Repeat
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.DefaultCanvasItemTextureRepeat;

   procedure Set_Sdf_Oversize (Self : Godot.Viewport.Viewport; Oversize : Godot.Viewport.SDFOversize);

   function Get_Sdf_Oversize (Self : Godot.Viewport.Viewport) return Godot.Viewport.SDFOversize;

   procedure Set_Sdf_Scale (Self : Godot.Viewport.Viewport; Scale : Godot.Viewport.SDFScale);

   function Get_Sdf_Scale (Self : Godot.Viewport.Viewport) return Godot.Viewport.SDFScale;

   procedure Set_Mesh_Lod_Threshold (Self : Godot.Viewport.Viewport; Pixels : Float);

   function Get_Mesh_Lod_Threshold (Self : Godot.Viewport.Viewport) return Float;

   procedure Set_As_Audio_Listener_2d (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Audio_Listener_2d (Self : Godot.Viewport.Viewport) return Boolean;

   function Get_Audio_Listener_2d (Self : Godot.Viewport.Viewport) return Godot.AudioListener2D.AudioListener2D'Class;

   function Get_Camera_2d (Self : Godot.Viewport.Viewport) return Godot.Camera2D.Camera2D'Class;

   procedure Set_World_3d (Self : Godot.Viewport.Viewport; World_3d : Godot.World3D.World3D'Class);

   function Get_World_3d (Self : Godot.Viewport.Viewport) return Godot.World3D.World3D'Class;

   function Find_World_3d (Self : Godot.Viewport.Viewport) return Godot.World3D.World3D'Class;

   procedure Set_Use_Own_World_3d (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Using_Own_World_3d (Self : Godot.Viewport.Viewport) return Boolean;

   function Get_Audio_Listener_3d (Self : Godot.Viewport.Viewport) return Godot.AudioListener3D.AudioListener3D'Class;

   function Get_Camera_3d (Self : Godot.Viewport.Viewport) return Godot.Camera3D.Camera3D'Class;

   procedure Set_As_Audio_Listener_3d (Self : Godot.Viewport.Viewport; Enable : Boolean);

   function Is_Audio_Listener_3d (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Disable_3d (Self : Godot.Viewport.Viewport; Disable : Boolean);

   function Is_3d_Disabled (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Use_Xr (Self : Godot.Viewport.Viewport; Use_Value : Boolean);

   function Is_Using_Xr (Self : Godot.Viewport.Viewport) return Boolean;

   procedure Set_Scaling_3d_Mode (Self : Godot.Viewport.Viewport; Scaling_3d_Mode : Godot.Viewport.Scaling3DMode);

   function Get_Scaling_3d_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.Scaling3DMode;

   procedure Set_Scaling_3d_Scale (Self : Godot.Viewport.Viewport; Scale : Float);

   function Get_Scaling_3d_Scale (Self : Godot.Viewport.Viewport) return Float;

   procedure Set_Fsr_Sharpness (Self : Godot.Viewport.Viewport; Fsr_Sharpness : Float);

   function Get_Fsr_Sharpness (Self : Godot.Viewport.Viewport) return Float;

   procedure Set_Texture_Mipmap_Bias (Self : Godot.Viewport.Viewport; Texture_Mipmap_Bias : Float);

   function Get_Texture_Mipmap_Bias (Self : Godot.Viewport.Viewport) return Float;

   procedure Set_Anisotropic_Filtering_Level
     (Self                        : Godot.Viewport.Viewport;
      Anisotropic_Filtering_Level : Godot.Viewport.AnisotropicFiltering);

   function Get_Anisotropic_Filtering_Level
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.AnisotropicFiltering;

   procedure Set_Vrs_Mode (Self : Godot.Viewport.Viewport; Mode : Godot.Viewport.VRSMode);

   function Get_Vrs_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.VRSMode;

   procedure Set_Vrs_Update_Mode (Self : Godot.Viewport.Viewport; Mode : Godot.Viewport.VRSUpdateMode);

   function Get_Vrs_Update_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.VRSUpdateMode;

   procedure Set_Vrs_Texture (Self : Godot.Viewport.Viewport; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Vrs_Texture (Self : Godot.Viewport.Viewport) return Godot.Texture2D.Texture2D'Class;

   --  Make Extended, an Ada type derived from Viewport, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Viewport.Viewport with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Viewport;
