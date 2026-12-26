--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CanvasItem;
with Godot.Node;
limited with Godot.InputEvent;

package Godot.Node2D is

   type Node2D is new Godot.CanvasItem.CanvasItem with null record;

   --  A new Node2D, like Node2D.new () in GDScript.
   function Create return Node2D'Class;

   procedure Set_Position (Self : Godot.Node2D.Node2D; Position : Godot.Vector2);

   procedure Set_Rotation (Self : Godot.Node2D.Node2D; Radians : Float);

   procedure Set_Rotation_Degrees (Self : Godot.Node2D.Node2D; Degrees : Float);

   procedure Set_Skew (Self : Godot.Node2D.Node2D; Radians : Float);

   procedure Set_Scale (Self : Godot.Node2D.Node2D; Scale : Godot.Vector2);

   function Get_Position (Self : Godot.Node2D.Node2D) return Godot.Vector2;

   function Get_Rotation (Self : Godot.Node2D.Node2D) return Float;

   function Get_Rotation_Degrees (Self : Godot.Node2D.Node2D) return Float;

   function Get_Skew (Self : Godot.Node2D.Node2D) return Float;

   function Get_Scale (Self : Godot.Node2D.Node2D) return Godot.Vector2;

   procedure Rotate (Self : Godot.Node2D.Node2D; Radians : Float);

   procedure Move_Local_X
     (Self        : Godot.Node2D.Node2D;
      Delta_Value : Float;
      Scaled      : Boolean := False);

   procedure Move_Local_Y
     (Self        : Godot.Node2D.Node2D;
      Delta_Value : Float;
      Scaled      : Boolean := False);

   procedure Translate (Self : Godot.Node2D.Node2D; Offset : Godot.Vector2);

   procedure Global_Translate (Self : Godot.Node2D.Node2D; Offset : Godot.Vector2);

   procedure Apply_Scale (Self : Godot.Node2D.Node2D; Ratio : Godot.Vector2);

   procedure Set_Global_Position (Self : Godot.Node2D.Node2D; Position : Godot.Vector2);

   function Get_Global_Position (Self : Godot.Node2D.Node2D) return Godot.Vector2;

   procedure Set_Global_Rotation (Self : Godot.Node2D.Node2D; Radians : Float);

   procedure Set_Global_Rotation_Degrees (Self : Godot.Node2D.Node2D; Degrees : Float);

   function Get_Global_Rotation (Self : Godot.Node2D.Node2D) return Float;

   function Get_Global_Rotation_Degrees (Self : Godot.Node2D.Node2D) return Float;

   procedure Set_Global_Skew (Self : Godot.Node2D.Node2D; Radians : Float);

   function Get_Global_Skew (Self : Godot.Node2D.Node2D) return Float;

   procedure Set_Global_Scale (Self : Godot.Node2D.Node2D; Scale : Godot.Vector2);

   function Get_Global_Scale (Self : Godot.Node2D.Node2D) return Godot.Vector2;

   procedure Set_Transform (Self : Godot.Node2D.Node2D; Xform : Godot.Transform2D);

   procedure Set_Global_Transform (Self : Godot.Node2D.Node2D; Xform : Godot.Transform2D);

   procedure Look_At (Self : Godot.Node2D.Node2D; Point : Godot.Vector2);

   function Get_Angle_To (Self : Godot.Node2D.Node2D; Point : Godot.Vector2) return Float;

   function To_Local (Self : Godot.Node2D.Node2D; Global_Point : Godot.Vector2) return Godot.Vector2;

   function To_Global (Self : Godot.Node2D.Node2D; Local_Point : Godot.Vector2) return Godot.Vector2;

   function Get_Relative_Transform_To_Parent
     (Self   : Godot.Node2D.Node2D;
      Parent : Godot.Node.Node'Class) return Godot.Transform2D;

   --  Make Extended, an Ada type derived from Node2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Node2D.Node2D with private;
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

end Godot.Node2D;
