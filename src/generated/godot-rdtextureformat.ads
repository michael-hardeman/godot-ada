--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.RenderingDevice;

package Godot.RDTextureFormat is

   --  Texture format (used by RenderingDevice).
   --
   --  This object is used by RenderingDevice.
   type RDTextureFormat is new Godot.RefCounted.RefCounted with null record;

   --  A new RDTextureFormat, like RDTextureFormat.new () in GDScript.
   function Create return RDTextureFormat'Class;

   --  The texture's pixel data format.
   procedure Set_Format (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Godot.RenderingDevice.DataFormat);

   --  The texture's pixel data format.
   function Get_Format (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.DataFormat;

   --  The texture's width (in pixels).
   procedure Set_Width (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   --  The texture's width (in pixels).
   function Get_Width (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   --  The texture's height (in pixels).
   procedure Set_Height (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   --  The texture's height (in pixels).
   function Get_Height (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   --  The texture's depth (in pixels). This is always 1 for 2D textures.
   procedure Set_Depth (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   --  The texture's depth (in pixels). This is always 1 for 2D textures.
   function Get_Depth (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   --  The number of layers in the texture. Only relevant for 2D texture arrays.
   procedure Set_Array_Layers (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   --  The number of layers in the texture. Only relevant for 2D texture arrays.
   function Get_Array_Layers (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   --  The number of mipmaps available in the texture.
   procedure Set_Mipmaps (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   --  The number of mipmaps available in the texture.
   function Get_Mipmaps (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   --  The texture type.
   procedure Set_Texture_Type
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureType);

   --  The texture type.
   function Get_Texture_Type (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureType;

   --  The number of samples used when sampling the texture.
   procedure Set_Samples
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureSamples);

   --  The number of samples used when sampling the texture.
   function Get_Samples (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureSamples;

   --  The texture's usage bits, which determine what can be done using the texture.
   procedure Set_Usage_Bits
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureUsageBits);

   --  The texture's usage bits, which determine what can be done using the texture.
   function Get_Usage_Bits
     (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureUsageBits;

   --  The texture will be used as the destination of a resolve operation.
   procedure Set_Is_Resolve_Buffer (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Boolean);

   --  The texture will be used as the destination of a resolve operation.
   function Get_Is_Resolve_Buffer (Self : Godot.RDTextureFormat.RDTextureFormat) return Boolean;

   --  If a texture is discardable, its contents do not need to be preserved between frames. This flag is only
   --  relevant when the texture is used as target in a draw list.
   --  This information is used by RenderingDevice to figure out if a texture's contents can be discarded,
   --  eliminating unnecessary writes to memory and boosting performance.
   procedure Set_Is_Discardable (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Boolean);

   --  If a texture is discardable, its contents do not need to be preserved between frames. This flag is only
   --  relevant when the texture is used as target in a draw list.
   --  This information is used by RenderingDevice to figure out if a texture's contents can be discarded,
   --  eliminating unnecessary writes to memory and boosting performance.
   function Get_Is_Discardable (Self : Godot.RDTextureFormat.RDTextureFormat) return Boolean;

   --  Adds Format as a valid format for the corresponding RDTextureView's RDTextureView.format_override
   --  property. If any format is added as shareable, then the main format must also be added.
   procedure Add_Shareable_Format
     (Self   : Godot.RDTextureFormat.RDTextureFormat;
      Format : Godot.RenderingDevice.DataFormat);

   --  Removes Format from the list of valid formats that the corresponding RDTextureView's
   --  RDTextureView.format_override property can be set to.
   procedure Remove_Shareable_Format
     (Self   : Godot.RDTextureFormat.RDTextureFormat;
      Format : Godot.RenderingDevice.DataFormat);

   --  Make Extended, an Ada type derived from RDTextureFormat, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDTextureFormat.RDTextureFormat with private;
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
        (Extended, Name, "RDTextureFormat", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RDTextureFormat;
