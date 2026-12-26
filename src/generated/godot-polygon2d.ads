--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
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
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Polygon2D.Polygon2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Polygon2D;
