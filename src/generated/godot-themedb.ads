--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.AudioStream;
limited with Godot.Font;
limited with Godot.StyleBox;
limited with Godot.Texture2D;
limited with Godot.Theme;

package Godot.ThemeDB is

   type ThemeDB is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return ThemeDB;

   --  A new ThemeDB, like ThemeDB.new () in GDScript.
   function Create return ThemeDB'Class;

   function Get_Default_Theme (Self : Godot.ThemeDB.ThemeDB) return Godot.Theme.Theme'Class;

   function Get_Project_Theme (Self : Godot.ThemeDB.ThemeDB) return Godot.Theme.Theme'Class;

   procedure Set_Fallback_Base_Scale (Self : Godot.ThemeDB.ThemeDB; Base_Scale : Float);

   function Get_Fallback_Base_Scale (Self : Godot.ThemeDB.ThemeDB) return Float;

   procedure Set_Fallback_Font (Self : Godot.ThemeDB.ThemeDB; Font_Value : Godot.Font.Font'Class);

   function Get_Fallback_Font (Self : Godot.ThemeDB.ThemeDB) return Godot.Font.Font'Class;

   procedure Set_Fallback_Font_Size (Self : Godot.ThemeDB.ThemeDB; Font_Size : Integer);

   function Get_Fallback_Font_Size (Self : Godot.ThemeDB.ThemeDB) return Integer;

   procedure Set_Fallback_Icon (Self : Godot.ThemeDB.ThemeDB; Icon : Godot.Texture2D.Texture2D'Class);

   function Get_Fallback_Icon (Self : Godot.ThemeDB.ThemeDB) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Fallback_Stylebox (Self : Godot.ThemeDB.ThemeDB; Stylebox_Value : Godot.StyleBox.StyleBox'Class);

   function Get_Fallback_Stylebox (Self : Godot.ThemeDB.ThemeDB) return Godot.StyleBox.StyleBox'Class;

   procedure Set_Fallback_Sound (Self : Godot.ThemeDB.ThemeDB; Audio : Godot.AudioStream.AudioStream'Class);

   function Get_Fallback_Sound (Self : Godot.ThemeDB.ThemeDB) return Godot.AudioStream.AudioStream'Class;

   --  Make Extended, an Ada type derived from ThemeDB, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ThemeDB.ThemeDB with private;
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

end Godot.ThemeDB;
