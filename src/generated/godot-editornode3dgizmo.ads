--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Node3DGizmo;
with Godot.Signals;
limited with Godot.Camera3D;
limited with Godot.EditorNode3DGizmoPlugin;
limited with Godot.Material;
limited with Godot.Mesh;
limited with Godot.Node;
limited with Godot.Node3D;
limited with Godot.SkinReference;
limited with Godot.TriangleMesh;

package Godot.EditorNode3DGizmo is

   type EditorNode3DGizmo is new Godot.Node3DGizmo.Node3DGizmo with null record;

   --  A new EditorNode3DGizmo, like EditorNode3DGizmo.new () in GDScript.
   function Create return EditorNode3DGizmo'Class;

   procedure Add_Lines
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Lines          : Godot.PackedVector3Array;
      Material_Value : Godot.Material.Material'Class;
      Billboard      : Boolean := False;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Add_Mesh
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Mesh_Value     : Godot.Mesh.Mesh'Class;
      Material_Value : Godot.Material.Material'Class;
      Transform      : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)),
        (0.0, 0.0, 0.0));
      Skeleton       : Godot.SkinReference.SkinReference'Class);

   --  Add_Mesh with Material_Value, Skeleton at their defaults.
   procedure Add_Mesh
     (Self       : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Transform  : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0)));

   procedure Add_Collision_Segments
     (Self     : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Segments : Godot.PackedVector3Array);

   procedure Add_Collision_Triangles
     (Self      : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Triangles : Godot.TriangleMesh.TriangleMesh'Class);

   procedure Add_Unscaled_Billboard
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Material_Value : Godot.Material.Material'Class;
      Default_Scale  : Float := 1.0;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Add_Handles
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Handles        : Godot.PackedVector3Array;
      Material_Value : Godot.Material.Material'Class;
      Ids            : Godot.PackedInt32Array;
      Billboard      : Boolean := False;
      Secondary      : Boolean := False);

   procedure Set_Node_3d (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Node_Value : Godot.Node.Node'Class);

   function Get_Node_3d (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Godot.Node3D.Node3D'Class;

   function Get_Plugin
     (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo)
     return Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class;

   procedure Clear (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo);

   procedure Set_Hidden (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Hidden : Boolean);

   function Is_Subgizmo_Selected (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Id : Integer) return Boolean;

   function Get_Subgizmo_Selection (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Godot.PackedInt32Array;

   function Is_Selected (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Boolean;

   --  Make Extended, an Ada type derived from EditorNode3DGizmo, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Redraw :
        access procedure
          (Self : in out Extended) := null;
      Get_Handle_Name :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Godot.GString := null;
      Is_Handle_Highlighted :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Boolean := null;
      Get_Handle_Value :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Godot.Variant := null;
      Begin_Handle_Action :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean) := null;
      Set_Handle :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean;
           Camera    : Godot.Camera3D.Camera3D'Class;
           Point     : Godot.Vector2) := null;
      Commit_Handle :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean) := null;
      Subgizmos_Intersect_Ray :
        access function
          (Self   : in out Extended;
           Camera : Godot.Camera3D.Camera3D'Class;
           Point  : Godot.Vector2)
          return Integer := null;
      Subgizmos_Intersect_Frustum :
        access function
          (Self    : in out Extended;
           Camera  : Godot.Camera3D.Camera3D'Class;
           Frustum : Godot.GArray)
          return Godot.PackedInt32Array := null;
      Set_Subgizmo_Transform :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Transform : Godot.Transform3D) := null;
      Get_Subgizmo_Transform :
        access function
          (Self : in out Extended;
           Id   : Integer)
          return Godot.Transform3D := null;
      Commit_Subgizmos :
        access procedure
          (Self     : in out Extended;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean) := null;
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

end Godot.EditorNode3DGizmo;
