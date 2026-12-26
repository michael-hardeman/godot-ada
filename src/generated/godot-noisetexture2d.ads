--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.Texture2D;
limited with Godot.Gradient;
limited with Godot.Image;
limited with Godot.Noise;

package Godot.NoiseTexture2D is

   type NoiseTexture2D is new Godot.Texture2D.Texture2D with null record;

   --  A new NoiseTexture2D, like NoiseTexture2D.new () in GDScript.
   function Create return NoiseTexture2D'Class;

   procedure Set_Width (Self : Godot.NoiseTexture2D.NoiseTexture2D; Width : Integer);

   procedure Set_Height (Self : Godot.NoiseTexture2D.NoiseTexture2D; Height : Integer);

   procedure Set_Generate_Mipmaps (Self : Godot.NoiseTexture2D.NoiseTexture2D; Invert : Boolean);

   function Is_Generating_Mipmaps (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_Noise (Self : Godot.NoiseTexture2D.NoiseTexture2D; Noise_Value : Godot.Noise.Noise'Class);

   function Get_Noise (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Godot.Noise.Noise'Class;

   procedure Set_Color_Ramp
     (Self           : Godot.NoiseTexture2D.NoiseTexture2D;
      Gradient_Value : Godot.Gradient.Gradient'Class);

   function Get_Color_Ramp (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Godot.Gradient.Gradient'Class;

   procedure Set_Seamless (Self : Godot.NoiseTexture2D.NoiseTexture2D; Seamless : Boolean);

   function Get_Seamless (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_Invert (Self : Godot.NoiseTexture2D.NoiseTexture2D; Invert : Boolean);

   function Get_Invert (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_In_3d_Space (Self : Godot.NoiseTexture2D.NoiseTexture2D; Enable : Boolean);

   function Is_In_3d_Space (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_As_Normal_Map (Self : Godot.NoiseTexture2D.NoiseTexture2D; As_Normal_Map : Boolean);

   function Is_Normal_Map (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_Normalize (Self : Godot.NoiseTexture2D.NoiseTexture2D; Normalize : Boolean);

   function Is_Normalized (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean;

   procedure Set_Seamless_Blend_Skirt (Self : Godot.NoiseTexture2D.NoiseTexture2D; Seamless_Blend_Skirt : Float);

   function Get_Seamless_Blend_Skirt (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Float;

   procedure Set_Bump_Strength (Self : Godot.NoiseTexture2D.NoiseTexture2D; Bump_Strength : Float);

   function Get_Bump_Strength (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Float;

   --  Make Extended, an Ada type derived from NoiseTexture2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NoiseTexture2D.NoiseTexture2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Image :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class := null;
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      Get_Mipmap_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      Is_Pixel_Opaque :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean := null;
      Has_Alpha :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect_Region :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "NoiseTexture2D", Runs_In_Editor, Notification);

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

end Godot.NoiseTexture2D;
