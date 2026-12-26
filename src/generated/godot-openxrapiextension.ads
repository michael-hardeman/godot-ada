--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.OpenXRExtensionWrapper;

package Godot.OpenXRAPIExtension is

   type OpenXRAPIExtension is new Godot.RefCounted.RefCounted with null record;

   type OpenXRAlphaBlendModeSupport is
     (OPENXR_ALPHA_BLEND_MODE_SUPPORT_NONE,
      OPENXR_ALPHA_BLEND_MODE_SUPPORT_REAL,
      OPENXR_ALPHA_BLEND_MODE_SUPPORT_EMULATING);
   for OpenXRAlphaBlendModeSupport use
     (OPENXR_ALPHA_BLEND_MODE_SUPPORT_NONE => 0,
      OPENXR_ALPHA_BLEND_MODE_SUPPORT_REAL => 1,
      OPENXR_ALPHA_BLEND_MODE_SUPPORT_EMULATING => 2);
   for OpenXRAlphaBlendModeSupport'Size use 64;

   --  A new OpenXRAPIExtension, like OpenXRAPIExtension.new () in GDScript.
   function Create return OpenXRAPIExtension'Class;

   function Get_Openxr_Version (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   function Get_Instance (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   function Get_System_Id (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   function Get_Session (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   function Transform_From_Pose
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Pose : System.Address) return Godot.Transform3D;

   function Xr_Result
     (Self         : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Result_Value : Interfaces.Unsigned_64;
      Format       : Godot.GString;
      Args         : Godot.GArray) return Boolean;

   function Openxr_Is_Enabled (Check_Run_In_Editor : Boolean) return Boolean;

   function Get_Instance_Proc_Addr
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Name : Godot.GString) return Interfaces.Unsigned_64;

   function Get_Error_String
     (Self         : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Result_Value : Interfaces.Unsigned_64) return Godot.GString;

   function Get_Swapchain_Format_Name
     (Self             : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain_Format : Long_Long_Integer) return Godot.GString;

   procedure Set_Object_Name
     (Self          : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Object_Type   : Long_Long_Integer;
      Object_Handle : Interfaces.Unsigned_64;
      Object_Name   : Godot.GString);

   procedure Begin_Debug_Label_Region
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Label_Name : Godot.GString);

   procedure End_Debug_Label_Region (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension);

   procedure Insert_Debug_Label (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Label_Name : Godot.GString);

   function Get_View_Count (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_32;

   function Get_Primary_View_Count (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_32;

   function Get_View_Configuration (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   function Is_Initialized (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean;

   function Is_Running (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean;

   procedure Set_Custom_Play_Space (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Space : System.Address);

   function Get_Play_Space (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   function Get_Predicted_Display_Time (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Long_Integer;

   function Get_Next_Frame_Time (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Long_Integer;

   function Can_Render (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean;

   function Find_Action
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Name       : Godot.GString;
      Action_Set : Godot.RID) return Godot.RID;

   function Action_Get_Handle
     (Self   : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Action : Godot.RID) return Interfaces.Unsigned_64;

   function Get_Hand_Tracker
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Hand_Index : Integer) return Interfaces.Unsigned_64;

   procedure Register_Composition_Layer_Provider
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   procedure Unregister_Composition_Layer_Provider
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   procedure Register_Projection_Views_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   procedure Unregister_Projection_Views_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   procedure Register_Frame_Info_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   procedure Unregister_Frame_Info_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   procedure Register_Projection_Layer_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   procedure Unregister_Projection_Layer_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   function Get_Render_State_Z_Near (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Float;

   function Get_Render_State_Z_Far (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Float;

   procedure Set_Velocity_Texture (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Render_Target : Godot.RID);

   procedure Set_Velocity_Depth_Texture
     (Self          : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Render_Target : Godot.RID);

   procedure Set_Velocity_Target_Size
     (Self        : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Target_Size : Godot.Vector2i);

   function Get_Supported_Swapchain_Formats
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Godot.PackedInt64Array;

   function Openxr_Swapchain_Create
     (Self             : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Create_Flags     : Interfaces.Unsigned_64;
      Usage_Flags      : Interfaces.Unsigned_64;
      Swapchain_Format : Long_Long_Integer;
      Width            : Interfaces.Unsigned_32;
      Height           : Interfaces.Unsigned_32;
      Sample_Count     : Interfaces.Unsigned_32;
      Array_Size       : Interfaces.Unsigned_32) return Interfaces.Unsigned_64;

   procedure Openxr_Swapchain_Free
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64);

   function Openxr_Swapchain_Get_Swapchain
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) return Interfaces.Unsigned_64;

   procedure Openxr_Swapchain_Acquire
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64);

   function Openxr_Swapchain_Get_Image
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) return Godot.RID;

   procedure Openxr_Swapchain_Release
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64);

   function Get_Projection_Layer (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   procedure Set_Render_Region (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Render_Region : Godot.Rect2i);

   procedure Set_Emulate_Environment_Blend_Mode_Alpha_Blend
     (Self    : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Enabled : Boolean);

   function Is_Environment_Blend_Mode_Alpha_Supported
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Godot.OpenXRAPIExtension.OpenXRAlphaBlendModeSupport;

   procedure Update_Main_Swapchain_Size (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension);

   --  Make Extended, an Ada type derived from OpenXRAPIExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRAPIExtension.OpenXRAPIExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "OpenXRAPIExtension", Runs_In_Editor, Notification);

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

end Godot.OpenXRAPIExtension;
