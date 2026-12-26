--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.InputEvent is

   type InputEvent is new Godot.Resource.Resource with null record;

   DEVICE_ID_EMULATION : constant := -1;
   DEVICE_ID_KEYBOARD : constant := 16;
   DEVICE_ID_MOUSE : constant := 32;

   procedure Set_Device (Self : Godot.InputEvent.InputEvent; Device : Integer);

   function Get_Device (Self : Godot.InputEvent.InputEvent) return Integer;

   function Is_Action
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   function Is_Action_Pressed
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Allow_Echo  : Boolean := False;
      Exact_Match : Boolean := False) return Boolean;

   function Is_Action_Released
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   function Get_Action_Strength
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float;

   function Is_Canceled (Self : Godot.InputEvent.InputEvent) return Boolean;

   function Is_Pressed (Self : Godot.InputEvent.InputEvent) return Boolean;

   function Is_Released (Self : Godot.InputEvent.InputEvent) return Boolean;

   function Is_Echo (Self : Godot.InputEvent.InputEvent) return Boolean;

   function As_Text (Self : Godot.InputEvent.InputEvent) return Godot.GString;

   function Is_Match
     (Self        : Godot.InputEvent.InputEvent;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := True) return Boolean;

   function Is_Action_Type (Self : Godot.InputEvent.InputEvent) return Boolean;

   function Accumulate
     (Self       : Godot.InputEvent.InputEvent;
      With_Event : Godot.InputEvent.InputEvent'Class) return Boolean;

   function Xformed_By
     (Self      : Godot.InputEvent.InputEvent;
      Xform     : Godot.Transform2D;
      Local_Ofs : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.InputEvent.InputEvent'Class;

   --  Make Extended, an Ada type derived from InputEvent, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEvent.InputEvent with private;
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

end Godot.InputEvent;
