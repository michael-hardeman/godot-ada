--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.ArrayMesh;
limited with Godot.InputEvent;
limited with Godot.Material;
limited with Godot.Mesh;
limited with Godot.MeshConvexDecompositionSettings;
limited with Godot.Skin;
limited with Godot.SkinReference;

package Godot.MeshInstance3D is

   type MeshInstance3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   --  A new MeshInstance3D, like MeshInstance3D.new () in GDScript.
   function Create return MeshInstance3D'Class;

   procedure Set_Mesh (Self : Godot.MeshInstance3D.MeshInstance3D; Mesh_Value : Godot.Mesh.Mesh'Class);

   function Get_Mesh (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.Mesh.Mesh'Class;

   procedure Set_Skeleton_Path (Self : Godot.MeshInstance3D.MeshInstance3D; Skeleton_Path : Godot.NodePath);

   function Get_Skeleton_Path (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.NodePath;

   procedure Set_Skin (Self : Godot.MeshInstance3D.MeshInstance3D; Skin_Value : Godot.Skin.Skin'Class);

   function Get_Skin (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.Skin.Skin'Class;

   function Get_Skin_Reference
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.SkinReference.SkinReference'Class;

   function Get_Surface_Override_Material_Count (Self : Godot.MeshInstance3D.MeshInstance3D) return Integer;

   procedure Set_Surface_Override_Material
     (Self           : Godot.MeshInstance3D.MeshInstance3D;
      Surface        : Integer;
      Material_Value : Godot.Material.Material'Class);

   function Get_Surface_Override_Material
     (Self    : Godot.MeshInstance3D.MeshInstance3D;
      Surface : Integer) return Godot.Material.Material'Class;

   function Get_Active_Material
     (Self    : Godot.MeshInstance3D.MeshInstance3D;
      Surface : Integer) return Godot.Material.Material'Class;

   procedure Create_Trimesh_Collision (Self : Godot.MeshInstance3D.MeshInstance3D);

   procedure Create_Convex_Collision
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Clean    : Boolean := True;
      Simplify : Boolean := False);

   procedure Create_Multiple_Convex_Collisions
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Settings : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings'Class);

   --  Create_Multiple_Convex_Collisions with Settings at its default.
   procedure Create_Multiple_Convex_Collisions (Self : Godot.MeshInstance3D.MeshInstance3D);

   function Get_Blend_Shape_Count (Self : Godot.MeshInstance3D.MeshInstance3D) return Integer;

   function Find_Blend_Shape_By_Name
     (Self : Godot.MeshInstance3D.MeshInstance3D;
      Name : Godot.StringName) return Integer;

   function Get_Blend_Shape_Value
     (Self            : Godot.MeshInstance3D.MeshInstance3D;
      Blend_Shape_Idx : Integer) return Float;

   procedure Set_Blend_Shape_Value
     (Self            : Godot.MeshInstance3D.MeshInstance3D;
      Blend_Shape_Idx : Integer;
      Value           : Float);

   procedure Create_Debug_Tangents (Self : Godot.MeshInstance3D.MeshInstance3D);

   function Bake_Mesh_From_Current_Blend_Shape_Mix
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Existing : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Bake_Mesh_From_Current_Blend_Shape_Mix with Existing at its default.
   function Bake_Mesh_From_Current_Blend_Shape_Mix
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.ArrayMesh.ArrayMesh'Class;

   function Bake_Mesh_From_Current_Skeleton_Pose
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Existing : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Bake_Mesh_From_Current_Skeleton_Pose with Existing at its default.
   function Bake_Mesh_From_Current_Skeleton_Pose
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Make Extended, an Ada type derived from MeshInstance3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshInstance3D.MeshInstance3D with private;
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

      package Shared is new Godot.Classes (Extended, Name, "MeshInstance3D", Runs_In_Editor, Notification);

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

end Godot.MeshInstance3D;
