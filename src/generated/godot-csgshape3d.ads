--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GeometryInstance3D;
with Interfaces;
limited with Godot.ArrayMesh;
limited with Godot.ConcavePolygonShape3D;
limited with Godot.InputEvent;

package Godot.CSGShape3D is

   type CSGShape3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type Operation is
     (OPERATION_UNION,
      OPERATION_INTERSECTION,
      OPERATION_SUBTRACTION);
   for Operation use
     (OPERATION_UNION => 0,
      OPERATION_INTERSECTION => 1,
      OPERATION_SUBTRACTION => 2);
   for Operation'Size use 64;

   function Is_Root_Shape (Self : Godot.CSGShape3D.CSGShape3D) return Boolean;

   procedure Set_Operation (Self : Godot.CSGShape3D.CSGShape3D; Operation_Value : Godot.CSGShape3D.Operation);

   function Get_Operation (Self : Godot.CSGShape3D.CSGShape3D) return Godot.CSGShape3D.Operation;

   procedure Set_Snap (Self : Godot.CSGShape3D.CSGShape3D; Snap : Float);

   function Get_Snap (Self : Godot.CSGShape3D.CSGShape3D) return Float;

   procedure Set_Use_Collision (Self : Godot.CSGShape3D.CSGShape3D; Operation : Boolean);

   function Is_Using_Collision (Self : Godot.CSGShape3D.CSGShape3D) return Boolean;

   procedure Set_Collision_Layer (Self : Godot.CSGShape3D.CSGShape3D; Layer : Interfaces.Unsigned_32);

   function Get_Collision_Layer (Self : Godot.CSGShape3D.CSGShape3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask (Self : Godot.CSGShape3D.CSGShape3D; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.CSGShape3D.CSGShape3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.CSGShape3D.CSGShape3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.CSGShape3D.CSGShape3D; Layer_Number : Integer) return Boolean;

   procedure Set_Collision_Layer_Value
     (Self         : Godot.CSGShape3D.CSGShape3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Layer_Value (Self : Godot.CSGShape3D.CSGShape3D; Layer_Number : Integer) return Boolean;

   procedure Set_Collision_Priority (Self : Godot.CSGShape3D.CSGShape3D; Priority : Float);

   function Get_Collision_Priority (Self : Godot.CSGShape3D.CSGShape3D) return Float;

   function Bake_Collision_Shape
     (Self : Godot.CSGShape3D.CSGShape3D) return Godot.ConcavePolygonShape3D.ConcavePolygonShape3D'Class;

   procedure Set_Calculate_Tangents (Self : Godot.CSGShape3D.CSGShape3D; Enabled : Boolean);

   function Is_Calculating_Tangents (Self : Godot.CSGShape3D.CSGShape3D) return Boolean;

   function Get_Meshes (Self : Godot.CSGShape3D.CSGShape3D) return Godot.GArray;

   function Bake_Static_Mesh (Self : Godot.CSGShape3D.CSGShape3D) return Godot.ArrayMesh.ArrayMesh'Class;

   procedure Set_Autosmooth (Self : Godot.CSGShape3D.CSGShape3D; Autosmooth : Boolean);

   function Is_Autosmooth (Self : Godot.CSGShape3D.CSGShape3D) return Boolean;

   procedure Set_Smoothing_Angle (Self : Godot.CSGShape3D.CSGShape3D; Smoothing_Angle : Float);

   function Get_Smoothing_Angle (Self : Godot.CSGShape3D.CSGShape3D) return Float;

   --  Make Extended, an Ada type derived from CSGShape3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CSGShape3D.CSGShape3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.CSGShape3D;
