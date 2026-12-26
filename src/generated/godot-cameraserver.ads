--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.CameraFeed;

package Godot.CameraServer is

   type CameraServer is new Godot.Object.Object with null record;

   type FeedImage is
     (FEED_RGBA_IMAGE,
      FEED_CBCR_IMAGE);
   for FeedImage use
     (FEED_RGBA_IMAGE => 0,
      FEED_CBCR_IMAGE => 1);
   for FeedImage'Size use 64;
   FEED_YCBCR_IMAGE : constant FeedImage := FEED_RGBA_IMAGE;
   FEED_Y_IMAGE : constant FeedImage := FEED_RGBA_IMAGE;

   --  The engine's one instance of this class.
   function Singleton return CameraServer;

   --  A new CameraServer, like CameraServer.new () in GDScript.
   function Create return CameraServer'Class;

   procedure Set_Monitoring_Feeds (Self : Godot.CameraServer.CameraServer; Is_Monitoring_Feeds : Boolean);

   function Is_Monitoring_Feeds (Self : Godot.CameraServer.CameraServer) return Boolean;

   function Get_Feed
     (Self  : Godot.CameraServer.CameraServer;
      Index : Integer) return Godot.CameraFeed.CameraFeed'Class;

   function Get_Feed_Count (Self : Godot.CameraServer.CameraServer) return Integer;

   function Feeds (Self : Godot.CameraServer.CameraServer) return Godot.GArray;

   procedure Add_Feed (Self : Godot.CameraServer.CameraServer; Feed : Godot.CameraFeed.CameraFeed'Class);

   procedure Remove_Feed (Self : Godot.CameraServer.CameraServer; Feed : Godot.CameraFeed.CameraFeed'Class);

   --  Make Extended, an Ada type derived from CameraServer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CameraServer.CameraServer with private;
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

end Godot.CameraServer;
