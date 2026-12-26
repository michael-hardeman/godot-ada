--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SyntaxHighlighter;

package body Godot.CodeHighlighter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CodeHighlighter.CodeHighlighter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CodeHighlighter'Class is
   begin
      return CodeHighlighter'Class (Runtime.Construct_Object ("CodeHighlighter", CodeHighlighter'Tag));
   end Create;

   Add_Keyword_Color_Bind : Runtime.Method_Cache;

   procedure Add_Keyword_Color
     (Self        : Godot.CodeHighlighter.CodeHighlighter;
      Keyword     : Godot.GString;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Add_Keyword_Color_Bind, "CodeHighlighter", "add_keyword_color", 1636512886,
         Runtime.Not_Null (Godot.Handle (Self)), [Keyword.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Add_Keyword_Color;

   Remove_Keyword_Color_Bind : Runtime.Method_Cache;

   procedure Remove_Keyword_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Keyword : Godot.GString) is
   begin
      Runtime.Call (Remove_Keyword_Color_Bind, "CodeHighlighter", "remove_keyword_color", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Keyword.Value.Native'Address], System.Null_Address);
   end Remove_Keyword_Color;

   Has_Keyword_Color_Bind : Runtime.Method_Cache;

   function Has_Keyword_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Keyword : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Keyword_Color_Bind, "CodeHighlighter", "has_keyword_color", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Keyword.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Keyword_Color;

   Get_Keyword_Color_Bind : Runtime.Method_Cache;

   function Get_Keyword_Color
     (Self    : Godot.CodeHighlighter.CodeHighlighter;
      Keyword : Godot.GString) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Keyword_Color_Bind, "CodeHighlighter", "get_keyword_color", 3855908743,
         Runtime.Not_Null (Godot.Handle (Self)), [Keyword.Value.Native'Address], Result'Address);
      return Result;
   end Get_Keyword_Color;

   Set_Keyword_Colors_Bind : Runtime.Method_Cache;

   procedure Set_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter; Keywords : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Keyword_Colors_Bind, "CodeHighlighter", "set_keyword_colors", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Keywords.Value.Native'Address], System.Null_Address);
   end Set_Keyword_Colors;

   Clear_Keyword_Colors_Bind : Runtime.Method_Cache;

   procedure Clear_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) is
   begin
      Runtime.Call (Clear_Keyword_Colors_Bind, "CodeHighlighter", "clear_keyword_colors", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Keyword_Colors;

   Get_Keyword_Colors_Bind : Runtime.Method_Cache;

   function Get_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Keyword_Colors_Bind, "CodeHighlighter", "get_keyword_colors", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Keyword_Colors;

   Add_Member_Keyword_Color_Bind : Runtime.Method_Cache;

   procedure Add_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString;
      Color_Value    : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Add_Member_Keyword_Color_Bind, "CodeHighlighter", "add_member_keyword_color", 1636512886,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Add_Member_Keyword_Color;

   Remove_Member_Keyword_Color_Bind : Runtime.Method_Cache;

   procedure Remove_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) is
   begin
      Runtime.Call (Remove_Member_Keyword_Color_Bind, "CodeHighlighter", "remove_member_keyword_color", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address], System.Null_Address);
   end Remove_Member_Keyword_Color;

   Has_Member_Keyword_Color_Bind : Runtime.Method_Cache;

   function Has_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Member_Keyword_Color_Bind, "CodeHighlighter", "has_member_keyword_color", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Member_Keyword_Color;

   Get_Member_Keyword_Color_Bind : Runtime.Method_Cache;

   function Get_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Member_Keyword_Color_Bind, "CodeHighlighter", "get_member_keyword_color", 3855908743,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address], Result'Address);
      return Result;
   end Get_Member_Keyword_Color;

   Set_Member_Keyword_Colors_Bind : Runtime.Method_Cache;

   procedure Set_Member_Keyword_Colors
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Member_Keyword_Colors_Bind, "CodeHighlighter", "set_member_keyword_colors", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Member_Keyword.Value.Native'Address], System.Null_Address);
   end Set_Member_Keyword_Colors;

   Clear_Member_Keyword_Colors_Bind : Runtime.Method_Cache;

   procedure Clear_Member_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) is
   begin
      Runtime.Call (Clear_Member_Keyword_Colors_Bind, "CodeHighlighter", "clear_member_keyword_colors", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Member_Keyword_Colors;

   Get_Member_Keyword_Colors_Bind : Runtime.Method_Cache;

   function Get_Member_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Member_Keyword_Colors_Bind, "CodeHighlighter", "get_member_keyword_colors", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Member_Keyword_Colors;

   Add_Color_Region_Bind : Runtime.Method_Cache;

   procedure Add_Color_Region
     (Self        : Godot.CodeHighlighter.CodeHighlighter;
      Start_Key   : Godot.GString;
      End_Key     : Godot.GString;
      Color_Value : Godot.Color;
      Line_Only   : Boolean := False) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Line_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Line_Only);
   begin
      Runtime.Call (Add_Color_Region_Bind, "CodeHighlighter", "add_color_region", 2924977451,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address, End_Key.Value.Native'Address,
         Color_Value_Argument'Address, Line_Only_Argument'Address], System.Null_Address);
   end Add_Color_Region;

   Remove_Color_Region_Bind : Runtime.Method_Cache;

   procedure Remove_Color_Region (Self : Godot.CodeHighlighter.CodeHighlighter; Start_Key : Godot.GString) is
   begin
      Runtime.Call (Remove_Color_Region_Bind, "CodeHighlighter", "remove_color_region", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address], System.Null_Address);
   end Remove_Color_Region;

   Has_Color_Region_Bind : Runtime.Method_Cache;

   function Has_Color_Region (Self : Godot.CodeHighlighter.CodeHighlighter; Start_Key : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Color_Region_Bind, "CodeHighlighter", "has_color_region", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Start_Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Color_Region;

   Set_Color_Regions_Bind : Runtime.Method_Cache;

   procedure Set_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Regions : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Color_Regions_Bind, "CodeHighlighter", "set_color_regions", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Regions.Value.Native'Address], System.Null_Address);
   end Set_Color_Regions;

   Clear_Color_Regions_Bind : Runtime.Method_Cache;

   procedure Clear_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter) is
   begin
      Runtime.Call (Clear_Color_Regions_Bind, "CodeHighlighter", "clear_color_regions", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Color_Regions;

   Get_Color_Regions_Bind : Runtime.Method_Cache;

   function Get_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Color_Regions_Bind, "CodeHighlighter", "get_color_regions", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Color_Regions;

   Set_Function_Color_Bind : Runtime.Method_Cache;

   procedure Set_Function_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Function_Color_Bind, "CodeHighlighter", "set_function_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Function_Color;

   Get_Function_Color_Bind : Runtime.Method_Cache;

   function Get_Function_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Function_Color_Bind, "CodeHighlighter", "get_function_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Function_Color;

   Set_Number_Color_Bind : Runtime.Method_Cache;

   procedure Set_Number_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Number_Color_Bind, "CodeHighlighter", "set_number_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Number_Color;

   Get_Number_Color_Bind : Runtime.Method_Cache;

   function Get_Number_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Number_Color_Bind, "CodeHighlighter", "get_number_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Number_Color;

   Set_Symbol_Color_Bind : Runtime.Method_Cache;

   procedure Set_Symbol_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Symbol_Color_Bind, "CodeHighlighter", "set_symbol_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Symbol_Color;

   Get_Symbol_Color_Bind : Runtime.Method_Cache;

   function Get_Symbol_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Symbol_Color_Bind, "CodeHighlighter", "get_symbol_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Symbol_Color;

   Set_Member_Variable_Color_Bind : Runtime.Method_Cache;

   procedure Set_Member_Variable_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Member_Variable_Color_Bind, "CodeHighlighter", "set_member_variable_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Member_Variable_Color;

   Get_Member_Variable_Color_Bind : Runtime.Method_Cache;

   function Get_Member_Variable_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Member_Variable_Color_Bind, "CodeHighlighter", "get_member_variable_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Member_Variable_Color;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Line_Syntax_Highlighting_Callback :
        access function
          (Self : in out Extended;
           Line : Integer)
          return Godot.Dictionary := Get_Line_Syntax_Highlighting;
      procedure Get_Line_Syntax_Highlighting_Thunk
        is new Godot.Virtuals.SyntaxHighlighter.Get_Line_Syntax_Highlighting
          (Extended, Get_Line_Syntax_Highlighting_Callback);
      Clear_Highlighting_Cache_Callback :
        access procedure
          (Self : in out Extended) := Clear_Highlighting_Cache;
      procedure Clear_Highlighting_Cache_Thunk
        is new Godot.Virtuals.SyntaxHighlighter.Clear_Highlighting_Cache
          (Extended, Clear_Highlighting_Cache_Callback);
      Update_Cache_Callback :
        access procedure
          (Self : in out Extended) := Update_Cache;
      procedure Update_Cache_Thunk
        is new Godot.Virtuals.SyntaxHighlighter.Update_Cache
          (Extended, Update_Cache_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Line_Syntax_Highlighting /= null then
            Shared.Add_Virtual ("_get_line_syntax_highlighting",
              Get_Line_Syntax_Highlighting_Thunk'Unrestricted_Access);
         end if;
         if Clear_Highlighting_Cache /= null then
            Shared.Add_Virtual ("_clear_highlighting_cache", Clear_Highlighting_Cache_Thunk'Unrestricted_Access);
         end if;
         if Update_Cache /= null then
            Shared.Add_Virtual ("_update_cache", Update_Cache_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CodeHighlighter", Godot.CodeHighlighter.CodeHighlighter'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.CodeHighlighter;
