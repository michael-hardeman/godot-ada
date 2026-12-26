--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PrimitiveMesh;
with Godot.Signals;
with Interfaces;
limited with Godot.Curve;
limited with Godot.Material;

package Godot.TubeTrailMesh is

   type TubeTrailMesh is new Godot.PrimitiveMesh.PrimitiveMesh with null record;

   --  A new TubeTrailMesh, like TubeTrailMesh.new () in GDScript.
   function Create return TubeTrailMesh'Class;

   procedure Set_Radius (Self : Godot.TubeTrailMesh.TubeTrailMesh; Radius : Float);

   function Get_Radius (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Float;

   procedure Set_Radial_Steps (Self : Godot.TubeTrailMesh.TubeTrailMesh; Radial_Steps : Integer);

   function Get_Radial_Steps (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   procedure Set_Sections (Self : Godot.TubeTrailMesh.TubeTrailMesh; Sections : Integer);

   function Get_Sections (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   procedure Set_Section_Length (Self : Godot.TubeTrailMesh.TubeTrailMesh; Section_Length : Float);

   function Get_Section_Length (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Float;

   procedure Set_Section_Rings (Self : Godot.TubeTrailMesh.TubeTrailMesh; Section_Rings : Integer);

   function Get_Section_Rings (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   procedure Set_Cap_Top (Self : Godot.TubeTrailMesh.TubeTrailMesh; Cap_Top : Boolean);

   function Is_Cap_Top (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Boolean;

   procedure Set_Cap_Bottom (Self : Godot.TubeTrailMesh.TubeTrailMesh; Cap_Bottom : Boolean);

   function Is_Cap_Bottom (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Boolean;

   procedure Set_Curve (Self : Godot.TubeTrailMesh.TubeTrailMesh; Curve_Value : Godot.Curve.Curve'Class);

   function Get_Curve (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Godot.Curve.Curve'Class;

   --  Make Extended, an Ada type derived from TubeTrailMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TubeTrailMesh.TubeTrailMesh with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Create_Mesh_Array :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Surface_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Surface_Get_Array_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Surface_Get_Array_Index_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Surface_Get_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      Surface_Get_Blend_Shape_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      Surface_Get_Lods :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := null;
      Surface_Get_Format :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      Surface_Get_Primitive_Type :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      Surface_Set_Material :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := null;
      Surface_Get_Material :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := null;
      Get_Blend_Shape_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Blend_Shape_Name :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := null;
      Set_Blend_Shape_Name :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := null;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

      package Shared is new Godot.Classes (Extended, Name, "TubeTrailMesh", Runs_In_Editor, Notification);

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

end Godot.TubeTrailMesh;
