--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.InputEventWithModifiers;

package Godot.InputEventMouse is

   type InputEventMouse is new Godot.InputEventWithModifiers.InputEventWithModifiers with null record;

   procedure Set_Button_Mask
     (Self        : Godot.InputEventMouse.InputEventMouse;
      Button_Mask : Godot.Global_Scope.MouseButtonMask);

   function Get_Button_Mask (Self : Godot.InputEventMouse.InputEventMouse) return Godot.Global_Scope.MouseButtonMask;

   procedure Set_Position (Self : Godot.InputEventMouse.InputEventMouse; Position : Godot.Vector2);

   function Get_Position (Self : Godot.InputEventMouse.InputEventMouse) return Godot.Vector2;

   procedure Set_Global_Position (Self : Godot.InputEventMouse.InputEventMouse; Global_Position : Godot.Vector2);

   function Get_Global_Position (Self : Godot.InputEventMouse.InputEventMouse) return Godot.Vector2;

   --  Make Extended, an Ada type derived from InputEventMouse, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventMouse.InputEventMouse with private;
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

end Godot.InputEventMouse;
