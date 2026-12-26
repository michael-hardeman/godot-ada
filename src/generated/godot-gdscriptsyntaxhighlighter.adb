--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.EditorSyntaxHighlighter;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SyntaxHighlighter;

package body Godot.GDScriptSyntaxHighlighter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GDScriptSyntaxHighlighter.GDScriptSyntaxHighlighter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GDScriptSyntaxHighlighter'Class is
   begin
      return GDScriptSyntaxHighlighter'Class (Runtime.Construct_Object ("GDScriptSyntaxHighlighter",
        GDScriptSyntaxHighlighter'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Name;
      procedure Get_Name_Thunk
        is new Godot.Virtuals.EditorSyntaxHighlighter.Get_Name
          (Extended, Get_Name_Callback);
      Get_Supported_Languages_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Supported_Languages;
      procedure Get_Supported_Languages_Thunk
        is new Godot.Virtuals.EditorSyntaxHighlighter.Get_Supported_Languages
          (Extended, Get_Supported_Languages_Callback);
      Create_Callback :
        access function
          (Self : in out Extended)
          return Godot.EditorSyntaxHighlighter.EditorSyntaxHighlighter'Class := Create;
      procedure Create_Thunk
        is new Godot.Virtuals.EditorSyntaxHighlighter.Create
          (Extended, Create_Callback);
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
         if Get_Name /= null then
            Shared.Add_Virtual ("_get_name", Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Supported_Languages /= null then
            Shared.Add_Virtual ("_get_supported_languages", Get_Supported_Languages_Thunk'Unrestricted_Access);
         end if;
         if Create /= null then
            Shared.Add_Virtual ("_create", Create_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("GDScriptSyntaxHighlighter",
        Godot.GDScriptSyntaxHighlighter.GDScriptSyntaxHighlighter'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GDScriptSyntaxHighlighter;
