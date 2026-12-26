--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;

package Godot.Gradient is

   type Gradient is new Godot.Resource.Resource with null record;

   type InterpolationMode is
     (GRADIENT_INTERPOLATE_LINEAR,
      GRADIENT_INTERPOLATE_CONSTANT,
      GRADIENT_INTERPOLATE_CUBIC);
   for InterpolationMode use
     (GRADIENT_INTERPOLATE_LINEAR => 0,
      GRADIENT_INTERPOLATE_CONSTANT => 1,
      GRADIENT_INTERPOLATE_CUBIC => 2);
   for InterpolationMode'Size use 64;

   type ColorSpace is
     (GRADIENT_COLOR_SPACE_SRGB,
      GRADIENT_COLOR_SPACE_LINEAR_SRGB,
      GRADIENT_COLOR_SPACE_OKLAB);
   for ColorSpace use
     (GRADIENT_COLOR_SPACE_SRGB => 0,
      GRADIENT_COLOR_SPACE_LINEAR_SRGB => 1,
      GRADIENT_COLOR_SPACE_OKLAB => 2);
   for ColorSpace'Size use 64;

   --  A new Gradient, like Gradient.new () in GDScript.
   function Create return Gradient'Class;

   procedure Add_Point
     (Self        : Godot.Gradient.Gradient;
      Offset      : Float;
      Color_Value : Godot.Color);

   procedure Remove_Point (Self : Godot.Gradient.Gradient; Point : Integer);

   procedure Set_Offset
     (Self   : Godot.Gradient.Gradient;
      Point  : Integer;
      Offset : Float);

   function Get_Offset (Self : Godot.Gradient.Gradient; Point : Integer) return Float;

   procedure Reverse_Value (Self : Godot.Gradient.Gradient);

   procedure Set_Color
     (Self        : Godot.Gradient.Gradient;
      Point       : Integer;
      Color_Value : Godot.Color);

   function Get_Color (Self : Godot.Gradient.Gradient; Point : Integer) return Godot.Color;

   function Sample (Self : Godot.Gradient.Gradient; Offset : Float) return Godot.Color;

   function Get_Point_Count (Self : Godot.Gradient.Gradient) return Integer;

   procedure Set_Offsets (Self : Godot.Gradient.Gradient; Offsets : Godot.PackedFloat32Array);

   function Get_Offsets (Self : Godot.Gradient.Gradient) return Godot.PackedFloat32Array;

   procedure Set_Colors (Self : Godot.Gradient.Gradient; Colors : Godot.PackedColorArray);

   function Get_Colors (Self : Godot.Gradient.Gradient) return Godot.PackedColorArray;

   procedure Set_Interpolation_Mode
     (Self               : Godot.Gradient.Gradient;
      Interpolation_Mode : Godot.Gradient.InterpolationMode);

   function Get_Interpolation_Mode (Self : Godot.Gradient.Gradient) return Godot.Gradient.InterpolationMode;

   procedure Set_Interpolation_Color_Space
     (Self                      : Godot.Gradient.Gradient;
      Interpolation_Color_Space : Godot.Gradient.ColorSpace);

   function Get_Interpolation_Color_Space (Self : Godot.Gradient.Gradient) return Godot.Gradient.ColorSpace;

   --  Make Extended, an Ada type derived from Gradient, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Gradient.Gradient with private;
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

end Godot.Gradient;
