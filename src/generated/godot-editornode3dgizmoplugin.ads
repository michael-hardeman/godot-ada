--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Camera3D;
limited with Godot.EditorNode3DGizmo;
limited with Godot.Node3D;
limited with Godot.StandardMaterial3D;
limited with Godot.Texture2D;

package Godot.EditorNode3DGizmoPlugin is

   type EditorNode3DGizmoPlugin is new Godot.Resource.Resource with null record;

   --  A new EditorNode3DGizmoPlugin, like EditorNode3DGizmoPlugin.new () in GDScript.
   function Create return EditorNode3DGizmoPlugin'Class;

   procedure Create_Material
     (Self             : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name             : Godot.GString;
      Color_Value      : Godot.Color;
      Billboard        : Boolean := False;
      On_Top           : Boolean := False;
      Use_Vertex_Color : Boolean := False);

   procedure Create_Icon_Material
     (Self        : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name        : Godot.GString;
      Texture     : Godot.Texture2D.Texture2D'Class;
      On_Top      : Boolean := False;
      Color_Value : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Create_Handle_Material
     (Self      : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name      : Godot.GString;
      Billboard : Boolean := False;
      Texture   : Godot.Texture2D.Texture2D'Class);

   --  Create_Handle_Material with Texture at its default.
   procedure Create_Handle_Material
     (Self      : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name      : Godot.GString;
      Billboard : Boolean := False);

   procedure Add_Material
     (Self     : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name     : Godot.GString;
      Material : Godot.StandardMaterial3D.StandardMaterial3D'Class);

   function Get_Material
     (Self  : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name  : Godot.GString;
      Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class)
     return Godot.StandardMaterial3D.StandardMaterial3D'Class;

   --  Get_Material with Gizmo at its default.
   function Get_Material
     (Self : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name : Godot.GString) return Godot.StandardMaterial3D.StandardMaterial3D'Class;

   --  Make Extended, an Ada type derived from EditorNode3DGizmoPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Has_Gizmo :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Boolean := null;
      Create_Gizmo :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class := null;
      Get_Gizmo_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Priority :
        access function
          (Self : in out Extended)
          return Integer := null;
      Can_Be_Hidden :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Is_Selectable_When_Hidden :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Can_Commit_Handle_On_Click :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Redraw :
        access procedure
          (Self  : in out Extended;
           Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class) := null;
      Get_Handle_Name :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.GString := null;
      Is_Handle_Highlighted :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Boolean := null;
      Get_Handle_Value :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.Variant := null;
      Begin_Handle_Action :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean) := null;
      Set_Handle :
        access procedure
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id  : Integer;
           Secondary  : Boolean;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2) := null;
      Commit_Handle :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean) := null;
      Subgizmos_Intersect_Ray :
        access function
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2)
          return Integer := null;
      Subgizmos_Intersect_Frustum :
        access function
          (Self           : in out Extended;
           Gizmo          : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Frustum_Planes : Godot.GArray)
          return Godot.PackedInt32Array := null;
      Get_Subgizmo_Transform :
        access function
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer)
          return Godot.Transform3D := null;
      Set_Subgizmo_Transform :
        access procedure
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer;
           Transform   : Godot.Transform3D) := null;
      Commit_Subgizmos :
        access procedure
          (Self     : in out Extended;
           Gizmo    : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "EditorNode3DGizmoPlugin", Runs_In_Editor, Notification);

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

end Godot.EditorNode3DGizmoPlugin;
