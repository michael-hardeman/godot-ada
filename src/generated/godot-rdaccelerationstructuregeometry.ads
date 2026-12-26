--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.RenderingDevice;

package Godot.RDAccelerationStructureGeometry is

   type RDAccelerationStructureGeometry is new Godot.RefCounted.RefCounted with null record;

   --  A new RDAccelerationStructureGeometry, like RDAccelerationStructureGeometry.new () in GDScript.
   function Create return RDAccelerationStructureGeometry'Class;

   procedure Set_Flags
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Godot.RenderingDevice.AccelerationStructureGeometryFlagBits);

   function Get_Flags
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry)
     return Godot.RenderingDevice.AccelerationStructureGeometryFlagBits;

   procedure Set_Vertex_Buffer
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Godot.RID);

   function Get_Vertex_Buffer
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Godot.RID;

   procedure Set_Vertex_Offset
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32);

   function Get_Vertex_Offset
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32;

   procedure Set_Vertex_Stride
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32);

   function Get_Vertex_Stride
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32;

   procedure Set_Vertex_Count
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32);

   function Get_Vertex_Count
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32;

   procedure Set_Vertex_Format
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Godot.RenderingDevice.DataFormat);

   function Get_Vertex_Format
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry)
     return Godot.RenderingDevice.DataFormat;

   procedure Set_Index_Buffer
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Godot.RID);

   function Get_Index_Buffer
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Godot.RID;

   procedure Set_Index_Offset
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32);

   function Get_Index_Offset
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32;

   procedure Set_Index_Count
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32);

   function Get_Index_Count
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from RDAccelerationStructureGeometry, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry with private;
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

end Godot.RDAccelerationStructureGeometry;
