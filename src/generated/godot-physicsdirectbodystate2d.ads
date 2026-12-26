--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Interfaces;
limited with Godot.PhysicsDirectSpaceState2D;

package Godot.PhysicsDirectBodyState2D is

   type PhysicsDirectBodyState2D is new Godot.Object.Object with null record;

   function Get_Total_Gravity (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   function Get_Total_Linear_Damp (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   function Get_Total_Angular_Damp (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   function Get_Center_Of_Mass (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   function Get_Center_Of_Mass_Local
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   function Get_Inverse_Mass (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   function Get_Inverse_Inertia (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   procedure Set_Linear_Velocity
     (Self     : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Velocity : Godot.Vector2);

   function Get_Linear_Velocity (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   procedure Set_Angular_Velocity (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Velocity : Float);

   function Get_Angular_Velocity (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   procedure Set_Transform
     (Self      : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Transform : Godot.Transform2D);

   function Get_Transform (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Transform2D;

   function Get_Velocity_At_Local_Position
     (Self           : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Local_Position : Godot.Vector2) return Godot.Vector2;

   procedure Apply_Central_Impulse
     (Self    : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Impulse : Godot.Vector2);

   procedure Apply_Torque_Impulse (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Impulse : Float);

   procedure Apply_Impulse
     (Self     : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Impulse  : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Central_Force
     (Self  : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Force
     (Self     : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Apply_Torque (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Torque : Float);

   procedure Add_Constant_Central_Force
     (Self  : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Add_Constant_Force
     (Self     : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Add_Constant_Torque (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Torque : Float);

   procedure Set_Constant_Force
     (Self  : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Force : Godot.Vector2);

   function Get_Constant_Force (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Godot.Vector2;

   procedure Set_Constant_Torque (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Torque : Float);

   function Get_Constant_Torque (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   procedure Set_Sleep_State (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D; Enabled : Boolean);

   function Is_Sleeping (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Boolean;

   procedure Set_Collision_Layer
     (Self  : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Layer : Interfaces.Unsigned_32);

   function Get_Collision_Layer
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Interfaces.Unsigned_32;

   function Get_Contact_Count (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Integer;

   function Get_Contact_Local_Position
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Local_Normal
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Local_Shape
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Integer;

   function Get_Contact_Local_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Collider
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.RID;

   function Get_Contact_Collider_Position
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Collider_Id
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Interfaces.Unsigned_64;

   function Get_Contact_Collider_Object
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Object.Object'Class;

   function Get_Contact_Collider_Shape
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Integer;

   function Get_Contact_Collider_Velocity_At_Position
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Contact_Impulse
     (Self        : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D;
      Contact_Idx : Integer) return Godot.Vector2;

   function Get_Step (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D) return Float;

   procedure Integrate_Forces (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D);

   function Get_Space_State
     (Self : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D)
     return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class;

   --  Make Extended, an Ada type derived from PhysicsDirectBodyState2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsDirectBodyState2D;
