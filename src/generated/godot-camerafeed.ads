--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.CameraServer;
limited with Godot.Image;

package Godot.CameraFeed is

   type CameraFeed is new Godot.RefCounted.RefCounted with null record;

   type FeedDataType is
     (FEED_NOIMAGE,
      FEED_RGB,
      FEED_YCBCR,
      FEED_YCBCR_SEP,
      FEED_EXTERNAL);
   for FeedDataType use
     (FEED_NOIMAGE => 0,
      FEED_RGB => 1,
      FEED_YCBCR => 2,
      FEED_YCBCR_SEP => 3,
      FEED_EXTERNAL => 4);
   for FeedDataType'Size use 64;

   type FeedPosition is
     (FEED_UNSPECIFIED,
      FEED_FRONT,
      FEED_BACK);
   for FeedPosition use
     (FEED_UNSPECIFIED => 0,
      FEED_FRONT => 1,
      FEED_BACK => 2);
   for FeedPosition'Size use 64;

   --  A new CameraFeed, like CameraFeed.new () in GDScript.
   function Create return CameraFeed'Class;

   function Get_Id (Self : Godot.CameraFeed.CameraFeed) return Integer;

   function Is_Active (Self : Godot.CameraFeed.CameraFeed) return Boolean;

   procedure Set_Active (Self : Godot.CameraFeed.CameraFeed; Active : Boolean);

   function Get_Name (Self : Godot.CameraFeed.CameraFeed) return Godot.GString;

   procedure Set_Name (Self : Godot.CameraFeed.CameraFeed; Name : Godot.GString);

   function Get_Position (Self : Godot.CameraFeed.CameraFeed) return Godot.CameraFeed.FeedPosition;

   procedure Set_Position (Self : Godot.CameraFeed.CameraFeed; Position : Godot.CameraFeed.FeedPosition);

   function Get_Transform (Self : Godot.CameraFeed.CameraFeed) return Godot.Transform2D;

   procedure Set_Transform (Self : Godot.CameraFeed.CameraFeed; Transform : Godot.Transform2D);

   procedure Set_Rgb_Image (Self : Godot.CameraFeed.CameraFeed; Rgb_Image : Godot.Image.Image'Class);

   procedure Set_Ycbcr_Image (Self : Godot.CameraFeed.CameraFeed; Ycbcr_Image : Godot.Image.Image'Class);

   procedure Set_Ycbcr_Images
     (Self       : Godot.CameraFeed.CameraFeed;
      Y_Image    : Godot.Image.Image'Class;
      Cbcr_Image : Godot.Image.Image'Class);

   procedure Set_External
     (Self   : Godot.CameraFeed.CameraFeed;
      Width  : Integer;
      Height : Integer);

   function Get_Texture_Tex_Id
     (Self            : Godot.CameraFeed.CameraFeed;
      Feed_Image_Type : Godot.CameraServer.FeedImage) return Interfaces.Unsigned_64;

   function Get_Datatype (Self : Godot.CameraFeed.CameraFeed) return Godot.CameraFeed.FeedDataType;

   function Get_Formats (Self : Godot.CameraFeed.CameraFeed) return Godot.GArray;

   function Set_Format
     (Self       : Godot.CameraFeed.CameraFeed;
      Index      : Integer;
      Parameters : Godot.Dictionary) return Boolean;

   --  Make Extended, an Ada type derived from CameraFeed, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CameraFeed.CameraFeed with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Activate_Feed :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Deactivate_Feed :
        access procedure
          (Self : in out Extended) := null;
      Set_Format :
        access function
          (Self       : in out Extended;
           Index      : Integer;
           Parameters : Godot.Dictionary)
          return Boolean := null;
      Get_Formats :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.CameraFeed;
