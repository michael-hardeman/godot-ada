--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Mesh;

package Godot.MultiMesh is

   type MultiMesh is new Godot.Resource.Resource with null record;

   type TransformFormat is
     (TRANSFORM_2D,
      TRANSFORM_3D);
   for TransformFormat use
     (TRANSFORM_2D => 0,
      TRANSFORM_3D => 1);
   for TransformFormat'Size use 64;

   type PhysicsInterpolationQuality is
     (INTERP_QUALITY_FAST,
      INTERP_QUALITY_HIGH);
   for PhysicsInterpolationQuality use
     (INTERP_QUALITY_FAST => 0,
      INTERP_QUALITY_HIGH => 1);
   for PhysicsInterpolationQuality'Size use 64;

   --  A new MultiMesh, like MultiMesh.new () in GDScript.
   function Create return MultiMesh'Class;

   procedure Set_Mesh (Self : Godot.MultiMesh.MultiMesh; Mesh_Value : Godot.Mesh.Mesh'Class);

   function Get_Mesh (Self : Godot.MultiMesh.MultiMesh) return Godot.Mesh.Mesh'Class;

   procedure Set_Use_Colors (Self : Godot.MultiMesh.MultiMesh; Enable : Boolean);

   function Is_Using_Colors (Self : Godot.MultiMesh.MultiMesh) return Boolean;

   procedure Set_Use_Custom_Data (Self : Godot.MultiMesh.MultiMesh; Enable : Boolean);

   function Is_Using_Custom_Data (Self : Godot.MultiMesh.MultiMesh) return Boolean;

   procedure Set_Transform_Format (Self : Godot.MultiMesh.MultiMesh; Format : Godot.MultiMesh.TransformFormat);

   function Get_Transform_Format (Self : Godot.MultiMesh.MultiMesh) return Godot.MultiMesh.TransformFormat;

   procedure Set_Instance_Count (Self : Godot.MultiMesh.MultiMesh; Count : Integer);

   function Get_Instance_Count (Self : Godot.MultiMesh.MultiMesh) return Integer;

   procedure Set_Visible_Instance_Count (Self : Godot.MultiMesh.MultiMesh; Count : Integer);

   function Get_Visible_Instance_Count (Self : Godot.MultiMesh.MultiMesh) return Integer;

   procedure Set_Physics_Interpolation_Quality
     (Self    : Godot.MultiMesh.MultiMesh;
      Quality : Godot.MultiMesh.PhysicsInterpolationQuality);

   function Get_Physics_Interpolation_Quality
     (Self : Godot.MultiMesh.MultiMesh) return Godot.MultiMesh.PhysicsInterpolationQuality;

   procedure Set_Instance_Transform
     (Self      : Godot.MultiMesh.MultiMesh;
      Instance  : Integer;
      Transform : Godot.Transform3D);

   procedure Set_Instance_Transform_2d
     (Self      : Godot.MultiMesh.MultiMesh;
      Instance  : Integer;
      Transform : Godot.Transform2D);

   function Get_Instance_Transform (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Transform3D;

   function Get_Instance_Transform_2d (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Transform2D;

   procedure Set_Instance_Color
     (Self        : Godot.MultiMesh.MultiMesh;
      Instance    : Integer;
      Color_Value : Godot.Color);

   function Get_Instance_Color (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Color;

   procedure Set_Instance_Custom_Data
     (Self        : Godot.MultiMesh.MultiMesh;
      Instance    : Integer;
      Custom_Data : Godot.Color);

   function Get_Instance_Custom_Data (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Color;

   procedure Reset_Instance_Physics_Interpolation (Self : Godot.MultiMesh.MultiMesh; Instance : Integer);

   procedure Reset_Instances_Physics_Interpolation (Self : Godot.MultiMesh.MultiMesh);

   procedure Set_Custom_Aabb (Self : Godot.MultiMesh.MultiMesh; Aabb_Value : Godot.AABB);

   function Get_Custom_Aabb (Self : Godot.MultiMesh.MultiMesh) return Godot.AABB;

   function Get_Aabb (Self : Godot.MultiMesh.MultiMesh) return Godot.AABB;

   function Get_Buffer (Self : Godot.MultiMesh.MultiMesh) return Godot.PackedFloat32Array;

   procedure Set_Buffer (Self : Godot.MultiMesh.MultiMesh; Buffer : Godot.PackedFloat32Array);

   procedure Set_Buffer_Interpolated
     (Self        : Godot.MultiMesh.MultiMesh;
      Buffer_Curr : Godot.PackedFloat32Array;
      Buffer_Prev : Godot.PackedFloat32Array);

   --  Make Extended, an Ada type derived from MultiMesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiMesh.MultiMesh with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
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
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MultiMesh;
