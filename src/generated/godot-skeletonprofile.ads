--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Texture2D;

package Godot.SkeletonProfile is

   type SkeletonProfile is new Godot.Resource.Resource with null record;

   type TailDirection is
     (TAIL_DIRECTION_AVERAGE_CHILDREN,
      TAIL_DIRECTION_SPECIFIC_CHILD,
      TAIL_DIRECTION_END);
   for TailDirection use
     (TAIL_DIRECTION_AVERAGE_CHILDREN => 0,
      TAIL_DIRECTION_SPECIFIC_CHILD => 1,
      TAIL_DIRECTION_END => 2);
   for TailDirection'Size use 64;

   --  A new SkeletonProfile, like SkeletonProfile.new () in GDScript.
   function Create return SkeletonProfile'Class;

   procedure Set_Root_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName);

   function Get_Root_Bone (Self : Godot.SkeletonProfile.SkeletonProfile) return Godot.StringName;

   procedure Set_Scale_Base_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName);

   function Get_Scale_Base_Bone (Self : Godot.SkeletonProfile.SkeletonProfile) return Godot.StringName;

   procedure Set_Group_Size (Self : Godot.SkeletonProfile.SkeletonProfile; Size : Integer);

   function Get_Group_Size (Self : Godot.SkeletonProfile.SkeletonProfile) return Integer;

   function Get_Group_Name
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer) return Godot.StringName;

   procedure Set_Group_Name
     (Self       : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx  : Integer;
      Group_Name : Godot.StringName);

   function Get_Texture
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Texture
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer;
      Texture   : Godot.Texture2D.Texture2D'Class);

   procedure Set_Bone_Size (Self : Godot.SkeletonProfile.SkeletonProfile; Size : Integer);

   function Get_Bone_Size (Self : Godot.SkeletonProfile.SkeletonProfile) return Integer;

   function Find_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName) return Integer;

   function Get_Bone_Name (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName;

   procedure Set_Bone_Name
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Name : Godot.StringName);

   function Get_Bone_Parent
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.StringName;

   procedure Set_Bone_Parent
     (Self        : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx    : Integer;
      Bone_Parent : Godot.StringName);

   function Get_Tail_Direction
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.SkeletonProfile.TailDirection;

   procedure Set_Tail_Direction
     (Self           : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx       : Integer;
      Tail_Direction : Godot.SkeletonProfile.TailDirection);

   function Get_Bone_Tail (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName;

   procedure Set_Bone_Tail
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Tail : Godot.StringName);

   function Get_Reference_Pose
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.Transform3D;

   procedure Set_Reference_Pose
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Name : Godot.Transform3D);

   function Get_Handle_Offset (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.Vector2;

   procedure Set_Handle_Offset
     (Self          : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx      : Integer;
      Handle_Offset : Godot.Vector2);

   function Get_Group (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName;

   procedure Set_Group
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer;
      Group    : Godot.StringName);

   function Is_Required (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Boolean;

   procedure Set_Required
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer;
      Required : Boolean);

   --  Make Extended, an Ada type derived from SkeletonProfile, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonProfile.SkeletonProfile with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "SkeletonProfile", Runs_In_Editor, Notification);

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

end Godot.SkeletonProfile;
