--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEventFromWindow;

package Godot.InputEventScreenTouch is

   type InputEventScreenTouch is new Godot.InputEventFromWindow.InputEventFromWindow with null record;

   --  A new InputEventScreenTouch, like InputEventScreenTouch.new () in GDScript.
   function Create return InputEventScreenTouch'Class;

   procedure Set_Index (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Index : Integer);

   function Get_Index (Self : Godot.InputEventScreenTouch.InputEventScreenTouch) return Integer;

   procedure Set_Position (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Position : Godot.Vector2);

   function Get_Position (Self : Godot.InputEventScreenTouch.InputEventScreenTouch) return Godot.Vector2;

   procedure Set_Pressed (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Pressed : Boolean);

   procedure Set_Canceled (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Canceled : Boolean);

   procedure Set_Double_Tap (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Double_Tap : Boolean);

   function Is_Double_Tap (Self : Godot.InputEventScreenTouch.InputEventScreenTouch) return Boolean;

   procedure Set_Long_Press (Self : Godot.InputEventScreenTouch.InputEventScreenTouch; Long_Press : Boolean);

   function Is_Long_Press (Self : Godot.InputEventScreenTouch.InputEventScreenTouch) return Boolean;

   --  Make Extended, an Ada type derived from InputEventScreenTouch, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventScreenTouch.InputEventScreenTouch with private;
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

end Godot.InputEventScreenTouch;
