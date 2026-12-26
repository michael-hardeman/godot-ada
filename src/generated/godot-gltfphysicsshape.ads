--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.CollisionShape3D;
limited with Godot.ImporterMesh;
limited with Godot.Shape3D;

package Godot.GLTFPhysicsShape is

   type GLTFPhysicsShape is new Godot.Resource.Resource with null record;

   --  A new GLTFPhysicsShape, like GLTFPhysicsShape.new () in GDScript.
   function Create return GLTFPhysicsShape'Class;

   function From_Node
     (Shape_Node : Godot.CollisionShape3D.CollisionShape3D'Class)
     return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   function To_Node
     (Self         : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Cache_Shapes : Boolean := False) return Godot.CollisionShape3D.CollisionShape3D'Class;

   function From_Resource
     (Shape_Resource : Godot.Shape3D.Shape3D'Class) return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   function To_Resource
     (Self         : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Cache_Shapes : Boolean := False) return Godot.Shape3D.Shape3D'Class;

   function From_Dictionary
     (Dictionary_Value : Godot.Dictionary) return Godot.GLTFPhysicsShape.GLTFPhysicsShape'Class;

   function To_Dictionary (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.Dictionary;

   function Get_Shape_Type (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.GString;

   procedure Set_Shape_Type (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Shape_Type : Godot.GString);

   function Get_Size (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.Vector3;

   procedure Set_Size (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Size : Godot.Vector3);

   function Get_Radius (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Float;

   procedure Set_Radius (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Radius : Float);

   function Get_Height (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Float;

   procedure Set_Height (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Height : Float);

   function Get_Is_Trigger (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Boolean;

   procedure Set_Is_Trigger (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Is_Trigger : Boolean);

   function Get_Mesh_Index (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Integer;

   procedure Set_Mesh_Index (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape; Mesh_Index : Integer);

   function Get_Importer_Mesh
     (Self : Godot.GLTFPhysicsShape.GLTFPhysicsShape) return Godot.ImporterMesh.ImporterMesh'Class;

   procedure Set_Importer_Mesh
     (Self          : Godot.GLTFPhysicsShape.GLTFPhysicsShape;
      Importer_Mesh : Godot.ImporterMesh.ImporterMesh'Class);

   --  Make Extended, an Ada type derived from GLTFPhysicsShape, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFPhysicsShape.GLTFPhysicsShape with private;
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

      package Shared is new Godot.Classes (Extended, Name, "GLTFPhysicsShape", Runs_In_Editor, Notification);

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

end Godot.GLTFPhysicsShape;
