--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;

package Godot.TextureStreaming is

   --  Manages dynamic texture mipmap streaming to optimize VRAM usage.
   --
   --  The TextureStreaming singleton manages dynamic loading and unloading of texture mipmap levels based on
   --  what is visible in the current frame. This allows projects with many large textures to significantly
   --  reduce VRAM usage while maintaining visual quality for visible textures.
   --  Texture streaming works by analyzing shader feedback to determine which textures are actively being used
   --  and at what resolution they're being displayed. Textures that are far from the camera or not currently
   --  visible have their higher-resolution mipmap levels unloaded, while textures being displayed up close are
   --  loaded at higher resolutions.
   --  The system includes a memory budget feature that automatically manages texture resolutions to stay within
   --  a specified VRAM limit. When the budget is exceeded, the system prioritizes textures based on how recently
   --  they were used and how much screen space they occupy.
   --  Note: Texture streaming must be enabled in the Project Settings
   --  (ProjectSettings.rendering/textures/streaming/enabled) and textures must be imported with streaming
   --  support to use this feature.
   type TextureStreaming is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return TextureStreaming;

   --  A new TextureStreaming, like TextureStreaming.new () in GDScript.
   function Create return TextureStreaming'Class;

   --  Overrides the minimum LOD (mipmap level) that textures start at when loaded. Higher values result in lower
   --  initial resolution. Valid values are 0 (full resolution) to 13 (lowest resolution). Values outside that
   --  range clear the override and use the default from ProjectSettings.rendering/textures/streaming/min_lod;
   --  when no override is active this property returns -1.
   function Get_Min_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming) return Integer;

   --  Overrides the minimum LOD (mipmap level) that textures start at when loaded. Higher values result in lower
   --  initial resolution. Valid values are 0 (full resolution) to 13 (lowest resolution). Values outside that
   --  range clear the override and use the default from ProjectSettings.rendering/textures/streaming/min_lod;
   --  when no override is active this property returns -1.
   procedure Set_Min_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming; Min_Lod : Integer);

   --  Overrides the maximum LOD (mipmap level) that can be loaded for streamed textures at runtime. Lower values
   --  allow higher resolution textures. Valid values are 0 (full resolution) to 13 (lowest resolution). Values
   --  outside that range clear the override and use the default from
   --  ProjectSettings.rendering/textures/streaming/max_lod; when no override is active this property returns -1.
   function Get_Max_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming) return Integer;

   --  Overrides the maximum LOD (mipmap level) that can be loaded for streamed textures at runtime. Lower values
   --  allow higher resolution textures. Valid values are 0 (full resolution) to 13 (lowest resolution). Values
   --  outside that range clear the override and use the default from
   --  ProjectSettings.rendering/textures/streaming/max_lod; when no override is active this property returns -1.
   procedure Set_Max_Lod_Override (Self : Godot.TextureStreaming.TextureStreaming; Max_Lod : Integer);

   --  Overrides the memory budget for streamed textures at runtime (in megabytes). When the budget is exceeded,
   --  the system reduces texture resolution to stay within the limit. A value of UINT32_MAX (4294967295, the
   --  maximum unsigned 32-bit integer) disables the override and uses the default from
   --  ProjectSettings.rendering/textures/streaming/memory_budget_mb.
   function Get_Memory_Budget_Mb_Override
     (Self : Godot.TextureStreaming.TextureStreaming) return Interfaces.Unsigned_32;

   --  Overrides the memory budget for streamed textures at runtime (in megabytes). When the budget is exceeded,
   --  the system reduces texture resolution to stay within the limit. A value of UINT32_MAX (4294967295, the
   --  maximum unsigned 32-bit integer) disables the override and uses the default from
   --  ProjectSettings.rendering/textures/streaming/memory_budget_mb.
   procedure Set_Memory_Budget_Mb_Override
     (Self : Godot.TextureStreaming.TextureStreaming;
      Mb   : Interfaces.Unsigned_32);

   --  Returns the current VRAM usage of streamed textures in bytes. This represents the total memory consumed by
   --  all streamed textures at their currently loaded mipmap levels.
   function Get_Memory_Budget_Bytes_Used
     (Self : Godot.TextureStreaming.TextureStreaming) return Interfaces.Unsigned_64;

   --  Forces all currently queued texture streaming operations to complete immediately, bypassing the normal
   --  gradual transition and I/O throttling. This immediately loads or unloads mipmap levels to reach the target
   --  resolution for all managed textures, then emits the flush_completed signal. Useful during loading screens
   --  or when teleporting the player to ensure all textures are at their optimal resolution without a visible
   --  transition.
   procedure Flush_Texture_Streaming (Self : Godot.TextureStreaming.TextureStreaming);

   --  The methods above, called on the Singleton.
   function Get_Min_Lod_Override return Integer;
   procedure Set_Min_Lod_Override (Min_Lod : Integer);
   function Get_Max_Lod_Override return Integer;
   procedure Set_Max_Lod_Override (Max_Lod : Integer);
   function Get_Memory_Budget_Mb_Override return Interfaces.Unsigned_32;
   procedure Set_Memory_Budget_Mb_Override (Mb : Interfaces.Unsigned_32);
   function Get_Memory_Budget_Bytes_Used return Interfaces.Unsigned_64;
   procedure Flush_Texture_Streaming;

   --  Make Extended, an Ada type derived from TextureStreaming, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextureStreaming.TextureStreaming with private;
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
        (Extended, Name, "TextureStreaming", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextureStreaming;
