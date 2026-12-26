--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.InputEventFromWindow;

package Godot.InputEventWithModifiers is

   type InputEventWithModifiers is new Godot.InputEventFromWindow.InputEventFromWindow with null record;

   procedure Set_Command_Or_Control_Autoremap
     (Self   : Godot.InputEventWithModifiers.InputEventWithModifiers;
      Enable : Boolean);

   function Is_Command_Or_Control_Autoremap
     (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean;

   function Is_Command_Or_Control_Pressed
     (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean;

   procedure Set_Alt_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers; Pressed : Boolean);

   function Is_Alt_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean;

   procedure Set_Shift_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers; Pressed : Boolean);

   function Is_Shift_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean;

   procedure Set_Ctrl_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers; Pressed : Boolean);

   function Is_Ctrl_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean;

   procedure Set_Meta_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers; Pressed : Boolean);

   function Is_Meta_Pressed (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Boolean;

   function Get_Modifiers_Mask
     (Self : Godot.InputEventWithModifiers.InputEventWithModifiers) return Godot.Global_Scope.KeyModifierMask;

   --  Make Extended, an Ada type derived from InputEventWithModifiers, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventWithModifiers.InputEventWithModifiers with private;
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

end Godot.InputEventWithModifiers;
