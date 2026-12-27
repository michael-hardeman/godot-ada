--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.RenderingDevice;

package Godot.RDPipelineColorBlendStateAttachment is

   --  Pipeline color blend state attachment (used by RenderingDevice).
   --
   --  Controls how blending between source and destination fragments is performed when using RenderingDevice.
   --  For reference, this is how common user-facing blend modes are implemented in Godot's 2D renderer:
   --  Mix:
   --
   --    var attachment = RDPipelineColorBlendStateAttachment.new()
   --    attachment.enable_blend = true
   --    attachment.color_blend_op = RenderingDevice.BLEND_OP_ADD
   --    attachment.src_color_blend_factor = RenderingDevice.BLEND_FACTOR_SRC_ALPHA
   --    attachment.dst_color_blend_factor = RenderingDevice.BLEND_FACTOR_ONE_MINUS_SRC_ALPHA
   --    attachment.alpha_blend_op = RenderingDevice.BLEND_OP_ADD
   --    attachment.src_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_ONE
   --    attachment.dst_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_ONE_MINUS_SRC_ALPHA
   --
   --  Add:
   --
   --    var attachment = RDPipelineColorBlendStateAttachment.new()
   --    attachment.enable_blend = true
   --    attachment.alpha_blend_op = RenderingDevice.BLEND_OP_ADD
   --    attachment.color_blend_op = RenderingDevice.BLEND_OP_ADD
   --    attachment.src_color_blend_factor = RenderingDevice.BLEND_FACTOR_SRC_ALPHA
   --    attachment.dst_color_blend_factor = RenderingDevice.BLEND_FACTOR_ONE
   --    attachment.src_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_SRC_ALPHA
   --    attachment.dst_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_ONE
   --
   --  Subtract:
   --
   --    var attachment = RDPipelineColorBlendStateAttachment.new()
   --    attachment.enable_blend = true
   --    attachment.alpha_blend_op = RenderingDevice.BLEND_OP_REVERSE_SUBTRACT
   --    attachment.color_blend_op = RenderingDevice.BLEND_OP_REVERSE_SUBTRACT
   --    attachment.src_color_blend_factor = RenderingDevice.BLEND_FACTOR_SRC_ALPHA
   --    attachment.dst_color_blend_factor = RenderingDevice.BLEND_FACTOR_ONE
   --    attachment.src_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_SRC_ALPHA
   --    attachment.dst_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_ONE
   --
   --  Multiply:
   --
   --    var attachment = RDPipelineColorBlendStateAttachment.new()
   --    attachment.enable_blend = true
   --    attachment.alpha_blend_op = RenderingDevice.BLEND_OP_ADD
   --    attachment.color_blend_op = RenderingDevice.BLEND_OP_ADD
   --    attachment.src_color_blend_factor = RenderingDevice.BLEND_FACTOR_DST_COLOR
   --    attachment.dst_color_blend_factor = RenderingDevice.BLEND_FACTOR_ZERO
   --    attachment.src_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_DST_ALPHA
   --    attachment.dst_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_ZERO
   --
   --  Pre-multiplied alpha:
   --
   --    var attachment = RDPipelineColorBlendStateAttachment.new()
   --    attachment.enable_blend = true
   --    attachment.alpha_blend_op = RenderingDevice.BLEND_OP_ADD
   --    attachment.color_blend_op = RenderingDevice.BLEND_OP_ADD
   --    attachment.src_color_blend_factor = RenderingDevice.BLEND_FACTOR_ONE
   --    attachment.dst_color_blend_factor = RenderingDevice.BLEND_FACTOR_ONE_MINUS_SRC_ALPHA
   --    attachment.src_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_ONE
   --    attachment.dst_alpha_blend_factor = RenderingDevice.BLEND_FACTOR_ONE_MINUS_SRC_ALPHA
   type RDPipelineColorBlendStateAttachment is new Godot.RefCounted.RefCounted with null record;

   --  A new RDPipelineColorBlendStateAttachment, like RDPipelineColorBlendStateAttachment.new () in GDScript.
   function Create return RDPipelineColorBlendStateAttachment'Class;

   --  Convenience method to perform standard mix blending with straight (non-premultiplied) alpha. This sets
   --  enable_blend to true, src_color_blend_factor to RenderingDevice.BLEND_FACTOR_SRC_ALPHA,
   --  dst_color_blend_factor to RenderingDevice.BLEND_FACTOR_ONE_MINUS_SRC_ALPHA, src_alpha_blend_factor to
   --  RenderingDevice.BLEND_FACTOR_SRC_ALPHA and dst_alpha_blend_factor to
   --  RenderingDevice.BLEND_FACTOR_ONE_MINUS_SRC_ALPHA.
   procedure Set_As_Mix (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment);

   --  If true, performs blending between the source and destination according to the factors defined in
   --  src_color_blend_factor, dst_color_blend_factor, src_alpha_blend_factor and dst_alpha_blend_factor. The
   --  blend modes color_blend_op and alpha_blend_op are also taken into account, with write_r, write_g, write_b
   --  and write_a controlling the output.
   procedure Set_Enable_Blend
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   --  If true, performs blending between the source and destination according to the factors defined in
   --  src_color_blend_factor, dst_color_blend_factor, src_alpha_blend_factor and dst_alpha_blend_factor. The
   --  blend modes color_blend_op and alpha_blend_op are also taken into account, with write_r, write_g, write_b
   --  and write_a controlling the output.
   function Get_Enable_Blend
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   --  Controls how the blend factor for the color channels is determined based on the source's fragments.
   procedure Set_Src_Color_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor);

   --  Controls how the blend factor for the color channels is determined based on the source's fragments.
   function Get_Src_Color_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor;

   --  Controls how the blend factor for the color channels is determined based on the destination's fragments.
   procedure Set_Dst_Color_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor);

   --  Controls how the blend factor for the color channels is determined based on the destination's fragments.
   function Get_Dst_Color_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor;

   --  The blend mode to use for the red/green/blue color channels.
   procedure Set_Color_Blend_Op
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendOperation);

   --  The blend mode to use for the red/green/blue color channels.
   function Get_Color_Blend_Op
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendOperation;

   --  Controls how the blend factor for the alpha channel is determined based on the source's fragments.
   procedure Set_Src_Alpha_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor);

   --  Controls how the blend factor for the alpha channel is determined based on the source's fragments.
   function Get_Src_Alpha_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor;

   --  Controls how the blend factor for the alpha channel is determined based on the destination's fragments.
   procedure Set_Dst_Alpha_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor);

   --  Controls how the blend factor for the alpha channel is determined based on the destination's fragments.
   function Get_Dst_Alpha_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor;

   --  The blend mode to use for the alpha channel.
   procedure Set_Alpha_Blend_Op
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendOperation);

   --  The blend mode to use for the alpha channel.
   function Get_Alpha_Blend_Op
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendOperation;

   --  If true, writes the new red color channel to the final result.
   procedure Set_Write_R
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   --  If true, writes the new red color channel to the final result.
   function Get_Write_R
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   --  If true, writes the new green color channel to the final result.
   procedure Set_Write_G
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   --  If true, writes the new green color channel to the final result.
   function Get_Write_G
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   --  If true, writes the new blue color channel to the final result.
   procedure Set_Write_B
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   --  If true, writes the new blue color channel to the final result.
   function Get_Write_B
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   --  If true, writes the new alpha channel to the final result.
   procedure Set_Write_A
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   --  If true, writes the new alpha channel to the final result.
   function Get_Write_A
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   --  Make Extended, an Ada type derived from RDPipelineColorBlendStateAttachment, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment with private;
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
        (Extended, Name, "RDPipelineColorBlendStateAttachment", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
          Icon, Image,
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

end Godot.RDPipelineColorBlendStateAttachment;
