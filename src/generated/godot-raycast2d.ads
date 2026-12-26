--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
with Godot.Object;
with Interfaces;
limited with Godot.CollisionObject2D;
limited with Godot.InputEvent;

package Godot.RayCast2D is

   type RayCast2D is new Godot.Node2D.Node2D with null record;

   --  A new RayCast2D, like RayCast2D.new () in GDScript.
   function Create return RayCast2D'Class;

   procedure Set_Enabled (Self : Godot.RayCast2D.RayCast2D; Enabled : Boolean);

   function Is_Enabled (Self : Godot.RayCast2D.RayCast2D) return Boolean;

   procedure Set_Target_Position (Self : Godot.RayCast2D.RayCast2D; Local_Point : Godot.Vector2);

   function Get_Target_Position (Self : Godot.RayCast2D.RayCast2D) return Godot.Vector2;

   function Is_Colliding (Self : Godot.RayCast2D.RayCast2D) return Boolean;

   procedure Force_Raycast_Update (Self : Godot.RayCast2D.RayCast2D);

   function Get_Collider (Self : Godot.RayCast2D.RayCast2D) return Godot.Object.Object'Class;

   function Get_Collider_Rid (Self : Godot.RayCast2D.RayCast2D) return Godot.RID;

   function Get_Collider_Shape (Self : Godot.RayCast2D.RayCast2D) return Integer;

   function Get_Collision_Point (Self : Godot.RayCast2D.RayCast2D) return Godot.Vector2;

   function Get_Collision_Normal (Self : Godot.RayCast2D.RayCast2D) return Godot.Vector2;

   procedure Add_Exception_Rid (Self : Godot.RayCast2D.RayCast2D; Rid_Value : Godot.RID);

   procedure Add_Exception (Self : Godot.RayCast2D.RayCast2D; Node : Godot.CollisionObject2D.CollisionObject2D'Class);

   procedure Remove_Exception_Rid (Self : Godot.RayCast2D.RayCast2D; Rid_Value : Godot.RID);

   procedure Remove_Exception
     (Self : Godot.RayCast2D.RayCast2D;
      Node : Godot.CollisionObject2D.CollisionObject2D'Class);

   procedure Clear_Exceptions (Self : Godot.RayCast2D.RayCast2D);

   procedure Set_Collision_Mask (Self : Godot.RayCast2D.RayCast2D; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.RayCast2D.RayCast2D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.RayCast2D.RayCast2D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.RayCast2D.RayCast2D; Layer_Number : Integer) return Boolean;

   procedure Set_Exclude_Parent_Body (Self : Godot.RayCast2D.RayCast2D; Mask : Boolean);

   function Get_Exclude_Parent_Body (Self : Godot.RayCast2D.RayCast2D) return Boolean;

   procedure Set_Collide_With_Areas (Self : Godot.RayCast2D.RayCast2D; Enable : Boolean);

   function Is_Collide_With_Areas_Enabled (Self : Godot.RayCast2D.RayCast2D) return Boolean;

   procedure Set_Collide_With_Bodies (Self : Godot.RayCast2D.RayCast2D; Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled (Self : Godot.RayCast2D.RayCast2D) return Boolean;

   procedure Set_Hit_From_Inside (Self : Godot.RayCast2D.RayCast2D; Enable : Boolean);

   function Is_Hit_From_Inside_Enabled (Self : Godot.RayCast2D.RayCast2D) return Boolean;

   --  Make Extended, an Ada type derived from RayCast2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RayCast2D.RayCast2D with private;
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

end Godot.RayCast2D;
