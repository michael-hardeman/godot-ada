--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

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
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DJiggle.SkeletonModification2DJiggle with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SkeletonModification2DJiggle;
