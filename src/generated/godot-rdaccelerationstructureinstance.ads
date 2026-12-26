--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.RenderingDevice;

package Godot.RDAccelerationStructureInstance is

   type RDAccelerationStructureInstance is new Godot.RefCounted.RefCounted with null record;

   --  A new RDAccelerationStructureInstance, like RDAccelerationStructureInstance.new () in GDScript.
   function Create return RDAccelerationStructureInstance'Class;

   procedure Set_Transform
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.Transform3D);

   function Get_Transform
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Godot.Transform3D;

   procedure Set_Id
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Interfaces.Unsigned_32);

   function Get_Id
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Interfaces.Unsigned_32;

   procedure Set_Mask
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Interfaces.Unsigned_8);

   function Get_Mask
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Interfaces.Unsigned_8;

   procedure Set_Hit_Sbt_Range
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Long_Long_Integer);

   function Get_Hit_Sbt_Range
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Long_Long_Integer;

   procedure Set_Flags
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.RenderingDevice.AccelerationStructureInstanceFlagBits);

   function Get_Flags
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance)
     return Godot.RenderingDevice.AccelerationStructureInstanceFlagBits;

   procedure Set_Blas
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.RID);

   function Get_Blas (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Godot.RID;

   --  Make Extended, an Ada type derived from RDAccelerationStructureInstance, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance with private;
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

end Godot.RDAccelerationStructureInstance;
