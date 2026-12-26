--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEventFromWindow;

package Godot.InputEventScreenDrag is

   type InputEventScreenDrag is new Godot.InputEventFromWindow.InputEventFromWindow with null record;

   --  A new InputEventScreenDrag, like InputEventScreenDrag.new () in GDScript.
   function Create return InputEventScreenDrag'Class;

   procedure Set_Index (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Index : Integer);

   function Get_Index (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Integer;

   procedure Set_Tilt (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Tilt : Godot.Vector2);

   function Get_Tilt (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2;

   procedure Set_Pressure (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Pressure : Float);

   function Get_Pressure (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Float;

   procedure Set_Pen_Inverted (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Pen_Inverted : Boolean);

   function Get_Pen_Inverted (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Boolean;

   procedure Set_Position (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Position : Godot.Vector2);

   function Get_Position (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2;

   procedure Set_Relative (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Relative : Godot.Vector2);

   function Get_Relative (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2;

   procedure Set_Screen_Relative (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Relative : Godot.Vector2);

   function Get_Screen_Relative (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2;

   procedure Set_Velocity (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Velocity : Godot.Vector2);

   function Get_Velocity (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2;

   procedure Set_Screen_Velocity (Self : Godot.InputEventScreenDrag.InputEventScreenDrag; Velocity : Godot.Vector2);

   function Get_Screen_Velocity (Self : Godot.InputEventScreenDrag.InputEventScreenDrag) return Godot.Vector2;

   --  Make Extended, an Ada type derived from InputEventScreenDrag, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventScreenDrag.InputEventScreenDrag with private;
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

end Godot.InputEventScreenDrag;
