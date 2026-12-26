--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MeshInstance3D;
with Godot.Node;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;

package Godot.SoftBody3D is

   type SoftBody3D is new Godot.MeshInstance3D.MeshInstance3D with null record;

   type DisableMode is
     (DISABLE_MODE_REMOVE,
      DISABLE_MODE_KEEP_ACTIVE);
   for DisableMode use
     (DISABLE_MODE_REMOVE => 0,
      DISABLE_MODE_KEEP_ACTIVE => 1);
   for DisableMode'Size use 64;

   --  A new SoftBody3D, like SoftBody3D.new () in GDScript.
   function Create return SoftBody3D'Class;

   function Get_Physics_Rid (Self : Godot.SoftBody3D.SoftBody3D) return Godot.RID;

   procedure Set_Collision_Mask (Self : Godot.SoftBody3D.SoftBody3D; Collision_Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.SoftBody3D.SoftBody3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Layer (Self : Godot.SoftBody3D.SoftBody3D; Collision_Layer : Interfaces.Unsigned_32);

   function Get_Collision_Layer (Self : Godot.SoftBody3D.SoftBody3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.SoftBody3D.SoftBody3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.SoftBody3D.SoftBody3D; Layer_Number : Integer) return Boolean;

   procedure Set_Collision_Layer_Value
     (Self         : Godot.SoftBody3D.SoftBody3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Layer_Value (Self : Godot.SoftBody3D.SoftBody3D; Layer_Number : Integer) return Boolean;

   procedure Set_Parent_Collision_Ignore
     (Self                    : Godot.SoftBody3D.SoftBody3D;
      Parent_Collision_Ignore : Godot.NodePath);

   function Get_Parent_Collision_Ignore (Self : Godot.SoftBody3D.SoftBody3D) return Godot.NodePath;

   procedure Set_Disable_Mode (Self : Godot.SoftBody3D.SoftBody3D; Mode : Godot.SoftBody3D.DisableMode);

   function Get_Disable_Mode (Self : Godot.SoftBody3D.SoftBody3D) return Godot.SoftBody3D.DisableMode;

   --  Godot types: the result is Array[PhysicsBody3D].
   function Get_Collision_Exceptions (Self : Godot.SoftBody3D.SoftBody3D) return Godot.GArray;

   procedure Add_Collision_Exception_With (Self : Godot.SoftBody3D.SoftBody3D; Body_Value : Godot.Node.Node'Class);

   procedure Remove_Collision_Exception_With (Self : Godot.SoftBody3D.SoftBody3D; Body_Value : Godot.Node.Node'Class);

   procedure Set_Simulation_Precision (Self : Godot.SoftBody3D.SoftBody3D; Simulation_Precision : Integer);

   function Get_Simulation_Precision (Self : Godot.SoftBody3D.SoftBody3D) return Integer;

   procedure Set_Total_Mass (Self : Godot.SoftBody3D.SoftBody3D; Mass : Float);

   function Get_Total_Mass (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Linear_Stiffness (Self : Godot.SoftBody3D.SoftBody3D; Linear_Stiffness : Float);

   function Get_Linear_Stiffness (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Shrinking_Factor (Self : Godot.SoftBody3D.SoftBody3D; Shrinking_Factor : Float);

   function Get_Shrinking_Factor (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Pressure_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Pressure_Coefficient : Float);

   function Get_Pressure_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Damping_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Damping_Coefficient : Float);

   function Get_Damping_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Drag_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Drag_Coefficient : Float);

   function Get_Drag_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   function Get_Point_Transform (Self : Godot.SoftBody3D.SoftBody3D; Point_Index : Integer) return Godot.Vector3;

   procedure Apply_Impulse
     (Self        : Godot.SoftBody3D.SoftBody3D;
      Point_Index : Integer;
      Impulse     : Godot.Vector3);

   procedure Apply_Force
     (Self        : Godot.SoftBody3D.SoftBody3D;
      Point_Index : Integer;
      Force       : Godot.Vector3);

   procedure Apply_Central_Impulse (Self : Godot.SoftBody3D.SoftBody3D; Impulse : Godot.Vector3);

   procedure Apply_Central_Force (Self : Godot.SoftBody3D.SoftBody3D; Force : Godot.Vector3);

   procedure Set_Point_Pinned
     (Self            : Godot.SoftBody3D.SoftBody3D;
      Point_Index     : Integer;
      Pinned          : Boolean;
      Attachment_Path : Godot.NodePath := "";
      Insert_At       : Integer := -1);

   function Is_Point_Pinned (Self : Godot.SoftBody3D.SoftBody3D; Point_Index : Integer) return Boolean;

   function Get_Point_Count (Self : Godot.SoftBody3D.SoftBody3D) return Integer;

   procedure Set_Ray_Pickable (Self : Godot.SoftBody3D.SoftBody3D; Ray_Pickable : Boolean);

   function Is_Ray_Pickable (Self : Godot.SoftBody3D.SoftBody3D) return Boolean;

   --  Make Extended, an Ada type derived from SoftBody3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SoftBody3D.SoftBody3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "SoftBody3D", Runs_In_Editor, Notification);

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

end Godot.SoftBody3D;
