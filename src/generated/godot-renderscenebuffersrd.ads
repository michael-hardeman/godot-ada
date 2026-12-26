--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RenderSceneBuffers;
with Godot.Signals;
with Interfaces;
limited with Godot.RDTextureFormat;
limited with Godot.RDTextureView;
limited with Godot.RenderingDevice;
limited with Godot.RenderingServer;

package Godot.RenderSceneBuffersRD is

   type RenderSceneBuffersRD is new Godot.RenderSceneBuffers.RenderSceneBuffers with null record;

   --  A new RenderSceneBuffersRD, like RenderSceneBuffersRD.new () in GDScript.
   function Create return RenderSceneBuffersRD'Class;

   function Has_Texture
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Boolean;

   function Create_Texture
     (Self            : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context         : Godot.StringName;
      Name            : Godot.StringName;
      Data_Format     : Godot.RenderingDevice.DataFormat;
      Usage_Bits      : Interfaces.Unsigned_32;
      Texture_Samples : Godot.RenderingDevice.TextureSamples;
      Size            : Godot.Vector2i;
      Layers          : Interfaces.Unsigned_32;
      Mipmaps         : Interfaces.Unsigned_32;
      Unique          : Boolean;
      Discardable     : Boolean) return Godot.RID;

   function Create_Texture_From_Format
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Format  : Godot.RDTextureFormat.RDTextureFormat'Class;
      View    : Godot.RDTextureView.RDTextureView'Class;
      Unique  : Boolean) return Godot.RID;

   function Create_Texture_View
     (Self      : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context   : Godot.StringName;
      Name      : Godot.StringName;
      View_Name : Godot.StringName;
      View      : Godot.RDTextureView.RDTextureView'Class) return Godot.RID;

   function Get_Texture
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Godot.RID;

   function Get_Texture_Format
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Godot.RDTextureFormat.RDTextureFormat'Class;

   function Get_Texture_Slice
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Layer   : Interfaces.Unsigned_32;
      Mipmap  : Interfaces.Unsigned_32;
      Layers  : Interfaces.Unsigned_32;
      Mipmaps : Interfaces.Unsigned_32) return Godot.RID;

   function Get_Texture_Slice_View
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Layer   : Interfaces.Unsigned_32;
      Mipmap  : Interfaces.Unsigned_32;
      Layers  : Interfaces.Unsigned_32;
      Mipmaps : Interfaces.Unsigned_32;
      View    : Godot.RDTextureView.RDTextureView'Class) return Godot.RID;

   function Get_Texture_Slice_Size
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Mipmap  : Interfaces.Unsigned_32) return Godot.Vector2i;

   procedure Clear_Context (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD; Context : Godot.StringName);

   function Get_Color_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID;

   function Get_Color_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID;

   function Get_Depth_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID;

   function Get_Depth_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID;

   function Get_Velocity_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID;

   function Get_Velocity_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID;

   function Get_Render_Target (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RID;

   function Get_View_Count (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Interfaces.Unsigned_32;

   function Get_Internal_Size (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.Vector2i;

   function Get_Target_Size (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.Vector2i;

   function Get_Scaling_3d_Mode
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportScaling3DMode;

   function Get_Fsr_Sharpness (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Float;

   function Get_Msaa_3d
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportMSAA;

   function Get_Texture_Samples
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingDevice.TextureSamples;

   function Get_Screen_Space_Aa
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportScreenSpaceAA;

   function Get_Use_Taa (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Boolean;

   function Get_Use_Debanding (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Boolean;

   --  Make Extended, an Ada type derived from RenderSceneBuffersRD, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderSceneBuffersRD.RenderSceneBuffersRD with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "RenderSceneBuffersRD", Runs_In_Editor, Notification);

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

end Godot.RenderSceneBuffersRD;
