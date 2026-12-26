--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Material;
with Godot.Signals;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.ProceduralSkyMaterial is

   type ProceduralSkyMaterial is new Godot.Material.Material with null record;

   --  A new ProceduralSkyMaterial, like ProceduralSkyMaterial.new () in GDScript.
   function Create return ProceduralSkyMaterial'Class;

   procedure Set_Sky_Top_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Color_Value : Godot.Color);

   function Get_Sky_Top_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Sky_Horizon_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color);

   function Get_Sky_Horizon_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Sky_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float);

   function Get_Sky_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Sky_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Multiplier : Float);

   function Get_Sky_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Sky_Cover
     (Self      : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Sky_Cover : Godot.Texture2D.Texture2D'Class);

   function Get_Sky_Cover
     (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Sky_Cover_Modulate
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color);

   function Get_Sky_Cover_Modulate (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Ground_Bottom_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color);

   function Get_Ground_Bottom_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Ground_Horizon_Color
     (Self        : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial;
      Color_Value : Godot.Color);

   function Get_Ground_Horizon_Color (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Godot.Color;

   procedure Set_Ground_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float);

   function Get_Ground_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Ground_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Energy : Float);

   function Get_Ground_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Sun_Angle_Max (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Degrees : Float);

   function Get_Sun_Angle_Max (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Sun_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Curve : Float);

   function Get_Sun_Curve (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   procedure Set_Use_Debanding (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Use_Debanding : Boolean);

   function Get_Use_Debanding (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Boolean;

   procedure Set_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial; Multiplier : Float);

   function Get_Energy_Multiplier (Self : Godot.ProceduralSkyMaterial.ProceduralSkyMaterial) return Float;

   --  Make Extended, an Ada type derived from ProceduralSkyMaterial, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ProceduralSkyMaterial.ProceduralSkyMaterial with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Shader_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Shader_Mode :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := null;
      Can_Do_Next_Pass :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Can_Use_Render_Priority :
        access function
          (Self : in out Extended)
          return Boolean := null;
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

end Godot.ProceduralSkyMaterial;
