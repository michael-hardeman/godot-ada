--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.MeshConvexDecompositionSettings is

   type MeshConvexDecompositionSettings is new Godot.RefCounted.RefCounted with null record;

   type Mode is
     (CONVEX_DECOMPOSITION_MODE_VOXEL,
      CONVEX_DECOMPOSITION_MODE_TETRAHEDRON);
   for Mode use
     (CONVEX_DECOMPOSITION_MODE_VOXEL => 0,
      CONVEX_DECOMPOSITION_MODE_TETRAHEDRON => 1);
   for Mode'Size use 64;

   --  A new MeshConvexDecompositionSettings, like MeshConvexDecompositionSettings.new () in GDScript.
   function Create return MeshConvexDecompositionSettings'Class;

   procedure Set_Max_Concavity
     (Self          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Concavity : Float);

   function Get_Max_Concavity
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float;

   procedure Set_Symmetry_Planes_Clipping_Bias
     (Self                          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Symmetry_Planes_Clipping_Bias : Float);

   function Get_Symmetry_Planes_Clipping_Bias
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float;

   procedure Set_Revolution_Axes_Clipping_Bias
     (Self                          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Revolution_Axes_Clipping_Bias : Float);

   function Get_Revolution_Axes_Clipping_Bias
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float;

   procedure Set_Min_Volume_Per_Convex_Hull
     (Self                       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Min_Volume_Per_Convex_Hull : Float);

   function Get_Min_Volume_Per_Convex_Hull
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float;

   procedure Set_Resolution
     (Self                       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Min_Volume_Per_Convex_Hull : Interfaces.Unsigned_32);

   function Get_Resolution
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Max_Num_Vertices_Per_Convex_Hull
     (Self                             : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Num_Vertices_Per_Convex_Hull : Interfaces.Unsigned_32);

   function Get_Max_Num_Vertices_Per_Convex_Hull
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Plane_Downsampling
     (Self               : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Plane_Downsampling : Interfaces.Unsigned_32);

   function Get_Plane_Downsampling
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Convex_Hull_Downsampling
     (Self                     : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Convex_Hull_Downsampling : Interfaces.Unsigned_32);

   function Get_Convex_Hull_Downsampling
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Normalize_Mesh
     (Self           : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Normalize_Mesh : Boolean);

   function Get_Normalize_Mesh
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean;

   procedure Set_Mode
     (Self       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Mode_Value : Godot.MeshConvexDecompositionSettings.Mode);

   function Get_Mode
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings)
     return Godot.MeshConvexDecompositionSettings.Mode;

   procedure Set_Convex_Hull_Approximation
     (Self                      : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Convex_Hull_Approximation : Boolean);

   function Get_Convex_Hull_Approximation
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean;

   procedure Set_Max_Convex_Hulls
     (Self             : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Convex_Hulls : Interfaces.Unsigned_32);

   function Get_Max_Convex_Hulls
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Project_Hull_Vertices
     (Self                  : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Project_Hull_Vertices : Boolean);

   function Get_Project_Hull_Vertices
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean;

   --  Make Extended, an Ada type derived from MeshConvexDecompositionSettings, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

end Godot.MeshConvexDecompositionSettings;
