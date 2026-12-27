--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.XMLParser is

   --  Provides a low-level interface for creating parsers for XML files.
   --
   --  Provides a low-level interface for creating parsers for XML (https://en.wikipedia.org/wiki/XML) files.
   --  This class can serve as base to make custom XML parsers.
   --  To parse XML, you must open a file with the Open method or a buffer with the Open_Buffer method. Then, the
   --  Read method must be called to parse the next nodes. Most of the methods take into consideration the
   --  currently parsed node.
   --  Here is an example of using XMLParser to parse an SVG file (which is based on XML), printing each element
   --  and its attributes as a dictionary:
   --
   --    var parser = XMLParser.new()
   --    parser.open("path/to/file.svg")
   --    while parser.read() != ERR_FILE_EOF:
   --        if parser.get_node_type() == XMLParser.NODE_ELEMENT:
   --            var node_name = parser.get_node_name()
   --            var attributes_dict = {}
   --            for idx in range(parser.get_attribute_count()):
   --                attributes_dict[parser.get_attribute_name(idx)] = parser.get_attribute_value(idx)
   --            print("The ", node_name, " element has the following attributes: ", attributes_dict)
   type XMLParser is new Godot.RefCounted.RefCounted with null record;

   type NodeType is
      --  There's no node (no file or buffer opened).
     (NODE_NONE,
      --  An element node type, also known as a tag, e.g. <title>.
      NODE_ELEMENT,
      --  An end of element node type, e.g. </title>.
      NODE_ELEMENT_END,
      --  A text node type, i.e. text that is not inside an element. This includes whitespace.
      NODE_TEXT,
      --  A comment node type, e.g. <!--A comment-->.
      NODE_COMMENT,
      --  A node type for CDATA (Character Data) sections, e.g. <![CDATA[CDATA section]]>.
      NODE_CDATA,
      --  An unknown node type.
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

   --  Parses the next node in the file. This method returns an error code.
   function Read (Self : Godot.XMLParser.XMLParser) return Godot.Global_Scope.Error;

   --  Read, raising Godot_Error unless the result is OK.
   procedure Read (Self : Godot.XMLParser.XMLParser);

   --  Returns the type of the current node. Compare with NodeType constants.
   function Get_Node_Type (Self : Godot.XMLParser.XMLParser) return Godot.XMLParser.NodeType;

   --  Returns the name of a node. This method will raise an error if the currently parsed node is a text node.
   --  Note: The content of a NODE_CDATA node and the comment string of a NODE_COMMENT node are also considered
   --  names.
   function Get_Node_Name (Self : Godot.XMLParser.XMLParser) return Godot.GString;

   --  Returns the contents of a text node. This method will raise an error if the current parsed node is of any
   --  other type.
   function Get_Node_Data (Self : Godot.XMLParser.XMLParser) return Godot.GString;

   --  Returns the byte offset of the currently parsed node since the beginning of the file or buffer. This is
   --  usually equivalent to the number of characters before the read position.
   function Get_Node_Offset (Self : Godot.XMLParser.XMLParser) return Interfaces.Unsigned_64;

   --  Returns the number of attributes in the currently parsed element.
   --  Note: If this method is used while the currently parsed node is not NODE_ELEMENT or NODE_ELEMENT_END, this
   --  count will not be updated and will still reflect the last element.
   function Get_Attribute_Count (Self : Godot.XMLParser.XMLParser) return Integer;

   --  Returns the name of an attribute of the currently parsed element, specified by the Idx index.
   function Get_Attribute_Name (Self : Godot.XMLParser.XMLParser; Idx : Integer) return Godot.GString;

   --  Returns the value of an attribute of the currently parsed element, specified by the Idx index.
   function Get_Attribute_Value (Self : Godot.XMLParser.XMLParser; Idx : Integer) return Godot.GString;

   --  Returns true if the currently parsed element has an attribute with the Name.
   function Has_Attribute (Self : Godot.XMLParser.XMLParser; Name : Godot.GString) return Boolean;

   --  Returns the value of an attribute of the currently parsed element, specified by its Name. This method will
   --  raise an error if the element has no such attribute.
   function Get_Named_Attribute_Value (Self : Godot.XMLParser.XMLParser; Name : Godot.GString) return Godot.GString;

   --  Returns the value of an attribute of the currently parsed element, specified by its Name. This method will
   --  return an empty string if the element has no such attribute.
   function Get_Named_Attribute_Value_Safe
     (Self : Godot.XMLParser.XMLParser;
      Name : Godot.GString) return Godot.GString;

   --  Returns true if the currently parsed element is empty, e.g. <element />.
   function Is_Empty (Self : Godot.XMLParser.XMLParser) return Boolean;

   --  Returns the current line in the parsed file, counting from 0.
   function Get_Current_Line (Self : Godot.XMLParser.XMLParser) return Integer;

   --  Skips the current section. If the currently parsed node contains more inner nodes, they will be ignored
   --  and the cursor will go to the closing of the current element.
   procedure Skip_Section (Self : Godot.XMLParser.XMLParser);

   --  Moves the buffer cursor to a certain offset (since the beginning) and reads the next node there. This
   --  method returns an error code.
   function Seek
     (Self     : Godot.XMLParser.XMLParser;
      Position : Interfaces.Unsigned_64) return Godot.Global_Scope.Error;

   --  Seek, raising Godot_Error unless the result is OK.
   procedure Seek (Self : Godot.XMLParser.XMLParser; Position : Interfaces.Unsigned_64);

   --  Opens an XML File for parsing. This method returns an error code.
   function Open (Self : Godot.XMLParser.XMLParser; File : Godot.GString) return Godot.Global_Scope.Error;

   --  Open, raising Godot_Error unless the result is OK.
   procedure Open (Self : Godot.XMLParser.XMLParser; File : Godot.GString);

   --  Opens an XML raw Buffer for parsing. This method returns an error code.
   function Open_Buffer
     (Self   : Godot.XMLParser.XMLParser;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Open_Buffer, raising Godot_Error unless the result is OK.
   procedure Open_Buffer (Self : Godot.XMLParser.XMLParser; Buffer : Godot.PackedByteArray);

   --  Make Extended, an Ada type derived from XMLParser, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XMLParser.XMLParser with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "XMLParser", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XMLParser;
