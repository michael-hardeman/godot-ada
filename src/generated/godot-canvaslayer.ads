--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
limited with Godot.InputEvent;

package Godot.CanvasLayer is

   type CanvasLayer is new Godot.Node.Node with null record;

   --  A new CanvasLayer, like CanvasLayer.new () in GDScript.
   function Create return CanvasLayer'Class;

   procedure Set_Layer (Self : Godot.CanvasLayer.CanvasLayer; Layer : Integer);

   function Get_Layer (Self : Godot.CanvasLayer.CanvasLayer) return Integer;

   procedure Set_Visible (Self : Godot.CanvasLayer.CanvasLayer; Visible : Boolean);

   function Is_Visible (Self : Godot.CanvasLayer.CanvasLayer) return Boolean;

   procedure Show (Self : Godot.CanvasLayer.CanvasLayer);

   procedure Hide (Self : Godot.CanvasLayer.CanvasLayer);

   procedure Set_Transform (Self : Godot.CanvasLayer.CanvasLayer; Transform : Godot.Transform2D);

   function Get_Transform (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Transform2D;

   function Get_Final_Transform (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Transform2D;

   procedure Set_Offset (Self : Godot.CanvasLayer.CanvasLayer; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Vector2;

   procedure Set_Rotation (Self : Godot.CanvasLayer.CanvasLayer; Radians : Float);

   function Get_Rotation (Self : Godot.CanvasLayer.CanvasLayer) return Float;

   procedure Set_Scale (Self : Godot.CanvasLayer.CanvasLayer; Scale : Godot.Vector2);

   function Get_Scale (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Vector2;

   procedure Set_Follow_Viewport (Self : Godot.CanvasLayer.CanvasLayer; Enable : Boolean);

   function Is_Following_Viewport (Self : Godot.CanvasLayer.CanvasLayer) return Boolean;

   procedure Set_Follow_Viewport_Scale (Self : Godot.CanvasLayer.CanvasLayer; Scale : Float);

   function Get_Follow_Viewport_Scale (Self : Godot.CanvasLayer.CanvasLayer) return Float;

   procedure Set_Custom_Viewport (Self : Godot.CanvasLayer.CanvasLayer; Viewport : Godot.Node.Node'Class);

   function Get_Custom_Viewport (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Node.Node'Class;

   function Get_Canvas (Self : Godot.CanvasLayer.CanvasLayer) return Godot.RID;

   --  Make Extended, an Ada type derived from CanvasLayer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CanvasLayer.CanvasLayer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.CanvasLayer;
