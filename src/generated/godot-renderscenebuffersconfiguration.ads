--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.RenderingServer;

package Godot.RenderSceneBuffersConfiguration is

   type RenderSceneBuffersConfiguration is new Godot.RefCounted.RefCounted with null record;

   --  A new RenderSceneBuffersConfiguration, like RenderSceneBuffersConfiguration.new () in GDScript.
   function Create return RenderSceneBuffersConfiguration'Class;

   function Get_Render_Target
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.RID;

   procedure Set_Render_Target
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Render_Target : Godot.RID);

   function Get_Internal_Size
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.Vector2i;

   procedure Set_Internal_Size
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Internal_Size : Godot.Vector2i);

   function Get_Target_Size
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.Vector2i;

   procedure Set_Target_Size
     (Self        : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Target_Size : Godot.Vector2i);

   function Get_View_Count
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Interfaces.Unsigned_32;

   procedure Set_View_Count
     (Self       : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      View_Count : Interfaces.Unsigned_32);

   function Get_Scaling_3d_Mode
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportScaling3DMode;

   procedure Set_Scaling_3d_Mode
     (Self            : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Scaling_3d_Mode : Godot.RenderingServer.ViewportScaling3DMode);

   function Get_Msaa_3d
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportMSAA;

   procedure Set_Msaa_3d
     (Self    : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Msaa_3d : Godot.RenderingServer.ViewportMSAA);

   function Get_Screen_Space_Aa
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportScreenSpaceAA;

   procedure Set_Screen_Space_Aa
     (Self            : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Screen_Space_Aa : Godot.RenderingServer.ViewportScreenSpaceAA);

   function Get_Fsr_Sharpness
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Float;

   procedure Set_Fsr_Sharpness
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Fsr_Sharpness : Float);

   function Get_Texture_Mipmap_Bias
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Float;

   procedure Set_Texture_Mipmap_Bias
     (Self                : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Texture_Mipmap_Bias : Float);

   function Get_Anisotropic_Filtering_Level
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportAnisotropicFiltering;

   procedure Set_Anisotropic_Filtering_Level
     (Self                        : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Anisotropic_Filtering_Level : Godot.RenderingServer.ViewportAnisotropicFiltering);

   --  Make Extended, an Ada type derived from RenderSceneBuffersConfiguration, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "RenderSceneBuffersConfiguration", Runs_In_Editor,
        Notification);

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

end Godot.RenderSceneBuffersConfiguration;
