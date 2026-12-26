--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.ImageFormatLoader;
limited with Godot.FileAccess;
limited with Godot.Image;

package Godot.ImageFormatLoaderExtension is

   type ImageFormatLoaderExtension is new Godot.ImageFormatLoader.ImageFormatLoader with null record;

   --  A new ImageFormatLoaderExtension, like ImageFormatLoaderExtension.new () in GDScript.
   function Create return ImageFormatLoaderExtension'Class;

   procedure Add_Format_Loader (Self : Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension);

   procedure Remove_Format_Loader (Self : Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension);

   --  Make Extended, an Ada type derived from ImageFormatLoaderExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ImageFormatLoaderExtension.ImageFormatLoaderExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Recognized_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Load_Image :
        access function
          (Self             : in out Extended;
           Image_Value      : Godot.Image.Image'Class;
           Fileaccess_Value : Godot.FileAccess.FileAccess'Class;
           Flags            : Godot.ImageFormatLoader.LoaderFlags;
           Scale            : Float)
          return Godot.Global_Scope.Error := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ImageFormatLoaderExtension;
