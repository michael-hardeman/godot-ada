--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Curve;
with Godot.Gradient;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.ShaderMaterial;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.Trail3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Trail3D.Trail3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Trail3D'Class is
   begin
      return Trail3D'Class (Runtime.Construct_Object ("Trail3D", Trail3D'Tag, Counted => False));
   end Create;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.Trail3D.Trail3D; Width : Float) is
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
   begin
      Runtime.Call (Set_Width_Bind, "Trail3D", "set_width", 373806689, Godot.Handle (Self), [Width_Argument'Address],
         System.Null_Address);
   end Set_Width;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.Trail3D.Trail3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Width_Bind, "Trail3D", "get_width", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Width;

   Set_Width_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Width_Curve (Self : Godot.Trail3D.Trail3D; Curve_Value : Godot.Curve.Curve'Class) is
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Width_Curve_Bind, "Trail3D", "set_width_curve", 270443179, Godot.Handle (Self),
         [Curve_Value_Argument'Address], System.Null_Address);
   end Set_Width_Curve;

   Get_Width_Curve_Bind : Runtime.Method_Cache;

   function Get_Width_Curve (Self : Godot.Trail3D.Trail3D) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Width_Curve_Bind, "Trail3D", "get_width_curve", 2460114913, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Counted => True, Owned => True));
   end Get_Width_Curve;

   Set_Emitting_Bind : Runtime.Method_Cache;

   procedure Set_Emitting (Self : Godot.Trail3D.Trail3D; Emitting : Boolean) is
      Emitting_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Emitting);
   begin
      Runtime.Call (Set_Emitting_Bind, "Trail3D", "set_emitting", 2586408642, Godot.Handle (Self),
         [Emitting_Argument'Address], System.Null_Address);
   end Set_Emitting;

   Is_Emitting_Bind : Runtime.Method_Cache;

   function Is_Emitting (Self : Godot.Trail3D.Trail3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Emitting_Bind, "Trail3D", "is_emitting", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Emitting;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color (Self : Godot.Trail3D.Trail3D; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "Trail3D", "set_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Color;

   Get_Color_Bind : Runtime.Method_Cache;

   function Get_Color (Self : Godot.Trail3D.Trail3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Color_Bind, "Trail3D", "get_color", 3444240500, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Color;

   Set_Color_Gradient_Bind : Runtime.Method_Cache;

   procedure Set_Color_Gradient (Self : Godot.Trail3D.Trail3D; Gradient_Value : Godot.Gradient.Gradient'Class) is
      Gradient_Value_Argument : aliased constant System.Address := Godot.Handle (Gradient_Value);
   begin
      Runtime.Call (Set_Color_Gradient_Bind, "Trail3D", "set_color_gradient", 2756054477, Godot.Handle (Self),
         [Gradient_Value_Argument'Address], System.Null_Address);
   end Set_Color_Gradient;

   Get_Color_Gradient_Bind : Runtime.Method_Cache;

   function Get_Color_Gradient (Self : Godot.Trail3D.Trail3D) return Godot.Gradient.Gradient'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Color_Gradient_Bind, "Trail3D", "get_color_gradient", 132272999, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.Gradient'Class (Runtime.Wrap (Result, Godot.Gradient.Gradient'Tag, Counted => True,
         Owned => True));
   end Get_Color_Gradient;

   Set_Material_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Material_Mode (Self : Godot.Trail3D.Trail3D; Material_Mode : Godot.LineBase3D.MaterialMode) is
      Material_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.LineBase3D.MaterialMode'Enum_Rep (Material_Mode);
   begin
      Runtime.Call (Set_Material_Mode_Bind, "Trail3D", "set_material_mode", 838352442, Godot.Handle (Self),
         [Material_Mode_Argument'Address], System.Null_Address);
   end Set_Material_Mode;

   Get_Material_Mode_Bind : Runtime.Method_Cache;

   function Get_Material_Mode (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.MaterialMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Material_Mode_Bind, "Trail3D", "get_material_mode", 3506372543, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LineBase3D.MaterialMode'Enum_Val (Result);
   end Get_Material_Mode;

   Set_Material_Bind : Runtime.Method_Cache;

   procedure Set_Material (Self : Godot.Trail3D.Trail3D; Material : Godot.ShaderMaterial.ShaderMaterial'Class) is
      Material_Argument : aliased constant System.Address := Godot.Handle (Material);
   begin
      Runtime.Call (Set_Material_Bind, "Trail3D", "set_material", 1356176850, Godot.Handle (Self),
         [Material_Argument'Address], System.Null_Address);
   end Set_Material;

   Get_Material_Bind : Runtime.Method_Cache;

   function Get_Material (Self : Godot.Trail3D.Trail3D) return Godot.ShaderMaterial.ShaderMaterial'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Bind, "Trail3D", "get_material", 953001827, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ShaderMaterial.ShaderMaterial'Class (Runtime.Wrap (Result, Godot.ShaderMaterial.ShaderMaterial'Tag,
         Counted => True, Owned => True));
   end Get_Material;

   Set_Mesh_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Mesh_Alignment (Self : Godot.Trail3D.Trail3D; Alignment : Godot.LineBase3D.MeshAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.LineBase3D.MeshAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Mesh_Alignment_Bind, "Trail3D", "set_mesh_alignment", 1728914772, Godot.Handle (Self),
         [Alignment_Argument'Address], System.Null_Address);
   end Set_Mesh_Alignment;

   Get_Mesh_Alignment_Bind : Runtime.Method_Cache;

   function Get_Mesh_Alignment (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.MeshAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mesh_Alignment_Bind, "Trail3D", "get_mesh_alignment", 1842977196, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LineBase3D.MeshAlignment'Enum_Val (Result);
   end Get_Mesh_Alignment;

   Set_Tiling_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Tiling_Multiplier (Self : Godot.Trail3D.Trail3D; Tiling_Multiplier : Float) is
      Tiling_Multiplier_Argument : aliased constant Long_Float := Long_Float (Tiling_Multiplier);
   begin
      Runtime.Call (Set_Tiling_Multiplier_Bind, "Trail3D", "set_tiling_multiplier", 373806689, Godot.Handle (Self),
         [Tiling_Multiplier_Argument'Address], System.Null_Address);
   end Set_Tiling_Multiplier;

   Get_Tiling_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Tiling_Multiplier (Self : Godot.Trail3D.Trail3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tiling_Multiplier_Bind, "Trail3D", "get_tiling_multiplier", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tiling_Multiplier;

   Set_Tiling_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Tiling_Mode (Self : Godot.Trail3D.Trail3D; Tiling_Mode : Godot.LineBase3D.TilingMode) is
      Tiling_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.LineBase3D.TilingMode'Enum_Rep (Tiling_Mode);
   begin
      Runtime.Call (Set_Tiling_Mode_Bind, "Trail3D", "set_tiling_mode", 3386846958, Godot.Handle (Self),
         [Tiling_Mode_Argument'Address], System.Null_Address);
   end Set_Tiling_Mode;

   Get_Tiling_Mode_Bind : Runtime.Method_Cache;

   function Get_Tiling_Mode (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.TilingMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tiling_Mode_Bind, "Trail3D", "get_tiling_mode", 73744199, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LineBase3D.TilingMode'Enum_Val (Result);
   end Get_Tiling_Mode;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.Trail3D.Trail3D) is
   begin
      Runtime.Call (Clear_Bind, "Trail3D", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

   Set_Min_Section_Length_Bind : Runtime.Method_Cache;

   procedure Set_Min_Section_Length (Self : Godot.Trail3D.Trail3D; Min_Section_Length : Float) is
      Min_Section_Length_Argument : aliased constant Long_Float := Long_Float (Min_Section_Length);
   begin
      Runtime.Call (Set_Min_Section_Length_Bind, "Trail3D", "set_min_section_length", 373806689, Godot.Handle (Self),
         [Min_Section_Length_Argument'Address], System.Null_Address);
   end Set_Min_Section_Length;

   Get_Min_Section_Length_Bind : Runtime.Method_Cache;

   function Get_Min_Section_Length (Self : Godot.Trail3D.Trail3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Section_Length_Bind, "Trail3D", "get_min_section_length", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Min_Section_Length;

   Set_Limit_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Limit_Mode (Self : Godot.Trail3D.Trail3D; Limit_Mode : Godot.Trail3D.LimitMode) is
      Limit_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Trail3D.LimitMode'Enum_Rep (Limit_Mode);
   begin
      Runtime.Call (Set_Limit_Mode_Bind, "Trail3D", "set_limit_mode", 4181898111, Godot.Handle (Self),
         [Limit_Mode_Argument'Address], System.Null_Address);
   end Set_Limit_Mode;

   Get_Limit_Mode_Bind : Runtime.Method_Cache;

   function Get_Limit_Mode (Self : Godot.Trail3D.Trail3D) return Godot.Trail3D.LimitMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Limit_Mode_Bind, "Trail3D", "get_limit_mode", 2679766905, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Trail3D.LimitMode'Enum_Val (Result);
   end Get_Limit_Mode;

   Set_Lifetime_Bind : Runtime.Method_Cache;

   procedure Set_Lifetime (Self : Godot.Trail3D.Trail3D; Lifetime : Float) is
      Lifetime_Argument : aliased constant Long_Float := Long_Float (Lifetime);
   begin
      Runtime.Call (Set_Lifetime_Bind, "Trail3D", "set_lifetime", 373806689, Godot.Handle (Self),
         [Lifetime_Argument'Address], System.Null_Address);
   end Set_Lifetime;

   Get_Lifetime_Bind : Runtime.Method_Cache;

   function Get_Lifetime (Self : Godot.Trail3D.Trail3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lifetime_Bind, "Trail3D", "get_lifetime", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Lifetime;

   Set_Max_Length_Bind : Runtime.Method_Cache;

   procedure Set_Max_Length (Self : Godot.Trail3D.Trail3D; Max_Length : Float) is
      Max_Length_Argument : aliased constant Long_Float := Long_Float (Max_Length);
   begin
      Runtime.Call (Set_Max_Length_Bind, "Trail3D", "set_max_length", 373806689, Godot.Handle (Self),
         [Max_Length_Argument'Address], System.Null_Address);
   end Set_Max_Length;

   Get_Max_Length_Bind : Runtime.Method_Cache;

   function Get_Max_Length (Self : Godot.Trail3D.Trail3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Length_Bind, "Trail3D", "get_max_length", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Length;

   Set_Pin_Uv_Bind : Runtime.Method_Cache;

   procedure Set_Pin_Uv (Self : Godot.Trail3D.Trail3D; Pin_Uv : Boolean) is
      Pin_Uv_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pin_Uv);
   begin
      Runtime.Call (Set_Pin_Uv_Bind, "Trail3D", "set_pin_uv", 2586408642, Godot.Handle (Self),
         [Pin_Uv_Argument'Address], System.Null_Address);
   end Set_Pin_Uv;

   Get_Pin_Uv_Bind : Runtime.Method_Cache;

   function Get_Pin_Uv (Self : Godot.Trail3D.Trail3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Pin_Uv_Bind, "Trail3D", "get_pin_uv", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Get_Pin_Uv;

   Get_Current_Length_Bind : Runtime.Method_Cache;

   function Get_Current_Length (Self : Godot.Trail3D.Trail3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Current_Length_Bind, "Trail3D", "get_current_length", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Current_Length;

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
         Class := Registry.New_Class (Name, "Trail3D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Trail3D", Godot.Trail3D.Trail3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Trail3D;
