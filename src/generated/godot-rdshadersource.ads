--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.RenderingDevice;

package Godot.RDShaderSource is

   type RDShaderSource is new Godot.RefCounted.RefCounted with null record;

   --  A new RDShaderSource, like RDShaderSource.new () in GDScript.
   function Create return RDShaderSource'Class;

   procedure Set_Stage_Source
     (Self   : Godot.RDShaderSource.RDShaderSource;
      Stage  : Godot.RenderingDevice.ShaderStage;
      Source : Godot.GString);

   function Get_Stage_Source
     (Self  : Godot.RDShaderSource.RDShaderSource;
      Stage : Godot.RenderingDevice.ShaderStage) return Godot.GString;

   procedure Set_Language
     (Self     : Godot.RDShaderSource.RDShaderSource;
      Language : Godot.RenderingDevice.ShaderLanguage);

   function Get_Language (Self : Godot.RDShaderSource.RDShaderSource) return Godot.RenderingDevice.ShaderLanguage;

   --  Make Extended, an Ada type derived from RDShaderSource, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDShaderSource.RDShaderSource with private;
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

end Godot.RDShaderSource;
