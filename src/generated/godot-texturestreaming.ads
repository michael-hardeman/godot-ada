--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Interfaces;

package Godot.TextureStreaming is

   type TextureStreaming is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return TextureStreaming;

   --  A new TextureStreaming, like TextureStreaming.new () in GDScript.
   function Create return TextureStreaming'Class;

   function Get_Min_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming) return Integer;

   procedure Set_Min_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming; Min_Lod : Integer);

   function Get_Max_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming) return Integer;

   procedure Set_Max_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming; Max_Lod : Integer);

   function Get_Memory_Budget_Mb_Override
     (Self : Godot.TextureStreaming.TextureStreaming) return Interfaces.Unsigned_32;

   procedure Set_Memory_Budget_Mb_Override
     (Self : Godot.TextureStreaming.TextureStreaming;
      Mb   : Interfaces.Unsigned_32);

   function Get_Memory_Budget_Bytes_Used
     (Self : Godot.TextureStreaming.TextureStreaming) return Interfaces.Unsigned_64;

   procedure Flush_Texture_Streaming (Self : Godot.TextureStreaming.TextureStreaming);

   --  Make Extended, an Ada type derived from TextureStreaming, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextureStreaming.TextureStreaming with private;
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

end Godot.TextureStreaming;
