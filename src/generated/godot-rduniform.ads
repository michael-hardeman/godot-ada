--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.RenderingDevice;

package Godot.RDUniform is

   type RDUniform is new Godot.RefCounted.RefCounted with null record;

   --  A new RDUniform, like RDUniform.new () in GDScript.
   function Create return RDUniform'Class;

   procedure Set_Uniform_Type (Self : Godot.RDUniform.RDUniform; P_Member : Godot.RenderingDevice.UniformType);

   function Get_Uniform_Type (Self : Godot.RDUniform.RDUniform) return Godot.RenderingDevice.UniformType;

   procedure Set_Binding (Self : Godot.RDUniform.RDUniform; P_Member : Integer);

   function Get_Binding (Self : Godot.RDUniform.RDUniform) return Integer;

   procedure Add_Id (Self : Godot.RDUniform.RDUniform; Id : Godot.RID);

   procedure Clear_Ids (Self : Godot.RDUniform.RDUniform);

   function Get_Ids (Self : Godot.RDUniform.RDUniform) return Godot.GArray;

   --  Make Extended, an Ada type derived from RDUniform, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDUniform.RDUniform with private;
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

end Godot.RDUniform;
