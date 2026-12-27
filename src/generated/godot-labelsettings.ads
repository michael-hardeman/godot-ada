--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Font;

package Godot.LabelSettings is

   --  Provides common settings to customize the text in a Label.
   --
   --  LabelSettings is a resource that provides common settings to customize the text in a Label. It will take
   --  priority over the properties defined in Control.theme. The resource can be shared between multiple labels
   --  and changed on the fly, making it a convenient and flexible way to set up text style.
   type LabelSettings is new Godot.Resource.Resource with null record;

   --  A new LabelSettings, like LabelSettings.new () in GDScript.
   function Create return LabelSettings'Class;

   --  Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be
   --  negative.
   procedure Set_Line_Spacing (Self : Godot.LabelSettings.LabelSettings; Spacing : Float);

   --  Additional vertical spacing between lines (in pixels), spacing is added to line descent. This value can be
   --  negative.
   function Get_Line_Spacing (Self : Godot.LabelSettings.LabelSettings) return Float;

   --  Vertical space between paragraphs. Added on top of line_spacing.
   procedure Set_Paragraph_Spacing (Self : Godot.LabelSettings.LabelSettings; Spacing : Float);

   --  Vertical space between paragraphs. Added on top of line_spacing.
   function Get_Paragraph_Spacing (Self : Godot.LabelSettings.LabelSettings) return Float;

   --  Font used for the text.
   procedure Set_Font (Self : Godot.LabelSettings.LabelSettings; Font_Value : Godot.Font.Font'Class);

   --  Font used for the text.
   function Get_Font (Self : Godot.LabelSettings.LabelSettings) return Godot.Font.Font'Class;

   --  Size of the text.
   procedure Set_Font_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   --  Size of the text.
   function Get_Font_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   --  Color of the text.
   procedure Set_Font_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   --  Color of the text.
   function Get_Font_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   --  Text outline size.
   procedure Set_Outline_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   --  Text outline size.
   function Get_Outline_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   --  The color of the outline.
   procedure Set_Outline_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   --  The color of the outline.
   function Get_Outline_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   --  Size of the shadow effect.
   procedure Set_Shadow_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   --  Size of the shadow effect.
   function Get_Shadow_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   --  Color of the shadow effect. If alpha is 0, no shadow will be drawn.
   procedure Set_Shadow_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   --  Color of the shadow effect. If alpha is 0, no shadow will be drawn.
   function Get_Shadow_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   --  Offset of the shadow effect, in pixels.
   procedure Set_Shadow_Offset (Self : Godot.LabelSettings.LabelSettings; Offset : Godot.Vector2);

   --  Offset of the shadow effect, in pixels.
   function Get_Shadow_Offset (Self : Godot.LabelSettings.LabelSettings) return Godot.Vector2;

   --  The number of stacked outlines.
   function Get_Stacked_Outline_Count (Self : Godot.LabelSettings.LabelSettings) return Integer;

   --  The number of stacked outlines.
   procedure Set_Stacked_Outline_Count (Self : Godot.LabelSettings.LabelSettings; Count : Integer);

   --  Adds a new stacked outline to the label at the given Index. If Index is -1, the new stacked outline will
   --  be added at the end of the list.
   procedure Add_Stacked_Outline (Self : Godot.LabelSettings.LabelSettings; Index : Integer := -1);

   --  Moves the stacked outline at index From_Index to the given position To_Position in the array.
   procedure Move_Stacked_Outline
     (Self        : Godot.LabelSettings.LabelSettings;
      From_Index  : Integer;
      To_Position : Integer);

   --  Removes the stacked outline at index Index.
   procedure Remove_Stacked_Outline (Self : Godot.LabelSettings.LabelSettings; Index : Integer);

   --  Sets the size of the stacked outline identified by the given Index to Size.
   procedure Set_Stacked_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer;
      Size  : Integer);

   --  Returns the size of the stacked outline at Index.
   function Get_Stacked_Outline_Size (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Integer;

   --  Sets the color of the stacked outline identified by the given Index to Color.
   procedure Set_Stacked_Outline_Color
     (Self        : Godot.LabelSettings.LabelSettings;
      Index       : Integer;
      Color_Value : Godot.Color);

   --  Returns the color of the stacked outline at Index.
   function Get_Stacked_Outline_Color (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Godot.Color;

   --  The number of stacked shadows.
   function Get_Stacked_Shadow_Count (Self : Godot.LabelSettings.LabelSettings) return Integer;

   --  The number of stacked shadows.
   procedure Set_Stacked_Shadow_Count (Self : Godot.LabelSettings.LabelSettings; Count : Integer);

   --  Adds a new stacked shadow to the label at the given Index. If Index is -1, the new stacked shadow will be
   --  added at the end of the list.
   procedure Add_Stacked_Shadow (Self : Godot.LabelSettings.LabelSettings; Index : Integer := -1);

   --  Moves the stacked shadow at index From_Index to the given position To_Position in the array.
   procedure Move_Stacked_Shadow
     (Self        : Godot.LabelSettings.LabelSettings;
      From_Index  : Integer;
      To_Position : Integer);

   --  Removes the stacked shadow at index Index.
   procedure Remove_Stacked_Shadow (Self : Godot.LabelSettings.LabelSettings; Index : Integer);

   --  Sets the offset of the stacked shadow identified by the given Index to Offset.
   procedure Set_Stacked_Shadow_Offset
     (Self   : Godot.LabelSettings.LabelSettings;
      Index  : Integer;
      Offset : Godot.Vector2);

   --  Returns the offset of the stacked shadow at Index.
   function Get_Stacked_Shadow_Offset
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer) return Godot.Vector2;

   --  Sets the color of the stacked shadow identified by the given Index to Color.
   procedure Set_Stacked_Shadow_Color
     (Self        : Godot.LabelSettings.LabelSettings;
      Index       : Integer;
      Color_Value : Godot.Color);

   --  Returns the color of the stacked shadow at Index.
   function Get_Stacked_Shadow_Color (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Godot.Color;

   --  Sets the outline size of the stacked shadow identified by the given Index to Size.
   procedure Set_Stacked_Shadow_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer;
      Size  : Integer);

   --  Returns the outline size of the stacked shadow at Index.
   function Get_Stacked_Shadow_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer) return Integer;

   --  Make Extended, an Ada type derived from LabelSettings, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LabelSettings.LabelSettings with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "LabelSettings", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.LabelSettings;
