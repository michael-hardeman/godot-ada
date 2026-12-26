--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.InputEvent;

package Godot.InputMap is

   type InputMap is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return InputMap;

   --  A new InputMap, like InputMap.new () in GDScript.
   function Create return InputMap'Class;

   function Has_Action (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Boolean;

   function Get_Actions (Self : Godot.InputMap.InputMap) return Godot.GArray;

   procedure Add_Action
     (Self     : Godot.InputMap.InputMap;
      Action   : Godot.StringName;
      Deadzone : Float := 0.2);

   procedure Erase_Action (Self : Godot.InputMap.InputMap; Action : Godot.StringName);

   function Get_Action_Description (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Godot.GString;

   procedure Action_Set_Deadzone
     (Self     : Godot.InputMap.InputMap;
      Action   : Godot.StringName;
      Deadzone : Float);

   function Action_Get_Deadzone (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Float;

   procedure Action_Add_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class);

   function Action_Has_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class) return Boolean;

   procedure Action_Erase_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class);

   procedure Action_Erase_Events (Self : Godot.InputMap.InputMap; Action : Godot.StringName);

   function Action_Get_Events (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Godot.GArray;

   function Event_Is_Action
     (Self        : Godot.InputMap.InputMap;
      Event       : Godot.InputEvent.InputEvent'Class;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   procedure Load_From_Project_Settings (Self : Godot.InputMap.InputMap);

   --  Make Extended, an Ada type derived from InputMap, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputMap.InputMap with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.InputMap;
