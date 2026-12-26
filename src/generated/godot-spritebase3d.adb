--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BaseMaterial3D;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.TriangleMesh;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.SpriteBase3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SpriteBase3D.SpriteBase3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Centered_Bind : Runtime.Method_Cache;

   procedure Set_Centered (Self : Godot.SpriteBase3D.SpriteBase3D; Centered : Boolean) is
      Centered_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Centered);
   begin
      Runtime.Call (Set_Centered_Bind, "SpriteBase3D", "set_centered", 2586408642, Godot.Handle (Self),
         [Centered_Argument'Address], System.Null_Address);
   end Set_Centered;

   Is_Centered_Bind : Runtime.Method_Cache;

   function Is_Centered (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Centered_Bind, "SpriteBase3D", "is_centered", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Centered;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset (Self : Godot.SpriteBase3D.SpriteBase3D; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Offset_Bind, "SpriteBase3D", "set_offset", 743155724, Godot.Handle (Self),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Bind, "SpriteBase3D", "get_offset", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset;

   Set_Flip_H_Bind : Runtime.Method_Cache;

   procedure Set_Flip_H (Self : Godot.SpriteBase3D.SpriteBase3D; Flip_H : Boolean) is
      Flip_H_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_H);
   begin
      Runtime.Call (Set_Flip_H_Bind, "SpriteBase3D", "set_flip_h", 2586408642, Godot.Handle (Self),
         [Flip_H_Argument'Address], System.Null_Address);
   end Set_Flip_H;

   Is_Flipped_H_Bind : Runtime.Method_Cache;

   function Is_Flipped_H (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Flipped_H_Bind, "SpriteBase3D", "is_flipped_h", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Flipped_H;

   Set_Flip_V_Bind : Runtime.Method_Cache;

   procedure Set_Flip_V (Self : Godot.SpriteBase3D.SpriteBase3D; Flip_V : Boolean) is
      Flip_V_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_V);
   begin
      Runtime.Call (Set_Flip_V_Bind, "SpriteBase3D", "set_flip_v", 2586408642, Godot.Handle (Self),
         [Flip_V_Argument'Address], System.Null_Address);
   end Set_Flip_V;

   Is_Flipped_V_Bind : Runtime.Method_Cache;

   function Is_Flipped_V (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Flipped_V_Bind, "SpriteBase3D", "is_flipped_v", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Flipped_V;

   Set_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Modulate (Self : Godot.SpriteBase3D.SpriteBase3D; Modulate : Godot.Color) is
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Modulate_Bind, "SpriteBase3D", "set_modulate", 2920490490, Godot.Handle (Self),
         [Modulate_Argument'Address], System.Null_Address);
   end Set_Modulate;

   Get_Modulate_Bind : Runtime.Method_Cache;

   function Get_Modulate (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Modulate_Bind, "SpriteBase3D", "get_modulate", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Modulate;

   Set_Render_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Render_Priority (Self : Godot.SpriteBase3D.SpriteBase3D; Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Render_Priority_Bind, "SpriteBase3D", "set_render_priority", 1286410249, Godot.Handle (Self),
         [Priority_Argument'Address], System.Null_Address);
   end Set_Render_Priority;

   Get_Render_Priority_Bind : Runtime.Method_Cache;

   function Get_Render_Priority (Self : Godot.SpriteBase3D.SpriteBase3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Render_Priority_Bind, "SpriteBase3D", "get_render_priority", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Render_Priority;

   Set_Pixel_Size_Bind : Runtime.Method_Cache;

   procedure Set_Pixel_Size (Self : Godot.SpriteBase3D.SpriteBase3D; Pixel_Size : Float) is
      Pixel_Size_Argument : aliased constant Long_Float := Long_Float (Pixel_Size);
   begin
      Runtime.Call (Set_Pixel_Size_Bind, "SpriteBase3D", "set_pixel_size", 373806689, Godot.Handle (Self),
         [Pixel_Size_Argument'Address], System.Null_Address);
   end Set_Pixel_Size;

   Get_Pixel_Size_Bind : Runtime.Method_Cache;

   function Get_Pixel_Size (Self : Godot.SpriteBase3D.SpriteBase3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pixel_Size_Bind, "SpriteBase3D", "get_pixel_size", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pixel_Size;

   Set_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Axis (Self : Godot.SpriteBase3D.SpriteBase3D; Axis : Godot.Vector3_Axis) is
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Vector3_Axis'Enum_Rep (Axis);
   begin
      Runtime.Call (Set_Axis_Bind, "SpriteBase3D", "set_axis", 1144690656, Godot.Handle (Self),
         [Axis_Argument'Address], System.Null_Address);
   end Set_Axis;

   Get_Axis_Bind : Runtime.Method_Cache;

   function Get_Axis (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Vector3_Axis is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Axis_Bind, "SpriteBase3D", "get_axis", 3050976882, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Vector3_Axis'Enum_Val (Result);
   end Get_Axis;

   Set_Draw_Flag_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Flag
     (Self    : Godot.SpriteBase3D.SpriteBase3D;
      Flag    : Godot.SpriteBase3D.DrawFlags;
      Enabled : Boolean) is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.SpriteBase3D.DrawFlags'Enum_Rep (Flag);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Draw_Flag_Bind, "SpriteBase3D", "set_draw_flag", 1135633219, Godot.Handle (Self),
         [Flag_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Set_Draw_Flag;

   Get_Draw_Flag_Bind : Runtime.Method_Cache;

   function Get_Draw_Flag
     (Self : Godot.SpriteBase3D.SpriteBase3D;
      Flag : Godot.SpriteBase3D.DrawFlags) return Boolean is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.SpriteBase3D.DrawFlags'Enum_Rep (Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Draw_Flag_Bind, "SpriteBase3D", "get_draw_flag", 1733036628, Godot.Handle (Self),
         [Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Draw_Flag;

   Set_Alpha_Cut_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Cut_Mode (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.SpriteBase3D.AlphaCutMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.SpriteBase3D.AlphaCutMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Alpha_Cut_Mode_Bind, "SpriteBase3D", "set_alpha_cut_mode", 227561226, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Alpha_Cut_Mode;

   Get_Alpha_Cut_Mode_Bind : Runtime.Method_Cache;

   function Get_Alpha_Cut_Mode (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.SpriteBase3D.AlphaCutMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alpha_Cut_Mode_Bind, "SpriteBase3D", "get_alpha_cut_mode", 336003791, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SpriteBase3D.AlphaCutMode'Enum_Val (Result);
   end Get_Alpha_Cut_Mode;

   Set_Alpha_Scissor_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Scissor_Threshold (Self : Godot.SpriteBase3D.SpriteBase3D; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Alpha_Scissor_Threshold_Bind, "SpriteBase3D", "set_alpha_scissor_threshold", 373806689,
         Godot.Handle (Self), [Threshold_Argument'Address], System.Null_Address);
   end Set_Alpha_Scissor_Threshold;

   Get_Alpha_Scissor_Threshold_Bind : Runtime.Method_Cache;

   function Get_Alpha_Scissor_Threshold (Self : Godot.SpriteBase3D.SpriteBase3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Scissor_Threshold_Bind, "SpriteBase3D", "get_alpha_scissor_threshold", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Scissor_Threshold;

   Set_Alpha_Hash_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Hash_Scale (Self : Godot.SpriteBase3D.SpriteBase3D; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Alpha_Hash_Scale_Bind, "SpriteBase3D", "set_alpha_hash_scale", 373806689, Godot.Handle (Self),
         [Threshold_Argument'Address], System.Null_Address);
   end Set_Alpha_Hash_Scale;

   Get_Alpha_Hash_Scale_Bind : Runtime.Method_Cache;

   function Get_Alpha_Hash_Scale (Self : Godot.SpriteBase3D.SpriteBase3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Hash_Scale_Bind, "SpriteBase3D", "get_alpha_hash_scale", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Hash_Scale;

   Set_Alpha_Antialiasing_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Antialiasing
     (Self     : Godot.SpriteBase3D.SpriteBase3D;
      Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing) is
      Alpha_Aa_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.AlphaAntiAliasing'Enum_Rep (Alpha_Aa);
   begin
      Runtime.Call (Set_Alpha_Antialiasing_Bind, "SpriteBase3D", "set_alpha_antialiasing", 3212649852,
         Godot.Handle (Self), [Alpha_Aa_Argument'Address], System.Null_Address);
   end Set_Alpha_Antialiasing;

   Get_Alpha_Antialiasing_Bind : Runtime.Method_Cache;

   function Get_Alpha_Antialiasing
     (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.AlphaAntiAliasing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alpha_Antialiasing_Bind, "SpriteBase3D", "get_alpha_antialiasing", 2889939400,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.AlphaAntiAliasing'Enum_Val (Result);
   end Get_Alpha_Antialiasing;

   Set_Alpha_Antialiasing_Edge_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.SpriteBase3D.SpriteBase3D; Edge : Float) is
      Edge_Argument : aliased constant Long_Float := Long_Float (Edge);
   begin
      Runtime.Call (Set_Alpha_Antialiasing_Edge_Bind, "SpriteBase3D", "set_alpha_antialiasing_edge", 373806689,
         Godot.Handle (Self), [Edge_Argument'Address], System.Null_Address);
   end Set_Alpha_Antialiasing_Edge;

   Get_Alpha_Antialiasing_Edge_Bind : Runtime.Method_Cache;

   function Get_Alpha_Antialiasing_Edge (Self : Godot.SpriteBase3D.SpriteBase3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Antialiasing_Edge_Bind, "SpriteBase3D", "get_alpha_antialiasing_edge", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Antialiasing_Edge;

   Set_Billboard_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Billboard_Mode (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.BaseMaterial3D.BillboardMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.BillboardMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Billboard_Mode_Bind, "SpriteBase3D", "set_billboard_mode", 4202036497, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Billboard_Mode;

   Get_Billboard_Mode_Bind : Runtime.Method_Cache;

   function Get_Billboard_Mode (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.BillboardMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Billboard_Mode_Bind, "SpriteBase3D", "get_billboard_mode", 1283840139, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.BillboardMode'Enum_Val (Result);
   end Get_Billboard_Mode;

   Set_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Filter (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.BaseMaterial3D.TextureFilter) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.TextureFilter'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Texture_Filter_Bind, "SpriteBase3D", "set_texture_filter", 22904437, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Texture_Filter;

   Get_Texture_Filter_Bind : Runtime.Method_Cache;

   function Get_Texture_Filter (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.TextureFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Filter_Bind, "SpriteBase3D", "get_texture_filter", 3289213076, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.TextureFilter'Enum_Val (Result);
   end Get_Texture_Filter;

   Get_Item_Rect_Bind : Runtime.Method_Cache;

   function Get_Item_Rect (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Item_Rect_Bind, "SpriteBase3D", "get_item_rect", 1639390495, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Item_Rect;

   Generate_Triangle_Mesh_Bind : Runtime.Method_Cache;

   function Generate_Triangle_Mesh
     (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.TriangleMesh.TriangleMesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Triangle_Mesh_Bind, "SpriteBase3D", "generate_triangle_mesh", 3476533166,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TriangleMesh.TriangleMesh'Class (Runtime.Wrap (Result, Godot.TriangleMesh.TriangleMesh'Tag,
         Counted => True, Owned => True));
   end Generate_Triangle_Mesh;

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
         Class := Registry.New_Class (Name, "SpriteBase3D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("SpriteBase3D", Godot.SpriteBase3D.SpriteBase3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.SpriteBase3D;
