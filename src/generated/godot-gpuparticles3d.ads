--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Material;
limited with Godot.Mesh;
limited with Godot.RenderingServer;
limited with Godot.Skin;

package Godot.GPUParticles3D is

   type GPUParticles3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   MAX_DRAW_PASSES : constant := 4;

   type DrawOrder is
     (DRAW_ORDER_INDEX,
      DRAW_ORDER_LIFETIME,
      DRAW_ORDER_REVERSE_LIFETIME,
      DRAW_ORDER_VIEW_DEPTH);
   for DrawOrder use
     (DRAW_ORDER_INDEX => 0,
      DRAW_ORDER_LIFETIME => 1,
      DRAW_ORDER_REVERSE_LIFETIME => 2,
      DRAW_ORDER_VIEW_DEPTH => 3);
   for DrawOrder'Size use 64;

   type EmitFlags is
     (EMIT_FLAG_POSITION,
      EMIT_FLAG_ROTATION_SCALE,
      EMIT_FLAG_VELOCITY,
      EMIT_FLAG_COLOR,
      EMIT_FLAG_CUSTOM);
   for EmitFlags use
     (EMIT_FLAG_POSITION => 1,
      EMIT_FLAG_ROTATION_SCALE => 2,
      EMIT_FLAG_VELOCITY => 4,
      EMIT_FLAG_COLOR => 8,
      EMIT_FLAG_CUSTOM => 16);
   for EmitFlags'Size use 64;

   type TransformAlign is
     (TRANSFORM_ALIGN_DISABLED,
      TRANSFORM_ALIGN_Z_BILLBOARD,
      TRANSFORM_ALIGN_Y_TO_VELOCITY,
      TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY,
      TRANSFORM_ALIGN_LOCAL_BILLBOARD);
   for TransformAlign use
     (TRANSFORM_ALIGN_DISABLED => 0,
      TRANSFORM_ALIGN_Z_BILLBOARD => 1,
      TRANSFORM_ALIGN_Y_TO_VELOCITY => 2,
      TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY => 3,
      TRANSFORM_ALIGN_LOCAL_BILLBOARD => 4);
   for TransformAlign'Size use 64;

   --  A new GPUParticles3D, like GPUParticles3D.new () in GDScript.
   function Create return GPUParticles3D'Class;

   procedure Set_Emitting (Self : Godot.GPUParticles3D.GPUParticles3D; Emitting : Boolean);

   procedure Set_Amount (Self : Godot.GPUParticles3D.GPUParticles3D; Amount : Integer);

   procedure Set_Lifetime (Self : Godot.GPUParticles3D.GPUParticles3D; Secs : Long_Float);

   procedure Set_One_Shot (Self : Godot.GPUParticles3D.GPUParticles3D; Enable : Boolean);

   procedure Set_Pre_Process_Time (Self : Godot.GPUParticles3D.GPUParticles3D; Secs : Long_Float);

   procedure Set_Explosiveness_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D; Ratio : Float);

   procedure Set_Randomness_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D; Ratio : Float);

   procedure Set_Visibility_Aabb (Self : Godot.GPUParticles3D.GPUParticles3D; Aabb_Value : Godot.AABB);

   procedure Set_Use_Local_Coordinates (Self : Godot.GPUParticles3D.GPUParticles3D; Enable : Boolean);

   procedure Set_Fixed_Fps (Self : Godot.GPUParticles3D.GPUParticles3D; Fps : Integer);

   procedure Set_Fractional_Delta (Self : Godot.GPUParticles3D.GPUParticles3D; Enable : Boolean);

   procedure Set_Interpolate (Self : Godot.GPUParticles3D.GPUParticles3D; Enable : Boolean);

   procedure Set_Process_Material
     (Self           : Godot.GPUParticles3D.GPUParticles3D;
      Material_Value : Godot.Material.Material'Class);

   procedure Set_Speed_Scale (Self : Godot.GPUParticles3D.GPUParticles3D; Scale : Long_Float);

   procedure Set_Collision_Base_Size (Self : Godot.GPUParticles3D.GPUParticles3D; Size : Float);

   procedure Set_Interp_To_End (Self : Godot.GPUParticles3D.GPUParticles3D; Interp : Float);

   function Is_Emitting (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   function Get_Amount (Self : Godot.GPUParticles3D.GPUParticles3D) return Integer;

   function Get_Lifetime (Self : Godot.GPUParticles3D.GPUParticles3D) return Long_Float;

   function Get_One_Shot (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   function Get_Pre_Process_Time (Self : Godot.GPUParticles3D.GPUParticles3D) return Long_Float;

   function Get_Explosiveness_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   function Get_Randomness_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   function Get_Visibility_Aabb (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.AABB;

   function Get_Use_Local_Coordinates (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   function Get_Fixed_Fps (Self : Godot.GPUParticles3D.GPUParticles3D) return Integer;

   function Get_Fractional_Delta (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   function Get_Interpolate (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   function Get_Process_Material (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.Material.Material'Class;

   function Get_Speed_Scale (Self : Godot.GPUParticles3D.GPUParticles3D) return Long_Float;

   function Get_Collision_Base_Size (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   function Get_Interp_To_End (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   procedure Set_Use_Fixed_Seed (Self : Godot.GPUParticles3D.GPUParticles3D; Use_Fixed_Seed : Boolean);

   function Get_Use_Fixed_Seed (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   procedure Set_Seed (Self : Godot.GPUParticles3D.GPUParticles3D; Seed : Interfaces.Unsigned_32);

   function Get_Seed (Self : Godot.GPUParticles3D.GPUParticles3D) return Interfaces.Unsigned_32;

   procedure Set_Draw_Order (Self : Godot.GPUParticles3D.GPUParticles3D; Order : Godot.GPUParticles3D.DrawOrder);

   function Get_Draw_Order (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.GPUParticles3D.DrawOrder;

   procedure Set_Draw_Passes (Self : Godot.GPUParticles3D.GPUParticles3D; Passes : Integer);

   procedure Set_Draw_Pass_Mesh
     (Self       : Godot.GPUParticles3D.GPUParticles3D;
      Pass       : Integer;
      Mesh_Value : Godot.Mesh.Mesh'Class);

   function Get_Draw_Passes (Self : Godot.GPUParticles3D.GPUParticles3D) return Integer;

   function Get_Draw_Pass_Mesh
     (Self : Godot.GPUParticles3D.GPUParticles3D;
      Pass : Integer) return Godot.Mesh.Mesh'Class;

   procedure Set_Skin (Self : Godot.GPUParticles3D.GPUParticles3D; Skin_Value : Godot.Skin.Skin'Class);

   function Get_Skin (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.Skin.Skin'Class;

   procedure Restart (Self : Godot.GPUParticles3D.GPUParticles3D; Keep_Seed : Boolean := False);

   function Capture_Aabb (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.AABB;

   procedure Set_Sub_Emitter (Self : Godot.GPUParticles3D.GPUParticles3D; Path : Godot.NodePath);

   function Get_Sub_Emitter (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.NodePath;

   procedure Emit_Particle
     (Self        : Godot.GPUParticles3D.GPUParticles3D;
      Xform       : Godot.Transform3D;
      Velocity    : Godot.Vector3;
      Color_Value : Godot.Color;
      Custom      : Godot.Color;
      Flags       : Interfaces.Unsigned_32);

   procedure Set_Trail_Enabled (Self : Godot.GPUParticles3D.GPUParticles3D; Enabled : Boolean);

   procedure Set_Trail_Lifetime (Self : Godot.GPUParticles3D.GPUParticles3D; Secs : Long_Float);

   function Is_Trail_Enabled (Self : Godot.GPUParticles3D.GPUParticles3D) return Boolean;

   function Get_Trail_Lifetime (Self : Godot.GPUParticles3D.GPUParticles3D) return Long_Float;

   procedure Set_Transform_Align
     (Self  : Godot.GPUParticles3D.GPUParticles3D;
      Align : Godot.GPUParticles3D.TransformAlign);

   function Get_Transform_Align
     (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.GPUParticles3D.TransformAlign;

   procedure Set_Transform_Align_Channel_Filter
     (Self           : Godot.GPUParticles3D.GPUParticles3D;
      Channel_Filter : Godot.RenderingServer.ParticlesTransformAlignCustomSrc);

   function Get_Transform_Align_Channel_Filter
     (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.RenderingServer.ParticlesTransformAlignCustomSrc;

   procedure Set_Transform_Align_Axis
     (Self  : Godot.GPUParticles3D.GPUParticles3D;
      Align : Godot.RenderingServer.ParticlesTransformAlignAxis);

   function Get_Transform_Align_Axis
     (Self : Godot.GPUParticles3D.GPUParticles3D) return Godot.RenderingServer.ParticlesTransformAlignAxis;

   procedure Convert_From_Particles (Self : Godot.GPUParticles3D.GPUParticles3D; Particles : Godot.Node.Node'Class);

   procedure Set_Amount_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D; Ratio : Float);

   function Get_Amount_Ratio (Self : Godot.GPUParticles3D.GPUParticles3D) return Float;

   procedure Request_Particles_Process
     (Self                  : Godot.GPUParticles3D.GPUParticles3D;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0);

   --  Make Extended, an Ada type derived from GPUParticles3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GPUParticles3D.GPUParticles3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GPUParticles3D;
