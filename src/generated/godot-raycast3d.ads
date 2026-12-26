--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
with Godot.Object;
with Interfaces;
limited with Godot.CollisionObject3D;
limited with Godot.InputEvent;

package Godot.RayCast3D is

   type RayCast3D is new Godot.Node3D.Node3D with null record;

   --  A new RayCast3D, like RayCast3D.new () in GDScript.
   function Create return RayCast3D'Class;

   procedure Set_Enabled (Self : Godot.RayCast3D.RayCast3D; Enabled : Boolean);

   function Is_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   procedure Set_Target_Position (Self : Godot.RayCast3D.RayCast3D; Local_Point : Godot.Vector3);

   function Get_Target_Position (Self : Godot.RayCast3D.RayCast3D) return Godot.Vector3;

   function Is_Colliding (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   procedure Force_Raycast_Update (Self : Godot.RayCast3D.RayCast3D);

   function Get_Collider (Self : Godot.RayCast3D.RayCast3D) return Godot.Object.Object'Class;

   function Get_Collider_Rid (Self : Godot.RayCast3D.RayCast3D) return Godot.RID;

   function Get_Collider_Shape (Self : Godot.RayCast3D.RayCast3D) return Integer;

   function Get_Collision_Point (Self : Godot.RayCast3D.RayCast3D) return Godot.Vector3;

   function Get_Collision_Normal (Self : Godot.RayCast3D.RayCast3D) return Godot.Vector3;

   function Get_Collision_Face_Index (Self : Godot.RayCast3D.RayCast3D) return Integer;

   procedure Add_Exception_Rid (Self : Godot.RayCast3D.RayCast3D; Rid_Value : Godot.RID);

   procedure Add_Exception (Self : Godot.RayCast3D.RayCast3D; Node : Godot.CollisionObject3D.CollisionObject3D'Class);

   procedure Remove_Exception_Rid (Self : Godot.RayCast3D.RayCast3D; Rid_Value : Godot.RID);

   procedure Remove_Exception
     (Self : Godot.RayCast3D.RayCast3D;
      Node : Godot.CollisionObject3D.CollisionObject3D'Class);

   procedure Clear_Exceptions (Self : Godot.RayCast3D.RayCast3D);

   procedure Set_Collision_Mask (Self : Godot.RayCast3D.RayCast3D; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.RayCast3D.RayCast3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.RayCast3D.RayCast3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.RayCast3D.RayCast3D; Layer_Number : Integer) return Boolean;

   procedure Set_Exclude_Parent_Body (Self : Godot.RayCast3D.RayCast3D; Mask : Boolean);

   function Get_Exclude_Parent_Body (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   procedure Set_Collide_With_Areas (Self : Godot.RayCast3D.RayCast3D; Enable : Boolean);

   function Is_Collide_With_Areas_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   procedure Set_Collide_With_Bodies (Self : Godot.RayCast3D.RayCast3D; Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   procedure Set_Hit_From_Inside (Self : Godot.RayCast3D.RayCast3D; Enable : Boolean);

   function Is_Hit_From_Inside_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   procedure Set_Hit_Back_Faces (Self : Godot.RayCast3D.RayCast3D; Enable : Boolean);

   function Is_Hit_Back_Faces_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   procedure Set_Debug_Shape_Custom_Color (Self : Godot.RayCast3D.RayCast3D; Debug_Shape_Custom_Color : Godot.Color);

   function Get_Debug_Shape_Custom_Color (Self : Godot.RayCast3D.RayCast3D) return Godot.Color;

   procedure Set_Debug_Shape_Thickness (Self : Godot.RayCast3D.RayCast3D; Debug_Shape_Thickness : Integer);

   function Get_Debug_Shape_Thickness (Self : Godot.RayCast3D.RayCast3D) return Integer;

   --  Make Extended, an Ada type derived from RayCast3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RayCast3D.RayCast3D with private;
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

end Godot.RayCast3D;
