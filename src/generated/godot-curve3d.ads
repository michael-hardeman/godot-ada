--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;

package Godot.Curve3D is

   type Curve3D is new Godot.Resource.Resource with null record;

   --  A new Curve3D, like Curve3D.new () in GDScript.
   function Create return Curve3D'Class;

   function Get_Point_Count (Self : Godot.Curve3D.Curve3D) return Integer;

   procedure Set_Point_Count (Self : Godot.Curve3D.Curve3D; Count : Integer);

   procedure Add_Point
     (Self      : Godot.Curve3D.Curve3D;
      Position  : Godot.Vector3;
      In_Value  : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0);
      Out_Value : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0);
      Index     : Integer := -1);

   procedure Set_Point_Position
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3);

   function Get_Point_Position (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3;

   procedure Set_Point_Tilt
     (Self : Godot.Curve3D.Curve3D;
      Idx  : Integer;
      Tilt : Float);

   function Get_Point_Tilt (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Float;

   procedure Set_Point_In
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3);

   function Get_Point_In (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3;

   procedure Set_Point_Out
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3);

   function Get_Point_Out (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3;

   procedure Remove_Point (Self : Godot.Curve3D.Curve3D; Idx : Integer);

   procedure Clear_Points (Self : Godot.Curve3D.Curve3D);

   function Sample
     (Self : Godot.Curve3D.Curve3D;
      Idx  : Integer;
      T    : Float) return Godot.Vector3;

   function Samplef (Self : Godot.Curve3D.Curve3D; Fofs : Float) return Godot.Vector3;

   procedure Set_Closed (Self : Godot.Curve3D.Curve3D; Closed : Boolean);

   function Is_Closed (Self : Godot.Curve3D.Curve3D) return Boolean;

   procedure Set_Bake_Interval (Self : Godot.Curve3D.Curve3D; Distance : Float);

   function Get_Bake_Interval (Self : Godot.Curve3D.Curve3D) return Float;

   procedure Set_Up_Vector_Enabled (Self : Godot.Curve3D.Curve3D; Enable : Boolean);

   function Is_Up_Vector_Enabled (Self : Godot.Curve3D.Curve3D) return Boolean;

   function Get_Baked_Length (Self : Godot.Curve3D.Curve3D) return Float;

   function Sample_Baked
     (Self   : Godot.Curve3D.Curve3D;
      Offset : Float := 0.0;
      Cubic  : Boolean := False) return Godot.Vector3;

   function Sample_Baked_With_Rotation
     (Self       : Godot.Curve3D.Curve3D;
      Offset     : Float := 0.0;
      Cubic      : Boolean := False;
      Apply_Tilt : Boolean := False) return Godot.Transform3D;

   function Sample_Baked_Up_Vector
     (Self       : Godot.Curve3D.Curve3D;
      Offset     : Float;
      Apply_Tilt : Boolean := False) return Godot.Vector3;

   function Get_Baked_Points (Self : Godot.Curve3D.Curve3D) return Godot.PackedVector3Array;

   function Get_Baked_Tilts (Self : Godot.Curve3D.Curve3D) return Godot.PackedFloat32Array;

   function Get_Baked_Up_Vectors (Self : Godot.Curve3D.Curve3D) return Godot.PackedVector3Array;

   function Get_Closest_Point (Self : Godot.Curve3D.Curve3D; To_Point : Godot.Vector3) return Godot.Vector3;

   function Get_Closest_Offset (Self : Godot.Curve3D.Curve3D; To_Point : Godot.Vector3) return Float;

   function Tessellate
     (Self              : Godot.Curve3D.Curve3D;
      Max_Stages        : Integer := 5;
      Tolerance_Degrees : Float := 4.0) return Godot.PackedVector3Array;

   function Tessellate_Even_Length
     (Self             : Godot.Curve3D.Curve3D;
      Max_Stages       : Integer := 5;
      Tolerance_Length : Float := 0.2) return Godot.PackedVector3Array;

   --  Make Extended, an Ada type derived from Curve3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Curve3D.Curve3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "Curve3D", Runs_In_Editor, Notification);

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

end Godot.Curve3D;
