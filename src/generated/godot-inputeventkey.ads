--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.InputEventWithModifiers;

package Godot.InputEventKey is

   type InputEventKey is new Godot.InputEventWithModifiers.InputEventWithModifiers with null record;

   --  A new InputEventKey, like InputEventKey.new () in GDScript.
   function Create return InputEventKey'Class;

   procedure Set_Pressed (Self : Godot.InputEventKey.InputEventKey; Pressed : Boolean);

   procedure Set_Keycode (Self : Godot.InputEventKey.InputEventKey; Keycode : Godot.Global_Scope.Key);

   function Get_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   procedure Set_Physical_Keycode
     (Self             : Godot.InputEventKey.InputEventKey;
      Physical_Keycode : Godot.Global_Scope.Key);

   function Get_Physical_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   procedure Set_Key_Label (Self : Godot.InputEventKey.InputEventKey; Key_Label : Godot.Global_Scope.Key);

   function Get_Key_Label (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   procedure Set_Unicode (Self : Godot.InputEventKey.InputEventKey; Unicode : Wide_Wide_Character);

   function Get_Unicode (Self : Godot.InputEventKey.InputEventKey) return Wide_Wide_Character;

   procedure Set_Location (Self : Godot.InputEventKey.InputEventKey; Location : Godot.Global_Scope.KeyLocation);

   function Get_Location (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.KeyLocation;

   procedure Set_Echo (Self : Godot.InputEventKey.InputEventKey; Echo : Boolean);

   function Get_Keycode_With_Modifiers (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   function Get_Physical_Keycode_With_Modifiers
     (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   function Get_Key_Label_With_Modifiers (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   function As_Text_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.GString;

   function As_Text_Physical_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.GString;

   function As_Text_Key_Label (Self : Godot.InputEventKey.InputEventKey) return Godot.GString;

   function As_Text_Location (Self : Godot.InputEventKey.InputEventKey) return Godot.GString;

   --  Make Extended, an Ada type derived from InputEventKey, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventKey.InputEventKey with private;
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

end Godot.InputEventKey;
