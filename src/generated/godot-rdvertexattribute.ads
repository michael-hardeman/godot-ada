--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.RenderingDevice;

package Godot.RDVertexAttribute is

   type RDVertexAttribute is new Godot.RefCounted.RefCounted with null record;

   --  A new RDVertexAttribute, like RDVertexAttribute.new () in GDScript.
   function Create return RDVertexAttribute'Class;

   procedure Set_Binding (Self : Godot.RDVertexAttribute.RDVertexAttribute; P_Member : Interfaces.Unsigned_32);

   function Get_Binding (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Interfaces.Unsigned_32;

   procedure Set_Location (Self : Godot.RDVertexAttribute.RDVertexAttribute; P_Member : Interfaces.Unsigned_32);

   function Get_Location (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Interfaces.Unsigned_32;

   procedure Set_Offset (Self : Godot.RDVertexAttribute.RDVertexAttribute; P_Member : Interfaces.Unsigned_32);

   function Get_Offset (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Interfaces.Unsigned_32;

   procedure Set_Format
     (Self     : Godot.RDVertexAttribute.RDVertexAttribute;
      P_Member : Godot.RenderingDevice.DataFormat);

   function Get_Format (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Godot.RenderingDevice.DataFormat;

   procedure Set_Stride (Self : Godot.RDVertexAttribute.RDVertexAttribute; P_Member : Interfaces.Unsigned_32);

   function Get_Stride (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Interfaces.Unsigned_32;

   procedure Set_Frequency
     (Self     : Godot.RDVertexAttribute.RDVertexAttribute;
      P_Member : Godot.RenderingDevice.VertexFrequency);

   function Get_Frequency
     (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Godot.RenderingDevice.VertexFrequency;

   --  Make Extended, an Ada type derived from RDVertexAttribute, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDVertexAttribute.RDVertexAttribute with private;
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

end Godot.RDVertexAttribute;
