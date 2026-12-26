--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.EditorResourcePreviewGenerator;

package body Godot.EditorResourcePreviewGenerator is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorResourcePreviewGenerator'Class is
   begin
      return EditorResourcePreviewGenerator'Class (Runtime.Construct_Object ("EditorResourcePreviewGenerator",
        EditorResourcePreviewGenerator'Tag));
   end Create;

   Request_Draw_And_Wait_Bind : Runtime.Method_Cache;

   procedure Request_Draw_And_Wait
     (Self     : Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator;
      Viewport : Godot.RID) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
   begin
      Runtime.Call (Request_Draw_And_Wait_Bind, "EditorResourcePreviewGenerator", "request_draw_and_wait", 145472570,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address], System.Null_Address);
   end Request_Draw_And_Wait;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Handles_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean := Handles;
      procedure Handles_Thunk
        is new Godot.Virtuals.EditorResourcePreviewGenerator.Handles
          (Extended, Handles_Callback);
      Generate_Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Size           : Godot.Vector2i;
           Metadata       : Godot.Dictionary)
          return Godot.Texture2D.Texture2D'Class := Generate;
      procedure Generate_Thunk
        is new Godot.Virtuals.EditorResourcePreviewGenerator.Generate
          (Extended, Generate_Callback);
      Generate_From_Path_Callback :
        access function
          (Self     : in out Extended;
           Path     : Godot.GString;
           Size     : Godot.Vector2i;
           Metadata : Godot.Dictionary)
          return Godot.Texture2D.Texture2D'Class := Generate_From_Path;
      procedure Generate_From_Path_Thunk
        is new Godot.Virtuals.EditorResourcePreviewGenerator.Generate_From_Path
          (Extended, Generate_From_Path_Callback);
      Generate_Small_Preview_Automatically_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Generate_Small_Preview_Automatically;
      procedure Generate_Small_Preview_Automatically_Thunk
        is new Godot.Virtuals.EditorResourcePreviewGenerator.Generate_Small_Preview_Automatically
          (Extended, Generate_Small_Preview_Automatically_Callback);
      Can_Generate_Small_Preview_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Generate_Small_Preview;
      procedure Can_Generate_Small_Preview_Thunk
        is new Godot.Virtuals.EditorResourcePreviewGenerator.Can_Generate_Small_Preview
          (Extended, Can_Generate_Small_Preview_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Handles /= null then
            Shared.Add_Virtual ("_handles", Handles_Thunk'Unrestricted_Access);
         end if;
         if Generate /= null then
            Shared.Add_Virtual ("_generate", Generate_Thunk'Unrestricted_Access);
         end if;
         if Generate_From_Path /= null then
            Shared.Add_Virtual ("_generate_from_path", Generate_From_Path_Thunk'Unrestricted_Access);
         end if;
         if Generate_Small_Preview_Automatically /= null then
            Shared.Add_Virtual ("_generate_small_preview_automatically",
              Generate_Small_Preview_Automatically_Thunk'Unrestricted_Access);
         end if;
         if Can_Generate_Small_Preview /= null then
            Shared.Add_Virtual ("_can_generate_small_preview", Can_Generate_Small_Preview_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorResourcePreviewGenerator",
        Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorResourcePreviewGenerator;
