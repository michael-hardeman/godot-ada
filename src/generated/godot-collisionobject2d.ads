--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Object;
with Godot.Signals;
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
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CollisionObject2D.CollisionObject2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "CollisionObject2D", Runs_In_Editor, Notification);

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

end Godot.CollisionObject2D;
