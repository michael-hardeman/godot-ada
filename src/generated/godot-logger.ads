--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.Logger is

   type Logger is new Godot.RefCounted.RefCounted with null record;

   type ErrorType is
     (ERROR_TYPE_ERROR,
      ERROR_TYPE_WARNING,
      ERROR_TYPE_SCRIPT,
      ERROR_TYPE_SHADER);
   for ErrorType use
     (ERROR_TYPE_ERROR => 0,
      ERROR_TYPE_WARNING => 1,
      ERROR_TYPE_SCRIPT => 2,
      ERROR_TYPE_SHADER => 3);
   for ErrorType'Size use 64;

   --  A new Logger, like Logger.new () in GDScript.
   function Create return Logger'Class;

   --  Make Extended, an Ada type derived from Logger, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Logger.Logger with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Log_Error :
        access procedure
          (Self              : in out Extended;
           Function_Value    : Godot.GString;
           File              : Godot.GString;
           Line              : Integer;
           Code              : Godot.GString;
           Rationale         : Godot.GString;
           Editor_Notify     : Boolean;
           Error_Type        : Integer;
           Script_Backtraces : Godot.GArray) := null;
      Log_Message :
        access procedure
          (Self    : in out Extended;
           Message : Godot.GString;
           Error   : Boolean) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Logger;
