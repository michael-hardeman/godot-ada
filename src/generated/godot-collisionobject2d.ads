--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
with Godot.Object;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Shape2D;
limited with Godot.Viewport;

package Godot.CollisionObject2D is

   type CollisionObject2D is new Godot.Node2D.Node2D with null record;

   type DisableMode is
     (DISABLE_MODE_REMOVE,
      DISABLE_MODE_MAKE_STATIC,
      DISABLE_MODE_KEEP_ACTIVE);
   for DisableMode use
     (DISABLE_MODE_REMOVE => 0,
      DISABLE_MODE_MAKE_STATIC => 1,
      DISABLE_MODE_KEEP_ACTIVE => 2);
   for DisableMode'Size use 64;

   function Get_Rid (Self : Godot.CollisionObject2D.CollisionObject2D) return Godot.RID;

   procedure Set_Collision_Layer (Self : Godot.CollisionObject2D.CollisionObject2D; Layer : Interfaces.Unsigned_32);

   function Get_Collision_Layer (Self : Godot.CollisionObject2D.CollisionObject2D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask (Self : Godot.CollisionObject2D.CollisionObject2D; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.CollisionObject2D.CollisionObject2D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Layer_Value
     (Self         : Godot.CollisionObject2D.CollisionObject2D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Layer_Value
     (Self         : Godot.CollisionObject2D.CollisionObject2D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.CollisionObject2D.CollisionObject2D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value
     (Self         : Godot.CollisionObject2D.CollisionObject2D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Collision_Priority (Self : Godot.CollisionObject2D.CollisionObject2D; Priority : Float);

   function Get_Collision_Priority (Self : Godot.CollisionObject2D.CollisionObject2D) return Float;

   procedure Set_Disable_Mode
     (Self : Godot.CollisionObject2D.CollisionObject2D;
      Mode : Godot.CollisionObject2D.DisableMode);

   function Get_Disable_Mode
     (Self : Godot.CollisionObject2D.CollisionObject2D) return Godot.CollisionObject2D.DisableMode;

   procedure Set_Pickable (Self : Godot.CollisionObject2D.CollisionObject2D; Enabled : Boolean);

   function Is_Pickable (Self : Godot.CollisionObject2D.CollisionObject2D) return Boolean;

   function Create_Shape_Owner
     (Self  : Godot.CollisionObject2D.CollisionObject2D;
      Owner : Godot.Object.Object'Class) return Interfaces.Unsigned_32;

   procedure Remove_Shape_Owner (Self : Godot.CollisionObject2D.CollisionObject2D; Owner_Id : Interfaces.Unsigned_32);

   function Get_Shape_Owners (Self : Godot.CollisionObject2D.CollisionObject2D) return Godot.PackedInt32Array;

   procedure Shape_Owner_Set_Transform
     (Self      : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id  : Interfaces.Unsigned_32;
      Transform : Godot.Transform2D);

   function Shape_Owner_Get_Transform
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Godot.Transform2D;

   function Shape_Owner_Get_Owner
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Godot.Object.Object'Class;

   procedure Shape_Owner_Set_Disabled
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Disabled : Boolean);

   function Is_Shape_Owner_Disabled
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Boolean;

   procedure Shape_Owner_Set_One_Way_Collision
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Enable   : Boolean);

   function Is_Shape_Owner_One_Way_Collision_Enabled
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Boolean;

   procedure Shape_Owner_Set_One_Way_Collision_Margin
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Margin   : Float);

   function Get_Shape_Owner_One_Way_Collision_Margin
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Float;

   function Get_Shape_Owner_One_Way_Collision_Direction
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Godot.Vector2;

   procedure Shape_Owner_Set_One_Way_Collision_Direction
     (Self      : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id  : Interfaces.Unsigned_32;
      Direction : Godot.Vector2);

   procedure Shape_Owner_Add_Shape
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape    : Godot.Shape2D.Shape2D'Class);

   function Shape_Owner_Get_Shape_Count
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32) return Integer;

   function Shape_Owner_Get_Shape
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer) return Godot.Shape2D.Shape2D'Class;

   function Shape_Owner_Get_Shape_Index
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer) return Integer;

   procedure Shape_Owner_Remove_Shape
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32;
      Shape_Id : Integer);

   procedure Shape_Owner_Clear_Shapes
     (Self     : Godot.CollisionObject2D.CollisionObject2D;
      Owner_Id : Interfaces.Unsigned_32);

   function Shape_Find_Owner
     (Self        : Godot.CollisionObject2D.CollisionObject2D;
      Shape_Index : Integer) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from CollisionObject2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CollisionObject2D.CollisionObject2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Shape_Enter :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      Mouse_Shape_Exit :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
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

end Godot.CollisionObject2D;
