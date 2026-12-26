--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Signals;
with Godot.Texture2D;
limited with Godot.Image;

package Godot.PortableCompressedTexture2D is

   type PortableCompressedTexture2D is new Godot.Texture2D.Texture2D with null record;

   type CompressionMode is
     (COMPRESSION_MODE_LOSSLESS,
      COMPRESSION_MODE_LOSSY,
      COMPRESSION_MODE_BASIS_UNIVERSAL,
      COMPRESSION_MODE_S3TC,
      COMPRESSION_MODE_ETC2,
      COMPRESSION_MODE_BPTC,
      COMPRESSION_MODE_ASTC);
   for CompressionMode use
     (COMPRESSION_MODE_LOSSLESS => 0,
      COMPRESSION_MODE_LOSSY => 1,
      COMPRESSION_MODE_BASIS_UNIVERSAL => 2,
      COMPRESSION_MODE_S3TC => 3,
      COMPRESSION_MODE_ETC2 => 4,
      COMPRESSION_MODE_BPTC => 5,
      COMPRESSION_MODE_ASTC => 6);
   for CompressionMode'Size use 64;

   --  A new PortableCompressedTexture2D, like PortableCompressedTexture2D.new () in GDScript.
   function Create return PortableCompressedTexture2D'Class;

   procedure Create_From_Image
     (Self             : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D;
      Image_Value      : Godot.Image.Image'Class;
      Compression_Mode : Godot.PortableCompressedTexture2D.CompressionMode;
      Normal_Map       : Boolean := False;
      Lossy_Quality    : Float := 0.8);

   function Get_Compression_Mode
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D)
     return Godot.PortableCompressedTexture2D.CompressionMode;

   procedure Set_Size_Override
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D;
      Size : Godot.Vector2);

   function Get_Size_Override
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D) return Godot.Vector2;

   procedure Set_Keep_Compressed_Buffer
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D;
      Keep : Boolean);

   function Is_Keeping_Compressed_Buffer
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D) return Boolean;

   procedure Set_Basisu_Compressor_Params
     (Self             : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D;
      Uastc_Level      : Integer;
      Rdo_Quality_Loss : Float);

   procedure Set_Keep_All_Compressed_Buffers (Keep : Boolean);

   function Is_Keeping_All_Compressed_Buffers return Boolean;

   --  Make Extended, an Ada type derived from PortableCompressedTexture2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PortableCompressedTexture2D.PortableCompressedTexture2D with private;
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

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PortableCompressedTexture2D;
