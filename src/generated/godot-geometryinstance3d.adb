--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Material;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.GeometryInstance3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GeometryInstance3D.GeometryInstance3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GeometryInstance3D'Class is
   begin
      return GeometryInstance3D'Class (Runtime.Construct_Object ("GeometryInstance3D", GeometryInstance3D'Tag,
        Counted => False));
   end Create;

   Set_Material_Override_Bind : Runtime.Method_Cache;

   procedure Set_Material_Override
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Material_Override_Bind, "GeometryInstance3D", "set_material_override", 2757459619,
         Godot.Handle (Self), [Material_Value_Argument'Address], System.Null_Address);
   end Set_Material_Override;

   Get_Material_Override_Bind : Runtime.Method_Cache;

   function Get_Material_Override
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Override_Bind, "GeometryInstance3D", "get_material_override", 5934680,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Counted => True,
         Owned => True));
   end Get_Material_Override;

   Set_Material_Overlay_Bind : Runtime.Method_Cache;

   procedure Set_Material_Overlay
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Material_Overlay_Bind, "GeometryInstance3D", "set_material_overlay", 2757459619,
         Godot.Handle (Self), [Material_Value_Argument'Address], System.Null_Address);
   end Set_Material_Overlay;

   Get_Material_Overlay_Bind : Runtime.Method_Cache;

   function Get_Material_Overlay
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Overlay_Bind, "GeometryInstance3D", "get_material_overlay", 5934680,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Counted => True,
         Owned => True));
   end Get_Material_Overlay;

   Set_Cast_Shadows_Setting_Bind : Runtime.Method_Cache;

   procedure Set_Cast_Shadows_Setting
     (Self                   : Godot.GeometryInstance3D.GeometryInstance3D;
      Shadow_Casting_Setting : Godot.GeometryInstance3D.ShadowCastingSetting) is
      Shadow_Casting_Setting_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GeometryInstance3D.ShadowCastingSetting'Enum_Rep (Shadow_Casting_Setting);
   begin
      Runtime.Call (Set_Cast_Shadows_Setting_Bind, "GeometryInstance3D", "set_cast_shadows_setting", 856677339,
         Godot.Handle (Self), [Shadow_Casting_Setting_Argument'Address], System.Null_Address);
   end Set_Cast_Shadows_Setting;

   Get_Cast_Shadows_Setting_Bind : Runtime.Method_Cache;

   function Get_Cast_Shadows_Setting
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.ShadowCastingSetting is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cast_Shadows_Setting_Bind, "GeometryInstance3D", "get_cast_shadows_setting", 3383019359,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GeometryInstance3D.ShadowCastingSetting'Enum_Val (Result);
   end Get_Cast_Shadows_Setting;

   Set_Lod_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Lod_Bias (Self : Godot.GeometryInstance3D.GeometryInstance3D; Bias : Float) is
      Bias_Argument : aliased constant Long_Float := Long_Float (Bias);
   begin
      Runtime.Call (Set_Lod_Bias_Bind, "GeometryInstance3D", "set_lod_bias", 373806689, Godot.Handle (Self),
         [Bias_Argument'Address], System.Null_Address);
   end Set_Lod_Bias;

   Get_Lod_Bias_Bind : Runtime.Method_Cache;

   function Get_Lod_Bias (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lod_Bias_Bind, "GeometryInstance3D", "get_lod_bias", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Lod_Bias;

   Set_Transparency_Bind : Runtime.Method_Cache;

   procedure Set_Transparency (Self : Godot.GeometryInstance3D.GeometryInstance3D; Transparency : Float) is
      Transparency_Argument : aliased constant Long_Float := Long_Float (Transparency);
   begin
      Runtime.Call (Set_Transparency_Bind, "GeometryInstance3D", "set_transparency", 373806689, Godot.Handle (Self),
         [Transparency_Argument'Address], System.Null_Address);
   end Set_Transparency;

   Get_Transparency_Bind : Runtime.Method_Cache;

   function Get_Transparency (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Transparency_Bind, "GeometryInstance3D", "get_transparency", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Transparency;

   Set_Visibility_Range_End_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Range_End_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Visibility_Range_End_Margin_Bind, "GeometryInstance3D", "set_visibility_range_end_margin",
         373806689, Godot.Handle (Self), [Distance_Argument'Address], System.Null_Address);
   end Set_Visibility_Range_End_Margin;

   Get_Visibility_Range_End_Margin_Bind : Runtime.Method_Cache;

   function Get_Visibility_Range_End_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Visibility_Range_End_Margin_Bind, "GeometryInstance3D", "get_visibility_range_end_margin",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Visibility_Range_End_Margin;

   Set_Visibility_Range_End_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Range_End (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Visibility_Range_End_Bind, "GeometryInstance3D", "set_visibility_range_end", 373806689,
         Godot.Handle (Self), [Distance_Argument'Address], System.Null_Address);
   end Set_Visibility_Range_End;

   Get_Visibility_Range_End_Bind : Runtime.Method_Cache;

   function Get_Visibility_Range_End (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Visibility_Range_End_Bind, "GeometryInstance3D", "get_visibility_range_end", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Visibility_Range_End;

   Set_Visibility_Range_Begin_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Range_Begin_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Visibility_Range_Begin_Margin_Bind, "GeometryInstance3D", "set_visibility_range_begin_margin",
         373806689, Godot.Handle (Self), [Distance_Argument'Address], System.Null_Address);
   end Set_Visibility_Range_Begin_Margin;

   Get_Visibility_Range_Begin_Margin_Bind : Runtime.Method_Cache;

   function Get_Visibility_Range_Begin_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Visibility_Range_Begin_Margin_Bind, "GeometryInstance3D", "get_visibility_range_begin_margin",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Visibility_Range_Begin_Margin;

   Set_Visibility_Range_Begin_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Range_Begin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Visibility_Range_Begin_Bind, "GeometryInstance3D", "set_visibility_range_begin", 373806689,
         Godot.Handle (Self), [Distance_Argument'Address], System.Null_Address);
   end Set_Visibility_Range_Begin;

   Get_Visibility_Range_Begin_Bind : Runtime.Method_Cache;

   function Get_Visibility_Range_Begin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Visibility_Range_Begin_Bind, "GeometryInstance3D", "get_visibility_range_begin", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Visibility_Range_Begin;

   Set_Visibility_Range_Fade_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Range_Fade_Mode
     (Self : Godot.GeometryInstance3D.GeometryInstance3D;
      Mode : Godot.GeometryInstance3D.VisibilityRangeFadeMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GeometryInstance3D.VisibilityRangeFadeMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Visibility_Range_Fade_Mode_Bind, "GeometryInstance3D", "set_visibility_range_fade_mode",
         1440117808, Godot.Handle (Self), [Mode_Argument'Address], System.Null_Address);
   end Set_Visibility_Range_Fade_Mode;

   Get_Visibility_Range_Fade_Mode_Bind : Runtime.Method_Cache;

   function Get_Visibility_Range_Fade_Mode
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.VisibilityRangeFadeMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visibility_Range_Fade_Mode_Bind, "GeometryInstance3D", "get_visibility_range_fade_mode",
         2067221882, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GeometryInstance3D.VisibilityRangeFadeMode'Enum_Val (Result);
   end Get_Visibility_Range_Fade_Mode;

   Set_Instance_Shader_Parameter_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Shader_Parameter
     (Self  : Godot.GeometryInstance3D.GeometryInstance3D;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Instance_Shader_Parameter_Bind, "GeometryInstance3D", "set_instance_shader_parameter",
         3776071444, Godot.Handle (Self), [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Instance_Shader_Parameter;

   Get_Instance_Shader_Parameter_Bind : Runtime.Method_Cache;

   function Get_Instance_Shader_Parameter
     (Self : Godot.GeometryInstance3D.GeometryInstance3D;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Instance_Shader_Parameter_Bind, "GeometryInstance3D", "get_instance_shader_parameter",
         2760726917, Godot.Handle (Self), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Instance_Shader_Parameter;

   Set_Extra_Cull_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Extra_Cull_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Margin : Float) is
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Set_Extra_Cull_Margin_Bind, "GeometryInstance3D", "set_extra_cull_margin", 373806689,
         Godot.Handle (Self), [Margin_Argument'Address], System.Null_Address);
   end Set_Extra_Cull_Margin;

   Get_Extra_Cull_Margin_Bind : Runtime.Method_Cache;

   function Get_Extra_Cull_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Extra_Cull_Margin_Bind, "GeometryInstance3D", "get_extra_cull_margin", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Extra_Cull_Margin;

   Set_Lightmap_Texel_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Lightmap_Texel_Scale (Self : Godot.GeometryInstance3D.GeometryInstance3D; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Lightmap_Texel_Scale_Bind, "GeometryInstance3D", "set_lightmap_texel_scale", 373806689,
         Godot.Handle (Self), [Scale_Argument'Address], System.Null_Address);
   end Set_Lightmap_Texel_Scale;

   Get_Lightmap_Texel_Scale_Bind : Runtime.Method_Cache;

   function Get_Lightmap_Texel_Scale (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lightmap_Texel_Scale_Bind, "GeometryInstance3D", "get_lightmap_texel_scale", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Lightmap_Texel_Scale;

   Set_Lightmap_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Lightmap_Scale
     (Self  : Godot.GeometryInstance3D.GeometryInstance3D;
      Scale : Godot.GeometryInstance3D.LightmapScale) is
      Scale_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GeometryInstance3D.LightmapScale'Enum_Rep (Scale);
   begin
      Runtime.Call (Set_Lightmap_Scale_Bind, "GeometryInstance3D", "set_lightmap_scale", 2462696582,
         Godot.Handle (Self), [Scale_Argument'Address], System.Null_Address);
   end Set_Lightmap_Scale;

   Get_Lightmap_Scale_Bind : Runtime.Method_Cache;

   function Get_Lightmap_Scale
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.LightmapScale is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Lightmap_Scale_Bind, "GeometryInstance3D", "get_lightmap_scale", 798767852,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GeometryInstance3D.LightmapScale'Enum_Val (Result);
   end Get_Lightmap_Scale;

   Set_Gi_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Gi_Mode (Self : Godot.GeometryInstance3D.GeometryInstance3D; Mode : Godot.GeometryInstance3D.GIMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.GeometryInstance3D.GIMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Gi_Mode_Bind, "GeometryInstance3D", "set_gi_mode", 2548557163, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Gi_Mode;

   Get_Gi_Mode_Bind : Runtime.Method_Cache;

   function Get_Gi_Mode (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.GIMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Gi_Mode_Bind, "GeometryInstance3D", "get_gi_mode", 2188566509, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GeometryInstance3D.GIMode'Enum_Val (Result);
   end Get_Gi_Mode;

   Set_Ignore_Occlusion_Culling_Bind : Runtime.Method_Cache;

   procedure Set_Ignore_Occlusion_Culling
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Ignore_Culling : Boolean) is
      Ignore_Culling_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ignore_Culling);
   begin
      Runtime.Call (Set_Ignore_Occlusion_Culling_Bind, "GeometryInstance3D", "set_ignore_occlusion_culling",
         2586408642, Godot.Handle (Self), [Ignore_Culling_Argument'Address], System.Null_Address);
   end Set_Ignore_Occlusion_Culling;

   Is_Ignoring_Occlusion_Culling_Bind : Runtime.Method_Cache;

   function Is_Ignoring_Occlusion_Culling (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ignoring_Occlusion_Culling_Bind, "GeometryInstance3D", "is_ignoring_occlusion_culling",
         2240911060, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ignoring_Occlusion_Culling;

   Set_Custom_Aabb_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Aabb (Self : Godot.GeometryInstance3D.GeometryInstance3D; Aabb_Value : Godot.AABB) is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Set_Custom_Aabb_Bind, "GeometryInstance3D", "set_custom_aabb", 259215842, Godot.Handle (Self),
         [Aabb_Value_Argument'Address], System.Null_Address);
   end Set_Custom_Aabb;

   Get_Custom_Aabb_Bind : Runtime.Method_Cache;

   function Get_Custom_Aabb (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Custom_Aabb_Bind, "GeometryInstance3D", "get_custom_aabb", 1068685055, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Custom_Aabb;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.VisualInstance3D.Get_Aabb
          (Extended, Get_Aabb_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GeometryInstance3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GeometryInstance3D", Godot.GeometryInstance3D.GeometryInstance3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GeometryInstance3D;
