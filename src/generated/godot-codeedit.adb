--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.CodeEdit;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;
with Godot.Virtuals.TextEdit;

package body Godot.CodeEdit is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CodeEdit.CodeEdit do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CodeEdit'Class is
   begin
      return CodeEdit'Class (Runtime.Construct_Object ("CodeEdit", CodeEdit'Tag));
   end Create;

   Set_Indent_Size_Bind : Runtime.Method_Cache;

   procedure Set_Indent_Size (Self : Godot.CodeEdit.CodeEdit; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Indent_Size_Bind, "CodeEdit", "set_indent_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Indent_Size;

   Get_Indent_Size_Bind : Runtime.Method_Cache;

   function Get_Indent_Size (Self : Godot.CodeEdit.CodeEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Indent_Size_Bind, "CodeEdit", "get_indent_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Indent_Size;

   Set_Indent_Using_Spaces_Bind : Runtime.Method_Cache;

   procedure Set_Indent_Using_Spaces (Self : Godot.CodeEdit.CodeEdit; Use_Spaces : Boolean) is
      Use_Spaces_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Spaces);
   begin
      Runtime.Call (Set_Indent_Using_Spaces_Bind, "CodeEdit", "set_indent_using_spaces", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Spaces_Argument'Address], System.Null_Address);
   end Set_Indent_Using_Spaces;

   Is_Indent_Using_Spaces_Bind : Runtime.Method_Cache;

   function Is_Indent_Using_Spaces (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Indent_Using_Spaces_Bind, "CodeEdit", "is_indent_using_spaces", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Indent_Using_Spaces;

   Set_Auto_Indent_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Indent_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Auto_Indent_Enabled_Bind, "CodeEdit", "set_auto_indent_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Auto_Indent_Enabled;

   Is_Auto_Indent_Enabled_Bind : Runtime.Method_Cache;

   function Is_Auto_Indent_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Auto_Indent_Enabled_Bind, "CodeEdit", "is_auto_indent_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Auto_Indent_Enabled;

   Set_Auto_Indent_Prefixes_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Indent_Prefixes (Self : Godot.CodeEdit.CodeEdit; Prefixes : Godot.GArray) is
   begin
      Runtime.Call (Set_Auto_Indent_Prefixes_Bind, "CodeEdit", "set_auto_indent_prefixes", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Prefixes.Value.Native'Address], System.Null_Address);
   end Set_Auto_Indent_Prefixes;

   Get_Auto_Indent_Prefixes_Bind : Runtime.Method_Cache;

   function Get_Auto_Indent_Prefixes (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Auto_Indent_Prefixes_Bind, "CodeEdit", "get_auto_indent_prefixes", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Auto_Indent_Prefixes;

   Do_Indent_Bind : Runtime.Method_Cache;

   procedure Do_Indent (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Do_Indent_Bind, "CodeEdit", "do_indent", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Do_Indent;

   Indent_Lines_Bind : Runtime.Method_Cache;

   procedure Indent_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Indent_Lines_Bind, "CodeEdit", "indent_lines", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Indent_Lines;

   Unindent_Lines_Bind : Runtime.Method_Cache;

   procedure Unindent_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Unindent_Lines_Bind, "CodeEdit", "unindent_lines", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Unindent_Lines;

   Convert_Indent_Bind : Runtime.Method_Cache;

   procedure Convert_Indent
     (Self      : Godot.CodeEdit.CodeEdit;
      From_Line : Integer := -1;
      To_Line   : Integer := -1) is
      From_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Line);
      To_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Line);
   begin
      Runtime.Call (Convert_Indent_Bind, "CodeEdit", "convert_indent", 423910286,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Line_Argument'Address, To_Line_Argument'Address],
         System.Null_Address);
   end Convert_Indent;

   Set_Auto_Brace_Completion_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Brace_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Auto_Brace_Completion_Enabled_Bind, "CodeEdit", "set_auto_brace_completion_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Auto_Brace_Completion_Enabled;

   Is_Auto_Brace_Completion_Enabled_Bind : Runtime.Method_Cache;

   function Is_Auto_Brace_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Auto_Brace_Completion_Enabled_Bind, "CodeEdit", "is_auto_brace_completion_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Auto_Brace_Completion_Enabled;

   Set_Highlight_Matching_Braces_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Highlight_Matching_Braces_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Highlight_Matching_Braces_Enabled_Bind, "CodeEdit", "set_highlight_matching_braces_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Highlight_Matching_Braces_Enabled;

   Is_Highlight_Matching_Braces_Enabled_Bind : Runtime.Method_Cache;

   function Is_Highlight_Matching_Braces_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Highlight_Matching_Braces_Enabled_Bind, "CodeEdit", "is_highlight_matching_braces_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Highlight_Matching_Braces_Enabled;

   Add_Auto_Brace_Completion_Pair_Bind : Runtime.Method_Cache;

   procedure Add_Auto_Brace_Completion_Pair
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString) is
   begin
      Runtime.Call (Add_Auto_Brace_Completion_Pair_Bind, "CodeEdit", "add_auto_brace_completion_pair", 3186203200,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address, End_Key.Value.Native'Address],
         System.Null_Address);
   end Add_Auto_Brace_Completion_Pair;

   Set_Auto_Brace_Completion_Pairs_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Brace_Completion_Pairs (Self : Godot.CodeEdit.CodeEdit; Pairs : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Auto_Brace_Completion_Pairs_Bind, "CodeEdit", "set_auto_brace_completion_pairs", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Pairs.Value.Native'Address], System.Null_Address);
   end Set_Auto_Brace_Completion_Pairs;

   Get_Auto_Brace_Completion_Pairs_Bind : Runtime.Method_Cache;

   function Get_Auto_Brace_Completion_Pairs (Self : Godot.CodeEdit.CodeEdit) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Auto_Brace_Completion_Pairs_Bind, "CodeEdit", "get_auto_brace_completion_pairs", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Auto_Brace_Completion_Pairs;

   Has_Auto_Brace_Completion_Open_Key_Bind : Runtime.Method_Cache;

   function Has_Auto_Brace_Completion_Open_Key
     (Self     : Godot.CodeEdit.CodeEdit;
      Open_Key : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Auto_Brace_Completion_Open_Key_Bind, "CodeEdit", "has_auto_brace_completion_open_key",
         3927539163, Runtime.Not_Null (Godot.Handle (Self)), [Open_Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Auto_Brace_Completion_Open_Key;

   Has_Auto_Brace_Completion_Close_Key_Bind : Runtime.Method_Cache;

   function Has_Auto_Brace_Completion_Close_Key
     (Self      : Godot.CodeEdit.CodeEdit;
      Close_Key : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Auto_Brace_Completion_Close_Key_Bind, "CodeEdit", "has_auto_brace_completion_close_key",
         3927539163, Runtime.Not_Null (Godot.Handle (Self)), [Close_Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Auto_Brace_Completion_Close_Key;

   Get_Auto_Brace_Completion_Close_Key_Bind : Runtime.Method_Cache;

   function Get_Auto_Brace_Completion_Close_Key
     (Self     : Godot.CodeEdit.CodeEdit;
      Open_Key : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Auto_Brace_Completion_Close_Key_Bind, "CodeEdit", "get_auto_brace_completion_close_key",
         3135753539, Runtime.Not_Null (Godot.Handle (Self)), [Open_Key.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Auto_Brace_Completion_Close_Key;

   Set_Draw_Breakpoints_Gutter_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Breakpoints_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Breakpoints_Gutter_Bind, "CodeEdit", "set_draw_breakpoints_gutter", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Breakpoints_Gutter;

   Is_Drawing_Breakpoints_Gutter_Bind : Runtime.Method_Cache;

   function Is_Drawing_Breakpoints_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drawing_Breakpoints_Gutter_Bind, "CodeEdit", "is_drawing_breakpoints_gutter", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drawing_Breakpoints_Gutter;

   Set_Draw_Bookmarks_Gutter_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Bookmarks_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Bookmarks_Gutter_Bind, "CodeEdit", "set_draw_bookmarks_gutter", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Bookmarks_Gutter;

   Is_Drawing_Bookmarks_Gutter_Bind : Runtime.Method_Cache;

   function Is_Drawing_Bookmarks_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drawing_Bookmarks_Gutter_Bind, "CodeEdit", "is_drawing_bookmarks_gutter", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drawing_Bookmarks_Gutter;

   Set_Draw_Executing_Lines_Gutter_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Executing_Lines_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Executing_Lines_Gutter_Bind, "CodeEdit", "set_draw_executing_lines_gutter", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Executing_Lines_Gutter;

   Is_Drawing_Executing_Lines_Gutter_Bind : Runtime.Method_Cache;

   function Is_Drawing_Executing_Lines_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drawing_Executing_Lines_Gutter_Bind, "CodeEdit", "is_drawing_executing_lines_gutter", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drawing_Executing_Lines_Gutter;

   Set_Line_As_Breakpoint_Bind : Runtime.Method_Cache;

   procedure Set_Line_As_Breakpoint
     (Self         : Godot.CodeEdit.CodeEdit;
      Line         : Integer;
      Breakpointed : Boolean) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Breakpointed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Breakpointed);
   begin
      Runtime.Call (Set_Line_As_Breakpoint_Bind, "CodeEdit", "set_line_as_breakpoint", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Breakpointed_Argument'Address],
         System.Null_Address);
   end Set_Line_As_Breakpoint;

   Is_Line_Breakpointed_Bind : Runtime.Method_Cache;

   function Is_Line_Breakpointed (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Breakpointed_Bind, "CodeEdit", "is_line_breakpointed", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_Breakpointed;

   Clear_Breakpointed_Lines_Bind : Runtime.Method_Cache;

   procedure Clear_Breakpointed_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Clear_Breakpointed_Lines_Bind, "CodeEdit", "clear_breakpointed_lines", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Breakpointed_Lines;

   Get_Breakpointed_Lines_Bind : Runtime.Method_Cache;

   function Get_Breakpointed_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Breakpointed_Lines_Bind, "CodeEdit", "get_breakpointed_lines", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Breakpointed_Lines;

   Set_Line_As_Bookmarked_Bind : Runtime.Method_Cache;

   procedure Set_Line_As_Bookmarked
     (Self       : Godot.CodeEdit.CodeEdit;
      Line       : Integer;
      Bookmarked : Boolean) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Bookmarked_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bookmarked);
   begin
      Runtime.Call (Set_Line_As_Bookmarked_Bind, "CodeEdit", "set_line_as_bookmarked", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Bookmarked_Argument'Address],
         System.Null_Address);
   end Set_Line_As_Bookmarked;

   Is_Line_Bookmarked_Bind : Runtime.Method_Cache;

   function Is_Line_Bookmarked (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Bookmarked_Bind, "CodeEdit", "is_line_bookmarked", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_Bookmarked;

   Clear_Bookmarked_Lines_Bind : Runtime.Method_Cache;

   procedure Clear_Bookmarked_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Clear_Bookmarked_Lines_Bind, "CodeEdit", "clear_bookmarked_lines", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Bookmarked_Lines;

   Get_Bookmarked_Lines_Bind : Runtime.Method_Cache;

   function Get_Bookmarked_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Bookmarked_Lines_Bind, "CodeEdit", "get_bookmarked_lines", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Bookmarked_Lines;

   Set_Line_As_Executing_Bind : Runtime.Method_Cache;

   procedure Set_Line_As_Executing
     (Self      : Godot.CodeEdit.CodeEdit;
      Line      : Integer;
      Executing : Boolean) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Executing_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Executing);
   begin
      Runtime.Call (Set_Line_As_Executing_Bind, "CodeEdit", "set_line_as_executing", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Executing_Argument'Address],
         System.Null_Address);
   end Set_Line_As_Executing;

   Is_Line_Executing_Bind : Runtime.Method_Cache;

   function Is_Line_Executing (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Executing_Bind, "CodeEdit", "is_line_executing", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_Executing;

   Clear_Executing_Lines_Bind : Runtime.Method_Cache;

   procedure Clear_Executing_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Clear_Executing_Lines_Bind, "CodeEdit", "clear_executing_lines", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Executing_Lines;

   Get_Executing_Lines_Bind : Runtime.Method_Cache;

   function Get_Executing_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Executing_Lines_Bind, "CodeEdit", "get_executing_lines", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Executing_Lines;

   Set_Draw_Line_Numbers_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Line_Numbers (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Line_Numbers_Bind, "CodeEdit", "set_draw_line_numbers", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Line_Numbers;

   Is_Draw_Line_Numbers_Enabled_Bind : Runtime.Method_Cache;

   function Is_Draw_Line_Numbers_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Draw_Line_Numbers_Enabled_Bind, "CodeEdit", "is_draw_line_numbers_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Draw_Line_Numbers_Enabled;

   Set_Line_Numbers_Zero_Padded_Bind : Runtime.Method_Cache;

   procedure Set_Line_Numbers_Zero_Padded (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Line_Numbers_Zero_Padded_Bind, "CodeEdit", "set_line_numbers_zero_padded", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Line_Numbers_Zero_Padded;

   Is_Line_Numbers_Zero_Padded_Bind : Runtime.Method_Cache;

   function Is_Line_Numbers_Zero_Padded (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Numbers_Zero_Padded_Bind, "CodeEdit", "is_line_numbers_zero_padded", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Line_Numbers_Zero_Padded;

   Set_Line_Numbers_Min_Digits_Bind : Runtime.Method_Cache;

   procedure Set_Line_Numbers_Min_Digits (Self : Godot.CodeEdit.CodeEdit; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Line_Numbers_Min_Digits_Bind, "CodeEdit", "set_line_numbers_min_digits", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Line_Numbers_Min_Digits;

   Get_Line_Numbers_Min_Digits_Bind : Runtime.Method_Cache;

   function Get_Line_Numbers_Min_Digits (Self : Godot.CodeEdit.CodeEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Numbers_Min_Digits_Bind, "CodeEdit", "get_line_numbers_min_digits", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Line_Numbers_Min_Digits;

   Set_Draw_Fold_Gutter_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Fold_Gutter (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Fold_Gutter_Bind, "CodeEdit", "set_draw_fold_gutter", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Fold_Gutter;

   Is_Drawing_Fold_Gutter_Bind : Runtime.Method_Cache;

   function Is_Drawing_Fold_Gutter (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drawing_Fold_Gutter_Bind, "CodeEdit", "is_drawing_fold_gutter", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drawing_Fold_Gutter;

   Set_Line_Folding_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Line_Folding_Enabled (Self : Godot.CodeEdit.CodeEdit; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Line_Folding_Enabled_Bind, "CodeEdit", "set_line_folding_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Line_Folding_Enabled;

   Is_Line_Folding_Enabled_Bind : Runtime.Method_Cache;

   function Is_Line_Folding_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Folding_Enabled_Bind, "CodeEdit", "is_line_folding_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Line_Folding_Enabled;

   Can_Fold_Line_Bind : Runtime.Method_Cache;

   function Can_Fold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Fold_Line_Bind, "CodeEdit", "can_fold_line", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Can_Fold_Line;

   Fold_Line_Bind : Runtime.Method_Cache;

   procedure Fold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Fold_Line_Bind, "CodeEdit", "fold_line", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Argument'Address], System.Null_Address);
   end Fold_Line;

   Unfold_Line_Bind : Runtime.Method_Cache;

   procedure Unfold_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Unfold_Line_Bind, "CodeEdit", "unfold_line", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Argument'Address], System.Null_Address);
   end Unfold_Line;

   Fold_All_Lines_Bind : Runtime.Method_Cache;

   procedure Fold_All_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Fold_All_Lines_Bind, "CodeEdit", "fold_all_lines", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Fold_All_Lines;

   Unfold_All_Lines_Bind : Runtime.Method_Cache;

   procedure Unfold_All_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Unfold_All_Lines_Bind, "CodeEdit", "unfold_all_lines", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Unfold_All_Lines;

   Toggle_Foldable_Line_Bind : Runtime.Method_Cache;

   procedure Toggle_Foldable_Line (Self : Godot.CodeEdit.CodeEdit; Line : Integer) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Toggle_Foldable_Line_Bind, "CodeEdit", "toggle_foldable_line", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], System.Null_Address);
   end Toggle_Foldable_Line;

   Toggle_Foldable_Lines_At_Carets_Bind : Runtime.Method_Cache;

   procedure Toggle_Foldable_Lines_At_Carets (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Toggle_Foldable_Lines_At_Carets_Bind, "CodeEdit", "toggle_foldable_lines_at_carets", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Toggle_Foldable_Lines_At_Carets;

   Is_Line_Folded_Bind : Runtime.Method_Cache;

   function Is_Line_Folded (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Folded_Bind, "CodeEdit", "is_line_folded", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_Folded;

   Get_Folded_Lines_Bind : Runtime.Method_Cache;

   function Get_Folded_Lines (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Folded_Lines_Bind, "CodeEdit", "get_folded_lines", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Folded_Lines;

   Create_Code_Region_Bind : Runtime.Method_Cache;

   procedure Create_Code_Region (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Create_Code_Region_Bind, "CodeEdit", "create_code_region", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Create_Code_Region;

   Get_Code_Region_Start_Tag_Bind : Runtime.Method_Cache;

   function Get_Code_Region_Start_Tag (Self : Godot.CodeEdit.CodeEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Code_Region_Start_Tag_Bind, "CodeEdit", "get_code_region_start_tag", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Code_Region_Start_Tag;

   Get_Code_Region_End_Tag_Bind : Runtime.Method_Cache;

   function Get_Code_Region_End_Tag (Self : Godot.CodeEdit.CodeEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Code_Region_End_Tag_Bind, "CodeEdit", "get_code_region_end_tag", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Code_Region_End_Tag;

   Set_Code_Region_Tags_Bind : Runtime.Method_Cache;

   procedure Set_Code_Region_Tags
     (Self      : Godot.CodeEdit.CodeEdit;
      Start     : Godot.GString := "region";
      End_Value : Godot.GString := "endregion") is
   begin
      Runtime.Call (Set_Code_Region_Tags_Bind, "CodeEdit", "set_code_region_tags", 708800718,
         Runtime.Not_Null (Godot.Handle (Self)), [Start.Value.Native'Address, End_Value.Value.Native'Address],
         System.Null_Address);
   end Set_Code_Region_Tags;

   Is_Line_Code_Region_Start_Bind : Runtime.Method_Cache;

   function Is_Line_Code_Region_Start (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Code_Region_Start_Bind, "CodeEdit", "is_line_code_region_start", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_Code_Region_Start;

   Is_Line_Code_Region_End_Bind : Runtime.Method_Cache;

   function Is_Line_Code_Region_End (Self : Godot.CodeEdit.CodeEdit; Line : Integer) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Line_Code_Region_End_Bind, "CodeEdit", "is_line_code_region_end", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Line_Code_Region_End;

   Add_String_Delimiter_Bind : Runtime.Method_Cache;

   procedure Add_String_Delimiter
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString;
      Line_Only : Boolean := False) is
      Line_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Line_Only);
   begin
      Runtime.Call (Add_String_Delimiter_Bind, "CodeEdit", "add_string_delimiter", 3146098955,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address, End_Key.Value.Native'Address,
         Line_Only_Argument'Address], System.Null_Address);
   end Add_String_Delimiter;

   Remove_String_Delimiter_Bind : Runtime.Method_Cache;

   procedure Remove_String_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString) is
   begin
      Runtime.Call (Remove_String_Delimiter_Bind, "CodeEdit", "remove_string_delimiter", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address], System.Null_Address);
   end Remove_String_Delimiter;

   Has_String_Delimiter_Bind : Runtime.Method_Cache;

   function Has_String_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_String_Delimiter_Bind, "CodeEdit", "has_string_delimiter", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_String_Delimiter;

   Set_String_Delimiters_Bind : Runtime.Method_Cache;

   procedure Set_String_Delimiters (Self : Godot.CodeEdit.CodeEdit; String_Delimiters : Godot.GArray) is
   begin
      Runtime.Call (Set_String_Delimiters_Bind, "CodeEdit", "set_string_delimiters", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [String_Delimiters.Value.Native'Address], System.Null_Address);
   end Set_String_Delimiters;

   Clear_String_Delimiters_Bind : Runtime.Method_Cache;

   procedure Clear_String_Delimiters (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Clear_String_Delimiters_Bind, "CodeEdit", "clear_string_delimiters", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_String_Delimiters;

   Get_String_Delimiters_Bind : Runtime.Method_Cache;

   function Get_String_Delimiters (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_String_Delimiters_Bind, "CodeEdit", "get_string_delimiters", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_String_Delimiters;

   Is_In_String_Bind : Runtime.Method_Cache;

   function Is_In_String
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer := -1) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Is_In_String_Bind, "CodeEdit", "is_in_string", 688195400, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Is_In_String;

   Add_Comment_Delimiter_Bind : Runtime.Method_Cache;

   procedure Add_Comment_Delimiter
     (Self      : Godot.CodeEdit.CodeEdit;
      Start_Key : Godot.GString;
      End_Key   : Godot.GString;
      Line_Only : Boolean := False) is
      Line_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Line_Only);
   begin
      Runtime.Call (Add_Comment_Delimiter_Bind, "CodeEdit", "add_comment_delimiter", 3146098955,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address, End_Key.Value.Native'Address,
         Line_Only_Argument'Address], System.Null_Address);
   end Add_Comment_Delimiter;

   Remove_Comment_Delimiter_Bind : Runtime.Method_Cache;

   procedure Remove_Comment_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString) is
   begin
      Runtime.Call (Remove_Comment_Delimiter_Bind, "CodeEdit", "remove_comment_delimiter", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address], System.Null_Address);
   end Remove_Comment_Delimiter;

   Has_Comment_Delimiter_Bind : Runtime.Method_Cache;

   function Has_Comment_Delimiter (Self : Godot.CodeEdit.CodeEdit; Start_Key : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Comment_Delimiter_Bind, "CodeEdit", "has_comment_delimiter", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Comment_Delimiter;

   Set_Comment_Delimiters_Bind : Runtime.Method_Cache;

   procedure Set_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit; Comment_Delimiters : Godot.GArray) is
   begin
      Runtime.Call (Set_Comment_Delimiters_Bind, "CodeEdit", "set_comment_delimiters", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Comment_Delimiters.Value.Native'Address], System.Null_Address);
   end Set_Comment_Delimiters;

   Clear_Comment_Delimiters_Bind : Runtime.Method_Cache;

   procedure Clear_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Clear_Comment_Delimiters_Bind, "CodeEdit", "clear_comment_delimiters", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Comment_Delimiters;

   Get_Comment_Delimiters_Bind : Runtime.Method_Cache;

   function Get_Comment_Delimiters (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Comment_Delimiters_Bind, "CodeEdit", "get_comment_delimiters", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Comment_Delimiters;

   Is_In_Comment_Bind : Runtime.Method_Cache;

   function Is_In_Comment
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer := -1) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Is_In_Comment_Bind, "CodeEdit", "is_in_comment", 688195400,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Is_In_Comment;

   Get_Delimiter_Start_Key_Bind : Runtime.Method_Cache;

   function Get_Delimiter_Start_Key (Self : Godot.CodeEdit.CodeEdit; Delimiter_Index : Integer) return Godot.GString is
      Delimiter_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Delimiter_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Delimiter_Start_Key_Bind, "CodeEdit", "get_delimiter_start_key", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Delimiter_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Delimiter_Start_Key;

   Get_Delimiter_End_Key_Bind : Runtime.Method_Cache;

   function Get_Delimiter_End_Key (Self : Godot.CodeEdit.CodeEdit; Delimiter_Index : Integer) return Godot.GString is
      Delimiter_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Delimiter_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Delimiter_End_Key_Bind, "CodeEdit", "get_delimiter_end_key", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Delimiter_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Delimiter_End_Key;

   Get_Delimiter_Start_Position_Bind : Runtime.Method_Cache;

   function Get_Delimiter_Start_Position
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2 is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Delimiter_Start_Position_Bind, "CodeEdit", "get_delimiter_start_position", 3016396712,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Result;
   end Get_Delimiter_Start_Position;

   Get_Delimiter_End_Position_Bind : Runtime.Method_Cache;

   function Get_Delimiter_End_Position
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.Vector2 is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Delimiter_End_Position_Bind, "CodeEdit", "get_delimiter_end_position", 3016396712,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address], Result'Address);
      return Result;
   end Get_Delimiter_End_Position;

   Set_Code_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Code_Hint (Self : Godot.CodeEdit.CodeEdit; Code_Hint : Godot.GString) is
   begin
      Runtime.Call (Set_Code_Hint_Bind, "CodeEdit", "set_code_hint", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Code_Hint.Value.Native'Address], System.Null_Address);
   end Set_Code_Hint;

   Set_Code_Hint_Draw_Below_Bind : Runtime.Method_Cache;

   procedure Set_Code_Hint_Draw_Below (Self : Godot.CodeEdit.CodeEdit; Draw_Below : Boolean) is
      Draw_Below_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Draw_Below);
   begin
      Runtime.Call (Set_Code_Hint_Draw_Below_Bind, "CodeEdit", "set_code_hint_draw_below", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_Below_Argument'Address], System.Null_Address);
   end Set_Code_Hint_Draw_Below;

   Get_Text_For_Code_Completion_Bind : Runtime.Method_Cache;

   function Get_Text_For_Code_Completion (Self : Godot.CodeEdit.CodeEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_For_Code_Completion_Bind, "CodeEdit", "get_text_for_code_completion", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Text_For_Code_Completion;

   Request_Code_Completion_Bind : Runtime.Method_Cache;

   procedure Request_Code_Completion (Self : Godot.CodeEdit.CodeEdit; Force : Boolean := False) is
      Force_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force);
   begin
      Runtime.Call (Request_Code_Completion_Bind, "CodeEdit", "request_code_completion", 107499316,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Request_Code_Completion;

   Add_Code_Completion_Option_Bind : Runtime.Method_Cache;

   procedure Add_Code_Completion_Option
     (Self         : Godot.CodeEdit.CodeEdit;
      Type_Value   : Godot.CodeEdit.CodeCompletionKind;
      Display_Text : Godot.GString;
      Insert_Text  : Godot.GString;
      Text_Color   : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Icon         : Godot.Resource.Resource'Class;
      Value        : Godot.Variant := Godot.NIL;
      Location     : Integer := 1024) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CodeEdit.CodeCompletionKind'Enum_Rep (Type_Value);
      Text_Color_Argument : aliased constant Godot.Color := Text_Color;
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Location_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Location);
   begin
      Runtime.Call (Add_Code_Completion_Option_Bind, "CodeEdit", "add_code_completion_option", 3944379502,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address, Display_Text.Value.Native'Address,
         Insert_Text.Value.Native'Address, Text_Color_Argument'Address, Icon_Argument'Address,
         Value.Value.Native'Address, Location_Argument'Address], System.Null_Address);
   end Add_Code_Completion_Option;

   procedure Add_Code_Completion_Option
     (Self         : Godot.CodeEdit.CodeEdit;
      Type_Value   : Godot.CodeEdit.CodeCompletionKind;
      Display_Text : Godot.GString;
      Insert_Text  : Godot.GString;
      Text_Color   : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Value        : Godot.Variant := Godot.NIL;
      Location     : Integer := 1024) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CodeEdit.CodeCompletionKind'Enum_Rep (Type_Value);
      Text_Color_Argument : aliased constant Godot.Color := Text_Color;
      Icon_Argument : aliased constant System.Address := System.Null_Address;
      Location_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Location);
   begin
      Runtime.Call (Add_Code_Completion_Option_Bind, "CodeEdit", "add_code_completion_option", 3944379502,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address, Display_Text.Value.Native'Address,
         Insert_Text.Value.Native'Address, Text_Color_Argument'Address, Icon_Argument'Address,
         Value.Value.Native'Address, Location_Argument'Address], System.Null_Address);
   end Add_Code_Completion_Option;

   Update_Code_Completion_Options_Bind : Runtime.Method_Cache;

   procedure Update_Code_Completion_Options (Self : Godot.CodeEdit.CodeEdit; Force : Boolean) is
      Force_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force);
   begin
      Runtime.Call (Update_Code_Completion_Options_Bind, "CodeEdit", "update_code_completion_options", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Argument'Address], System.Null_Address);
   end Update_Code_Completion_Options;

   Get_Code_Completion_Options_Bind : Runtime.Method_Cache;

   function Get_Code_Completion_Options (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Code_Completion_Options_Bind, "CodeEdit", "get_code_completion_options", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Code_Completion_Options;

   Get_Code_Completion_Option_Bind : Runtime.Method_Cache;

   function Get_Code_Completion_Option (Self : Godot.CodeEdit.CodeEdit; Index : Integer) return Godot.Dictionary is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Code_Completion_Option_Bind, "CodeEdit", "get_code_completion_option", 3485342025,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Code_Completion_Option;

   Get_Code_Completion_Selected_Index_Bind : Runtime.Method_Cache;

   function Get_Code_Completion_Selected_Index (Self : Godot.CodeEdit.CodeEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Code_Completion_Selected_Index_Bind, "CodeEdit", "get_code_completion_selected_index",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Code_Completion_Selected_Index;

   Set_Code_Completion_Selected_Index_Bind : Runtime.Method_Cache;

   procedure Set_Code_Completion_Selected_Index (Self : Godot.CodeEdit.CodeEdit; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Code_Completion_Selected_Index_Bind, "CodeEdit", "set_code_completion_selected_index",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Set_Code_Completion_Selected_Index;

   Confirm_Code_Completion_Bind : Runtime.Method_Cache;

   procedure Confirm_Code_Completion (Self : Godot.CodeEdit.CodeEdit; Replace : Boolean := False) is
      Replace_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Replace);
   begin
      Runtime.Call (Confirm_Code_Completion_Bind, "CodeEdit", "confirm_code_completion", 107499316,
         Runtime.Not_Null (Godot.Handle (Self)), [Replace_Argument'Address], System.Null_Address);
   end Confirm_Code_Completion;

   Cancel_Code_Completion_Bind : Runtime.Method_Cache;

   procedure Cancel_Code_Completion (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Cancel_Code_Completion_Bind, "CodeEdit", "cancel_code_completion", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Cancel_Code_Completion;

   Set_Code_Completion_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Code_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Code_Completion_Enabled_Bind, "CodeEdit", "set_code_completion_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Code_Completion_Enabled;

   Is_Code_Completion_Enabled_Bind : Runtime.Method_Cache;

   function Is_Code_Completion_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Code_Completion_Enabled_Bind, "CodeEdit", "is_code_completion_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Code_Completion_Enabled;

   Set_Code_Completion_Prefixes_Bind : Runtime.Method_Cache;

   procedure Set_Code_Completion_Prefixes (Self : Godot.CodeEdit.CodeEdit; Prefixes : Godot.GArray) is
   begin
      Runtime.Call (Set_Code_Completion_Prefixes_Bind, "CodeEdit", "set_code_completion_prefixes", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Prefixes.Value.Native'Address], System.Null_Address);
   end Set_Code_Completion_Prefixes;

   Get_Code_Completion_Prefixes_Bind : Runtime.Method_Cache;

   function Get_Code_Completion_Prefixes (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Code_Completion_Prefixes_Bind, "CodeEdit", "get_code_completion_prefixes", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Code_Completion_Prefixes;

   Set_Line_Length_Guidelines_Bind : Runtime.Method_Cache;

   procedure Set_Line_Length_Guidelines (Self : Godot.CodeEdit.CodeEdit; Guideline_Columns : Godot.GArray) is
   begin
      Runtime.Call (Set_Line_Length_Guidelines_Bind, "CodeEdit", "set_line_length_guidelines", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Guideline_Columns.Value.Native'Address], System.Null_Address);
   end Set_Line_Length_Guidelines;

   Get_Line_Length_Guidelines_Bind : Runtime.Method_Cache;

   function Get_Line_Length_Guidelines (Self : Godot.CodeEdit.CodeEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Line_Length_Guidelines_Bind, "CodeEdit", "get_line_length_guidelines", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Line_Length_Guidelines;

   Set_Symbol_Lookup_On_Click_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Symbol_Lookup_On_Click_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Symbol_Lookup_On_Click_Enabled_Bind, "CodeEdit", "set_symbol_lookup_on_click_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Symbol_Lookup_On_Click_Enabled;

   Is_Symbol_Lookup_On_Click_Enabled_Bind : Runtime.Method_Cache;

   function Is_Symbol_Lookup_On_Click_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Symbol_Lookup_On_Click_Enabled_Bind, "CodeEdit", "is_symbol_lookup_on_click_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Symbol_Lookup_On_Click_Enabled;

   Get_Text_For_Symbol_Lookup_Bind : Runtime.Method_Cache;

   function Get_Text_For_Symbol_Lookup (Self : Godot.CodeEdit.CodeEdit) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_For_Symbol_Lookup_Bind, "CodeEdit", "get_text_for_symbol_lookup", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Text_For_Symbol_Lookup;

   Get_Text_With_Cursor_Char_Bind : Runtime.Method_Cache;

   function Get_Text_With_Cursor_Char
     (Self   : Godot.CodeEdit.CodeEdit;
      Line   : Integer;
      Column : Integer) return Godot.GString is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_With_Cursor_Char_Bind, "CodeEdit", "get_text_with_cursor_char", 1391810591,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Column_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Text_With_Cursor_Char;

   Set_Symbol_Lookup_Word_As_Valid_Bind : Runtime.Method_Cache;

   procedure Set_Symbol_Lookup_Word_As_Valid (Self : Godot.CodeEdit.CodeEdit; Valid : Boolean) is
      Valid_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Valid);
   begin
      Runtime.Call (Set_Symbol_Lookup_Word_As_Valid_Bind, "CodeEdit", "set_symbol_lookup_word_as_valid", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Valid_Argument'Address], System.Null_Address);
   end Set_Symbol_Lookup_Word_As_Valid;

   Set_Symbol_Tooltip_On_Hover_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Symbol_Tooltip_On_Hover_Enabled (Self : Godot.CodeEdit.CodeEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Symbol_Tooltip_On_Hover_Enabled_Bind, "CodeEdit", "set_symbol_tooltip_on_hover_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Symbol_Tooltip_On_Hover_Enabled;

   Is_Symbol_Tooltip_On_Hover_Enabled_Bind : Runtime.Method_Cache;

   function Is_Symbol_Tooltip_On_Hover_Enabled (Self : Godot.CodeEdit.CodeEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Symbol_Tooltip_On_Hover_Enabled_Bind, "CodeEdit", "is_symbol_tooltip_on_hover_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Symbol_Tooltip_On_Hover_Enabled;

   Move_Lines_Up_Bind : Runtime.Method_Cache;

   procedure Move_Lines_Up (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Move_Lines_Up_Bind, "CodeEdit", "move_lines_up", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Move_Lines_Up;

   Move_Lines_Down_Bind : Runtime.Method_Cache;

   procedure Move_Lines_Down (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Move_Lines_Down_Bind, "CodeEdit", "move_lines_down", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Move_Lines_Down;

   Delete_Lines_Bind : Runtime.Method_Cache;

   procedure Delete_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Delete_Lines_Bind, "CodeEdit", "delete_lines", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Delete_Lines;

   Join_Lines_Bind : Runtime.Method_Cache;

   procedure Join_Lines (Self : Godot.CodeEdit.CodeEdit; Line_Ending : Godot.GString := " ") is
   begin
      Runtime.Call (Join_Lines_Bind, "CodeEdit", "join_lines", 4063782979, Runtime.Not_Null (Godot.Handle (Self)),
         [Line_Ending.Value.Native'Address], System.Null_Address);
   end Join_Lines;

   Duplicate_Selection_Bind : Runtime.Method_Cache;

   procedure Duplicate_Selection (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Duplicate_Selection_Bind, "CodeEdit", "duplicate_selection", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Duplicate_Selection;

   Duplicate_Lines_Bind : Runtime.Method_Cache;

   procedure Duplicate_Lines (Self : Godot.CodeEdit.CodeEdit) is
   begin
      Runtime.Call (Duplicate_Lines_Bind, "CodeEdit", "duplicate_lines", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Duplicate_Lines;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Confirm_Code_Completion_Callback :
        access procedure
          (Self    : in out Extended;
           Replace : Boolean) := Confirm_Code_Completion;
      procedure Confirm_Code_Completion_Thunk
        is new Godot.Virtuals.CodeEdit.Confirm_Code_Completion
          (Extended, Confirm_Code_Completion_Callback);
      Request_Code_Completion_Callback :
        access procedure
          (Self  : in out Extended;
           Force : Boolean) := Request_Code_Completion;
      procedure Request_Code_Completion_Thunk
        is new Godot.Virtuals.CodeEdit.Request_Code_Completion
          (Extended, Request_Code_Completion_Callback);
      Filter_Code_Completion_Candidates_Callback :
        access function
          (Self       : in out Extended;
           Candidates : Godot.GArray)
          return Godot.GArray := Filter_Code_Completion_Candidates;
      procedure Filter_Code_Completion_Candidates_Thunk
        is new Godot.Virtuals.CodeEdit.Filter_Code_Completion_Candidates
          (Extended, Filter_Code_Completion_Candidates_Callback);
      Handle_Unicode_Input_Callback :
        access procedure
          (Self         : in out Extended;
           Unicode_Char : Integer;
           Caret_Index  : Integer) := Handle_Unicode_Input;
      procedure Handle_Unicode_Input_Thunk
        is new Godot.Virtuals.TextEdit.Handle_Unicode_Input
          (Extended, Handle_Unicode_Input_Callback);
      Backspace_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Backspace;
      procedure Backspace_Thunk
        is new Godot.Virtuals.TextEdit.Backspace
          (Extended, Backspace_Callback);
      Cut_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Cut;
      procedure Cut_Thunk
        is new Godot.Virtuals.TextEdit.Cut
          (Extended, Cut_Callback);
      Copy_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Copy;
      procedure Copy_Thunk
        is new Godot.Virtuals.TextEdit.Copy
          (Extended, Copy_Callback);
      Paste_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Paste;
      procedure Paste_Thunk
        is new Godot.Virtuals.TextEdit.Paste
          (Extended, Paste_Callback);
      Paste_Primary_Clipboard_Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer) := Paste_Primary_Clipboard;
      procedure Paste_Primary_Clipboard_Thunk
        is new Godot.Virtuals.TextEdit.Paste_Primary_Clipboard
          (Extended, Paste_Primary_Clipboard_Callback);
      Has_Point_Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := Has_Point;
      procedure Has_Point_Thunk
        is new Godot.Virtuals.Control.Has_Point
          (Extended, Has_Point_Callback);
      Structured_Text_Parser_Callback :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := Structured_Text_Parser;
      procedure Structured_Text_Parser_Thunk
        is new Godot.Virtuals.Control.Structured_Text_Parser
          (Extended, Structured_Text_Parser_Callback);
      Get_Maximum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Maximum_Size;
      procedure Get_Maximum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Maximum_Size
          (Extended, Get_Maximum_Size_Callback);
      Get_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Minimum_Size;
      procedure Get_Minimum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Minimum_Size
          (Extended, Get_Minimum_Size_Callback);
      Get_Tooltip_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := Get_Tooltip;
      procedure Get_Tooltip_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip
          (Extended, Get_Tooltip_Callback);
      Get_Tooltip_Auto_Translate_Mode_At_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := Get_Tooltip_Auto_Translate_Mode_At;
      procedure Get_Tooltip_Auto_Translate_Mode_At_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip_Auto_Translate_Mode_At
          (Extended, Get_Tooltip_Auto_Translate_Mode_At_Callback);
      Get_Drag_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := Get_Drag_Data;
      procedure Get_Drag_Data_Thunk
        is new Godot.Virtuals.Control.Get_Drag_Data
          (Extended, Get_Drag_Data_Callback);
      Can_Drop_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := Can_Drop_Data;
      procedure Can_Drop_Data_Thunk
        is new Godot.Virtuals.Control.Can_Drop_Data
          (Extended, Can_Drop_Data_Callback);
      Drop_Data_Callback :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := Drop_Data;
      procedure Drop_Data_Thunk
        is new Godot.Virtuals.Control.Drop_Data
          (Extended, Drop_Data_Callback);
      Make_Custom_Tooltip_Callback :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := Make_Custom_Tooltip;
      procedure Make_Custom_Tooltip_Thunk
        is new Godot.Virtuals.Control.Make_Custom_Tooltip
          (Extended, Make_Custom_Tooltip_Callback);
      Get_Cursor_Shape_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := Get_Cursor_Shape;
      procedure Get_Cursor_Shape_Thunk
        is new Godot.Virtuals.Control.Get_Cursor_Shape
          (Extended, Get_Cursor_Shape_Callback);
      Accessibility_Get_Contextual_Info_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Accessibility_Get_Contextual_Info;
      procedure Accessibility_Get_Contextual_Info_Thunk
        is new Godot.Virtuals.Control.Accessibility_Get_Contextual_Info
          (Extended, Accessibility_Get_Contextual_Info_Callback);
      Get_Accessibility_Container_Name_Callback :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := Get_Accessibility_Container_Name;
      procedure Get_Accessibility_Container_Name_Thunk
        is new Godot.Virtuals.Control.Get_Accessibility_Container_Name
          (Extended, Get_Accessibility_Container_Name_Callback);
      Gui_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Gui_Input;
      procedure Gui_Input_Thunk
        is new Godot.Virtuals.Control.Gui_Input
          (Extended, Gui_Input_Callback);
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "CodeEdit", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Confirm_Code_Completion /= null then
            Registry.Add_Virtual (Class, "_confirm_code_completion", Confirm_Code_Completion_Thunk'Unrestricted_Access);
         end if;
         if Request_Code_Completion /= null then
            Registry.Add_Virtual (Class, "_request_code_completion", Request_Code_Completion_Thunk'Unrestricted_Access);
         end if;
         if Filter_Code_Completion_Candidates /= null then
            Registry.Add_Virtual (Class, "_filter_code_completion_candidates",
              Filter_Code_Completion_Candidates_Thunk'Unrestricted_Access);
         end if;
         if Handle_Unicode_Input /= null then
            Registry.Add_Virtual (Class, "_handle_unicode_input", Handle_Unicode_Input_Thunk'Unrestricted_Access);
         end if;
         if Backspace /= null then
            Registry.Add_Virtual (Class, "_backspace", Backspace_Thunk'Unrestricted_Access);
         end if;
         if Cut /= null then
            Registry.Add_Virtual (Class, "_cut", Cut_Thunk'Unrestricted_Access);
         end if;
         if Copy /= null then
            Registry.Add_Virtual (Class, "_copy", Copy_Thunk'Unrestricted_Access);
         end if;
         if Paste /= null then
            Registry.Add_Virtual (Class, "_paste", Paste_Thunk'Unrestricted_Access);
         end if;
         if Paste_Primary_Clipboard /= null then
            Registry.Add_Virtual (Class, "_paste_primary_clipboard", Paste_Primary_Clipboard_Thunk'Unrestricted_Access);
         end if;
         if Has_Point /= null then
            Registry.Add_Virtual (Class, "_has_point", Has_Point_Thunk'Unrestricted_Access);
         end if;
         if Structured_Text_Parser /= null then
            Registry.Add_Virtual (Class, "_structured_text_parser", Structured_Text_Parser_Thunk'Unrestricted_Access);
         end if;
         if Get_Maximum_Size /= null then
            Registry.Add_Virtual (Class, "_get_maximum_size", Get_Maximum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_minimum_size", Get_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip /= null then
            Registry.Add_Virtual (Class, "_get_tooltip", Get_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip_Auto_Translate_Mode_At /= null then
            Registry.Add_Virtual (Class, "_get_tooltip_auto_translate_mode_at",
              Get_Tooltip_Auto_Translate_Mode_At_Thunk'Unrestricted_Access);
         end if;
         if Get_Drag_Data /= null then
            Registry.Add_Virtual (Class, "_get_drag_data", Get_Drag_Data_Thunk'Unrestricted_Access);
         end if;
         if Can_Drop_Data /= null then
            Registry.Add_Virtual (Class, "_can_drop_data", Can_Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Drop_Data /= null then
            Registry.Add_Virtual (Class, "_drop_data", Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Make_Custom_Tooltip /= null then
            Registry.Add_Virtual (Class, "_make_custom_tooltip", Make_Custom_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Cursor_Shape /= null then
            Registry.Add_Virtual (Class, "_get_cursor_shape", Get_Cursor_Shape_Thunk'Unrestricted_Access);
         end if;
         if Accessibility_Get_Contextual_Info /= null then
            Registry.Add_Virtual (Class, "_accessibility_get_contextual_info",
              Accessibility_Get_Contextual_Info_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Container_Name /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_container_name",
              Get_Accessibility_Container_Name_Thunk'Unrestricted_Access);
         end if;
         if Gui_Input /= null then
            Registry.Add_Virtual (Class, "_gui_input", Gui_Input_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CodeEdit", Godot.CodeEdit.CodeEdit'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.CodeEdit;
