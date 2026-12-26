--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.GodotInstance is

   type GodotInstance is new Godot.Object.Object with null record;

   function Start (Self : Godot.GodotInstance.GodotInstance) return Boolean;

   function Is_Started (Self : Godot.GodotInstance.GodotInstance) return Boolean;

   function Iteration (Self : Godot.GodotInstance.GodotInstance) return Boolean;

   procedure Focus_In (Self : Godot.GodotInstance.GodotInstance);

   procedure Focus_Out (Self : Godot.GodotInstance.GodotInstance);

   procedure Pause (Self : Godot.GodotInstance.GodotInstance);

   procedure Resume (Self : Godot.GodotInstance.GodotInstance);

   --  Make Extended, an Ada type derived from GodotInstance, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GodotInstance.GodotInstance with private;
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

end Godot.GodotInstance;
