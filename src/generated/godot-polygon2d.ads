--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Polygon2D is

   type Polygon2D is new Godot.Node2D.Node2D with null record;

   --  A new Polygon2D, like Polygon2D.new () in GDScript.
   function Create return Polygon2D'Class;

   procedure Set_Polygon (Self : Godot.Polygon2D.Polygon2D; Polygon : Godot.PackedVector2Array);

   function Get_Polygon (Self : Godot.Polygon2D.Polygon2D) return Godot.PackedVector2Array;

   procedure Set_Uv (Self : Godot.Polygon2D.Polygon2D; Uv : Godot.PackedVector2Array);

   function Get_Uv (Self : Godot.Polygon2D.Polygon2D) return Godot.PackedVector2Array;

   procedure Set_Color (Self : Godot.Polygon2D.Polygon2D; Color_Value : Godot.Color);

   function Get_Color (Self : Godot.Polygon2D.Polygon2D) return Godot.Color;

   procedure Set_Polygons (Self : Godot.Polygon2D.Polygon2D; Polygons : Godot.GArray);

   function Get_Polygons (Self : Godot.Polygon2D.Polygon2D) return Godot.GArray;

   procedure Set_Vertex_Colors (Self : Godot.Polygon2D.Polygon2D; Vertex_Colors : Godot.PackedColorArray);

   function Get_Vertex_Colors (Self : Godot.Polygon2D.Polygon2D) return Godot.PackedColorArray;

   procedure Set_Texture (Self : Godot.Polygon2D.Polygon2D; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture (Self : Godot.Polygon2D.Polygon2D) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Texture_Offset (Self : Godot.Polygon2D.Polygon2D; Texture_Offset : Godot.Vector2);

   function Get_Texture_Offset (Self : Godot.Polygon2D.Polygon2D) return Godot.Vector2;

   procedure Set_Texture_Rotation (Self : Godot.Polygon2D.Polygon2D; Texture_Rotation : Float);

   function Get_Texture_Rotation (Self : Godot.Polygon2D.Polygon2D) return Float;

   procedure Set_Texture_Scale (Self : Godot.Polygon2D.Polygon2D; Texture_Scale : Godot.Vector2);

   function Get_Texture_Scale (Self : Godot.Polygon2D.Polygon2D) return Godot.Vector2;

   procedure Set_Invert_Enabled (Self : Godot.Polygon2D.Polygon2D; Invert : Boolean);

   function Get_Invert_Enabled (Self : Godot.Polygon2D.Polygon2D) return Boolean;

   procedure Set_Antialiased (Self : Godot.Polygon2D.Polygon2D; Antialiased : Boolean);

   function Get_Antialiased (Self : Godot.Polygon2D.Polygon2D) return Boolean;

   procedure Set_Invert_Border (Self : Godot.Polygon2D.Polygon2D; Invert_Border : Float);

   function Get_Invert_Border (Self : Godot.Polygon2D.Polygon2D) return Float;

   procedure Set_Offset (Self : Godot.Polygon2D.Polygon2D; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.Polygon2D.Polygon2D) return Godot.Vector2;

   procedure Add_Bone
     (Self    : Godot.Polygon2D.Polygon2D;
      Path    : Godot.NodePath;
      Weights : Godot.PackedFloat32Array);

   function Get_Bone_Count (Self : Godot.Polygon2D.Polygon2D) return Integer;

   function Get_Bone_Path (Self : Godot.Polygon2D.Polygon2D; Index : Integer) return Godot.NodePath;

   function Get_Bone_Weights (Self : Godot.Polygon2D.Polygon2D; Index : Integer) return Godot.PackedFloat32Array;

   procedure Erase_Bone (Self : Godot.Polygon2D.Polygon2D; Index : Integer);

   procedure Clear_Bones (Self : Godot.Polygon2D.Polygon2D);

   procedure Set_Bone_Path
     (Self  : Godot.Polygon2D.Polygon2D;
      Index : Integer;
      Path  : Godot.NodePath);

   procedure Set_Bone_Weights
     (Self    : Godot.Polygon2D.Polygon2D;
      Index   : Integer;
      Weights : Godot.PackedFloat32Array);

   procedure Set_Skeleton (Self : Godot.Polygon2D.Polygon2D; Skeleton : Godot.NodePath);

   function Get_Skeleton (Self : Godot.Polygon2D.Polygon2D) return Godot.NodePath;

   procedure Set_Internal_Vertex_Count (Self : Godot.Polygon2D.Polygon2D; Internal_Vertex_Count : Integer);

   function Get_Internal_Vertex_Count (Self : Godot.Polygon2D.Polygon2D) return Integer;

   --  Make Extended, an Ada type derived from Polygon2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Polygon2D.Polygon2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "Polygon2D", Runs_In_Editor, Notification);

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

end Godot.Polygon2D;
