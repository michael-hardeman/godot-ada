--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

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
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Curve3D;
