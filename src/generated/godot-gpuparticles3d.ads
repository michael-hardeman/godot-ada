--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "GPUParticles3D", Runs_In_Editor, Notification);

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

end Godot.GPUParticles3D;
