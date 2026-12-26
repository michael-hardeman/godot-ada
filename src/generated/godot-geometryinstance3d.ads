--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualInstance3D;
limited with Godot.InputEvent;
limited with Godot.Material;

package Godot.GeometryInstance3D is

   type GeometryInstance3D is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type ShadowCastingSetting is
     (SHADOW_CASTING_SETTING_OFF,
      SHADOW_CASTING_SETTING_ON,
      SHADOW_CASTING_SETTING_DOUBLE_SIDED,
      SHADOW_CASTING_SETTING_SHADOWS_ONLY);
   for ShadowCastingSetting use
     (SHADOW_CASTING_SETTING_OFF => 0,
      SHADOW_CASTING_SETTING_ON => 1,
      SHADOW_CASTING_SETTING_DOUBLE_SIDED => 2,
      SHADOW_CASTING_SETTING_SHADOWS_ONLY => 3);
   for ShadowCastingSetting'Size use 64;

   type GIMode is
     (GI_MODE_DISABLED,
      GI_MODE_STATIC,
      GI_MODE_DYNAMIC);
   for GIMode use
     (GI_MODE_DISABLED => 0,
      GI_MODE_STATIC => 1,
      GI_MODE_DYNAMIC => 2);
   for GIMode'Size use 64;

   type LightmapScale is
     (LIGHTMAP_SCALE_1X,
      LIGHTMAP_SCALE_2X,
      LIGHTMAP_SCALE_4X,
      LIGHTMAP_SCALE_8X,
      LIGHTMAP_SCALE_MAX);
   for LightmapScale use
     (LIGHTMAP_SCALE_1X => 0,
      LIGHTMAP_SCALE_2X => 1,
      LIGHTMAP_SCALE_4X => 2,
      LIGHTMAP_SCALE_8X => 3,
      LIGHTMAP_SCALE_MAX => 4);
   for LightmapScale'Size use 64;

   type VisibilityRangeFadeMode is
     (VISIBILITY_RANGE_FADE_DISABLED,
      VISIBILITY_RANGE_FADE_SELF,
      VISIBILITY_RANGE_FADE_DEPENDENCIES);
   for VisibilityRangeFadeMode use
     (VISIBILITY_RANGE_FADE_DISABLED => 0,
      VISIBILITY_RANGE_FADE_SELF => 1,
      VISIBILITY_RANGE_FADE_DEPENDENCIES => 2);
   for VisibilityRangeFadeMode'Size use 64;

   --  A new GeometryInstance3D, like GeometryInstance3D.new () in GDScript.
   function Create return GeometryInstance3D'Class;

   procedure Set_Material_Override
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Material_Value : Godot.Material.Material'Class);

   function Get_Material_Override
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.Material.Material'Class;

   procedure Set_Material_Overlay
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Material_Value : Godot.Material.Material'Class);

   function Get_Material_Overlay
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.Material.Material'Class;

   procedure Set_Cast_Shadows_Setting
     (Self                   : Godot.GeometryInstance3D.GeometryInstance3D;
      Shadow_Casting_Setting : Godot.GeometryInstance3D.ShadowCastingSetting);

   function Get_Cast_Shadows_Setting
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.ShadowCastingSetting;

   procedure Set_Lod_Bias (Self : Godot.GeometryInstance3D.GeometryInstance3D; Bias : Float);

   function Get_Lod_Bias (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Transparency (Self : Godot.GeometryInstance3D.GeometryInstance3D; Transparency : Float);

   function Get_Transparency (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_End_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   function Get_Visibility_Range_End_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_End (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   function Get_Visibility_Range_End (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_Begin_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   function Get_Visibility_Range_Begin_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_Begin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   function Get_Visibility_Range_Begin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_Fade_Mode
     (Self : Godot.GeometryInstance3D.GeometryInstance3D;
      Mode : Godot.GeometryInstance3D.VisibilityRangeFadeMode);

   function Get_Visibility_Range_Fade_Mode
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.VisibilityRangeFadeMode;

   procedure Set_Instance_Shader_Parameter
     (Self  : Godot.GeometryInstance3D.GeometryInstance3D;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   function Get_Instance_Shader_Parameter
     (Self : Godot.GeometryInstance3D.GeometryInstance3D;
      Name : Godot.StringName) return Godot.Variant;

   procedure Set_Extra_Cull_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Margin : Float);

   function Get_Extra_Cull_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Lightmap_Texel_Scale (Self : Godot.GeometryInstance3D.GeometryInstance3D; Scale : Float);

   function Get_Lightmap_Texel_Scale (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Lightmap_Scale
     (Self  : Godot.GeometryInstance3D.GeometryInstance3D;
      Scale : Godot.GeometryInstance3D.LightmapScale);

   function Get_Lightmap_Scale
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.LightmapScale;

   procedure Set_Gi_Mode (Self : Godot.GeometryInstance3D.GeometryInstance3D; Mode : Godot.GeometryInstance3D.GIMode);

   function Get_Gi_Mode (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.GIMode;

   procedure Set_Ignore_Occlusion_Culling
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Ignore_Culling : Boolean);

   function Is_Ignoring_Occlusion_Culling (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Boolean;

   procedure Set_Custom_Aabb (Self : Godot.GeometryInstance3D.GeometryInstance3D; Aabb_Value : Godot.AABB);

   function Get_Custom_Aabb (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.AABB;

   --  Make Extended, an Ada type derived from GeometryInstance3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GeometryInstance3D.GeometryInstance3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GeometryInstance3D;
