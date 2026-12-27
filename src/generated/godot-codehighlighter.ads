--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SyntaxHighlighter;

package Godot.CodeHighlighter is

   --  A syntax highlighter intended for code.
   --
   --  By adjusting various properties of this resource, you can change the colors of strings, comments, numbers,
   --  and other text patterns inside a TextEdit control.
   type CodeHighlighter is new Godot.SyntaxHighlighter.SyntaxHighlighter with null record;

   --  A new CodeHighlighter, like CodeHighlighter.new () in GDScript.
   function Create return CodeHighlighter'Class;

   --  Sets the color for a keyword.
   --  The keyword cannot contain any symbols except '_'.
   procedure Add_Keyword_Color
     (Self        : Godot.CodeHighlighter.CodeHighlighter;
      Keyword     : Godot.GString;
      Color_Value : Godot.Color);

   --  Removes the keyword.
   procedure Remove_Keyword_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Keyword : Godot.GString);

   --  Returns true if the keyword exists, else false.
   function Has_Keyword_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Keyword : Godot.GString) return Boolean;

   --  Returns the color for a keyword.
   function Get_Keyword_Color
     (Self    : Godot.CodeHighlighter.CodeHighlighter;
      Keyword : Godot.GString) return Godot.Color;

   --  Sets the keyword colors. All existing keywords will be removed. The Dictionary key is the keyword. The
   --  value is the keyword color.
   procedure Set_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter; Keywords : Godot.Dictionary);

   --  Removes all keywords.
   procedure Clear_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter);

   --  Sets the keyword colors. All existing keywords will be removed. The Dictionary key is the keyword. The
   --  value is the keyword color.
   function Get_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary;

   --  Sets the color for a member keyword.
   --  The member keyword cannot contain any symbols except '_'.
   --  It will not be highlighted if preceded by a '.'.
   procedure Add_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString;
      Color_Value    : Godot.Color);

   --  Removes the member keyword.
   procedure Remove_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString);

   --  Returns true if the member keyword exists, else false.
   function Has_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) return Boolean;

   --  Returns the color for a member keyword.
   function Get_Member_Keyword_Color
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.GString) return Godot.Color;

   --  Sets the member keyword colors. All existing member keyword will be removed. The Dictionary key is the
   --  member keyword. The value is the member keyword color.
   procedure Set_Member_Keyword_Colors
     (Self           : Godot.CodeHighlighter.CodeHighlighter;
      Member_Keyword : Godot.Dictionary);

   --  Removes all member keywords.
   procedure Clear_Member_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter);

   --  Sets the member keyword colors. All existing member keyword will be removed. The Dictionary key is the
   --  member keyword. The value is the member keyword color.
   function Get_Member_Keyword_Colors (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary;

   --  Adds a color region (such as for comments or strings) from Start_Key to End_Key. Both keys should be
   --  symbols, and Start_Key must not be shared with other delimiters.
   --  If Line_Only is true or End_Key is an empty String, the region does not carry over to the next line.
   procedure Add_Color_Region
     (Self        : Godot.CodeHighlighter.CodeHighlighter;
      Start_Key   : Godot.GString;
      End_Key     : Godot.GString;
      Color_Value : Godot.Color;
      Line_Only   : Boolean := False);

   --  Removes the color region that uses that start key.
   procedure Remove_Color_Region (Self : Godot.CodeHighlighter.CodeHighlighter; Start_Key : Godot.GString);

   --  Returns true if the start key exists, else false.
   function Has_Color_Region (Self : Godot.CodeHighlighter.CodeHighlighter; Start_Key : Godot.GString) return Boolean;

   --  Sets the color regions. All existing regions will be removed. The Dictionary key is the region start and
   --  end key, separated by a space. The value is the region color.
   procedure Set_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Regions : Godot.Dictionary);

   --  Removes all color regions.
   procedure Clear_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter);

   --  Sets the color regions. All existing regions will be removed. The Dictionary key is the region start and
   --  end key, separated by a space. The value is the region color.
   function Get_Color_Regions (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Dictionary;

   --  Sets color for functions. A function is a non-keyword string followed by a '('.
   procedure Set_Function_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color);

   --  Sets color for functions. A function is a non-keyword string followed by a '('.
   function Get_Function_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color;

   --  Sets the color for numbers.
   procedure Set_Number_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color);

   --  Sets the color for numbers.
   function Get_Number_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color;

   --  Sets the color for symbols.
   procedure Set_Symbol_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color);

   --  Sets the color for symbols.
   function Get_Symbol_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color;

   --  Sets color for member variables. A member variable is non-keyword, non-function string proceeded with a
   --  '.'.
   procedure Set_Member_Variable_Color (Self : Godot.CodeHighlighter.CodeHighlighter; Color_Value : Godot.Color);

   --  Sets color for member variables. A member variable is non-keyword, non-function string proceeded with a
   --  '.'.
   function Get_Member_Variable_Color (Self : Godot.CodeHighlighter.CodeHighlighter) return Godot.Color;

   --  Make Extended, an Ada type derived from CodeHighlighter, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CodeHighlighter.CodeHighlighter with private;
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
      --  Virtual method which can be overridden to return syntax highlighting data. (Godot's
      --  _get_line_syntax_highlighting; in full: Godot.SyntaxHighlighter.Extension)
      Get_Line_Syntax_Highlighting :
        access function
          (Self : in out Extended;
           Line : Integer)
          return Godot.Dictionary := null;
      --  Virtual method which can be overridden to clear any local caches. (Godot's
      --  _clear_highlighting_cache; in full: Godot.SyntaxHighlighter.Extension)
      Clear_Highlighting_Cache :
        access procedure
          (Self : in out Extended) := null;
      --  Virtual method which can be overridden to update any local caches. (Godot's _update_cache; in full:
      --  Godot.SyntaxHighlighter.Extension)
      Update_Cache :
        access procedure
          (Self : in out Extended) := null;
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
        (Extended, Name, "CodeHighlighter", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CodeHighlighter;
