--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Signals;
with Godot.SkeletonModification2D;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2DJiggle is

   type SkeletonModification2DJiggle is new Godot.SkeletonModification2D.SkeletonModification2D with null record;

   --  A new SkeletonModification2DJiggle, like SkeletonModification2DJiggle.new () in GDScript.
   function Create return SkeletonModification2DJiggle'Class;

   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Target_Nodepath : Godot.NodePath);

   function Get_Target_Node
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Godot.NodePath;

   procedure Set_Jiggle_Data_Chain_Length
     (Self   : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Length : Integer);

   function Get_Jiggle_Data_Chain_Length
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Integer;

   procedure Set_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Stiffness : Float);

   function Get_Stiffness (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float;

   procedure Set_Mass (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle; Mass : Float);

   function Get_Mass (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float;

   procedure Set_Damping (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle; Damping : Float);

   function Get_Damping (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Float;

   procedure Set_Use_Gravity
     (Self        : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Use_Gravity : Boolean);

   function Get_Use_Gravity (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Boolean;

   procedure Set_Gravity
     (Self    : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Gravity : Godot.Vector2);

   function Get_Gravity (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Godot.Vector2;

   procedure Set_Use_Colliders
     (Self          : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Use_Colliders : Boolean);

   function Get_Use_Colliders (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Boolean;

   procedure Set_Collision_Mask
     (Self           : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Collision_Mask : Integer);

   function Get_Collision_Mask
     (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle) return Integer;

   procedure Reset (Self : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle);

   procedure Set_Jiggle_Joint_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx    : Integer;
      Bone_2d_Node : Godot.NodePath);

   function Get_Jiggle_Joint_Bone_2d_Node
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Godot.NodePath;

   procedure Set_Jiggle_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Bone_Idx  : Integer);

   function Get_Jiggle_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Integer;

   procedure Set_Jiggle_Joint_Override
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Override  : Boolean);

   function Get_Jiggle_Joint_Override
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Boolean;

   procedure Set_Jiggle_Joint_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Stiffness : Float);

   function Get_Jiggle_Joint_Stiffness
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float;

   procedure Set_Jiggle_Joint_Mass
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Mass      : Float);

   function Get_Jiggle_Joint_Mass
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float;

   procedure Set_Jiggle_Joint_Damping
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Damping   : Float);

   function Get_Jiggle_Joint_Damping
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Float;

   procedure Set_Jiggle_Joint_Use_Gravity
     (Self        : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx   : Integer;
      Use_Gravity : Boolean);

   function Get_Jiggle_Joint_Use_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Boolean;

   procedure Set_Jiggle_Joint_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer;
      Gravity   : Godot.Vector2);

   function Get_Jiggle_Joint_Gravity
     (Self      : Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle;
      Joint_Idx : Integer) return Godot.Vector2;

   --  Make Extended, an Ada type derived from SkeletonModification2DJiggle, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Execute :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Setup_Modification :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) := null;
      Draw_Editor_Gizmo :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.SkeletonModification2DJiggle;
