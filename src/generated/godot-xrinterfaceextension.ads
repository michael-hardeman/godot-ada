--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Signals;
with Godot.XRInterface;
with Interfaces;

package Godot.XRInterfaceExtension is

   type XRInterfaceExtension is new Godot.XRInterface.XRInterface with null record;

   --  A new XRInterfaceExtension, like XRInterfaceExtension.new () in GDScript.
   function Create return XRInterfaceExtension'Class;

   function Get_Color_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   function Get_Depth_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   function Get_Velocity_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   procedure Add_Blit
     (Self                  : Godot.XRInterfaceExtension.XRInterfaceExtension;
      Render_Target         : Godot.RID;
      Src_Rect              : Godot.Rect2;
      Dst_Rect              : Godot.Rect2i;
      Use_Layer             : Boolean;
      Layer                 : Interfaces.Unsigned_32;
      Apply_Lens_Distortion : Boolean;
      Eye_Center            : Godot.Vector2;
      K_1                   : Long_Float;
      K_2                   : Long_Float;
      Upscale               : Long_Float;
      Aspect_Ratio          : Long_Float);

   function Get_Render_Target_Texture
     (Self          : Godot.XRInterfaceExtension.XRInterfaceExtension;
      Render_Target : Godot.RID) return Godot.RID;

   --  Make Extended, an Ada type derived from XRInterfaceExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      Get_Capabilities :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Is_Initialized :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Initialize :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Uninitialize :
        access procedure
          (Self : in out Extended) := null;
      Get_System_Info :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Supports_Play_Area_Mode :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean := null;
      Get_Play_Area_Mode :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.PlayAreaMode := null;
      Set_Play_Area_Mode :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean := null;
      Get_Play_Area :
        access function
          (Self : in out Extended)
          return Godot.PackedVector3Array := null;
      Get_Render_Target_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_View_Count :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Get_Camera_Transform :
        access function
          (Self : in out Extended)
          return Godot.Transform3D := null;
      Get_Camera_Projections :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray := null;
      Get_Camera_Offsets :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray := null;
      Get_Transform_For_View :
        access function
          (Self          : in out Extended;
           View          : Interfaces.Unsigned_32;
           Cam_Transform : Godot.Transform3D)
          return Godot.Transform3D := null;
      Get_Projection_For_View :
        access function
          (Self   : in out Extended;
           View   : Interfaces.Unsigned_32;
           Aspect : Long_Float;
           Z_Near : Long_Float;
           Z_Far  : Long_Float)
          return Godot.PackedFloat64Array := null;
      Get_Vrs_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Vrs_Texture_Format :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.VRSTextureFormat := null;
      Process :
        access procedure
          (Self : in out Extended) := null;
      Pre_Render :
        access procedure
          (Self : in out Extended) := null;
      Pre_Draw_Viewport :
        access function
          (Self          : in out Extended;
           Render_Target : Godot.RID)
          return Boolean := null;
      Post_Draw_Viewport :
        access procedure
          (Self          : in out Extended;
           Render_Target : Godot.RID;
           Screen_Rect   : Godot.Rect2) := null;
      End_Frame :
        access procedure
          (Self : in out Extended) := null;
      Get_Suggested_Tracker_Names :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Suggested_Pose_Names :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.PackedStringArray := null;
      Get_Tracking_Status :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.TrackingStatus := null;
      Trigger_Haptic_Pulse :
        access procedure
          (Self         : in out Extended;
           Action_Name  : Godot.GString;
           Tracker_Name : Godot.StringName;
           Frequency    : Long_Float;
           Amplitude    : Long_Float;
           Duration_Sec : Long_Float;
           Delay_Sec    : Long_Float) := null;
      Get_Anchor_Detection_Is_Enabled :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Set_Anchor_Detection_Is_Enabled :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean) := null;
      Get_Camera_Feed_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Color_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Depth_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Velocity_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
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

end Godot.XRInterfaceExtension;
