--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;
with Godot.Global_Scope;
with Godot.Signals;

package Godot.AnimationNodeBlendSpace1D is

   type AnimationNodeBlendSpace1D is new Godot.AnimationRootNode.AnimationRootNode with null record;

   type BlendMode is
     (BLEND_MODE_INTERPOLATED,
      BLEND_MODE_DISCRETE,
      BLEND_MODE_DISCRETE_CARRY);
   for BlendMode use
     (BLEND_MODE_INTERPOLATED => 0,
      BLEND_MODE_DISCRETE => 1,
      BLEND_MODE_DISCRETE_CARRY => 2);
   for BlendMode'Size use 64;

   type SyncMode is
     (SYNC_MODE_NONE,
      SYNC_MODE_INDEPENDENT,
      SYNC_MODE_CYCLIC_MUTABLE,
      SYNC_MODE_CYCLIC_CONSTANT);
   for SyncMode use
     (SYNC_MODE_NONE => 0,
      SYNC_MODE_INDEPENDENT => 1,
      SYNC_MODE_CYCLIC_MUTABLE => 2,
      SYNC_MODE_CYCLIC_CONSTANT => 3);
   for SyncMode'Size use 64;

   --  A new AnimationNodeBlendSpace1D, like AnimationNodeBlendSpace1D.new () in GDScript.
   function Create return AnimationNodeBlendSpace1D'Class;

   procedure Add_Blend_Point
     (Self     : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Node     : Godot.AnimationRootNode.AnimationRootNode'Class;
      Pos      : Float;
      At_Index : Integer := -1;
      Name     : Godot.StringName := "");

   procedure Set_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Point : Integer;
      Pos   : Float);

   function Get_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Point : Integer) return Float;

   procedure Set_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Point : Integer;
      Node  : Godot.AnimationRootNode.AnimationRootNode'Class);

   function Get_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Point : Integer) return Godot.AnimationRootNode.AnimationRootNode'Class;

   procedure Set_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Point : Integer;
      Name  : Godot.StringName);

   function Get_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Point : Integer) return Godot.StringName;

   function Find_Blend_Point_By_Name
     (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Name : Godot.StringName) return Integer;

   procedure Remove_Blend_Point (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D; Point : Integer);

   function Get_Blend_Point_Count (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D) return Integer;

   procedure Reorder_Blend_Point
     (Self       : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      From_Index : Integer;
      To_Index   : Integer);

   procedure Set_Min_Space (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D; Min_Space : Float);

   function Get_Min_Space (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D) return Float;

   procedure Set_Max_Space (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D; Max_Space : Float);

   function Get_Max_Space (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D) return Float;

   procedure Set_Snap (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D; Snap : Float);

   function Get_Snap (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D) return Float;

   procedure Set_Value_Label (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D; Text : Godot.GString);

   function Get_Value_Label (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D) return Godot.GString;

   procedure Set_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Mode : Godot.AnimationNodeBlendSpace1D.BlendMode);

   function Get_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D)
     return Godot.AnimationNodeBlendSpace1D.BlendMode;

   procedure Set_Use_Sync (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D; Enable : Boolean);

   function Is_Using_Sync (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D) return Boolean;

   procedure Set_Sync_Mode
     (Self      : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Sync_Mode : Godot.AnimationNodeBlendSpace1D.SyncMode);

   function Get_Sync_Mode
     (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D)
     return Godot.AnimationNodeBlendSpace1D.SyncMode;

   procedure Set_Cyclic_Length
     (Self   : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D;
      Length : Long_Float);

   function Get_Cyclic_Length (Self : Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D) return Long_Float;

   --  Make Extended, an Ada type derived from AnimationNodeBlendSpace1D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeBlendSpace1D.AnimationNodeBlendSpace1D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Child_Nodes :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Child_By_Name :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := null;
      Get_Parameter_Default_Value :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := null;
      Is_Parameter_Read_Only :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := null;
      Process :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := null;
      Get_Caption :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Has_Filter :
        access function
          (Self : in out Extended)
          return Boolean := null;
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

end Godot.AnimationNodeBlendSpace1D;
