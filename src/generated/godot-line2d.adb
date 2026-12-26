--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Curve;
with Godot.Gradient;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Node;

package body Godot.Line2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Line2D.Line2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Line2D'Class is
   begin
      return Line2D'Class (Runtime.Construct_Object ("Line2D", Line2D'Tag, Counted => False));
   end Create;

   Set_Points_Bind : Runtime.Method_Cache;

   procedure Set_Points (Self : Godot.Line2D.Line2D; Points : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Set_Points_Bind, "Line2D", "set_points", 1509147220, Godot.Handle (Self),
         [Points.Value.Native'Address], System.Null_Address);
   end Set_Points;

   Get_Points_Bind : Runtime.Method_Cache;

   function Get_Points (Self : Godot.Line2D.Line2D) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Points_Bind, "Line2D", "get_points", 2961356807, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Points;

   Set_Point_Position_Bind : Runtime.Method_Cache;

   procedure Set_Point_Position
     (Self     : Godot.Line2D.Line2D;
      Index    : Integer;
      Position : Godot.Vector2) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Point_Position_Bind, "Line2D", "set_point_position", 163021252, Godot.Handle (Self),
         [Index_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Set_Point_Position;

   Get_Point_Position_Bind : Runtime.Method_Cache;

   function Get_Point_Position (Self : Godot.Line2D.Line2D; Index : Integer) return Godot.Vector2 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_Position_Bind, "Line2D", "get_point_position", 2299179447, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Point_Position;

   Get_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Point_Count (Self : Godot.Line2D.Line2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Point_Count_Bind, "Line2D", "get_point_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Point_Count;

   Add_Point_Bind : Runtime.Method_Cache;

   procedure Add_Point
     (Self     : Godot.Line2D.Line2D;
      Position : Godot.Vector2;
      Index    : Integer := -1) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Add_Point_Bind, "Line2D", "add_point", 2654014372, Godot.Handle (Self),
         [Position_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Add_Point;

   Remove_Point_Bind : Runtime.Method_Cache;

   procedure Remove_Point (Self : Godot.Line2D.Line2D; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Point_Bind, "Line2D", "remove_point", 1286410249, Godot.Handle (Self),
         [Index_Argument'Address], System.Null_Address);
   end Remove_Point;

   Clear_Points_Bind : Runtime.Method_Cache;

   procedure Clear_Points (Self : Godot.Line2D.Line2D) is
   begin
      Runtime.Call (Clear_Points_Bind, "Line2D", "clear_points", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Points;

   Set_Closed_Bind : Runtime.Method_Cache;

   procedure Set_Closed (Self : Godot.Line2D.Line2D; Closed : Boolean) is
      Closed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Closed);
   begin
      Runtime.Call (Set_Closed_Bind, "Line2D", "set_closed", 2586408642, Godot.Handle (Self),
         [Closed_Argument'Address], System.Null_Address);
   end Set_Closed;

   Is_Closed_Bind : Runtime.Method_Cache;

   function Is_Closed (Self : Godot.Line2D.Line2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Closed_Bind, "Line2D", "is_closed", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Closed;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.Line2D.Line2D; Width : Float) is
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
   begin
      Runtime.Call (Set_Width_Bind, "Line2D", "set_width", 373806689, Godot.Handle (Self), [Width_Argument'Address],
         System.Null_Address);
   end Set_Width;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.Line2D.Line2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Width_Bind, "Line2D", "get_width", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Width;

   Set_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Curve (Self : Godot.Line2D.Line2D; Curve_Value : Godot.Curve.Curve'Class) is
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Curve_Bind, "Line2D", "set_curve", 270443179, Godot.Handle (Self),
         [Curve_Value_Argument'Address], System.Null_Address);
   end Set_Curve;

   Get_Curve_Bind : Runtime.Method_Cache;

   function Get_Curve (Self : Godot.Line2D.Line2D) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Curve_Bind, "Line2D", "get_curve", 2460114913, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Counted => True, Owned => True));
   end Get_Curve;

   Set_Default_Color_Bind : Runtime.Method_Cache;

   procedure Set_Default_Color (Self : Godot.Line2D.Line2D; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Default_Color_Bind, "Line2D", "set_default_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Default_Color;

   Get_Default_Color_Bind : Runtime.Method_Cache;

   function Get_Default_Color (Self : Godot.Line2D.Line2D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Default_Color_Bind, "Line2D", "get_default_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Default_Color;

   Set_Gradient_Bind : Runtime.Method_Cache;

   procedure Set_Gradient (Self : Godot.Line2D.Line2D; Color : Godot.Gradient.Gradient'Class) is
      Color_Argument : aliased constant System.Address := Godot.Handle (Color);
   begin
      Runtime.Call (Set_Gradient_Bind, "Line2D", "set_gradient", 2756054477, Godot.Handle (Self),
         [Color_Argument'Address], System.Null_Address);
   end Set_Gradient;

   Get_Gradient_Bind : Runtime.Method_Cache;

   function Get_Gradient (Self : Godot.Line2D.Line2D) return Godot.Gradient.Gradient'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Gradient_Bind, "Line2D", "get_gradient", 132272999, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Gradient.Gradient'Class (Runtime.Wrap (Result, Godot.Gradient.Gradient'Tag, Counted => True,
         Owned => True));
   end Get_Gradient;

   Set_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Texture (Self : Godot.Line2D.Line2D; Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Texture_Bind, "Line2D", "set_texture", 4051416890, Godot.Handle (Self),
         [Texture_Argument'Address], System.Null_Address);
   end Set_Texture;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture (Self : Godot.Line2D.Line2D) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Bind, "Line2D", "get_texture", 3635182373, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Counted => True,
         Owned => True));
   end Get_Texture;

   Set_Texture_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Mode (Self : Godot.Line2D.Line2D; Mode : Godot.Line2D.LineTextureMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Line2D.LineTextureMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Texture_Mode_Bind, "Line2D", "set_texture_mode", 1952559516, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Texture_Mode;

   Get_Texture_Mode_Bind : Runtime.Method_Cache;

   function Get_Texture_Mode (Self : Godot.Line2D.Line2D) return Godot.Line2D.LineTextureMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Mode_Bind, "Line2D", "get_texture_mode", 2341040722, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Line2D.LineTextureMode'Enum_Val (Result);
   end Get_Texture_Mode;

   Set_Joint_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Mode (Self : Godot.Line2D.Line2D; Mode : Godot.Line2D.LineJointMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Line2D.LineJointMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Joint_Mode_Bind, "Line2D", "set_joint_mode", 604292979, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Joint_Mode;

   Get_Joint_Mode_Bind : Runtime.Method_Cache;

   function Get_Joint_Mode (Self : Godot.Line2D.Line2D) return Godot.Line2D.LineJointMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Mode_Bind, "Line2D", "get_joint_mode", 2546544037, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Line2D.LineJointMode'Enum_Val (Result);
   end Get_Joint_Mode;

   Set_Begin_Cap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Begin_Cap_Mode (Self : Godot.Line2D.Line2D; Mode : Godot.Line2D.LineCapMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Line2D.LineCapMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Begin_Cap_Mode_Bind, "Line2D", "set_begin_cap_mode", 1669024546, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Begin_Cap_Mode;

   Get_Begin_Cap_Mode_Bind : Runtime.Method_Cache;

   function Get_Begin_Cap_Mode (Self : Godot.Line2D.Line2D) return Godot.Line2D.LineCapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Begin_Cap_Mode_Bind, "Line2D", "get_begin_cap_mode", 1107511441, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Line2D.LineCapMode'Enum_Val (Result);
   end Get_Begin_Cap_Mode;

   Set_End_Cap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_End_Cap_Mode (Self : Godot.Line2D.Line2D; Mode : Godot.Line2D.LineCapMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Line2D.LineCapMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_End_Cap_Mode_Bind, "Line2D", "set_end_cap_mode", 1669024546, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_End_Cap_Mode;

   Get_End_Cap_Mode_Bind : Runtime.Method_Cache;

   function Get_End_Cap_Mode (Self : Godot.Line2D.Line2D) return Godot.Line2D.LineCapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_End_Cap_Mode_Bind, "Line2D", "get_end_cap_mode", 1107511441, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Line2D.LineCapMode'Enum_Val (Result);
   end Get_End_Cap_Mode;

   Set_Sharp_Limit_Bind : Runtime.Method_Cache;

   procedure Set_Sharp_Limit (Self : Godot.Line2D.Line2D; Limit : Float) is
      Limit_Argument : aliased constant Long_Float := Long_Float (Limit);
   begin
      Runtime.Call (Set_Sharp_Limit_Bind, "Line2D", "set_sharp_limit", 373806689, Godot.Handle (Self),
         [Limit_Argument'Address], System.Null_Address);
   end Set_Sharp_Limit;

   Get_Sharp_Limit_Bind : Runtime.Method_Cache;

   function Get_Sharp_Limit (Self : Godot.Line2D.Line2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sharp_Limit_Bind, "Line2D", "get_sharp_limit", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sharp_Limit;

   Set_Round_Precision_Bind : Runtime.Method_Cache;

   procedure Set_Round_Precision (Self : Godot.Line2D.Line2D; Precision : Integer) is
      Precision_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Precision);
   begin
      Runtime.Call (Set_Round_Precision_Bind, "Line2D", "set_round_precision", 1286410249, Godot.Handle (Self),
         [Precision_Argument'Address], System.Null_Address);
   end Set_Round_Precision;

   Get_Round_Precision_Bind : Runtime.Method_Cache;

   function Get_Round_Precision (Self : Godot.Line2D.Line2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Round_Precision_Bind, "Line2D", "get_round_precision", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Round_Precision;

   Set_Antialiased_Bind : Runtime.Method_Cache;

   procedure Set_Antialiased (Self : Godot.Line2D.Line2D; Antialiased : Boolean) is
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Set_Antialiased_Bind, "Line2D", "set_antialiased", 2586408642, Godot.Handle (Self),
         [Antialiased_Argument'Address], System.Null_Address);
   end Set_Antialiased;

   Get_Antialiased_Bind : Runtime.Method_Cache;

   function Get_Antialiased (Self : Godot.Line2D.Line2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Antialiased_Bind, "Line2D", "get_antialiased", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Antialiased;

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
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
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
         Class := Registry.New_Class (Name, "Line2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("Line2D", Godot.Line2D.Line2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Line2D;
