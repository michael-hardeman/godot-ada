--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
with Godot.Object;
with Interfaces;
limited with Godot.CollisionObject3D;
limited with Godot.InputEvent;
limited with Godot.Resource;
limited with Godot.Shape3D;

package Godot.ShapeCast3D is

   type ShapeCast3D is new Godot.Node3D.Node3D with null record;

   --  A new ShapeCast3D, like ShapeCast3D.new () in GDScript.
   function Create return ShapeCast3D'Class;

   procedure Resource_Changed (Self : Godot.ShapeCast3D.ShapeCast3D; Resource_Value : Godot.Resource.Resource'Class);

   procedure Set_Enabled (Self : Godot.ShapeCast3D.ShapeCast3D; Enabled : Boolean);

   function Is_Enabled (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   procedure Set_Shape (Self : Godot.ShapeCast3D.ShapeCast3D; Shape : Godot.Shape3D.Shape3D'Class);

   function Get_Shape (Self : Godot.ShapeCast3D.ShapeCast3D) return Godot.Shape3D.Shape3D'Class;

   procedure Set_Target_Position (Self : Godot.ShapeCast3D.ShapeCast3D; Local_Point : Godot.Vector3);

   function Get_Target_Position (Self : Godot.ShapeCast3D.ShapeCast3D) return Godot.Vector3;

   procedure Set_Margin (Self : Godot.ShapeCast3D.ShapeCast3D; Margin : Float);

   function Get_Margin (Self : Godot.ShapeCast3D.ShapeCast3D) return Float;

   procedure Set_Max_Results (Self : Godot.ShapeCast3D.ShapeCast3D; Max_Results : Integer);

   function Get_Max_Results (Self : Godot.ShapeCast3D.ShapeCast3D) return Integer;

   function Is_Colliding (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   function Get_Collision_Count (Self : Godot.ShapeCast3D.ShapeCast3D) return Integer;

   procedure Force_Shapecast_Update (Self : Godot.ShapeCast3D.ShapeCast3D);

   function Get_Collider (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Godot.Object.Object'Class;

   function Get_Collider_Rid (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Godot.RID;

   function Get_Collider_Shape (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Integer;

   function Get_Collision_Point (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Godot.Vector3;

   function Get_Collision_Normal (Self : Godot.ShapeCast3D.ShapeCast3D; Index : Integer) return Godot.Vector3;

   function Get_Closest_Collision_Safe_Fraction (Self : Godot.ShapeCast3D.ShapeCast3D) return Float;

   function Get_Closest_Collision_Unsafe_Fraction (Self : Godot.ShapeCast3D.ShapeCast3D) return Float;

   procedure Add_Exception_Rid (Self : Godot.ShapeCast3D.ShapeCast3D; Rid_Value : Godot.RID);

   procedure Add_Exception
     (Self : Godot.ShapeCast3D.ShapeCast3D;
      Node : Godot.CollisionObject3D.CollisionObject3D'Class);

   procedure Remove_Exception_Rid (Self : Godot.ShapeCast3D.ShapeCast3D; Rid_Value : Godot.RID);

   procedure Remove_Exception
     (Self : Godot.ShapeCast3D.ShapeCast3D;
      Node : Godot.CollisionObject3D.CollisionObject3D'Class);

   procedure Clear_Exceptions (Self : Godot.ShapeCast3D.ShapeCast3D);

   procedure Set_Collision_Mask (Self : Godot.ShapeCast3D.ShapeCast3D; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.ShapeCast3D.ShapeCast3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.ShapeCast3D.ShapeCast3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.ShapeCast3D.ShapeCast3D; Layer_Number : Integer) return Boolean;

   procedure Set_Exclude_Parent_Body (Self : Godot.ShapeCast3D.ShapeCast3D; Mask : Boolean);

   function Get_Exclude_Parent_Body (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   procedure Set_Collide_With_Areas (Self : Godot.ShapeCast3D.ShapeCast3D; Enable : Boolean);

   function Is_Collide_With_Areas_Enabled (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   procedure Set_Collide_With_Bodies (Self : Godot.ShapeCast3D.ShapeCast3D; Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled (Self : Godot.ShapeCast3D.ShapeCast3D) return Boolean;

   function Get_Collision_Result (Self : Godot.ShapeCast3D.ShapeCast3D) return Godot.GArray;

   procedure Set_Debug_Shape_Custom_Color
     (Self                     : Godot.ShapeCast3D.ShapeCast3D;
      Debug_Shape_Custom_Color : Godot.Color);

   function Get_Debug_Shape_Custom_Color (Self : Godot.ShapeCast3D.ShapeCast3D) return Godot.Color;

   --  Make Extended, an Ada type derived from ShapeCast3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ShapeCast3D.ShapeCast3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.ShapeCast3D;
