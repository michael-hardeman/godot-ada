--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
with Godot.Object;
with Interfaces;
limited with Godot.CollisionObject2D;
limited with Godot.InputEvent;
limited with Godot.Shape2D;

package Godot.ShapeCast2D is

   type ShapeCast2D is new Godot.Node2D.Node2D with null record;

   --  A new ShapeCast2D, like ShapeCast2D.new () in GDScript.
   function Create return ShapeCast2D'Class;

   procedure Set_Enabled (Self : Godot.ShapeCast2D.ShapeCast2D; Enabled : Boolean);

   function Is_Enabled (Self : Godot.ShapeCast2D.ShapeCast2D) return Boolean;

   procedure Set_Shape (Self : Godot.ShapeCast2D.ShapeCast2D; Shape : Godot.Shape2D.Shape2D'Class);

   function Get_Shape (Self : Godot.ShapeCast2D.ShapeCast2D) return Godot.Shape2D.Shape2D'Class;

   procedure Set_Target_Position (Self : Godot.ShapeCast2D.ShapeCast2D; Local_Point : Godot.Vector2);

   function Get_Target_Position (Self : Godot.ShapeCast2D.ShapeCast2D) return Godot.Vector2;

   procedure Set_Margin (Self : Godot.ShapeCast2D.ShapeCast2D; Margin : Float);

   function Get_Margin (Self : Godot.ShapeCast2D.ShapeCast2D) return Float;

   procedure Set_Max_Results (Self : Godot.ShapeCast2D.ShapeCast2D; Max_Results : Integer);

   function Get_Max_Results (Self : Godot.ShapeCast2D.ShapeCast2D) return Integer;

   function Is_Colliding (Self : Godot.ShapeCast2D.ShapeCast2D) return Boolean;

   function Get_Collision_Count (Self : Godot.ShapeCast2D.ShapeCast2D) return Integer;

   procedure Force_Shapecast_Update (Self : Godot.ShapeCast2D.ShapeCast2D);

   function Get_Collider (Self : Godot.ShapeCast2D.ShapeCast2D; Index : Integer) return Godot.Object.Object'Class;

   function Get_Collider_Rid (Self : Godot.ShapeCast2D.ShapeCast2D; Index : Integer) return Godot.RID;

   function Get_Collider_Shape (Self : Godot.ShapeCast2D.ShapeCast2D; Index : Integer) return Integer;

   function Get_Collision_Point (Self : Godot.ShapeCast2D.ShapeCast2D; Index : Integer) return Godot.Vector2;

   function Get_Collision_Normal (Self : Godot.ShapeCast2D.ShapeCast2D; Index : Integer) return Godot.Vector2;

   function Get_Closest_Collision_Safe_Fraction (Self : Godot.ShapeCast2D.ShapeCast2D) return Float;

   function Get_Closest_Collision_Unsafe_Fraction (Self : Godot.ShapeCast2D.ShapeCast2D) return Float;

   procedure Add_Exception_Rid (Self : Godot.ShapeCast2D.ShapeCast2D; Rid_Value : Godot.RID);

   procedure Add_Exception
     (Self : Godot.ShapeCast2D.ShapeCast2D;
      Node : Godot.CollisionObject2D.CollisionObject2D'Class);

   procedure Remove_Exception_Rid (Self : Godot.ShapeCast2D.ShapeCast2D; Rid_Value : Godot.RID);

   procedure Remove_Exception
     (Self : Godot.ShapeCast2D.ShapeCast2D;
      Node : Godot.CollisionObject2D.CollisionObject2D'Class);

   procedure Clear_Exceptions (Self : Godot.ShapeCast2D.ShapeCast2D);

   procedure Set_Collision_Mask (Self : Godot.ShapeCast2D.ShapeCast2D; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.ShapeCast2D.ShapeCast2D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.ShapeCast2D.ShapeCast2D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.ShapeCast2D.ShapeCast2D; Layer_Number : Integer) return Boolean;

   procedure Set_Exclude_Parent_Body (Self : Godot.ShapeCast2D.ShapeCast2D; Mask : Boolean);

   function Get_Exclude_Parent_Body (Self : Godot.ShapeCast2D.ShapeCast2D) return Boolean;

   procedure Set_Collide_With_Areas (Self : Godot.ShapeCast2D.ShapeCast2D; Enable : Boolean);

   function Is_Collide_With_Areas_Enabled (Self : Godot.ShapeCast2D.ShapeCast2D) return Boolean;

   procedure Set_Collide_With_Bodies (Self : Godot.ShapeCast2D.ShapeCast2D; Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled (Self : Godot.ShapeCast2D.ShapeCast2D) return Boolean;

   function Get_Collision_Result (Self : Godot.ShapeCast2D.ShapeCast2D) return Godot.GArray;

   --  Make Extended, an Ada type derived from ShapeCast2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ShapeCast2D.ShapeCast2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Draw :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.ShapeCast2D;
