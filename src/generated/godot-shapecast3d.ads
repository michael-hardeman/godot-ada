--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.CollisionObject3D;
limited with Godot.InputEvent;
limited with Godot.Resource;
limited with Godot.Shape3D;

package Godot.ShapeCast3D is

   type ShapeCast3D is new Godot.Node3D.Node3D with null record;

   --  A new ShapeCast3D, like ShapeCast3D.new () in GDScript.
   function Create return ShapeCast3D'Class;

   procedure Resource_Changed (Self : Godot.ShapeCast3D.ShapeCast3D; Resource_Value : Godot.Resource.Resource'Class);

   procedure Set_Enabled (Self : Godot.ShapeCast3D.ShapeCast3D; Enabled : Boolean);

   function Is_Enabled (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   procedure Set_Shape (Self : Godot.ShapeCast3D.ShapeCast3D; Shape : Godot.Shape3D.Shape3D'Class);

   function Get_Shape (Self : Godot.ShapeCast3D.ShapeCast3D) return Godot.Shape3D.Shape3D'Class;

   procedure Set_Target_Position (Self : Godot.ShapeCast3D.ShapeCast3D; Local_Point : Godot.Vector3);

   function Get_Target_Position (Self : Godot.ShapeCast3D.ShapeCast3D) return Godot.Vector3;

   procedure Set_Margin (Self : Godot.ShapeCast3D.ShapeCast3D; Margin : Float);

   function Get_Margin (Self : Godot.ShapeCast3D.ShapeCast3D) return Float;

   procedure Set_Max_Results (Self : Godot.ShapeCast3D.ShapeCast3D; Max_Results : Integer);

   function Get_Max_Results (Self : Godot.ShapeCast3D.ShapeCast3D) return Integer;

   function Is_Colliding (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   function Get_Collision_Count (Self : Godot.ShapeCast3D.ShapeCast3D) return Integer;

   procedure Force_Shapecast_Update (Self : Godot.ShapeCast3D.ShapeCast3D);

   function Get_Collider (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Godot.Object.Object'Class;

   function Get_Collider_Rid (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Godot.RID;

   function Get_Collider_Shape (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Integer;

   function Get_Collision_Point (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Godot.Vector3;

   function Get_Collision_Normal (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Godot.Vector3;

   function Get_Closest_Collision_Safe_Fraction (Self : Godot.ShapeCast3D.ShapeCast3D) return Float;

   function Get_Closest_Collision_Unsafe_Fraction (Self : Godot.ShapeCast3D.ShapeCast3D) return Float;

   procedure Add_Exception_Rid (Self : Godot.ShapeCast3D.ShapeCast3D; Rid_Value : Godot.RID);

   procedure Add_Exception
     (Self : Godot.ShapeCast3D.ShapeCast3D;
      Node : Godot.CollisionObject3D.CollisionObject3D'Class);

   procedure Remove_Exception_Rid (Self : Godot.ShapeCast3D.ShapeCast3D; Rid_Value : Godot.RID);

   procedure Remove_Exception
     (Self : Godot.ShapeCast3D.ShapeCast3D;
      Node : Godot.CollisionObject3D.CollisionObject3D'Class);

   procedure Clear_Exceptions (Self : Godot.ShapeCast3D.ShapeCast3D);

   procedure Set_Collision_Mask (Self : Godot.ShapeCast3D.ShapeCast3D; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.ShapeCast3D.ShapeCast3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.ShapeCast3D.ShapeCast3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.ShapeCast3D.ShapeCast3D; Layer_Number : Integer) return Boolean;

   procedure Set_Exclude_Parent_Body (Self : Godot.ShapeCast3D.ShapeCast3D; Mask : Boolean);

   function Get_Exclude_Parent_Body (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   procedure Set_Collide_With_Areas (Self : Godot.ShapeCast3D.ShapeCast3D; Enable : Boolean);

   function Is_Collide_With_Areas_Enabled (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   procedure Set_Collide_With_Bodies (Self : Godot.ShapeCast3D.ShapeCast3D; Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   function Get_Collision_Result (Self : Godot.ShapeCast3D.ShapeCast3D) return Godot.GArray;

   procedure Set_Debug_Shape_Custom_Color
     (Self                     : Godot.ShapeCast3D.ShapeCast3D;
      Debug_Shape_Custom_Color : Godot.Color);

   function Get_Debug_Shape_Custom_Color (Self : Godot.ShapeCast3D.ShapeCast3D) return Godot.Color;

   --  Make Extended, an Ada type derived from ShapeCast3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ShapeCast3D.ShapeCast3D with private;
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

      package Shared is new Godot.Classes (Extended, Name, "ShapeCast3D", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ShapeCast3D;
