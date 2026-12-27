--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.CryptoKey;
limited with Godot.HashingContext;
limited with Godot.X509Certificate;

package Godot.Crypto is

   --  Provides access to advanced cryptographic functionalities.
   --
   --  The Crypto class provides access to advanced cryptographic functionalities.
   --  Currently, this includes asymmetric key encryption/decryption, signing/verification, and generating
   --  cryptographically secure random bytes, RSA keys, HMAC digests, and self-signed X509Certificates.
   --
   --    var crypto = Crypto.new()
   --
   --    # Generate new RSA key.
   --    var key = crypto.generate_rsa(4096)
   --
   --    # Generate new self-signed certificate with the given key.
   --    var cert = crypto.generate_self_signed_certificate(key, "CN=mydomain.com,O=My Game Company,C=IT")
   --
   --    # Save key and certificate in the user folder.
   --    key.save("user://generated.key")
   --    cert.save("user://generated.crt")
   --
   --    # Encryption
   --    var data = "Some data"
   --    var encrypted = crypto.encrypt(key, data.to_utf8_buffer())
   --
   --    # Decryption
   --    var decrypted = crypto.decrypt(key, encrypted)
   --
   --    # Signing
   --    var signature = crypto.sign(HashingContext.HASH_SHA256, data.sha256_buffer(), key)
   --
   --    # Verifying
   --    var verified = crypto.verify(HashingContext.HASH_SHA256, data.sha256_buffer(), signature, key)
   --
   --    # Checks
   --    assert(verified)
   --    assert(data.to_utf8_buffer() == decrypted)
   type Crypto is new Godot.RefCounted.RefCounted with null record;

   --  A new Crypto, like Crypto.new () in GDScript.
   function Create return Crypto'Class;

   --  Generates a PackedByteArray of cryptographically secure random bytes with given Size.
   function Generate_Random_Bytes (Self : Godot.Crypto.Crypto; Size : Integer) return Godot.PackedByteArray;

   --  Generates an RSA CryptoKey that can be used for creating self-signed certificates and passed to
   --  StreamPeerTLS.Accept_Stream.
   function Generate_Rsa (Self : Godot.Crypto.Crypto; Size : Integer) return Godot.CryptoKey.CryptoKey'Class;

   --  Generates a self-signed X509Certificate from the given CryptoKey and Issuer_Name. The certificate validity
   --  will be defined by Not_Before and Not_After (first valid date and last valid date). The Issuer_Name must
   --  contain at least "CN=" (common name, i.e. the domain name), "O=" (organization, i.e. your company name),
   --  "C=" (country, i.e. 2 lettered ISO-3166 code of the country the organization is based in).
   --  A small example to generate an RSA key and an X509 self-signed certificate.
   --
   --    var crypto = Crypto.new()
   --    # Generate 4096 bits RSA key.
   --    var key = crypto.generate_rsa(4096)
   --    # Generate self-signed certificate using the given key.
   --    var cert = crypto.generate_self_signed_certificate(key, "CN=example.com,O=A Game Company,C=IT")
   function Generate_Self_Signed_Certificate
     (Self        : Godot.Crypto.Crypto;
      Key         : Godot.CryptoKey.CryptoKey'Class;
      Issuer_Name : Godot.GString := "CN=myserver,O=myorganisation,C=IT";
      Not_Before  : Godot.GString := "20140101000000";
      Not_After   : Godot.GString := "20340101000000") return Godot.X509Certificate.X509Certificate'Class;

   --  Sign a given Hash of type Hash_Type with the provided private Key.
   function Sign
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Hash      : Godot.PackedByteArray;
      Key       : Godot.CryptoKey.CryptoKey'Class) return Godot.PackedByteArray;

   --  Verify that a given Signature for Hash of type Hash_Type against the provided public Key.
   function Verify
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Hash      : Godot.PackedByteArray;
      Signature : Godot.PackedByteArray;
      Key       : Godot.CryptoKey.CryptoKey'Class) return Boolean;

   --  Encrypt the given Plaintext with the provided public Key.
   --  Note: The maximum size of accepted plaintext is limited by the key size.
   function Encrypt
     (Self      : Godot.Crypto.Crypto;
      Key       : Godot.CryptoKey.CryptoKey'Class;
      Plaintext : Godot.PackedByteArray) return Godot.PackedByteArray;

   --  Decrypt the given Ciphertext with the provided private Key.
   --  Note: The maximum size of accepted ciphertext is limited by the key size.
   function Decrypt
     (Self       : Godot.Crypto.Crypto;
      Key        : Godot.CryptoKey.CryptoKey'Class;
      Ciphertext : Godot.PackedByteArray) return Godot.PackedByteArray;

   --  Generates an HMAC (https://en.wikipedia.org/wiki/HMAC) digest of Msg using Key. The Hash_Type parameter is
   --  the hashing algorithm that is used for the inner and outer hashes.
   --  Currently, only HashingContext.HASH_SHA256 and HashingContext.HASH_SHA1 are supported.
   function Hmac_Digest
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Key       : Godot.PackedByteArray;
      Msg       : Godot.PackedByteArray) return Godot.PackedByteArray;

   --  Compares two PackedByteArrays for equality without leaking timing information in order to prevent timing
   --  attacks.
   --  See this blog post (https://paragonie.com/blog/2015/11/preventing-timing-attacks-on-string-comparison-with
   --  -double-hmac-strategy) for more information.
   function Constant_Time_Compare
     (Self     : Godot.Crypto.Crypto;
      Trusted  : Godot.PackedByteArray;
      Received : Godot.PackedByteArray) return Boolean;

   --  Make Extended, an Ada type derived from Crypto, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Crypto.Crypto with private;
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
        (Extended, Name, "Crypto", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Crypto;
