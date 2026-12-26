--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Godot.PhysicsDirectBodyState2D;
with Interfaces;
limited with Godot.PhysicsDirectSpaceState2D;

package Godot.PhysicsDirectBodyState2DExtension is

   type PhysicsDirectBodyState2DExtension is new Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D
     with null record;

   --  A new PhysicsDirectBodyState2DExtension, like PhysicsDirectBodyState2DExtension.new () in GDScript.
   function Create return PhysicsDirectBodyState2DExtension'Class;

   --  Make Extended, an Ada type derived from PhysicsDirectBodyState2DExtension, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectBodyState2DExtension.PhysicsDirectBodyState2DExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Total_Gravity :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Total_Linear_Damp :
        access function
          (Self : in out Extended)
          return Float := null;
      Get_Total_Angular_Damp :
        access function
          (Self : in out Extended)
          return Float := null;
      Get_Center_Of_Mass :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Center_Of_Mass_Local :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Inverse_Mass :
        access function
          (Self : in out Extended)
          return Float := null;
      Get_Inverse_Inertia :
        access function
          (Self : in out Extended)
          return Float := null;
      Set_Linear_Velocity :
        access procedure
          (Self     : in out Extended;
           Velocity : Godot.Vector2) := null;
      Get_Linear_Velocity :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Set_Angular_Velocity :
        access procedure
          (Self     : in out Extended;
           Velocity : Float) := null;
      Get_Angular_Velocity :
        access function
          (Self : in out Extended)
          return Float := null;
      Set_Transform :
        access procedure
          (Self      : in out Extended;
           Transform : Godot.Transform2D) := null;
      Get_Transform :
        access function
          (Self : in out Extended)
          return Godot.Transform2D := null;
      Get_Velocity_At_Local_Position :
        access function
          (Self           : in out Extended;
           Local_Position : Godot.Vector2)
          return Godot.Vector2 := null;
      Apply_Central_Impulse :
        access procedure
          (Self    : in out Extended;
           Impulse : Godot.Vector2) := null;
      Apply_Impulse :
        access procedure
          (Self     : in out Extended;
           Impulse  : Godot.Vector2;
           Position : Godot.Vector2) := null;
      Apply_Torque_Impulse :
        access procedure
          (Self    : in out Extended;
           Impulse : Float) := null;
      Apply_Central_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector2) := null;
      Apply_Force :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector2;
           Position : Godot.Vector2) := null;
      Apply_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Float) := null;
      Add_Constant_Central_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector2) := null;
      Add_Constant_Force :
        access procedure
          (Self     : in out Extended;
           Force    : Godot.Vector2;
           Position : Godot.Vector2) := null;
      Add_Constant_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Float) := null;
      Set_Constant_Force :
        access procedure
          (Self  : in out Extended;
           Force : Godot.Vector2) := null;
      Get_Constant_Force :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Set_Constant_Torque :
        access procedure
          (Self   : in out Extended;
           Torque : Float) := null;
      Get_Constant_Torque :
        access function
          (Self : in out Extended)
          return Float := null;
      Set_Sleep_State :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean) := null;
      Is_Sleeping :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Set_Collision_Layer :
        access procedure
          (Self  : in out Extended;
           Layer : Interfaces.Unsigned_32) := null;
      Get_Collision_Layer :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Set_Collision_Mask :
        access procedure
          (Self : in out Extended;
           Mask : Interfaces.Unsigned_32) := null;
      Get_Collision_Mask :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Get_Contact_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Contact_Local_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      Get_Contact_Local_Normal :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      Get_Contact_Local_Shape :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer := null;
      Get_Contact_Local_Velocity_At_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      Get_Contact_Collider :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.RID := null;
      Get_Contact_Collider_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      Get_Contact_Collider_Id :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Interfaces.Unsigned_64 := null;
      Get_Contact_Collider_Object :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Object.Object'Class := null;
      Get_Contact_Collider_Shape :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Integer := null;
      Get_Contact_Collider_Velocity_At_Position :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      Get_Contact_Impulse :
        access function
          (Self        : in out Extended;
           Contact_Idx : Integer)
          return Godot.Vector2 := null;
      Get_Step :
        access function
          (Self : in out Extended)
          return Float := null;
      Integrate_Forces :
        access procedure
          (Self : in out Extended) := null;
      Get_Space_State :
        access function
          (Self : in out Extended)
          return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsDirectBodyState2DExtension;
