--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Interfaces;

package Godot.Object is

   --  Base class for all other classes in the engine.
   --
   --  An advanced Variant type. All classes in the engine inherit from Object. Each class may define new
   --  properties, methods or signals, which are available to all inheriting classes. For example, a Sprite2D
   --  instance is able to call Node.Add_Child because it inherits from Node.
   --  You can create new instances, using Object.new() in GDScript, or new GodotObject in C#.
   --  To delete an Object instance, call Free. This is necessary for most classes inheriting Object, because
   --  they do not manage memory on their own, and will otherwise cause memory leaks when no longer in use. There
   --  are a few classes that perform memory management. For example, RefCounted (and by extension Resource)
   --  deletes itself when no longer referenced, and Node deletes its children when freed.
   --  Objects can have a Script attached to them. Once the Script is instantiated, it effectively acts as an
   --  extension to the base class, allowing it to define and inherit new properties, methods and signals.
   --  Inside a Script, Get_Property_List may be overridden to customize properties in several ways. This allows
   --  them to be available to the editor, display as lists of options, sub-divide into groups, save on disk,
   --  etc. Scripting languages offer easier ways to customize properties, such as with the @GDScript.@export
   --  annotation.
   --  Godot is very dynamic. An object's script, and therefore its properties, methods and signals, can be
   --  changed at run-time. Because of this, there can be occasions where, for example, a property required by a
   --  method may not exist. To prevent run-time errors, see methods such as Set, Get, Call, Has_Method,
   --  Has_Signal, etc. Note that these methods are much slower than direct references.
   --  In GDScript, you can also check if a given property, method, or signal name exists in an object with the
   --  in operator:
   --
   --    var node = Node.new()
   --    print("name" in node)         # Prints true
   --    print("get_parent" in node)   # Prints true
   --    print("tree_entered" in node) # Prints true
   --    print("unknown" in node)      # Prints false
   --
   --  Notifications are int constants commonly sent and received by objects. For example, on every rendered
   --  frame, the SceneTree notifies nodes inside the tree with a Node.NOTIFICATION_PROCESS. The nodes receive it
   --  and may call Node.Process to update. To make use of notifications, see Notification and Notification.
   --  Lastly, every object can also contain metadata (data about data). Set_Meta can be useful to store
   --  information that the object itself does not depend on. To keep your code clean, making excessive use of
   --  metadata is discouraged.
   --  Note: Unlike references to a RefCounted, references to an object stored in a variable can become invalid
   --  without being set to null. To check if an object has been deleted, do not compare it against null.
   --  Instead, use @GlobalScope.Is_Instance_Valid. It's also recommended to inherit from RefCounted for classes
   --  storing data instead of Object.
   --  Note: The script is not exposed like most properties. To set or get an object's Script in code, use
   --  Set_Script and Get_Script, respectively.
   --  Note: In a boolean context, an Object will evaluate to false if it is equal to null or it has been freed.
   --  Otherwise, an Object will always evaluate to true. See also @GlobalScope.Is_Instance_Valid.
   type Object is new Godot.Wrapper with null record;

   --  Notification received when the object is initialized, before its script is attached. Used internally.
   NOTIFICATION_POSTINITIALIZE : constant := 0;
   --  Notification received when the object is about to be deleted. Can be used like destructors in
   --  object-oriented programming languages.
   --  This notification is sent in reversed order.
   NOTIFICATION_PREDELETE : constant := 1;
   --  Notification received when the object finishes hot reloading. This notification is only sent for
   --  extensions classes and derived.
   NOTIFICATION_EXTENSION_RELOADED : constant := 2;

   type ConnectFlags is new Interfaces.Unsigned_64;
   --  Deferred connections trigger their Callables on idle time (at the end of the frame), rather than
   --  instantly.
   CONNECT_DEFERRED             : constant ConnectFlags := 1;
   --  Persisting connections are stored when the object is serialized (such as when using PackedScene.Pack). In
   --  the editor, connections created through the Signals dock are always persisting.
   --  Note: Connections to lambda functions (that is, when the function code is embedded in the Connect call)
   --  cannot be made persistent.
   CONNECT_PERSIST              : constant ConnectFlags := 2;
   --  One-shot connections disconnect themselves after emission.
   CONNECT_ONE_SHOT             : constant ConnectFlags := 4;
   --  Reference-counted connections can be assigned to the same Callable multiple times. Each disconnection
   --  decreases the internal counter. The signal fully disconnects only when the counter reaches 0.
   CONNECT_REFERENCE_COUNTED    : constant ConnectFlags := 8;
   --  On signal emission, the source object is automatically appended after the original arguments of the
   --  signal, regardless of the connected Callable's unbinds which affect only the original arguments of the
   --  signal (see Callable.Unbind, Callable.Get_Unbound_Arguments_Count).
   --
   --    extends Object
   --
   --    signal test_signal
   --
   --    func test():
   --        print(self) # Prints e.g. <Object#35332818393>
   --        test_signal.connect(prints.unbind(1), CONNECT_APPEND_SOURCE_OBJECT)
   --        test_signal.emit("emit_arg_1", "emit_arg_2") # Prints emit_arg_1 <Object#35332818393>
   CONNECT_APPEND_SOURCE_OBJECT : constant ConnectFlags := 16;

   --  A new Object, like Object.new () in GDScript.
   function Create return Object'Class;

   --  Destroy the engine object now, like free () in GDScript. Every wrapper of it becomes invalid.
   --  Nodes in a tree are better freed with Queue_Free; RefCounted objects free themselves.
   procedure Free (Self : Godot.Object.Object'Class);

   --  Returns the object's built-in class name, as a String. See also Is_Class.
   --  Note: This method ignores class_name declarations. If this object's script has defined a class_name, the
   --  base, built-in class name is returned instead.
   function Get_Class (Self : Godot.Object.Object) return Godot.GString;

   --  Returns true if the object inherits from the given Class. See also Get_Class.
   --
   --    var sprite2d = Sprite2D.new()
   --    sprite2d.is_class("Sprite2D") # Returns true
   --    sprite2d.is_class("Node")     # Returns true
   --    sprite2d.is_class("Node3D")   # Returns false
   --
   --  Note: This method ignores class_name declarations in the object's script.
   function Is_Class (Self : Godot.Object.Object; Class : Godot.StringName) return Boolean;

   --  Assigns Value to the given Property. If the property does not exist or the given Value's type doesn't
   --  match, nothing happens.
   --
   --    var node = Node2D.new()
   --    node.set("global_scale", Vector2(8, 2.5))
   --    print(node.global_scale) # Prints (8.0, 2.5)
   --
   --  Note: In C#, Property must be in snake_case when referring to built-in Godot properties. Prefer using the
   --  names exposed in the PropertyName class to avoid allocating a new StringName on each call.
   procedure Set
     (Self     : Godot.Object.Object;
      Property : Godot.StringName;
      Value    : Godot.Variant);

   --  Returns the Variant value of the given Property. If the Property does not exist, this method returns null.
   --
   --    var node = Node2D.new()
   --    node.rotation = 1.5
   --    var a = node.get("rotation") # a is 1.5
   --
   --  Note: In C#, Property must be in snake_case when referring to built-in Godot properties. Prefer using the
   --  names exposed in the PropertyName class to avoid allocating a new StringName on each call.
   function Get (Self : Godot.Object.Object; Property : Godot.StringName) return Godot.Variant;

   --  Assigns a new Value to the property identified by the Property_Path. The path should be a NodePath
   --  relative to this object, and can use the colon character (:) to access nested properties.
   --
   --    var node = Node2D.new()
   --    node.set_indexed("position", Vector2(42, 0))
   --    node.set_indexed("position:y", -10)
   --    print(node.position) # Prints (42.0, -10.0)
   --
   --  Note: In C#, Property_Path must be in snake_case when referring to built-in Godot properties. Prefer using
   --  the names exposed in the PropertyName class to avoid allocating a new StringName on each call.
   procedure Set_Indexed
     (Self          : Godot.Object.Object;
      Property_Path : Godot.NodePath;
      Value         : Godot.Variant);

   --  Gets the object's property indexed by the given Property_Path. The path should be a NodePath relative to
   --  the current object and can use the colon character (:) to access nested properties.
   --  Examples: "position:x" or "material:next_pass:blend_mode".
   --
   --    var node = Node2D.new()
   --    node.position = Vector2(5, -10)
   --    var a = node.get_indexed("position")   # a is Vector2(5, -10)
   --    var b = node.get_indexed("position:y") # b is -10
   --
   --  Note: In C#, Property_Path must be in snake_case when referring to built-in Godot properties. Prefer using
   --  the names exposed in the PropertyName class to avoid allocating a new StringName on each call.
   --  Note: This method does not support actual paths to nodes in the SceneTree, only sub-property paths. In the
   --  context of nodes, use Node.Get_Node_And_Resource instead.
   function Get_Indexed (Self : Godot.Object.Object; Property_Path : Godot.NodePath) return Godot.Variant;

   --  Returns the object's property list as an Array of dictionaries. Each Dictionary contains the following
   --  entries:
   --  - name is the property's name, as a String;
   --  - class_name is an empty StringName, unless the property is TYPE_OBJECT and it inherits from a class;
   --  - type is the property's type, as an int (see Variant.Type);
   --  - hint is how the property is meant to be edited (see PropertyHint);
   --  - hint_string depends on the hint (see PropertyHint);
   --  - usage is a combination of PropertyUsageFlags.
   --  Note: In GDScript, all class members are treated as properties. In C# and GDExtension, it may be necessary
   --  to explicitly mark class members as Godot properties using decorators or attributes.
   --  Godot types: the result is Array[Dictionary].
   function Get_Property_List (Self : Godot.Object.Object) return Godot.GArray;

   --  Returns this object's methods and their signatures as an Array of dictionaries. Each Dictionary contains
   --  the following entries:
   --  - name is the name of the method, as a String;
   --  - args is an Array of dictionaries representing the arguments;
   --  - default_args is the default arguments as an Array of variants;
   --  - flags is a combination of MethodFlags;
   --  - id is the method's internal identifier int;
   --  - return is the returned value, as a Dictionary;
   --  Note: The dictionaries of args and return are formatted identically to the results of Get_Property_List,
   --  although not all entries are used.
   --  Godot types: the result is Array[Dictionary].
   function Get_Method_List (Self : Godot.Object.Object) return Godot.GArray;

   --  Returns true if the given Property has a custom default value. Use Property_Get_Revert to get the
   --  Property's default value.
   --  Note: This method is used by the Inspector dock to display a revert icon. The object must implement
   --  Property_Can_Revert to customize the default value. If Property_Can_Revert is not implemented, this method
   --  returns false.
   function Property_Can_Revert (Self : Godot.Object.Object; Property : Godot.StringName) return Boolean;

   --  Returns the custom default value of the given Property. Use Property_Can_Revert to check if the Property
   --  has a custom default value.
   --  Note: This method is used by the Inspector dock to display a revert icon. The object must implement
   --  Property_Get_Revert to customize the default value. If Property_Get_Revert is not implemented, this method
   --  returns null.
   function Property_Get_Revert (Self : Godot.Object.Object; Property : Godot.StringName) return Godot.Variant;

   --  Sends the given What notification to all classes inherited by the object, triggering calls to
   --  Notification, starting from the highest ancestor (the Object class) and going down to the object's script.
   --  If Reversed is true, the call order is reversed.
   --
   --    var player = Node2D.new()
   --    player.set_script(load("res://player.gd"))
   --
   --    player.notification(NOTIFICATION_ENTER_TREE)
   --    # The call order is Object -> Node -> Node2D -> player.gd.
   --
   --    player.notification(NOTIFICATION_ENTER_TREE, true)
   --    # The call order is player.gd -> Node2D -> Node -> Object.
   procedure Notification
     (Self     : Godot.Object.Object;
      What     : Integer;
      Reversed : Boolean := False);

   --  Returns a String representing the object. Defaults to "<ClassName#RID>". Override To_String to customize
   --  the string representation of the object.
   function To_String (Self : Godot.Object.Object) return Godot.GString;

   --  Returns the object's unique instance ID. This ID can be saved in EncodedObjectAsID, and can be used to
   --  retrieve this object instance with @GlobalScope.Instance_From_Id.
   --  Note: This ID is only useful during the current session. It won't correspond to a similar object if the ID
   --  is sent over a network, or loaded from a file at a later time.
   function Get_Instance_Id (Self : Godot.Object.Object) return Interfaces.Unsigned_64;

   --  Attaches Script to the object, and instantiates it. As a result, the script's Init is called. A Script is
   --  used to extend the object's functionality.
   --  If a script already exists, its instance is detached, and its property values and state are lost. Built-in
   --  property values are still kept.
   procedure Set_Script (Self : Godot.Object.Object; Script : Godot.Variant);

   --  Returns the object's Script instance, or null if no script is attached.
   function Get_Script (Self : Godot.Object.Object) return Godot.Variant;

   --  Adds or changes the entry Name inside the object's metadata. The metadata Value can be any Variant,
   --  although some types cannot be serialized correctly.
   --  If Value is null, the entry is removed. This is the equivalent of using Remove_Meta. See also Has_Meta and
   --  Get_Meta.
   --  Note: A metadata's name must be a valid identifier as per StringName.Is_Valid_Unicode_Identifier method.
   --  Note: Metadata that has a name starting with an underscore (_) is considered editor-only. Editor-only
   --  metadata is not displayed in the Inspector and should not be edited, although it can still be found by
   --  this method.
   procedure Set_Meta
     (Self  : Godot.Object.Object;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   --  Removes the given entry Name from the object's metadata. See also Has_Meta, Get_Meta and Set_Meta.
   --  Note: A metadata's name must be a valid identifier as per StringName.Is_Valid_Unicode_Identifier method.
   --  Note: Metadata that has a name starting with an underscore (_) is considered editor-only. Editor-only
   --  metadata is not displayed in the Inspector and should not be edited, although it can still be found by
   --  this method.
   procedure Remove_Meta (Self : Godot.Object.Object; Name : Godot.StringName);

   --  Returns the object's metadata value for the given entry Name. If the entry does not exist, returns
   --  Default. If Default is null, an error is also generated.
   --  Note: A metadata's name must be a valid identifier as per StringName.Is_Valid_Unicode_Identifier method.
   --  Note: Metadata that has a name starting with an underscore (_) is considered editor-only. Editor-only
   --  metadata is not displayed in the Inspector and should not be edited, although it can still be found by
   --  this method.
   function Get_Meta
     (Self    : Godot.Object.Object;
      Name    : Godot.StringName;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   --  Returns true if a metadata entry is found with the given Name. See also Get_Meta, Set_Meta and
   --  Remove_Meta.
   --  Note: A metadata's name must be a valid identifier as per StringName.Is_Valid_Unicode_Identifier method.
   --  Note: Metadata that has a name starting with an underscore (_) is considered editor-only. Editor-only
   --  metadata is not displayed in the Inspector and should not be edited, although it can still be found by
   --  this method.
   function Has_Meta (Self : Godot.Object.Object; Name : Godot.StringName) return Boolean;

   --  Returns the object's metadata entry names as an Array of StringNames.
   --  Godot types: the result is Array[StringName].
   function Get_Meta_List (Self : Godot.Object.Object) return Godot.GArray;

   --  Adds a user-defined signal named Signal. Optional arguments for the signal can be added as an Array of
   --  dictionaries, each defining a name String and a type int (see Variant.Type). See also Has_User_Signal and
   --  Remove_User_Signal.
   --
   --    add_user_signal("hurt", [
   --        { "name": "damage", "type": TYPE_INT },
   --        { "name": "source", "type": TYPE_OBJECT }
   --    ])
   procedure Add_User_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.GString;
      Arguments : Godot.GArray := Godot.Empty);

   --  Returns true if the given user-defined Signal name exists. Only signals added with Add_User_Signal are
   --  included. See also Remove_User_Signal.
   function Has_User_Signal (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean;

   --  Removes the given user signal Signal from the object. See also Add_User_Signal and Has_User_Signal.
   procedure Remove_User_Signal (Self : Godot.Object.Object; Signal : Godot.StringName);

   --  Emits the given Signal by name. The signal must exist, so it should be a built-in signal of this class or
   --  one of its inherited classes, or a user-defined signal (see Add_User_Signal). This method supports a
   --  variable number of arguments, so parameters can be passed as a comma separated list.
   --  Returns ERR_UNAVAILABLE if Signal does not exist or the parameters are invalid.
   --
   --    emit_signal("hit", "sword", 100)
   --    emit_signal("game_over")
   --
   --  Note: In C#, Signal must be in snake_case when referring to built-in Godot signals. Prefer using the names
   --  exposed in the SignalName class to avoid allocating a new StringName on each call.
   function Emit_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Global_Scope.Error;

   --  Emit_Signal, raising Godot_Error unless the result is OK.
   procedure Emit_Signal
     (Self      : Godot.Object.Object;
      Signal    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Calls the Method on the object and returns the result. This method supports a variable number of
   --  arguments, so parameters can be passed as a comma separated list.
   --
   --    var node = Node3D.new()
   --    node.call("rotate", Vector3(1.0, 0.0, 0.0), 1.571)
   --
   --  Note: In C#, Method must be in snake_case when referring to built-in Godot methods. Prefer using the names
   --  exposed in the MethodName class to avoid allocating a new StringName on each call.
   function Call
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   --  Calls the Method on the object during idle time. Always returns null, not the method's result.
   --  Idle time happens mainly at the end of process and physics frames. In it, deferred calls will be run until
   --  there are none left, which means you can defer calls from other deferred calls and they'll still be run in
   --  the current idle time cycle. This means you should not call a method deferred from itself (or from a
   --  method called by it), as this causes infinite recursion the same way as if you had called the method
   --  directly.
   --  This method supports a variable number of arguments, so parameters can be passed as a comma separated
   --  list.
   --
   --    var node = Node3D.new()
   --    node.call_deferred("rotate", Vector3(1.0, 0.0, 0.0), 1.571)
   --
   --  For methods that are deferred from the same thread, the order of execution at idle time is identical to
   --  the order in which [code skip-lint]call_deferred[/code] was called.
   --  See also Callable.Call_Deferred.
   --  Note: In C#, Method must be in snake_case when referring to built-in Godot methods. Prefer using the names
   --  exposed in the MethodName class to avoid allocating a new StringName on each call.
   --  Note: If you're looking to delay the function call by a frame, refer to the SceneTree.process_frame and
   --  SceneTree.physics_frame signals.
   --
   --    var node = Node3D.new()
   --    # Make a Callable and bind the arguments to the node's rotate() call.
   --    var callable = node.rotate.bind(Vector3(1.0, 0.0, 0.0), 1.571)
   --    # Connect the callable to the process_frame signal, so it gets called in the next process frame.
   --    # CONNECT_ONE_SHOT makes sure it only gets called once instead of every frame.
   --    get_tree().process_frame.connect(callable, CONNECT_ONE_SHOT)
   function Call_Deferred
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   --  Assigns Value to the given Property, at the end of the current frame. This is equivalent to calling Set
   --  through Call_Deferred.
   --
   --    var node = Node2D.new()
   --    add_child(node)
   --
   --    node.rotation = 1.5
   --    node.set_deferred("rotation", 3.0)
   --    print(node.rotation) # Prints 1.5
   --
   --    await get_tree().process_frame
   --    print(node.rotation) # Prints 3.0
   --
   --  Note: In C#, Property must be in snake_case when referring to built-in Godot properties. Prefer using the
   --  names exposed in the PropertyName class to avoid allocating a new StringName on each call.
   procedure Set_Deferred
     (Self     : Godot.Object.Object;
      Property : Godot.StringName;
      Value    : Godot.Variant);

   --  Calls the Method on the object and returns the result. Unlike Call, this method expects all parameters to
   --  be contained inside Arg_Array.
   --
   --    var node = Node3D.new()
   --    node.callv("rotate", [Vector3(1.0, 0.0, 0.0), 1.571])
   --
   --  Note: In C#, Method must be in snake_case when referring to built-in Godot methods. Prefer using the names
   --  exposed in the MethodName class to avoid allocating a new StringName on each call.
   function Callv
     (Self      : Godot.Object.Object;
      Method    : Godot.StringName;
      Arg_Array : Godot.GArray) return Godot.Variant;

   --  Returns true if the given Method name exists in the object.
   --  Note: In C#, Method must be in snake_case when referring to built-in Godot methods. Prefer using the names
   --  exposed in the MethodName class to avoid allocating a new StringName on each call.
   function Has_Method (Self : Godot.Object.Object; Method : Godot.StringName) return Boolean;

   --  Returns the number of arguments of the given Method by name.
   --  Note: In C#, Method must be in snake_case when referring to built-in Godot methods. Prefer using the names
   --  exposed in the MethodName class to avoid allocating a new StringName on each call.
   function Get_Method_Argument_Count (Self : Godot.Object.Object; Method : Godot.StringName) return Integer;

   --  Returns true if the given Signal name exists in the object.
   --  Note: In C#, Signal must be in snake_case when referring to built-in Godot signals. Prefer using the names
   --  exposed in the SignalName class to avoid allocating a new StringName on each call.
   function Has_Signal (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean;

   --  Returns the list of existing signals as an Array of dictionaries.
   --  Note: Due to the implementation, each Dictionary is formatted very similarly to the returned values of
   --  Get_Method_List.
   --  Godot types: the result is Array[Dictionary].
   function Get_Signal_List (Self : Godot.Object.Object) return Godot.GArray;

   --  Returns an Array of connections for the given Signal name. Each connection is represented as a Dictionary
   --  that contains three entries:
   --  - [code skip-lint]signal[/code] is a reference to the Signal;
   --  - callable is a reference to the connected Callable;
   --  - flags is a combination of ConnectFlags.
   --  Godot types: the result is Array[Dictionary].
   function Get_Signal_Connection_List (Self : Godot.Object.Object; Signal : Godot.StringName) return Godot.GArray;

   --  Returns an Array of signal connections received by this object. Each connection is represented as a
   --  Dictionary that contains three entries:
   --  - signal is a reference to the Signal;
   --  - callable is a reference to the Callable;
   --  - flags is a combination of ConnectFlags.
   --  Godot types: the result is Array[Dictionary].
   function Get_Incoming_Connections (Self : Godot.Object.Object) return Godot.GArray;

   --  Connects a Signal by name to a Callable. Optional Flags can be also added to configure the connection's
   --  behavior (see ConnectFlags constants). Returns OK if the signal was successfully connected, or
   --  ERR_INVALID_PARAMETER if the Callable is null, invalid, or if the signal doesn't exist on the object.
   --  A signal can only be connected once to the same Callable. If the signal is already connected, this method
   --  returns ERR_INVALID_PARAMETER and prints an error, unless the signal is connected with
   --  CONNECT_REFERENCE_COUNTED. To prevent this, use Is_Connected first to check for existing connections.
   --  Note: If the Callable's object is freed, the connection will be lost.
   --  Note: In GDScript, it is generally recommended to connect signals with Signal.Connect instead.
   --  Note: This method, and all other signal-related methods, are thread-safe.
   function Connect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable;
      Flags          : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error;

   --  Connect, raising Godot_Error unless the result is OK.
   procedure Connect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable;
      Flags          : Interfaces.Unsigned_32 := 0);

   --  Disconnects a Signal by name from a given Callable. If the connection does not exist, prints an error. Use
   --  Is_Connected to make sure that the connection exists.
   procedure Disconnect
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable);

   --  Returns true if a connection exists between the given Signal name and Callable.
   --  Note: In C#, Signal must be in snake_case when referring to built-in Godot signals. Prefer using the names
   --  exposed in the SignalName class to avoid allocating a new StringName on each call.
   function Is_Connected
     (Self           : Godot.Object.Object;
      Signal         : Godot.StringName;
      Callable_Value : Godot.Callable) return Boolean;

   --  Returns true if any connection exists on the given Signal name.
   --  Note: In C#, Signal must be in snake_case when referring to built-in Godot methods. Prefer using the names
   --  exposed in the SignalName class to avoid allocating a new StringName on each call.
   function Has_Connections (Self : Godot.Object.Object; Signal : Godot.StringName) return Boolean;

   --  If set to true, the object becomes unable to emit signals. As such, Emit_Signal and signal connections
   --  will not work, until it is set to false.
   procedure Set_Block_Signals (Self : Godot.Object.Object; Enable : Boolean);

   --  Returns true if the object is blocking its signals from being emitted. See Set_Block_Signals.
   function Is_Blocking_Signals (Self : Godot.Object.Object) return Boolean;

   --  Emits the property_list_changed signal. This is mainly used to refresh the editor, so that the Inspector
   --  and editor plugins are properly updated.
   procedure Notify_Property_List_Changed (Self : Godot.Object.Object);

   --  If set to true, allows the object to translate messages with Tr and Tr_N. Enabled by default. See also
   --  Can_Translate_Messages.
   procedure Set_Message_Translation (Self : Godot.Object.Object; Enable : Boolean);

   --  Returns true if the object is allowed to translate messages with Tr and Tr_N. See also
   --  Set_Message_Translation.
   function Can_Translate_Messages (Self : Godot.Object.Object) return Boolean;

   --  Translates a Message, using the translation catalogs configured in the Project Settings. Further Context
   --  can be specified to help with the translation. Note that most Control nodes automatically translate their
   --  strings, so this method is mostly useful for formatted strings or custom drawn text.
   --  If Can_Translate_Messages is false, or no translation is available, this method returns the Message
   --  without changes. See Set_Message_Translation.
   --  For detailed examples, see Internationalizing games
   --  ($DOCS_URL/tutorials/i18n/internationalizing_games.html).
   --  Note: This method can't be used without an Object instance, as it requires the Can_Translate_Messages
   --  method. To translate strings in a static context, use TranslationServer.Translate.
   function Tr
     (Self    : Godot.Object.Object;
      Message : Godot.StringName;
      Context : Godot.StringName := "") return Godot.GString;

   --  Translates a Message or Plural_Message, using the translation catalogs configured in the Project Settings.
   --  Further Context can be specified to help with the translation.
   --  If Can_Translate_Messages is false, or no translation is available, this method returns Message or
   --  Plural_Message, without changes. See Set_Message_Translation.
   --  The N is the number, or amount, of the message's subject. It is used by the translation system to fetch
   --  the correct plural form for the current language.
   --  For detailed examples, see Localization using gettext
   --  ($DOCS_URL/tutorials/i18n/localization_using_gettext.html).
   --  Note: Negative and float numbers may not properly apply to some countable subjects. It's recommended to
   --  handle these cases with Tr.
   --  Note: This method can't be used without an Object instance, as it requires the Can_Translate_Messages
   --  method. To translate strings in a static context, use TranslationServer.Translate_Plural.
   function Tr_N
     (Self           : Godot.Object.Object;
      Message        : Godot.StringName;
      Plural_Message : Godot.StringName;
      N              : Integer;
      Context        : Godot.StringName := "") return Godot.GString;

   --  Returns the name of the translation domain used by Tr and Tr_N. See also TranslationServer.
   function Get_Translation_Domain (Self : Godot.Object.Object) return Godot.StringName;

   --  Sets the name of the translation domain used by Tr and Tr_N. See also TranslationServer.
   procedure Set_Translation_Domain (Self : Godot.Object.Object; Domain : Godot.StringName);

   --  Returns true if the methods Node.Queue_Free or SceneTree.Queue_Delete was called for the object.
   --  Note: This method does not return true on children of the node that Node.Queue_Free has been called on,
   --  even though they will be freed together with the parent.
   function Is_Queued_For_Deletion (Self : Godot.Object.Object) return Boolean;

   --  If this method is called during NOTIFICATION_PREDELETE, this object will reject being freed and will
   --  remain allocated. This is mostly an internal function used for error handling to avoid the user from
   --  freeing objects when they are not intended to.
   procedure Cancel_Free (Self : Godot.Object.Object);

   --  Make Extended, an Ada type derived from Object, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Object.Object with private;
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
        (Extended, Name, "Object", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Object;
