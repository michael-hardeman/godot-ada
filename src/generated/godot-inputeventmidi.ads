--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.InputEvent;

package Godot.InputEventMIDI is

   type InputEventMIDI is new Godot.InputEvent.InputEvent with null record;

   --  A new InputEventMIDI, like InputEventMIDI.new () in GDScript.
   function Create return InputEventMIDI'Class;

   procedure Set_Channel (Self : Godot.InputEventMIDI.InputEventMIDI; Channel : Integer);

   function Get_Channel (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   procedure Set_Message (Self : Godot.InputEventMIDI.InputEventMIDI; Message : Godot.Global_Scope.MIDIMessage);

   function Get_Message (Self : Godot.InputEventMIDI.InputEventMIDI) return Godot.Global_Scope.MIDIMessage;

   procedure Set_Pitch (Self : Godot.InputEventMIDI.InputEventMIDI; Pitch : Integer);

   function Get_Pitch (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   procedure Set_Velocity (Self : Godot.InputEventMIDI.InputEventMIDI; Velocity : Integer);

   function Get_Velocity (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   procedure Set_Instrument (Self : Godot.InputEventMIDI.InputEventMIDI; Instrument : Integer);

   function Get_Instrument (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   procedure Set_Pressure (Self : Godot.InputEventMIDI.InputEventMIDI; Pressure : Integer);

   function Get_Pressure (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   procedure Set_Controller_Number (Self : Godot.InputEventMIDI.InputEventMIDI; Controller_Number : Integer);

   function Get_Controller_Number (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   procedure Set_Controller_Value (Self : Godot.InputEventMIDI.InputEventMIDI; Controller_Value : Integer);

   function Get_Controller_Value (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   --  Make Extended, an Ada type derived from InputEventMIDI, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventMIDI.InputEventMIDI with private;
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

end Godot.InputEventMIDI;
