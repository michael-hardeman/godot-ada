--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.RenderingDevice;

package Godot.RDPipelineMultisampleState is

   --  Pipeline multisample state (used by RenderingDevice).
   --
   --  RDPipelineMultisampleState is used to control how multisample or supersample antialiasing is being
   --  performed when rendering using RenderingDevice.
   type RDPipelineMultisampleState is new Godot.RefCounted.RefCounted with null record;

   --  A new RDPipelineMultisampleState, like RDPipelineMultisampleState.new () in GDScript.
   function Create return RDPipelineMultisampleState'Class;

   --  The number of MSAA samples (or SSAA samples if enable_sample_shading is true) to perform. Higher values
   --  result in better antialiasing, at the cost of performance.
   procedure Set_Sample_Count
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Godot.RenderingDevice.TextureSamples);

   --  The number of MSAA samples (or SSAA samples if enable_sample_shading is true) to perform. Higher values
   --  result in better antialiasing, at the cost of performance.
   function Get_Sample_Count
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Godot.RenderingDevice.TextureSamples;

   --  If true, enables per-sample shading which replaces MSAA by SSAA. This provides higher quality antialiasing
   --  that works with transparent (alpha scissor) edges. This has a very high performance cost. See also
   --  min_sample_shading. See the per-sample shading Vulkan documentation
   --  (https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#primsrast-sampleshading) for
   --  more details.
   procedure Set_Enable_Sample_Shading
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean);

   --  If true, enables per-sample shading which replaces MSAA by SSAA. This provides higher quality antialiasing
   --  that works with transparent (alpha scissor) edges. This has a very high performance cost. See also
   --  min_sample_shading. See the per-sample shading Vulkan documentation
   --  (https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#primsrast-sampleshading) for
   --  more details.
   function Get_Enable_Sample_Shading
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean;

   --  The multiplier of sample_count that determines how many samples are performed for each fragment. Must be
   --  between 0.0 and 1.0 (inclusive). Only effective if enable_sample_shading is true. If min_sample_shading is
   --  1.0, fragment invocation must only read from the coverage index sample. Tile image access must not be used
   --  if enable_sample_shading is not 1.0.
   procedure Set_Min_Sample_Shading
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Float);

   --  The multiplier of sample_count that determines how many samples are performed for each fragment. Must be
   --  between 0.0 and 1.0 (inclusive). Only effective if enable_sample_shading is true. If min_sample_shading is
   --  1.0, fragment invocation must only read from the coverage index sample. Tile image access must not be used
   --  if enable_sample_shading is not 1.0.
   function Get_Min_Sample_Shading (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Float;

   --  If true, alpha to coverage is enabled. This generates a temporary coverage value based on the alpha
   --  component of the fragment's first color output. This allows alpha transparency to make use of multisample
   --  antialiasing.
   procedure Set_Enable_Alpha_To_Coverage
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean);

   --  If true, alpha to coverage is enabled. This generates a temporary coverage value based on the alpha
   --  component of the fragment's first color output. This allows alpha transparency to make use of multisample
   --  antialiasing.
   function Get_Enable_Alpha_To_Coverage
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean;

   --  If true, alpha is forced to either 0.0 or 1.0. This allows hardening the edges of antialiased alpha
   --  transparencies. Only relevant if enable_alpha_to_coverage is true.
   procedure Set_Enable_Alpha_To_One
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean);

   --  If true, alpha is forced to either 0.0 or 1.0. This allows hardening the edges of antialiased alpha
   --  transparencies. Only relevant if enable_alpha_to_coverage is true.
   function Get_Enable_Alpha_To_One
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean;

   --  The sample mask array. See the sample mask Vulkan documentation
   --  (https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#fragops-samplemask) for more
   --  details.
   --  Godot types: Masks is Array[int].
   procedure Set_Sample_Masks
     (Self  : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      Masks : Godot.GArray);

   --  The sample mask array. See the sample mask Vulkan documentation
   --  (https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#fragops-samplemask) for more
   --  details.
   --  Godot types: the result is Array[int].
   function Get_Sample_Masks (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Godot.GArray;

   --  Make Extended, an Ada type derived from RDPipelineMultisampleState, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDPipelineMultisampleState.RDPipelineMultisampleState with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "RDPipelineMultisampleState", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.RDPipelineMultisampleState;
