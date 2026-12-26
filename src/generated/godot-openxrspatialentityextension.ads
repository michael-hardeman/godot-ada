--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.OpenXRExtensionWrapper;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.OpenXRFutureResult;
limited with Godot.OpenXRInteractionProfileMetadata;
limited with Godot.OpenXRStructureBase;

package Godot.OpenXRSpatialEntityExtension is

   type OpenXRSpatialEntityExtension is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with null record;

   type Capability is
     (CAPABILITY_PLANE_TRACKING,
      CAPABILITY_MARKER_TRACKING_QR_CODE,
      CAPABILITY_MARKER_TRACKING_MICRO_QR_CODE,
      CAPABILITY_MARKER_TRACKING_ARUCO_MARKER,
      CAPABILITY_MARKER_TRACKING_APRIL_TAG,
      CAPABILITY_ANCHOR);
   for Capability use
     (CAPABILITY_PLANE_TRACKING => 1000741000,
      CAPABILITY_MARKER_TRACKING_QR_CODE => 1000743000,
      CAPABILITY_MARKER_TRACKING_MICRO_QR_CODE => 1000743001,
      CAPABILITY_MARKER_TRACKING_ARUCO_MARKER => 1000743002,
      CAPABILITY_MARKER_TRACKING_APRIL_TAG => 1000743003,
      CAPABILITY_ANCHOR => 1000762000);
   for Capability'Size use 64;

   type ComponentType is
     (COMPONENT_TYPE_BOUNDED_2D,
      COMPONENT_TYPE_BOUNDED_3D,
      COMPONENT_TYPE_PARENT,
      COMPONENT_TYPE_MESH_3D,
      COMPONENT_TYPE_PLANE_ALIGNMENT,
      COMPONENT_TYPE_MESH_2D,
      COMPONENT_TYPE_POLYGON_2D,
      COMPONENT_TYPE_PLANE_SEMANTIC_LABEL,
      COMPONENT_TYPE_MARKER,
      COMPONENT_TYPE_ANCHOR,
      COMPONENT_TYPE_PERSISTENCE);
   for ComponentType use
     (COMPONENT_TYPE_BOUNDED_2D => 1,
      COMPONENT_TYPE_BOUNDED_3D => 2,
      COMPONENT_TYPE_PARENT => 3,
      COMPONENT_TYPE_MESH_3D => 4,
      COMPONENT_TYPE_PLANE_ALIGNMENT => 1000741000,
      COMPONENT_TYPE_MESH_2D => 1000741001,
      COMPONENT_TYPE_POLYGON_2D => 1000741002,
      COMPONENT_TYPE_PLANE_SEMANTIC_LABEL => 1000741003,
      COMPONENT_TYPE_MARKER => 1000743000,
      COMPONENT_TYPE_ANCHOR => 1000762000,
      COMPONENT_TYPE_PERSISTENCE => 1000763000);
   for ComponentType'Size use 64;

   type TrackingState is
     (TRACKING_UNSUPPORTED_CAPABILITY,
      TRACKING_NO_PERMISSION,
      TRACKING_SETUP_FAILED,
      TRACKING_NOT_ACTIVE,
      TRACKING_SETTING_UP,
      TRACKING_ENABLED);
   for TrackingState use
     (TRACKING_UNSUPPORTED_CAPABILITY => -3,
      TRACKING_NO_PERMISSION => -2,
      TRACKING_SETUP_FAILED => -1,
      TRACKING_NOT_ACTIVE => 0,
      TRACKING_SETTING_UP => 1,
      TRACKING_ENABLED => 2);
   for TrackingState'Size use 64;

   --  A new OpenXRSpatialEntityExtension, like OpenXRSpatialEntityExtension.new () in GDScript.
   function Create return OpenXRSpatialEntityExtension'Class;

   function Supports_Capability
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Capability_Value : Godot.OpenXRSpatialEntityExtension.Capability) return Boolean;

   function Supports_Component_Type
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Capability_Value : Godot.OpenXRSpatialEntityExtension.Capability;
      Component_Type   : Godot.OpenXRSpatialEntityExtension.ComponentType) return Boolean;

   --  Godot types: Capability_Configurations is Array[OpenXRSpatialCapabilityConfigurationBaseHeader].
   function Create_Spatial_Context
     (Self                      : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Capability_Configurations : Godot.GArray;
      Next                      : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      User_Callback             : Godot.Callable := Godot.Empty;
      Failed_Callback           : Godot.Callable := Godot.Empty)
     return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Create_Spatial_Context with Next at its default.
   function Create_Spatial_Context
     (Self                      : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Capability_Configurations : Godot.GArray;
      User_Callback             : Godot.Callable := Godot.Empty;
      Failed_Callback           : Godot.Callable := Godot.Empty)
     return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   function Get_Spatial_Context_Ready
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID) return Boolean;

   procedure Free_Spatial_Context
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID);

   function Get_Spatial_Context_Handle
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID) return Interfaces.Unsigned_64;

   --  Godot types: Component_Data is Array[OpenXRSpatialComponentData].
   function Discover_Spatial_Entities_With_Component_Data
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID;
      Component_Data  : Godot.GArray;
      Next            : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      User_Callback   : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Discover_Spatial_Entities_With_Component_Data with Next at its default.
   function Discover_Spatial_Entities_With_Component_Data
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID;
      Component_Data  : Godot.GArray;
      User_Callback   : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   function Discover_Spatial_Entities
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID;
      Component_Types : Godot.PackedInt64Array;
      Next            : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      User_Callback   : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Discover_Spatial_Entities with Next at its default.
   function Discover_Spatial_Entities
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID;
      Component_Types : Godot.PackedInt64Array;
      User_Callback   : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Godot types: Entities is Array[RID].
   function Update_Spatial_Entities
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID;
      Entities        : Godot.GArray;
      Component_Types : Godot.PackedInt64Array;
      Next            : Godot.OpenXRStructureBase.OpenXRStructureBase'Class) return Godot.RID;

   --  Update_Spatial_Entities with Next at its default.
   function Update_Spatial_Entities
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID;
      Entities        : Godot.GArray;
      Component_Types : Godot.PackedInt64Array) return Godot.RID;

   procedure Free_Spatial_Snapshot
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID);

   function Get_Spatial_Snapshot_Handle
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID) return Interfaces.Unsigned_64;

   function Get_Spatial_Snapshot_Context
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID) return Godot.RID;

   --  Godot types: Component_Data is Array[OpenXRSpatialComponentData].
   function Query_Snapshot
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Component_Data   : Godot.GArray;
      Next             : Godot.OpenXRStructureBase.OpenXRStructureBase'Class) return Boolean;

   --  Query_Snapshot with Next at its default.
   function Query_Snapshot
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Component_Data   : Godot.GArray) return Boolean;

   function Get_String
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Buffer_Id        : Interfaces.Unsigned_64) return Godot.GString;

   function Get_Uint_8_Buffer
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Buffer_Id        : Interfaces.Unsigned_64) return Godot.PackedByteArray;

   function Get_Uint_16_Buffer
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Buffer_Id        : Interfaces.Unsigned_64) return Godot.PackedInt32Array;

   function Get_Uint_32_Buffer
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Buffer_Id        : Interfaces.Unsigned_64) return Godot.PackedInt32Array;

   function Get_Float_Buffer
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Buffer_Id        : Interfaces.Unsigned_64) return Godot.PackedFloat32Array;

   function Get_Vector_2_Buffer
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Buffer_Id        : Interfaces.Unsigned_64) return Godot.PackedVector2Array;

   function Get_Vector_3_Buffer
     (Self             : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Snapshot : Godot.RID;
      Buffer_Id        : Interfaces.Unsigned_64) return Godot.PackedVector3Array;

   function Find_Spatial_Entity
     (Self      : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Entity_Id : Interfaces.Unsigned_64) return Godot.RID;

   function Add_Spatial_Entity
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID;
      Entity_Id       : Interfaces.Unsigned_64;
      Entity          : Interfaces.Unsigned_64) return Godot.RID;

   function Make_Spatial_Entity
     (Self            : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Spatial_Context : Godot.RID;
      Entity_Id       : Interfaces.Unsigned_64) return Godot.RID;

   function Get_Spatial_Entity_Id
     (Self   : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Entity : Godot.RID) return Interfaces.Unsigned_64;

   function Get_Spatial_Entity_Context
     (Self   : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Entity : Godot.RID) return Godot.RID;

   procedure Free_Spatial_Entity
     (Self   : Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension;
      Entity : Godot.RID);

   --  Make Extended, an Ada type derived from OpenXRSpatialEntityExtension, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialEntityExtension.OpenXRSpatialEntityExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Requested_Extensions :
        access function
          (Self       : in out Extended;
           Xr_Version : Interfaces.Unsigned_64)
          return Godot.Dictionary := null;
      Set_System_Properties_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Instance_Create_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Xr_Version   : Interfaces.Unsigned_64;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Session_Create_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Swapchain_Create_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Hand_Joint_Locations_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Hand_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Projection_Views_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           View_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Frame_Wait_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Frame_End_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Projection_Layer_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_View_Locate_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Reference_Space_Create_Info_And_Get_Next_Pointer :
        access function
          (Self                 : in out Extended;
           Reference_Space_Type : Integer;
           Next_Pointer         : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Spatial_Container_Create_Info_And_Get_Next_Pointer :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := null;
      Prepare_View_Configuration :
        access procedure
          (Self       : in out Extended;
           View_Count : Integer) := null;
      Set_View_Configuration_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           View         : Interfaces.Unsigned_32;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Print_View_Configuration_Info :
        access procedure
          (Self : in out Extended;
           View : Integer) := null;
      Get_Composition_Layer_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Composition_Layer :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_64 := null;
      Get_Composition_Layer_Order :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Get_Suggested_Tracker_Names :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      On_Register_Metadata :
        access procedure
          (Self                         : in out Extended;
           Interaction_Profile_Metadata :
               Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Class) := null;
      On_Before_Instance_Created :
        access procedure
          (Self : in out Extended) := null;
      On_Instance_Created :
        access procedure
          (Self     : in out Extended;
           Instance : Interfaces.Unsigned_64) := null;
      On_Instance_Destroyed :
        access procedure
          (Self : in out Extended) := null;
      On_Session_Created :
        access procedure
          (Self    : in out Extended;
           Session : Interfaces.Unsigned_64) := null;
      On_Process :
        access procedure
          (Self : in out Extended) := null;
      On_Sync_Actions :
        access procedure
          (Self : in out Extended) := null;
      On_Pre_Render :
        access procedure
          (Self : in out Extended) := null;
      On_Main_Swapchains_Created :
        access procedure
          (Self : in out Extended) := null;
      On_Pre_Draw_Viewport :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := null;
      On_Post_Draw_Viewport :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := null;
      On_Session_Destroyed :
        access procedure
          (Self : in out Extended) := null;
      On_State_Idle :
        access procedure
          (Self : in out Extended) := null;
      On_State_Ready :
        access procedure
          (Self : in out Extended) := null;
      On_State_Synchronized :
        access procedure
          (Self : in out Extended) := null;
      On_State_Visible :
        access procedure
          (Self : in out Extended) := null;
      On_State_Focused :
        access procedure
          (Self : in out Extended) := null;
      On_State_Stopping :
        access procedure
          (Self : in out Extended) := null;
      On_State_Loss_Pending :
        access procedure
          (Self : in out Extended) := null;
      On_State_Exiting :
        access procedure
          (Self : in out Extended) := null;
      On_Event_Polled :
        access function
          (Self  : in out Extended;
           Event : System.Address)
          return Boolean := null;
      Set_Viewport_Composition_Layer_And_Get_Next_Pointer :
        access function
          (Self            : in out Extended;
           Layer           : System.Address;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := null;
      Get_Viewport_Composition_Layer_Extension_Properties :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Viewport_Composition_Layer_Extension_Property_Defaults :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      On_Viewport_Composition_Layer_Destroyed :
        access procedure
          (Self  : in out Extended;
           Layer : System.Address) := null;
      Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer :
        access function
          (Self            : in out Extended;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := null;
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
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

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

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRSpatialEntityExtension;
