--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEventMouse;

package Godot.InputEventMouseMotion is

   type InputEventMouseMotion is new Godot.InputEventMouse.InputEventMouse with null record;

   --  A new InputEventMouseMotion, like InputEventMouseMotion.new () in GDScript.
   function Create return InputEventMouseMotion'Class;

   procedure Set_Tilt (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Tilt : Godot.Vector2);

   function Get_Tilt (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   procedure Set_Pressure (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Pressure : Float);

   function Get_Pressure (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Float;

   procedure Set_Pen_Inverted (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Pen_Inverted : Boolean);

   function Get_Pen_Inverted (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Boolean;

   procedure Set_Relative (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Relative : Godot.Vector2);

   function Get_Relative (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   procedure Set_Screen_Relative (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Relative : Godot.Vector2);

   function Get_Screen_Relative (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   procedure Set_Velocity (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Velocity : Godot.Vector2);

   function Get_Velocity (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   procedure Set_Screen_Velocity (Self : Godot.InputEventMouseMotion.InputEventMouseMotion; Velocity : Godot.Vector2);

   function Get_Screen_Velocity (Self : Godot.InputEventMouseMotion.InputEventMouseMotion) return Godot.Vector2;

   --  Make Extended, an Ada type derived from InputEventMouseMotion, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventMouseMotion.InputEventMouseMotion with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.InputEventMouseMotion;
