--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TextEdit;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SyntaxHighlighter;

package body Godot.SyntaxHighlighter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SyntaxHighlighter.SyntaxHighlighter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SyntaxHighlighter'Class is
   begin
      return SyntaxHighlighter'Class (Runtime.Construct_Object ("SyntaxHighlighter", SyntaxHighlighter'Tag,
        Counted => True));
   end Create;

   Get_Line_Syntax_Highlighting_Bind : Runtime.Method_Cache;

   function Get_Line_Syntax_Highlighting
     (Self : Godot.SyntaxHighlighter.SyntaxHighlighter;
      Line : Integer) return Godot.Dictionary is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Line_Syntax_Highlighting_Bind, "SyntaxHighlighter", "get_line_syntax_highlighting",
         3554694381, Godot.Handle (Self), [Line_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Line_Syntax_Highlighting;

   Update_Cache_Bind : Runtime.Method_Cache;

   procedure Update_Cache (Self : Godot.SyntaxHighlighter.SyntaxHighlighter) is
   begin
      Runtime.Call (Update_Cache_Bind, "SyntaxHighlighter", "update_cache", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update_Cache;

   Clear_Highlighting_Cache_Bind : Runtime.Method_Cache;

   procedure Clear_Highlighting_Cache (Self : Godot.SyntaxHighlighter.SyntaxHighlighter) is
   begin
      Runtime.Call (Clear_Highlighting_Cache_Bind, "SyntaxHighlighter", "clear_highlighting_cache", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Highlighting_Cache;

   Get_Text_Edit_Bind : Runtime.Method_Cache;

   function Get_Text_Edit (Self : Godot.SyntaxHighlighter.SyntaxHighlighter) return Godot.TextEdit.TextEdit'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Text_Edit_Bind, "SyntaxHighlighter", "get_text_edit", 1893027089, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextEdit.TextEdit'Class (Runtime.Wrap (Result, Godot.TextEdit.TextEdit'Tag, Counted => False,
         Owned => True));
   end Get_Text_Edit;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "SyntaxHighlighter", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Line_Syntax_Highlighting /= null then
            Registry.Add_Virtual (Class, "_get_line_syntax_highlighting",
              Get_Line_Syntax_Highlighting_Thunk'Unrestricted_Access);
         end if;
         if Clear_Highlighting_Cache /= null then
            Registry.Add_Virtual (Class, "_clear_highlighting_cache",
              Clear_Highlighting_Cache_Thunk'Unrestricted_Access);
         end if;
         if Update_Cache /= null then
            Registry.Add_Virtual (Class, "_update_cache", Update_Cache_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SyntaxHighlighter", Godot.SyntaxHighlighter.SyntaxHighlighter'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.SyntaxHighlighter;
