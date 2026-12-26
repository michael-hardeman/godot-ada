--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Interfaces;

package Godot.XMLParser is

   type XMLParser is new Godot.RefCounted.RefCounted with null record;

   type NodeType is
     (NODE_NONE,
      NODE_ELEMENT,
      NODE_ELEMENT_END,
      NODE_TEXT,
      NODE_COMMENT,
      NODE_CDATA,
      NODE_UNKNOWN);
   for NodeType use
     (NODE_NONE => 0,
      NODE_ELEMENT => 1,
      NODE_ELEMENT_END => 2,
      NODE_TEXT => 3,
      NODE_COMMENT => 4,
      NODE_CDATA => 5,
      NODE_UNKNOWN => 6);
   for NodeType'Size use 64;

   --  A new XMLParser, like XMLParser.new () in GDScript.
   function Create return XMLParser'Class;

   function Read (Self : Godot.XMLParser.XMLParser) return Godot.Global_Scope.Error;

   function Get_Node_Type (Self : Godot.XMLParser.XMLParser) return Godot.XMLParser.NodeType;

   function Get_Node_Name (Self : Godot.XMLParser.XMLParser) return Godot.GString;

   function Get_Node_Data (Self : Godot.XMLParser.XMLParser) return Godot.GString;

   function Get_Node_Offset (Self : Godot.XMLParser.XMLParser) return Interfaces.Unsigned_64;

   function Get_Attribute_Count (Self : Godot.XMLParser.XMLParser) return Integer;

   function Get_Attribute_Name (Self : Godot.XMLParser.XMLParser; Idx : Integer) return Godot.GString;

   function Get_Attribute_Value (Self : Godot.XMLParser.XMLParser; Idx : Integer) return Godot.GString;

   function Has_Attribute (Self : Godot.XMLParser.XMLParser; Name : Godot.GString) return Boolean;

   function Get_Named_Attribute_Value (Self : Godot.XMLParser.XMLParser; Name : Godot.GString) return Godot.GString;

   function Get_Named_Attribute_Value_Safe
     (Self : Godot.XMLParser.XMLParser;
      Name : Godot.GString) return Godot.GString;

   function Is_Empty (Self : Godot.XMLParser.XMLParser) return Boolean;

   function Get_Current_Line (Self : Godot.XMLParser.XMLParser) return Integer;

   procedure Skip_Section (Self : Godot.XMLParser.XMLParser);

   function Seek
     (Self     : Godot.XMLParser.XMLParser;
      Position : Interfaces.Unsigned_64) return Godot.Global_Scope.Error;

   function Open (Self : Godot.XMLParser.XMLParser; File : Godot.GString) return Godot.Global_Scope.Error;

   function Open_Buffer
     (Self   : Godot.XMLParser.XMLParser;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from XMLParser, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XMLParser.XMLParser with private;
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

end Godot.XMLParser;
