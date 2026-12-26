--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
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
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CameraFeed.CameraFeed with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "CameraFeed", Runs_In_Editor, Notification);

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

end Godot.CameraFeed;
