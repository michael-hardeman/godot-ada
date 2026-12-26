--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;

package Godot.CollisionPolygon3D is

   type CollisionPolygon3D is new Godot.Node3D.Node3D with null record;

   --  A new CollisionPolygon3D, like CollisionPolygon3D.new () in GDScript.
   function Create return CollisionPolygon3D'Class;

   procedure Set_Depth (Self : Godot.CollisionPolygon3D.CollisionPolygon3D; Depth : Float);

   function Get_Depth (Self : Godot.CollisionPolygon3D.CollisionPolygon3D) return Float;

   procedure Set_Polygon (Self : Godot.CollisionPolygon3D.CollisionPolygon3D; Polygon : Godot.PackedVector2Array);

   function Get_Polygon (Self : Godot.CollisionPolygon3D.CollisionPolygon3D) return Godot.PackedVector2Array;

   procedure Set_Disabled (Self : Godot.CollisionPolygon3D.CollisionPolygon3D; Disabled : Boolean);

   function Is_Disabled (Self : Godot.CollisionPolygon3D.CollisionPolygon3D) return Boolean;

   procedure Set_Debug_Color (Self : Godot.CollisionPolygon3D.CollisionPolygon3D; Color_Value : Godot.Color);

   function Get_Debug_Color (Self : Godot.CollisionPolygon3D.CollisionPolygon3D) return Godot.Color;

   procedure Set_Enable_Debug_Fill (Self : Godot.CollisionPolygon3D.CollisionPolygon3D; Enable : Boolean);

   function Get_Enable_Debug_Fill (Self : Godot.CollisionPolygon3D.CollisionPolygon3D) return Boolean;

   procedure Set_Margin (Self : Godot.CollisionPolygon3D.CollisionPolygon3D; Margin : Float);

   function Get_Margin (Self : Godot.CollisionPolygon3D.CollisionPolygon3D) return Float;

   --  Make Extended, an Ada type derived from CollisionPolygon3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CollisionPolygon3D.CollisionPolygon3D with private;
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

end Godot.CollisionPolygon3D;
