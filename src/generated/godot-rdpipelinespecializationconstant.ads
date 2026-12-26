--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.RDPipelineSpecializationConstant is

   type RDPipelineSpecializationConstant is new Godot.RefCounted.RefCounted with null record;

   --  A new RDPipelineSpecializationConstant, like RDPipelineSpecializationConstant.new () in GDScript.
   function Create return RDPipelineSpecializationConstant'Class;

   procedure Set_Value
     (Self  : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant;
      Value : Godot.Variant);

   function Get_Value
     (Self : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant) return Godot.Variant;

   procedure Set_Constant_Id
     (Self        : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant;
      Constant_Id : Interfaces.Unsigned_32);

   function Get_Constant_Id
     (Self : Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from RDPipelineSpecializationConstant, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDPipelineSpecializationConstant.RDPipelineSpecializationConstant with private;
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

end Godot.RDPipelineSpecializationConstant;
