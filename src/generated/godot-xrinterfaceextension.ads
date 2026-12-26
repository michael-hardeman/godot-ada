--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "XRInterfaceExtension", Runs_In_Editor, Notification);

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

end Godot.XRInterfaceExtension;
