--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.CameraServer;
limited with Godot.Image;

package Godot.CameraFeed is

   --  A camera feed gives you access to a single physical camera attached to your device.
   --
   --  A camera feed gives you access to a single physical camera attached to your device. When enabled, Godot
   --  will start capturing frames from the camera which can then be used. See also CameraServer.
   --  Note: Many cameras will return YCbCr images which are split into two textures and need to be combined in a
   --  shader. Godot does this automatically for you if you set the environment to show the camera image in the
   --  background.
   --  Note: This class is currently only implemented on Linux, Android, macOS, and iOS. On other platforms no
   --  CameraFeeds will be available. To get a CameraFeed on iOS, enable EditorExportPlatformIOS.modules/camera.
   type CameraFeed is new Godot.RefCounted.RefCounted with null record;

   type FeedDataType is
      --  No image set for the feed.
     (FEED_NOIMAGE,
      --  Feed supplies RGB images.
      FEED_RGB,
      --  Feed supplies YCbCr images that need to be converted to RGB.
      FEED_YCBCR,
      --  Feed supplies separate Y and CbCr images that need to be combined and converted to RGB.
      FEED_YCBCR_SEP,
      --  Feed supplies external image.
      FEED_EXTERNAL);
   for FeedDataType use
     (FEED_NOIMAGE => 0,
      FEED_RGB => 1,
      FEED_YCBCR => 2,
      FEED_YCBCR_SEP => 3,
      FEED_EXTERNAL => 4);
   for FeedDataType'Size use 64;

   type FeedPosition is
      --  Unspecified position.
     (FEED_UNSPECIFIED,
      --  Camera is mounted at the front of the device.
      FEED_FRONT,
      --  Camera is mounted at the back of the device.
      FEED_BACK);
   for FeedPosition use
     (FEED_UNSPECIFIED => 0,
      FEED_FRONT => 1,
      FEED_BACK => 2);
   for FeedPosition'Size use 64;

   --  A new CameraFeed, like CameraFeed.new () in GDScript.
   function Create return CameraFeed'Class;

   --  Returns the unique ID for this feed.
   function Get_Id (Self : Godot.CameraFeed.CameraFeed) return Integer;

   --  If true, the feed is active.
   function Is_Active (Self : Godot.CameraFeed.CameraFeed) return Boolean;

   --  If true, the feed is active.
   procedure Set_Active (Self : Godot.CameraFeed.CameraFeed; Active : Boolean);

   --  Returns the camera's name.
   function Get_Name (Self : Godot.CameraFeed.CameraFeed) return Godot.GString;

   --  Sets the camera's name.
   procedure Set_Name (Self : Godot.CameraFeed.CameraFeed; Name : Godot.GString);

   --  Returns the position of camera on the device.
   function Get_Position (Self : Godot.CameraFeed.CameraFeed) return Godot.CameraFeed.FeedPosition;

   --  Sets the position of this camera.
   procedure Set_Position (Self : Godot.CameraFeed.CameraFeed; Position : Godot.CameraFeed.FeedPosition);

   --  The transform applied to the camera's image.
   function Get_Transform (Self : Godot.CameraFeed.CameraFeed) return Godot.Transform2D;

   --  The transform applied to the camera's image.
   procedure Set_Transform (Self : Godot.CameraFeed.CameraFeed; Transform : Godot.Transform2D);

   --  Sets RGB image for this feed.
   procedure Set_Rgb_Image (Self : Godot.CameraFeed.CameraFeed; Rgb_Image : Godot.Image.Image'Class);

   --  Sets YCbCr image for this feed.
   procedure Set_Ycbcr_Image (Self : Godot.CameraFeed.CameraFeed; Ycbcr_Image : Godot.Image.Image'Class);

   --  Sets Y and CbCr images for this feed.
   procedure Set_Ycbcr_Images
     (Self       : Godot.CameraFeed.CameraFeed;
      Y_Image    : Godot.Image.Image'Class;
      Cbcr_Image : Godot.Image.Image'Class);

   --  Sets the feed as external feed provided by another library.
   procedure Set_External
     (Self   : Godot.CameraFeed.CameraFeed;
      Width  : Integer;
      Height : Integer);

   --  Returns the texture backend ID (usable by some external libraries that need a handle to a texture to write
   --  data).
   function Get_Texture_Tex_Id
     (Self            : Godot.CameraFeed.CameraFeed;
      Feed_Image_Type : Godot.CameraServer.FeedImage) return Interfaces.Unsigned_64;

   --  Returns feed image data type.
   function Get_Datatype (Self : Godot.CameraFeed.CameraFeed) return Godot.CameraFeed.FeedDataType;

   --  Formats supported by the feed. Each entry is a Dictionary describing format parameters.
   function Get_Formats (Self : Godot.CameraFeed.CameraFeed) return Godot.GArray;

   --  Sets the feed format parameters for the given Index in the formats array. Returns true on success. By
   --  default, the YUYV encoded stream is transformed to FEED_RGB. The YUYV encoded stream output format can be
   --  changed by setting Parameters's output entry to one of the following:
   --  - "separate" will result in FEED_YCBCR_SEP;
   --  - "grayscale" will result in desaturated FEED_RGB;
   --  - "copy" will result in FEED_YCBCR.
   function Set_Format
     (Self       : Godot.CameraFeed.CameraFeed;
      Index      : Integer;
      Parameters : Godot.Dictionary) return Boolean;

   --  Make Extended, an Ada type derived from CameraFeed, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CameraFeed.CameraFeed with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Called when the camera feed is activated.
      Activate_Feed :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Called when the camera feed is deactivated.
      Deactivate_Feed :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to set the format of the camera feed.
      Set_Format :
        access function
          (Self       : in out Extended;
           Index      : Integer;
           Parameters : Godot.Dictionary)
          return Boolean := null;
      --  Override this method to define supported formats of the camera feed.
      Get_Formats :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "CameraFeed", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.CameraFeed;
