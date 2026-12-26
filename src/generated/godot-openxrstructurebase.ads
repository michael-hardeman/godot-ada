--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.OpenXRStructureBase is

   type OpenXRStructureBase is new Godot.RefCounted.RefCounted with null record;

   --  A new OpenXRStructureBase, like OpenXRStructureBase.new () in GDScript.
   function Create return OpenXRStructureBase'Class;

   function Get_Header
     (Self : Godot.OpenXRStructureBase.OpenXRStructureBase;
      Next : Interfaces.Unsigned_64) return Interfaces.Unsigned_64;

   function Get_Structure_Type (Self : Godot.OpenXRStructureBase.OpenXRStructureBase) return Interfaces.Unsigned_64;

   procedure Set_Next
     (Self   : Godot.OpenXRStructureBase.OpenXRStructureBase;
      Entity : Godot.OpenXRStructureBase.OpenXRStructureBase'Class);

   function Get_Next
     (Self : Godot.OpenXRStructureBase.OpenXRStructureBase)
     return Godot.OpenXRStructureBase.OpenXRStructureBase'Class;

   --  Make Extended, an Ada type derived from OpenXRStructureBase, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRStructureBase.OpenXRStructureBase with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Header :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64 := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRStructureBase;
