--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.InputEventMouse;

package Godot.InputEventMouseButton is

   type InputEventMouseButton is new Godot.InputEventMouse.InputEventMouse with null record;

   --  A new InputEventMouseButton, like InputEventMouseButton.new () in GDScript.
   function Create return InputEventMouseButton'Class;

   procedure Set_Factor (Self : Godot.InputEventMouseButton.InputEventMouseButton; Factor : Float);

   function Get_Factor (Self : Godot.InputEventMouseButton.InputEventMouseButton) return Float;

   procedure Set_Button_Index
     (Self         : Godot.InputEventMouseButton.InputEventMouseButton;
      Button_Index : Godot.Global_Scope.MouseButton);

   function Get_Button_Index
     (Self : Godot.InputEventMouseButton.InputEventMouseButton) return Godot.Global_Scope.MouseButton;

   procedure Set_Pressed (Self : Godot.InputEventMouseButton.InputEventMouseButton; Pressed : Boolean);

   procedure Set_Canceled (Self : Godot.InputEventMouseButton.InputEventMouseButton; Canceled : Boolean);

   procedure Set_Double_Click (Self : Godot.InputEventMouseButton.InputEventMouseButton; Double_Click : Boolean);

   function Is_Double_Click (Self : Godot.InputEventMouseButton.InputEventMouseButton) return Boolean;

   --  Make Extended, an Ada type derived from InputEventMouseButton, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventMouseButton.InputEventMouseButton with private;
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

end Godot.InputEventMouseButton;
