--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.Texture2D;
limited with Godot.Image;
limited with Godot.Material;

package Godot.DrawableTexture2D is

   type DrawableTexture2D is new Godot.Texture2D.Texture2D with null record;

   type DrawableFormat is
     (DRAWABLE_FORMAT_RGBA8,
      DRAWABLE_FORMAT_RGBA8_SRGB,
      DRAWABLE_FORMAT_RGBAH,
      DRAWABLE_FORMAT_RGBAF);
   for DrawableFormat use
     (DRAWABLE_FORMAT_RGBA8 => 0,
      DRAWABLE_FORMAT_RGBA8_SRGB => 1,
      DRAWABLE_FORMAT_RGBAH => 2,
      DRAWABLE_FORMAT_RGBAF => 3);
   for DrawableFormat'Size use 64;

   --  A new DrawableTexture2D, like DrawableTexture2D.new () in GDScript.
   function Create return DrawableTexture2D'Class;

   procedure Set_Format
     (Self   : Godot.DrawableTexture2D.DrawableTexture2D;
      Format : Godot.DrawableTexture2D.DrawableFormat);

   procedure Set_Use_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D; Mipmaps : Boolean);

   function Get_Use_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D) return Boolean;

   procedure Setup
     (Self        : Godot.DrawableTexture2D.DrawableTexture2D;
      Width       : Integer;
      Height      : Integer;
      Format      : Godot.DrawableTexture2D.DrawableFormat;
      Color_Value : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Use_Mipmaps : Boolean := False);

   procedure Blit_Rect
     (Self           : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect           : Godot.Rect2i;
      Source         : Godot.Texture2D.Texture2D'Class;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap         : Integer := 0;
      Material_Value : Godot.Material.Material'Class);

   --  Blit_Rect with Material_Value at its default.
   procedure Blit_Rect
     (Self     : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect     : Godot.Rect2i;
      Source   : Godot.Texture2D.Texture2D'Class;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap   : Integer := 0);

   --  Godot types: Sources is Array[Texture2D]; Extra_Targets is Array[DrawableTexture2D].
   procedure Blit_Rect_Multi
     (Self           : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect           : Godot.Rect2i;
      Sources        : Godot.GArray;
      Extra_Targets  : Godot.GArray;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap         : Integer := 0;
      Material_Value : Godot.Material.Material'Class);

   --  Blit_Rect_Multi with Material_Value at its default.
   procedure Blit_Rect_Multi
     (Self          : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect          : Godot.Rect2i;
      Sources       : Godot.GArray;
      Extra_Targets : Godot.GArray;
      Modulate      : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap        : Integer := 0);

   procedure Generate_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D);

   --  Make Extended, an Ada type derived from DrawableTexture2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DrawableTexture2D.DrawableTexture2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Image :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class := null;
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      Get_Mipmap_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      Is_Pixel_Opaque :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean := null;
      Has_Alpha :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect_Region :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "DrawableTexture2D", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.DrawableTexture2D;
