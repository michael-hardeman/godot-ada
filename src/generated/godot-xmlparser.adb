--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.XMLParser is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XMLParser.XMLParser do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XMLParser'Class is
   begin
      return XMLParser'Class (Runtime.Construct_Object ("XMLParser", XMLParser'Tag));
   end Create;

   Read_Bind : Runtime.Method_Cache;

   function Read (Self : Godot.XMLParser.XMLParser) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Read_Bind, "XMLParser", "read", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Read;

   procedure Read (Self : Godot.XMLParser.XMLParser) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Read (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "XMLParser.read: " & Status_Of_Call'Image;
      end if;
   end Read;

   Get_Node_Type_Bind : Runtime.Method_Cache;

   function Get_Node_Type (Self : Godot.XMLParser.XMLParser) return Godot.XMLParser.NodeType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Type_Bind, "XMLParser", "get_node_type", 2984359541,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XMLParser.NodeType'Enum_Val (Result);
   end Get_Node_Type;

   Get_Node_Name_Bind : Runtime.Method_Cache;

   function Get_Node_Name (Self : Godot.XMLParser.XMLParser) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Node_Name_Bind, "XMLParser", "get_node_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Node_Name;

   Get_Node_Data_Bind : Runtime.Method_Cache;

   function Get_Node_Data (Self : Godot.XMLParser.XMLParser) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Node_Data_Bind, "XMLParser", "get_node_data", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Node_Data;

   Get_Node_Offset_Bind : Runtime.Method_Cache;

   function Get_Node_Offset (Self : Godot.XMLParser.XMLParser) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Offset_Bind, "XMLParser", "get_node_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Node_Offset;

   Get_Attribute_Count_Bind : Runtime.Method_Cache;

   function Get_Attribute_Count (Self : Godot.XMLParser.XMLParser) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Attribute_Count_Bind, "XMLParser", "get_attribute_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Attribute_Count;

   Get_Attribute_Name_Bind : Runtime.Method_Cache;

   function Get_Attribute_Name (Self : Godot.XMLParser.XMLParser; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Attribute_Name_Bind, "XMLParser", "get_attribute_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Attribute_Name;

   Get_Attribute_Value_Bind : Runtime.Method_Cache;

   function Get_Attribute_Value (Self : Godot.XMLParser.XMLParser; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Attribute_Value_Bind, "XMLParser", "get_attribute_value", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Attribute_Value;

   Has_Attribute_Bind : Runtime.Method_Cache;

   function Has_Attribute (Self : Godot.XMLParser.XMLParser; Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Attribute_Bind, "XMLParser", "has_attribute", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Attribute;

   Get_Named_Attribute_Value_Bind : Runtime.Method_Cache;

   function Get_Named_Attribute_Value (Self : Godot.XMLParser.XMLParser; Name : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Named_Attribute_Value_Bind, "XMLParser", "get_named_attribute_value", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Named_Attribute_Value;

   Get_Named_Attribute_Value_Safe_Bind : Runtime.Method_Cache;

   function Get_Named_Attribute_Value_Safe
     (Self : Godot.XMLParser.XMLParser;
      Name : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Named_Attribute_Value_Safe_Bind, "XMLParser", "get_named_attribute_value_safe", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Named_Attribute_Value_Safe;

   Is_Empty_Bind : Runtime.Method_Cache;

   function Is_Empty (Self : Godot.XMLParser.XMLParser) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Empty_Bind, "XMLParser", "is_empty", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   Get_Current_Line_Bind : Runtime.Method_Cache;

   function Get_Current_Line (Self : Godot.XMLParser.XMLParser) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Line_Bind, "XMLParser", "get_current_line", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Line;

   Skip_Section_Bind : Runtime.Method_Cache;

   procedure Skip_Section (Self : Godot.XMLParser.XMLParser) is
   begin
      Runtime.Call (Skip_Section_Bind, "XMLParser", "skip_section", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Skip_Section;

   Seek_Bind : Runtime.Method_Cache;

   function Seek
     (Self     : Godot.XMLParser.XMLParser;
      Position : Interfaces.Unsigned_64) return Godot.Global_Scope.Error is
      Position_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Position);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Seek_Bind, "XMLParser", "seek", 844576869, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Seek;

   procedure Seek (Self : Godot.XMLParser.XMLParser; Position : Interfaces.Unsigned_64) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Seek (Self => Self, Position => Position);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "XMLParser.seek: " & Status_Of_Call'Image;
      end if;
   end Seek;

   Open_Bind : Runtime.Method_Cache;

   function Open (Self : Godot.XMLParser.XMLParser; File : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Open_Bind, "XMLParser", "open", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [File.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Open;

   procedure Open (Self : Godot.XMLParser.XMLParser; File : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Open (Self => Self, File => File);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "XMLParser.open: " & Status_Of_Call'Image;
      end if;
   end Open;

   Open_Buffer_Bind : Runtime.Method_Cache;

   function Open_Buffer
     (Self   : Godot.XMLParser.XMLParser;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Open_Buffer_Bind, "XMLParser", "open_buffer", 680677267, Runtime.Not_Null (Godot.Handle (Self)),
         [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Open_Buffer;

   procedure Open_Buffer (Self : Godot.XMLParser.XMLParser; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Open_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "XMLParser.open_buffer: " & Status_Of_Call'Image;
      end if;
   end Open_Buffer;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XMLParser", Godot.XMLParser.XMLParser'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.XMLParser;
