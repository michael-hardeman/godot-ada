--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.RDPipelineColorBlendState;
limited with Godot.RDPipelineDepthStencilState;
limited with Godot.RDPipelineMultisampleState;
limited with Godot.RDPipelineRasterizationState;
limited with Godot.RDSamplerState;
limited with Godot.RDShaderSPIRV;
limited with Godot.RDShaderSource;
limited with Godot.RDTextureFormat;
limited with Godot.RDTextureView;

package Godot.RenderingDevice is

   --  Abstraction for working with modern low-level graphics APIs.
   --
   --  RenderingDevice is an abstraction for working with modern low-level graphics APIs such as Vulkan. Compared
   --  to RenderingServer (which works with Godot's own rendering subsystems), RenderingDevice is much
   --  lower-level and allows working more directly with the underlying graphics APIs. RenderingDevice is used in
   --  Godot to provide support for several modern low-level graphics APIs while reducing the amount of code
   --  duplication required. RenderingDevice can also be used in your own projects to perform things that are not
   --  exposed by RenderingServer or high-level nodes, such as using compute shaders.
   --  On startup, Godot creates a global RenderingDevice which can be retrieved using
   --  RenderingServer.Get_Rendering_Device. This global RenderingDevice performs drawing to the screen.
   --  Local RenderingDevices: Using RenderingServer.Create_Local_Rendering_Device, you can create "secondary"
   --  rendering devices to perform drawing and GPU compute operations on separate threads.
   --  Note: RenderingDevice assumes intermediate knowledge of modern graphics APIs such as Vulkan, Direct3D 12,
   --  Metal or WebGPU. These graphics APIs are lower-level than OpenGL or Direct3D 11, requiring you to perform
   --  what was previously done by the graphics driver itself. If you have difficulty understanding the concepts
   --  used in this class, follow the Vulkan Tutorial (https://vulkan-tutorial.com/) or Vulkan Guide
   --  (https://vkguide.dev/). It's recommended to have existing modern OpenGL or Direct3D 11 knowledge before
   --  attempting to learn a low-level graphics API.
   --  Note: RenderingDevice is not available when running in headless mode or when using the Compatibility
   --  rendering method.
   type RenderingDevice is new Godot.Object.Object with null record;

   --  Returned by functions that return an ID if a value is invalid.
   INVALID_ID : constant := -1;
   --  Returned by functions that return a format ID if a value is invalid.
   INVALID_FORMAT_ID : constant := -1;

   type DeviceType is
      --  Rendering device type does not match any of the other enum values or is unknown.
     (DEVICE_TYPE_OTHER,
      --  Rendering device is an integrated GPU, which is typically (but not always) slower than dedicated
      --  GPUs (DEVICE_TYPE_DISCRETE_GPU). On Android and iOS, the rendering device type is always considered
      --  to be DEVICE_TYPE_INTEGRATED_GPU.
      DEVICE_TYPE_INTEGRATED_GPU,
      --  Rendering device is a dedicated GPU, which is typically (but not always) faster than integrated GPUs
      --  (DEVICE_TYPE_INTEGRATED_GPU).
      DEVICE_TYPE_DISCRETE_GPU,
      --  Rendering device is an emulated GPU in a virtual environment. This is typically much slower than the
      --  host GPU, which means the expected performance level on a dedicated GPU will be roughly equivalent
      --  to DEVICE_TYPE_INTEGRATED_GPU. Virtual machine GPU passthrough (such as VFIO) will not report the
      --  device type as DEVICE_TYPE_VIRTUAL_GPU. Instead, the host GPU's device type will be reported as if
      --  the GPU was not emulated.
      DEVICE_TYPE_VIRTUAL_GPU,
      --  Rendering device is provided by software emulation (such as Lavapipe or SwiftShader
      --  (https://github.com/google/swiftshader)). This is the slowest kind of rendering device available;
      --  it's typically much slower than DEVICE_TYPE_INTEGRATED_GPU.
      DEVICE_TYPE_CPU,
      --  Represents the size of the DeviceType enum.
      DEVICE_TYPE_MAX);
   for DeviceType use
     (DEVICE_TYPE_OTHER => 0,
      DEVICE_TYPE_INTEGRATED_GPU => 1,
      DEVICE_TYPE_DISCRETE_GPU => 2,
      DEVICE_TYPE_VIRTUAL_GPU => 3,
      DEVICE_TYPE_CPU => 4,
      DEVICE_TYPE_MAX => 5);
   for DeviceType'Size use 64;

   type DriverResource is
      --  Specific device object based on a physical device (rid parameter is ignored).
      --  - Vulkan: Vulkan device driver resource (VkDevice).
      --  - D3D12: D3D12 device driver resource (ID3D12Device).
      --  - Metal: Metal device driver resource (MTLDevice).
     (DRIVER_RESOURCE_LOGICAL_DEVICE,
      --  Physical device the specific logical device is based on (rid parameter is ignored).
      --  - Vulkan: VkPhysicalDevice.
      --  - D3D12: IDXGIAdapter.
      DRIVER_RESOURCE_PHYSICAL_DEVICE,
      --  Top-most graphics API entry object (rid parameter is ignored).
      --  - Vulkan: VkInstance.
      DRIVER_RESOURCE_TOPMOST_OBJECT,
      --  The main graphics-compute command queue (rid parameter is ignored).
      --  - Vulkan: VkQueue.
      --  - D3D12: ID3D12CommandQueue.
      --  - Metal: MTLCommandQueue.
      DRIVER_RESOURCE_COMMAND_QUEUE,
      --  The specific family the main queue belongs to (rid parameter is ignored).
      --  - Vulkan: The queue family index, a uint32_t.
      DRIVER_RESOURCE_QUEUE_FAMILY,
      --  - Vulkan: VkImage.
      --  - D3D12: ID3D12Resource.
      DRIVER_RESOURCE_TEXTURE,
      --  The view of an owned or shared texture.
      --  - Vulkan: VkImageView.
      --  - D3D12: ID3D12Resource.
      DRIVER_RESOURCE_TEXTURE_VIEW,
      --  The native id of the data format of the texture.
      --  - Vulkan: VkFormat.
      --  - D3D12: DXGI_FORMAT.
      DRIVER_RESOURCE_TEXTURE_DATA_FORMAT,
      --  - Vulkan: VkSampler.
      DRIVER_RESOURCE_SAMPLER,
      --  - Vulkan: VkDescriptorSet.
      DRIVER_RESOURCE_UNIFORM_SET,
      --  Buffer of any kind of (storage, vertex, etc.).
      --  - Vulkan: VkBuffer.
      --  - D3D12: ID3D12Resource.
      DRIVER_RESOURCE_BUFFER,
      --  - Vulkan: VkPipeline.
      --  - Metal: MTLComputePipelineState.
      DRIVER_RESOURCE_COMPUTE_PIPELINE,
      --  - Vulkan: VkPipeline.
      --  - Metal: MTLRenderPipelineState.
      DRIVER_RESOURCE_RENDER_PIPELINE);
   for DriverResource use
     (DRIVER_RESOURCE_LOGICAL_DEVICE => 0,
      DRIVER_RESOURCE_PHYSICAL_DEVICE => 1,
      DRIVER_RESOURCE_TOPMOST_OBJECT => 2,
      DRIVER_RESOURCE_COMMAND_QUEUE => 3,
      DRIVER_RESOURCE_QUEUE_FAMILY => 4,
      DRIVER_RESOURCE_TEXTURE => 5,
      DRIVER_RESOURCE_TEXTURE_VIEW => 6,
      DRIVER_RESOURCE_TEXTURE_DATA_FORMAT => 7,
      DRIVER_RESOURCE_SAMPLER => 8,
      DRIVER_RESOURCE_UNIFORM_SET => 9,
      DRIVER_RESOURCE_BUFFER => 10,
      DRIVER_RESOURCE_COMPUTE_PIPELINE => 11,
      DRIVER_RESOURCE_RENDER_PIPELINE => 12);
   for DriverResource'Size use 64;
   DRIVER_RESOURCE_VULKAN_DEVICE : constant DriverResource := DRIVER_RESOURCE_LOGICAL_DEVICE;
   DRIVER_RESOURCE_VULKAN_PHYSICAL_DEVICE : constant DriverResource := DRIVER_RESOURCE_PHYSICAL_DEVICE;
   DRIVER_RESOURCE_VULKAN_INSTANCE : constant DriverResource := DRIVER_RESOURCE_TOPMOST_OBJECT;
   DRIVER_RESOURCE_VULKAN_QUEUE : constant DriverResource := DRIVER_RESOURCE_COMMAND_QUEUE;
   DRIVER_RESOURCE_VULKAN_QUEUE_FAMILY_INDEX : constant DriverResource := DRIVER_RESOURCE_QUEUE_FAMILY;
   DRIVER_RESOURCE_VULKAN_IMAGE : constant DriverResource := DRIVER_RESOURCE_TEXTURE;
   DRIVER_RESOURCE_VULKAN_IMAGE_VIEW : constant DriverResource := DRIVER_RESOURCE_TEXTURE_VIEW;
   DRIVER_RESOURCE_VULKAN_IMAGE_NATIVE_TEXTURE_FORMAT : constant DriverResource := DRIVER_RESOURCE_TEXTURE_DATA_FORMAT;
   DRIVER_RESOURCE_VULKAN_SAMPLER : constant DriverResource := DRIVER_RESOURCE_SAMPLER;
   DRIVER_RESOURCE_VULKAN_DESCRIPTOR_SET : constant DriverResource := DRIVER_RESOURCE_UNIFORM_SET;
   DRIVER_RESOURCE_VULKAN_BUFFER : constant DriverResource := DRIVER_RESOURCE_BUFFER;
   DRIVER_RESOURCE_VULKAN_COMPUTE_PIPELINE : constant DriverResource := DRIVER_RESOURCE_COMPUTE_PIPELINE;
   DRIVER_RESOURCE_VULKAN_RENDER_PIPELINE : constant DriverResource := DRIVER_RESOURCE_RENDER_PIPELINE;

   type DataFormat is
      --  4-bit-per-channel red/green channel data format, packed into 8 bits. Values are in the [0.0, 1.0]
      --  range.
      --  Note: More information on all data formats can be found on the Identification of formats
      --  (https://registry.khronos.org/vulkan/specs/1.1/html/vkspec.html#_identification_of_formats) section
      --  of the Vulkan specification, as well as the VkFormat
      --  (https://registry.khronos.org/vulkan/specs/1.3-extensions/man/html/VkFormat.html) enum.
     (DATA_FORMAT_R4G4_UNORM_PACK8,
      --  4-bit-per-channel red/green/blue/alpha channel data format, packed into 16 bits. Values are in the
      --  [0.0, 1.0] range.
      DATA_FORMAT_R4G4B4A4_UNORM_PACK16,
      --  4-bit-per-channel blue/green/red/alpha channel data format, packed into 16 bits. Values are in the
      --  [0.0, 1.0] range.
      DATA_FORMAT_B4G4R4A4_UNORM_PACK16,
      --  Red/green/blue channel data format with 5 bits of red, 6 bits of green and 5 bits of blue, packed
      --  into 16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R5G6B5_UNORM_PACK16,
      --  Blue/green/red channel data format with 5 bits of blue, 6 bits of green and 5 bits of red, packed
      --  into 16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_B5G6R5_UNORM_PACK16,
      --  Red/green/blue/alpha channel data format with 5 bits of red, 6 bits of green, 5 bits of blue and 1
      --  bit of alpha, packed into 16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R5G5B5A1_UNORM_PACK16,
      --  Blue/green/red/alpha channel data format with 5 bits of blue, 6 bits of green, 5 bits of red and 1
      --  bit of alpha, packed into 16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_B5G5R5A1_UNORM_PACK16,
      --  Alpha/red/green/blue channel data format with 1 bit of alpha, 5 bits of red, 6 bits of green and 5
      --  bits of blue, packed into 16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_A1R5G5B5_UNORM_PACK16,
      --  8-bit-per-channel unsigned floating-point red channel data format with normalized value. Values are
      --  in the [0.0, 1.0] range.
      DATA_FORMAT_R8_UNORM,
      --  8-bit-per-channel signed floating-point red channel data format with normalized value. Values are in
      --  the [-1.0, 1.0] range.
      DATA_FORMAT_R8_SNORM,
      --  8-bit-per-channel unsigned floating-point red channel data format with scaled value (value is
      --  converted from integer to float). Values are in the [0.0, 255.0] range.
      DATA_FORMAT_R8_USCALED,
      --  8-bit-per-channel signed floating-point red channel data format with scaled value (value is
      --  converted from integer to float). Values are in the [-127.0, 127.0] range.
      DATA_FORMAT_R8_SSCALED,
      --  8-bit-per-channel unsigned integer red channel data format. Values are in the [0, 255] range.
      DATA_FORMAT_R8_UINT,
      --  8-bit-per-channel signed integer red channel data format. Values are in the [-127, 127] range.
      DATA_FORMAT_R8_SINT,
      --  8-bit-per-channel unsigned floating-point red channel data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R8_SRGB,
      --  8-bit-per-channel unsigned floating-point red/green channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R8G8_UNORM,
      --  8-bit-per-channel signed floating-point red/green channel data format with normalized value. Values
      --  are in the [-1.0, 1.0] range.
      DATA_FORMAT_R8G8_SNORM,
      --  8-bit-per-channel unsigned floating-point red/green channel data format with scaled value (value is
      --  converted from integer to float). Values are in the [0.0, 255.0] range.
      DATA_FORMAT_R8G8_USCALED,
      --  8-bit-per-channel signed floating-point red/green channel data format with scaled value (value is
      --  converted from integer to float). Values are in the [-127.0, 127.0] range.
      DATA_FORMAT_R8G8_SSCALED,
      --  8-bit-per-channel unsigned integer red/green channel data format. Values are in the [0, 255] range.
      DATA_FORMAT_R8G8_UINT,
      --  8-bit-per-channel signed integer red/green channel data format. Values are in the [-127, 127] range.
      DATA_FORMAT_R8G8_SINT,
      --  8-bit-per-channel unsigned floating-point red/green channel data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R8G8_SRGB,
      --  8-bit-per-channel unsigned floating-point red/green/blue channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R8G8B8_UNORM,
      --  8-bit-per-channel signed floating-point red/green/blue channel data format with normalized value.
      --  Values are in the [-1.0, 1.0] range.
      DATA_FORMAT_R8G8B8_SNORM,
      --  8-bit-per-channel unsigned floating-point red/green/blue channel data format with scaled value
      --  (value is converted from integer to float). Values are in the [0.0, 255.0] range.
      DATA_FORMAT_R8G8B8_USCALED,
      --  8-bit-per-channel signed floating-point red/green/blue channel data format with scaled value (value
      --  is converted from integer to float). Values are in the [-127.0, 127.0] range.
      DATA_FORMAT_R8G8B8_SSCALED,
      --  8-bit-per-channel unsigned integer red/green/blue channel data format. Values are in the [0, 255]
      --  range.
      DATA_FORMAT_R8G8B8_UINT,
      --  8-bit-per-channel signed integer red/green/blue channel data format. Values are in the [-127, 127]
      --  range.
      DATA_FORMAT_R8G8B8_SINT,
      --  8-bit-per-channel unsigned floating-point red/green/blue channel data format with normalized value
      --  and nonlinear sRGB encoding. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R8G8B8_SRGB,
      --  8-bit-per-channel unsigned floating-point blue/green/red channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range.
      DATA_FORMAT_B8G8R8_UNORM,
      --  8-bit-per-channel signed floating-point blue/green/red channel data format with normalized value.
      --  Values are in the [-1.0, 1.0] range.
      DATA_FORMAT_B8G8R8_SNORM,
      --  8-bit-per-channel unsigned floating-point blue/green/red channel data format with scaled value
      --  (value is converted from integer to float). Values are in the [0.0, 255.0] range.
      DATA_FORMAT_B8G8R8_USCALED,
      --  8-bit-per-channel signed floating-point blue/green/red channel data format with scaled value (value
      --  is converted from integer to float). Values are in the [-127.0, 127.0] range.
      DATA_FORMAT_B8G8R8_SSCALED,
      --  8-bit-per-channel unsigned integer blue/green/red channel data format. Values are in the [0, 255]
      --  range.
      DATA_FORMAT_B8G8R8_UINT,
      --  8-bit-per-channel signed integer blue/green/red channel data format. Values are in the [-127, 127]
      --  range.
      DATA_FORMAT_B8G8R8_SINT,
      --  8-bit-per-channel unsigned floating-point blue/green/red data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_B8G8R8_SRGB,
      --  8-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with normalized
      --  value. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R8G8B8A8_UNORM,
      --  8-bit-per-channel signed floating-point red/green/blue/alpha channel data format with normalized
      --  value. Values are in the [-1.0, 1.0] range.
      DATA_FORMAT_R8G8B8A8_SNORM,
      --  8-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with scaled value
      --  (value is converted from integer to float). Values are in the [0.0, 255.0] range.
      DATA_FORMAT_R8G8B8A8_USCALED,
      --  8-bit-per-channel signed floating-point red/green/blue/alpha channel data format with scaled value
      --  (value is converted from integer to float). Values are in the [-127.0, 127.0] range.
      DATA_FORMAT_R8G8B8A8_SSCALED,
      --  8-bit-per-channel unsigned integer red/green/blue/alpha channel data format. Values are in the [0,
      --  255] range.
      DATA_FORMAT_R8G8B8A8_UINT,
      --  8-bit-per-channel signed integer red/green/blue/alpha channel data format. Values are in the [-127,
      --  127] range.
      DATA_FORMAT_R8G8B8A8_SINT,
      --  8-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with normalized
      --  value and nonlinear sRGB encoding. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R8G8B8A8_SRGB,
      --  8-bit-per-channel unsigned floating-point blue/green/red/alpha channel data format with normalized
      --  value. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_B8G8R8A8_UNORM,
      --  8-bit-per-channel signed floating-point blue/green/red/alpha channel data format with normalized
      --  value. Values are in the [-1.0, 1.0] range.
      DATA_FORMAT_B8G8R8A8_SNORM,
      --  8-bit-per-channel unsigned floating-point blue/green/red/alpha channel data format with scaled value
      --  (value is converted from integer to float). Values are in the [0.0, 255.0] range.
      DATA_FORMAT_B8G8R8A8_USCALED,
      --  8-bit-per-channel signed floating-point blue/green/red/alpha channel data format with scaled value
      --  (value is converted from integer to float). Values are in the [-127.0, 127.0] range.
      DATA_FORMAT_B8G8R8A8_SSCALED,
      --  8-bit-per-channel unsigned integer blue/green/red/alpha channel data format. Values are in the [0,
      --  255] range.
      DATA_FORMAT_B8G8R8A8_UINT,
      --  8-bit-per-channel signed integer blue/green/red/alpha channel data format. Values are in the [-127,
      --  127] range.
      DATA_FORMAT_B8G8R8A8_SINT,
      --  8-bit-per-channel unsigned floating-point blue/green/red/alpha channel data format with normalized
      --  value and nonlinear sRGB encoding. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_B8G8R8A8_SRGB,
      --  8-bit-per-channel unsigned floating-point alpha/red/green/blue channel data format with normalized
      --  value, packed in 32 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_A8B8G8R8_UNORM_PACK32,
      --  8-bit-per-channel signed floating-point alpha/red/green/blue channel data format with normalized
      --  value, packed in 32 bits. Values are in the [-1.0, 1.0] range.
      DATA_FORMAT_A8B8G8R8_SNORM_PACK32,
      --  8-bit-per-channel unsigned floating-point alpha/red/green/blue channel data format with scaled value
      --  (value is converted from integer to float), packed in 32 bits. Values are in the [0.0, 255.0] range.
      DATA_FORMAT_A8B8G8R8_USCALED_PACK32,
      --  8-bit-per-channel signed floating-point alpha/red/green/blue channel data format with scaled value
      --  (value is converted from integer to float), packed in 32 bits. Values are in the [-127.0, 127.0]
      --  range.
      DATA_FORMAT_A8B8G8R8_SSCALED_PACK32,
      --  8-bit-per-channel unsigned integer alpha/red/green/blue channel data format, packed in 32 bits.
      --  Values are in the [0, 255] range.
      DATA_FORMAT_A8B8G8R8_UINT_PACK32,
      --  8-bit-per-channel signed integer alpha/red/green/blue channel data format, packed in 32 bits. Values
      --  are in the [-127, 127] range.
      DATA_FORMAT_A8B8G8R8_SINT_PACK32,
      --  8-bit-per-channel unsigned floating-point alpha/red/green/blue channel data format with normalized
      --  value and nonlinear sRGB encoding, packed in 32 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_A8B8G8R8_SRGB_PACK32,
      --  Unsigned floating-point alpha/red/green/blue channel data format with normalized value, packed in 32
      --  bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values
      --  are in the [0.0, 1.0] range.
      DATA_FORMAT_A2R10G10B10_UNORM_PACK32,
      --  Signed floating-point alpha/red/green/blue channel data format with normalized value, packed in 32
      --  bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values
      --  are in the [-1.0, 1.0] range.
      DATA_FORMAT_A2R10G10B10_SNORM_PACK32,
      --  Unsigned floating-point alpha/red/green/blue channel data format with normalized value, packed in 32
      --  bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values
      --  are in the [0.0, 1023.0] range for red/green/blue and [0.0, 3.0] for alpha.
      DATA_FORMAT_A2R10G10B10_USCALED_PACK32,
      --  Signed floating-point alpha/red/green/blue channel data format with normalized value, packed in 32
      --  bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values
      --  are in the [-511.0, 511.0] range for red/green/blue and [-1.0, 1.0] for alpha.
      DATA_FORMAT_A2R10G10B10_SSCALED_PACK32,
      --  Unsigned integer alpha/red/green/blue channel data format with normalized value, packed in 32 bits.
      --  Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values are in
      --  the [0, 1023] range for red/green/blue and [0, 3] for alpha.
      DATA_FORMAT_A2R10G10B10_UINT_PACK32,
      --  Signed integer alpha/red/green/blue channel data format with normalized value, packed in 32 bits.
      --  Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values are in
      --  the [-511, 511] range for red/green/blue and [-1, 1] for alpha.
      DATA_FORMAT_A2R10G10B10_SINT_PACK32,
      --  Unsigned floating-point alpha/blue/green/red channel data format with normalized value, packed in 32
      --  bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values
      --  are in the [0.0, 1.0] range.
      DATA_FORMAT_A2B10G10R10_UNORM_PACK32,
      --  Signed floating-point alpha/blue/green/red channel data format with normalized value, packed in 32
      --  bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values
      --  are in the [-1.0, 1.0] range.
      DATA_FORMAT_A2B10G10R10_SNORM_PACK32,
      --  Unsigned floating-point alpha/blue/green/red channel data format with normalized value, packed in 32
      --  bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values
      --  are in the [0.0, 1023.0] range for blue/green/red and [0.0, 3.0] for alpha.
      DATA_FORMAT_A2B10G10R10_USCALED_PACK32,
      --  Signed floating-point alpha/blue/green/red channel data format with normalized value, packed in 32
      --  bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values
      --  are in the [-511.0, 511.0] range for blue/green/red and [-1.0, 1.0] for alpha.
      DATA_FORMAT_A2B10G10R10_SSCALED_PACK32,
      --  Unsigned integer alpha/blue/green/red channel data format with normalized value, packed in 32 bits.
      --  Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values are in
      --  the [0, 1023] range for blue/green/red and [0, 3] for alpha.
      DATA_FORMAT_A2B10G10R10_UINT_PACK32,
      --  Signed integer alpha/blue/green/red channel data format with normalized value, packed in 32 bits.
      --  Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values are in
      --  the [-511, 511] range for blue/green/red and [-1, 1] for alpha.
      DATA_FORMAT_A2B10G10R10_SINT_PACK32,
      --  16-bit-per-channel unsigned floating-point red channel data format with normalized value. Values are
      --  in the [0.0, 1.0] range.
      DATA_FORMAT_R16_UNORM,
      --  16-bit-per-channel signed floating-point red channel data format with normalized value. Values are
      --  in the [-1.0, 1.0] range.
      DATA_FORMAT_R16_SNORM,
      --  16-bit-per-channel unsigned floating-point red channel data format with scaled value (value is
      --  converted from integer to float). Values are in the [0.0, 65535.0] range.
      DATA_FORMAT_R16_USCALED,
      --  16-bit-per-channel signed floating-point red channel data format with scaled value (value is
      --  converted from integer to float). Values are in the [-32767.0, 32767.0] range.
      DATA_FORMAT_R16_SSCALED,
      --  16-bit-per-channel unsigned integer red channel data format. Values are in the [0.0, 65535] range.
      DATA_FORMAT_R16_UINT,
      --  16-bit-per-channel signed integer red channel data format. Values are in the [-32767, 32767] range.
      DATA_FORMAT_R16_SINT,
      --  16-bit-per-channel signed floating-point red channel data format with the value stored as-is.
      DATA_FORMAT_R16_SFLOAT,
      --  16-bit-per-channel unsigned floating-point red/green channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R16G16_UNORM,
      --  16-bit-per-channel signed floating-point red/green channel data format with normalized value. Values
      --  are in the [-1.0, 1.0] range.
      DATA_FORMAT_R16G16_SNORM,
      --  16-bit-per-channel unsigned floating-point red/green channel data format with scaled value (value is
      --  converted from integer to float). Values are in the [0.0, 65535.0] range.
      DATA_FORMAT_R16G16_USCALED,
      --  16-bit-per-channel signed floating-point red/green channel data format with scaled value (value is
      --  converted from integer to float). Values are in the [-32767.0, 32767.0] range.
      DATA_FORMAT_R16G16_SSCALED,
      --  16-bit-per-channel unsigned integer red/green channel data format. Values are in the [0.0, 65535]
      --  range.
      DATA_FORMAT_R16G16_UINT,
      --  16-bit-per-channel signed integer red/green channel data format. Values are in the [-32767, 32767]
      --  range.
      DATA_FORMAT_R16G16_SINT,
      --  16-bit-per-channel signed floating-point red/green channel data format with the value stored as-is.
      DATA_FORMAT_R16G16_SFLOAT,
      --  16-bit-per-channel unsigned floating-point red/green/blue channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R16G16B16_UNORM,
      --  16-bit-per-channel signed floating-point red/green/blue channel data format with normalized value.
      --  Values are in the [-1.0, 1.0] range.
      DATA_FORMAT_R16G16B16_SNORM,
      --  16-bit-per-channel unsigned floating-point red/green/blue channel data format with scaled value
      --  (value is converted from integer to float). Values are in the [0.0, 65535.0] range.
      DATA_FORMAT_R16G16B16_USCALED,
      --  16-bit-per-channel signed floating-point red/green/blue channel data format with scaled value (value
      --  is converted from integer to float). Values are in the [-32767.0, 32767.0] range.
      DATA_FORMAT_R16G16B16_SSCALED,
      --  16-bit-per-channel unsigned integer red/green/blue channel data format. Values are in the [0.0,
      --  65535] range.
      DATA_FORMAT_R16G16B16_UINT,
      --  16-bit-per-channel signed integer red/green/blue channel data format. Values are in the [-32767,
      --  32767] range.
      DATA_FORMAT_R16G16B16_SINT,
      --  16-bit-per-channel signed floating-point red/green/blue channel data format with the value stored
      --  as-is.
      DATA_FORMAT_R16G16B16_SFLOAT,
      --  16-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with normalized
      --  value. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R16G16B16A16_UNORM,
      --  16-bit-per-channel signed floating-point red/green/blue/alpha channel data format with normalized
      --  value. Values are in the [-1.0, 1.0] range.
      DATA_FORMAT_R16G16B16A16_SNORM,
      --  16-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with scaled
      --  value (value is converted from integer to float). Values are in the [0.0, 65535.0] range.
      DATA_FORMAT_R16G16B16A16_USCALED,
      --  16-bit-per-channel signed floating-point red/green/blue/alpha channel data format with scaled value
      --  (value is converted from integer to float). Values are in the [-32767.0, 32767.0] range.
      DATA_FORMAT_R16G16B16A16_SSCALED,
      --  16-bit-per-channel unsigned integer red/green/blue/alpha channel data format. Values are in the
      --  [0.0, 65535] range.
      DATA_FORMAT_R16G16B16A16_UINT,
      --  16-bit-per-channel signed integer red/green/blue/alpha channel data format. Values are in the
      --  [-32767, 32767] range.
      DATA_FORMAT_R16G16B16A16_SINT,
      --  16-bit-per-channel signed floating-point red/green/blue/alpha channel data format with the value
      --  stored as-is.
      DATA_FORMAT_R16G16B16A16_SFLOAT,
      --  32-bit-per-channel unsigned integer red channel data format. Values are in the [0, 2^32 - 1] range.
      DATA_FORMAT_R32_UINT,
      --  32-bit-per-channel signed integer red channel data format. Values are in the [2^31 + 1, 2^31 - 1]
      --  range.
      DATA_FORMAT_R32_SINT,
      --  32-bit-per-channel signed floating-point red channel data format with the value stored as-is.
      DATA_FORMAT_R32_SFLOAT,
      --  32-bit-per-channel unsigned integer red/green channel data format. Values are in the [0, 2^32 - 1]
      --  range.
      DATA_FORMAT_R32G32_UINT,
      --  32-bit-per-channel signed integer red/green channel data format. Values are in the [2^31 + 1, 2^31 -
      --  1] range.
      DATA_FORMAT_R32G32_SINT,
      --  32-bit-per-channel signed floating-point red/green channel data format with the value stored as-is.
      DATA_FORMAT_R32G32_SFLOAT,
      --  32-bit-per-channel unsigned integer red/green/blue channel data format. Values are in the [0, 2^32 -
      --  1] range.
      DATA_FORMAT_R32G32B32_UINT,
      --  32-bit-per-channel signed integer red/green/blue channel data format. Values are in the [2^31 + 1,
      --  2^31 - 1] range.
      DATA_FORMAT_R32G32B32_SINT,
      --  32-bit-per-channel signed floating-point red/green/blue channel data format with the value stored
      --  as-is.
      DATA_FORMAT_R32G32B32_SFLOAT,
      --  32-bit-per-channel unsigned integer red/green/blue/alpha channel data format. Values are in the [0,
      --  2^32 - 1] range.
      DATA_FORMAT_R32G32B32A32_UINT,
      --  32-bit-per-channel signed integer red/green/blue/alpha channel data format. Values are in the [2^31
      --  + 1, 2^31 - 1] range.
      DATA_FORMAT_R32G32B32A32_SINT,
      --  32-bit-per-channel signed floating-point red/green/blue/alpha channel data format with the value
      --  stored as-is.
      DATA_FORMAT_R32G32B32A32_SFLOAT,
      --  64-bit-per-channel unsigned integer red channel data format. Values are in the [0, 2^64 - 1] range.
      DATA_FORMAT_R64_UINT,
      --  64-bit-per-channel signed integer red channel data format. Values are in the [2^63 + 1, 2^63 - 1]
      --  range.
      DATA_FORMAT_R64_SINT,
      --  64-bit-per-channel signed floating-point red channel data format with the value stored as-is.
      DATA_FORMAT_R64_SFLOAT,
      --  64-bit-per-channel unsigned integer red/green channel data format. Values are in the [0, 2^64 - 1]
      --  range.
      DATA_FORMAT_R64G64_UINT,
      --  64-bit-per-channel signed integer red/green channel data format. Values are in the [2^63 + 1, 2^63 -
      --  1] range.
      DATA_FORMAT_R64G64_SINT,
      --  64-bit-per-channel signed floating-point red/green channel data format with the value stored as-is.
      DATA_FORMAT_R64G64_SFLOAT,
      --  64-bit-per-channel unsigned integer red/green/blue channel data format. Values are in the [0, 2^64 -
      --  1] range.
      DATA_FORMAT_R64G64B64_UINT,
      --  64-bit-per-channel signed integer red/green/blue channel data format. Values are in the [2^63 + 1,
      --  2^63 - 1] range.
      DATA_FORMAT_R64G64B64_SINT,
      --  64-bit-per-channel signed floating-point red/green/blue channel data format with the value stored
      --  as-is.
      DATA_FORMAT_R64G64B64_SFLOAT,
      --  64-bit-per-channel unsigned integer red/green/blue/alpha channel data format. Values are in the [0,
      --  2^64 - 1] range.
      DATA_FORMAT_R64G64B64A64_UINT,
      --  64-bit-per-channel signed integer red/green/blue/alpha channel data format. Values are in the [2^63
      --  + 1, 2^63 - 1] range.
      DATA_FORMAT_R64G64B64A64_SINT,
      --  64-bit-per-channel signed floating-point red/green/blue/alpha channel data format with the value
      --  stored as-is.
      DATA_FORMAT_R64G64B64A64_SFLOAT,
      --  Unsigned floating-point blue/green/red data format with the value stored as-is, packed in 32 bits.
      --  The format's precision is 10 bits of blue channel, 11 bits of green channel and 11 bits of red
      --  channel.
      DATA_FORMAT_B10G11R11_UFLOAT_PACK32,
      --  Unsigned floating-point exposure/blue/green/red data format with the value stored as-is, packed in
      --  32 bits. The format's precision is 5 bits of exposure, 9 bits of blue channel, 9 bits of green
      --  channel and 9 bits of red channel.
      DATA_FORMAT_E5B9G9R9_UFLOAT_PACK32,
      --  16-bit unsigned floating-point depth data format with normalized value. Values are in the [0.0, 1.0]
      --  range.
      DATA_FORMAT_D16_UNORM,
      --  24-bit unsigned floating-point depth data format with normalized value, plus 8 unused bits, packed
      --  in 32 bits. Values for depth are in the [0.0, 1.0] range.
      DATA_FORMAT_X8_D24_UNORM_PACK32,
      --  32-bit signed floating-point depth data format with the value stored as-is.
      DATA_FORMAT_D32_SFLOAT,
      --  8-bit unsigned integer stencil data format.
      DATA_FORMAT_S8_UINT,
      --  16-bit unsigned floating-point depth data format with normalized value, plus 8 bits of stencil in
      --  unsigned integer format. Values for depth are in the [0.0, 1.0] range. Values for stencil are in the
      --  [0, 255] range.
      DATA_FORMAT_D16_UNORM_S8_UINT,
      --  24-bit unsigned floating-point depth data format with normalized value, plus 8 bits of stencil in
      --  unsigned integer format. Values for depth are in the [0.0, 1.0] range. Values for stencil are in the
      --  [0, 255] range.
      DATA_FORMAT_D24_UNORM_S8_UINT,
      --  32-bit signed floating-point depth data format with the value stored as-is, plus 8 bits of stencil
      --  in unsigned integer format. Values for stencil are in the [0, 255] range.
      DATA_FORMAT_D32_SFLOAT_S8_UINT,
      --  VRAM-compressed unsigned red/green/blue channel data format with normalized value. Values are in the
      --  [0.0, 1.0] range. The format's precision is 5 bits of red channel, 6 bits of green channel and 5
      --  bits of blue channel. Using BC1 texture compression (also known as S3TC DXT1).
      DATA_FORMAT_BC1_RGB_UNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue channel data format with normalized value and nonlinear sRGB
      --  encoding. Values are in the [0.0, 1.0] range. The format's precision is 5 bits of red channel, 6
      --  bits of green channel, and 5 bits of blue channel. Using BC1 texture compression (also known as S3TC
      --  DXT1).
      DATA_FORMAT_BC1_RGB_SRGB_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are
      --  in the [0.0, 1.0] range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5
      --  bits of blue channel and 1 bit of alpha channel. Using BC1 texture compression (also known as S3TC
      --  DXT1).
      DATA_FORMAT_BC1_RGBA_UNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range. The format's precision is 5 bits of red
      --  channel, 6 bits of green channel, 5 bits of blue channel, and 1 bit of alpha channel. Using BC1
      --  texture compression (also known as S3TC DXT1).
      DATA_FORMAT_BC1_RGBA_SRGB_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are
      --  in the [0.0, 1.0] range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5
      --  bits of blue channel and 4 bits of alpha channel. Using BC2 texture compression (also known as S3TC
      --  DXT3).
      DATA_FORMAT_BC2_UNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range. The format's precision is 5 bits of red
      --  channel, 6 bits of green channel, 5 bits of blue channel, and 4 bits of alpha channel. Using BC2
      --  texture compression (also known as S3TC DXT3).
      DATA_FORMAT_BC2_SRGB_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are
      --  in the [0.0, 1.0] range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5
      --  bits of blue channel and 8 bits of alpha channel. Using BC3 texture compression (also known as S3TC
      --  DXT5).
      DATA_FORMAT_BC3_UNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range. The format's precision is 5 bits of red
      --  channel, 6 bits of green channel, 5 bits of blue channel, and 8 bits of alpha channel. Using BC3
      --  texture compression (also known as S3TC DXT5).
      DATA_FORMAT_BC3_SRGB_BLOCK,
      --  VRAM-compressed unsigned red channel data format with normalized value. Values are in the [0.0, 1.0]
      --  range. The format's precision is 8 bits of red channel. Using BC4 texture compression.
      DATA_FORMAT_BC4_UNORM_BLOCK,
      --  VRAM-compressed signed red channel data format with normalized value. Values are in the [-1.0, 1.0]
      --  range. The format's precision is 8 bits of red channel. Using BC4 texture compression.
      DATA_FORMAT_BC4_SNORM_BLOCK,
      --  VRAM-compressed unsigned red/green channel data format with normalized value. Values are in the
      --  [0.0, 1.0] range. The format's precision is 8 bits of red channel and 8 bits of green channel. Using
      --  BC5 texture compression (also known as S3TC RGTC).
      DATA_FORMAT_BC5_UNORM_BLOCK,
      --  VRAM-compressed signed red/green channel data format with normalized value. Values are in the [-1.0,
      --  1.0] range. The format's precision is 8 bits of red channel and 8 bits of green channel. Using BC5
      --  texture compression (also known as S3TC RGTC).
      DATA_FORMAT_BC5_SNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue channel data format with the floating-point value stored
      --  as-is. The format's precision is between 10 and 13 bits for the red/green/blue channels. Using BC6H
      --  texture compression (also known as BPTC HDR).
      DATA_FORMAT_BC6H_UFLOAT_BLOCK,
      --  VRAM-compressed signed red/green/blue channel data format with the floating-point value stored
      --  as-is. The format's precision is between 10 and 13 bits for the red/green/blue channels. Using BC6H
      --  texture compression (also known as BPTC HDR).
      DATA_FORMAT_BC6H_SFLOAT_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are
      --  in the [0.0, 1.0] range. The format's precision is between 4 and 7 bits for the red/green/blue
      --  channels and between 0 and 8 bits for the alpha channel. Also known as BPTC LDR.
      DATA_FORMAT_BC7_UNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range. The format's precision is between 4 and
      --  7 bits for the red/green/blue channels and between 0 and 8 bits for the alpha channel. Also known as
      --  BPTC LDR.
      DATA_FORMAT_BC7_SRGB_BLOCK,
      --  VRAM-compressed unsigned red/green/blue channel data format with normalized value. Values are in the
      --  [0.0, 1.0] range. Using ETC2 texture compression.
      DATA_FORMAT_ETC2_R8G8B8_UNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue channel data format with normalized value and nonlinear sRGB
      --  encoding. Values are in the [0.0, 1.0] range. Using ETC2 texture compression.
      DATA_FORMAT_ETC2_R8G8B8_SRGB_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are
      --  in the [0.0, 1.0] range. Red/green/blue use 8 bit of precision each, with alpha using 1 bit of
      --  precision. Using ETC2 texture compression.
      DATA_FORMAT_ETC2_R8G8B8A1_UNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range. Red/green/blue use 8 bit of precision
      --  each, with alpha using 1 bit of precision. Using ETC2 texture compression.
      DATA_FORMAT_ETC2_R8G8B8A1_SRGB_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are
      --  in the [0.0, 1.0] range. Red/green/blue use 8 bits of precision each, with alpha using 8 bits of
      --  precision. Using ETC2 texture compression.
      DATA_FORMAT_ETC2_R8G8B8A8_UNORM_BLOCK,
      --  VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and
      --  nonlinear sRGB encoding. Values are in the [0.0, 1.0] range. Red/green/blue use 8 bits of precision
      --  each, with alpha using 8 bits of precision. Using ETC2 texture compression.
      DATA_FORMAT_ETC2_R8G8B8A8_SRGB_BLOCK,
      --  11-bit VRAM-compressed unsigned red channel data format with normalized value. Values are in the
      --  [0.0, 1.0] range. Using ETC2 texture compression.
      DATA_FORMAT_EAC_R11_UNORM_BLOCK,
      --  11-bit VRAM-compressed signed red channel data format with normalized value. Values are in the
      --  [-1.0, 1.0] range. Using ETC2 texture compression.
      DATA_FORMAT_EAC_R11_SNORM_BLOCK,
      --  11-bit VRAM-compressed unsigned red/green channel data format with normalized value. Values are in
      --  the [0.0, 1.0] range. Using ETC2 texture compression.
      DATA_FORMAT_EAC_R11G11_UNORM_BLOCK,
      --  11-bit VRAM-compressed signed red/green channel data format with normalized value. Values are in the
      --  [-1.0, 1.0] range. Using ETC2 texture compression.
      DATA_FORMAT_EAC_R11G11_SNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 4x4 blocks
      --  (highest quality). Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_4x4_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 4x4 blocks (highest quality). Values are in the [0.0, 1.0] range. Using ASTC
      --  compression.
      DATA_FORMAT_ASTC_4x4_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 5x4 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_5x4_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 5x4 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_5x4_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 5x5 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_5x5_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 5x5 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_5x5_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 6x5 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_6x5_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 6x5 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_6x5_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 6x6 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_6x6_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 6x6 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_6x6_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 8x5 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_8x5_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 8x5 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_8x5_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 8x6 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_8x6_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 8x6 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_8x6_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 8x8 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_8x8_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 8x8 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_8x8_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 10x5 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_10x5_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 10x5 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_10x5_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 10x6 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_10x6_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 10x6 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_10x6_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 10x8 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_10x8_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 10x8 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_10x8_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 10x10 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_10x10_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 10x10 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_10x10_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 12x10 blocks.
      --  Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_12x10_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 12x10 blocks. Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_12x10_SRGB_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value, packed in 12 blocks
      --  (lowest quality). Values are in the [0.0, 1.0] range. Using ASTC compression.
      DATA_FORMAT_ASTC_12x12_UNORM_BLOCK,
      --  VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB
      --  encoding, packed in 12 blocks (lowest quality). Values are in the [0.0, 1.0] range. Using ASTC
      --  compression.
      DATA_FORMAT_ASTC_12x12_SRGB_BLOCK,
      --  8-bit-per-channel unsigned floating-point green/blue/red channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved horizontal
      --  resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
      DATA_FORMAT_G8B8G8R8_422_UNORM,
      --  8-bit-per-channel unsigned floating-point blue/green/red channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved horizontal
      --  resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
      DATA_FORMAT_B8G8R8G8_422_UNORM,
      --  8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored
      --  across 3 separate planes (green + blue + red). Values are in the [0.0, 1.0] range. Blue and red
      --  channel data is stored at halved horizontal and vertical resolution (i.e. 2x2 adjacent pixels will
      --  share the same value for the blue/red channel).
      DATA_FORMAT_G8_B8_R8_3PLANE_420_UNORM,
      --  8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored
      --  across 2 separate planes (green + blue/red). Values are in the [0.0, 1.0] range. Blue and red
      --  channel data is stored at halved horizontal and vertical resolution (i.e. 2x2 adjacent pixels will
      --  share the same value for the blue/red channel).
      DATA_FORMAT_G8_B8R8_2PLANE_420_UNORM,
      --  8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored
      --  across 2 separate planes (green + blue + red). Values are in the [0.0, 1.0] range. Blue and red
      --  channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will
      --  share the same value for the blue/red channel).
      DATA_FORMAT_G8_B8_R8_3PLANE_422_UNORM,
      --  8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored
      --  across 2 separate planes (green + blue/red). Values are in the [0.0, 1.0] range. Blue and red
      --  channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will
      --  share the same value for the blue/red channel).
      DATA_FORMAT_G8_B8R8_2PLANE_422_UNORM,
      --  8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored
      --  across 3 separate planes. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_G8_B8_R8_3PLANE_444_UNORM,
      --  10-bit-per-channel unsigned floating-point red channel data with normalized value, plus 6 unused
      --  bits, packed in 16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R10X6_UNORM_PACK16,
      --  10-bit-per-channel unsigned floating-point red/green channel data with normalized value, plus 6
      --  unused bits after each channel, packed in 2x16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R10X6G10X6_UNORM_2PACK16,
      --  10-bit-per-channel unsigned floating-point red/green/blue/alpha channel data with normalized value,
      --  plus 6 unused bits after each channel, packed in 4x16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R10X6G10X6B10X6A10X6_UNORM_4PACK16,
      --  10-bit-per-channel unsigned floating-point green/blue/green/red channel data with normalized value,
      --  plus 6 unused bits after each channel, packed in 4x16 bits. Values are in the [0.0, 1.0] range. Blue
      --  and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels
      --  will share the same value for the blue/red channel). The green channel is listed twice, but contains
      --  different values to allow it to be represented at full resolution.
      DATA_FORMAT_G10X6B10X6G10X6R10X6_422_UNORM_4PACK16,
      --  10-bit-per-channel unsigned floating-point blue/green/red/green channel data with normalized value,
      --  plus 6 unused bits after each channel, packed in 4x16 bits. Values are in the [0.0, 1.0] range. Blue
      --  and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels
      --  will share the same value for the blue/red channel). The green channel is listed twice, but contains
      --  different values to allow it to be represented at full resolution.
      DATA_FORMAT_B10X6G10X6R10X6G10X6_422_UNORM_4PACK16,
      --  10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 2 separate planes (green +
      --  blue + red). Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved
      --  horizontal and vertical resolution (i.e. 2x2 adjacent pixels will share the same value for the
      --  blue/red channel).
      DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_420_UNORM_3PACK16,
      --  10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 2 separate planes (green +
      --  blue/red). Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved
      --  horizontal and vertical resolution (i.e. 2x2 adjacent pixels will share the same value for the
      --  blue/red channel).
      DATA_FORMAT_G10X6_B10X6R10X6_2PLANE_420_UNORM_3PACK16,
      --  10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 3 separate planes (green +
      --  blue + red). Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved
      --  horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the
      --  blue/red channel).
      DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_422_UNORM_3PACK16,
      --  10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 3 separate planes (green +
      --  blue/red). Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved
      --  horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the
      --  blue/red channel).
      DATA_FORMAT_G10X6_B10X6R10X6_2PLANE_422_UNORM_3PACK16,
      --  10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 3 separate planes (green +
      --  blue + red). Values are in the [0.0, 1.0] range.
      DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_444_UNORM_3PACK16,
      --  12-bit-per-channel unsigned floating-point red channel data with normalized value, plus 6 unused
      --  bits, packed in 16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R12X4_UNORM_PACK16,
      --  12-bit-per-channel unsigned floating-point red/green channel data with normalized value, plus 6
      --  unused bits after each channel, packed in 2x16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R12X4G12X4_UNORM_2PACK16,
      --  12-bit-per-channel unsigned floating-point red/green/blue/alpha channel data with normalized value,
      --  plus 6 unused bits after each channel, packed in 4x16 bits. Values are in the [0.0, 1.0] range.
      DATA_FORMAT_R12X4G12X4B12X4A12X4_UNORM_4PACK16,
      --  12-bit-per-channel unsigned floating-point green/blue/green/red channel data with normalized value,
      --  plus 6 unused bits after each channel, packed in 4x16 bits. Values are in the [0.0, 1.0] range. Blue
      --  and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels
      --  will share the same value for the blue/red channel). The green channel is listed twice, but contains
      --  different values to allow it to be represented at full resolution.
      DATA_FORMAT_G12X4B12X4G12X4R12X4_422_UNORM_4PACK16,
      --  12-bit-per-channel unsigned floating-point blue/green/red/green channel data with normalized value,
      --  plus 6 unused bits after each channel, packed in 4x16 bits. Values are in the [0.0, 1.0] range. Blue
      --  and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels
      --  will share the same value for the blue/red channel). The green channel is listed twice, but contains
      --  different values to allow it to be represented at full resolution.
      DATA_FORMAT_B12X4G12X4R12X4G12X4_422_UNORM_4PACK16,
      --  12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 2 separate planes (green +
      --  blue + red). Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved
      --  horizontal and vertical resolution (i.e. 2x2 adjacent pixels will share the same value for the
      --  blue/red channel).
      DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_420_UNORM_3PACK16,
      --  12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 2 separate planes (green +
      --  blue/red). Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved
      --  horizontal and vertical resolution (i.e. 2x2 adjacent pixels will share the same value for the
      --  blue/red channel).
      DATA_FORMAT_G12X4_B12X4R12X4_2PLANE_420_UNORM_3PACK16,
      --  12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 3 separate planes (green +
      --  blue + red). Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved
      --  horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the
      --  blue/red channel).
      DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_422_UNORM_3PACK16,
      --  12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 3 separate planes (green +
      --  blue/red). Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved
      --  horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the
      --  blue/red channel).
      DATA_FORMAT_G12X4_B12X4R12X4_2PLANE_422_UNORM_3PACK16,
      --  12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Packed in 3x16 bits and stored across 3 separate planes (green +
      --  blue + red). Values are in the [0.0, 1.0] range.
      DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_444_UNORM_3PACK16,
      --  16-bit-per-channel unsigned floating-point green/blue/red channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved horizontal
      --  resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
      DATA_FORMAT_G16B16G16R16_422_UNORM,
      --  16-bit-per-channel unsigned floating-point blue/green/red channel data format with normalized value.
      --  Values are in the [0.0, 1.0] range. Blue and red channel data is stored at halved horizontal
      --  resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
      DATA_FORMAT_B16G16R16G16_422_UNORM,
      --  16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Stored across 2 separate planes (green + blue + red). Values are in
      --  the [0.0, 1.0] range. Blue and red channel data is stored at halved horizontal and vertical
      --  resolution (i.e. 2x2 adjacent pixels will share the same value for the blue/red channel).
      DATA_FORMAT_G16_B16_R16_3PLANE_420_UNORM,
      --  16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Stored across 2 separate planes (green + blue/red). Values are in
      --  the [0.0, 1.0] range. Blue and red channel data is stored at halved horizontal and vertical
      --  resolution (i.e. 2x2 adjacent pixels will share the same value for the blue/red channel).
      DATA_FORMAT_G16_B16R16_2PLANE_420_UNORM,
      --  16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Stored across 3 separate planes (green + blue + red). Values are in
      --  the [0.0, 1.0] range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2
      --  horizontally adjacent pixels will share the same value for the blue/red channel).
      DATA_FORMAT_G16_B16_R16_3PLANE_422_UNORM,
      --  16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Stored across 3 separate planes (green + blue/red). Values are in
      --  the [0.0, 1.0] range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2
      --  horizontally adjacent pixels will share the same value for the blue/red channel).
      DATA_FORMAT_G16_B16R16_2PLANE_422_UNORM,
      --  16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6
      --  unused bits after each channel. Stored across 3 separate planes (green + blue + red). Values are in
      --  the [0.0, 1.0] range.
      DATA_FORMAT_G16_B16_R16_3PLANE_444_UNORM,
      DATA_FORMAT_ASTC_4x4_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_5x4_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_5x5_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_6x5_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_6x6_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_8x5_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_8x6_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_8x8_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_10x5_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_10x6_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_10x8_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_10x10_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_12x10_SFLOAT_BLOCK,
      DATA_FORMAT_ASTC_12x12_SFLOAT_BLOCK,
      --  Represents the size of the DataFormat enum.
      DATA_FORMAT_MAX);
   for DataFormat use
     (DATA_FORMAT_R4G4_UNORM_PACK8 => 0,
      DATA_FORMAT_R4G4B4A4_UNORM_PACK16 => 1,
      DATA_FORMAT_B4G4R4A4_UNORM_PACK16 => 2,
      DATA_FORMAT_R5G6B5_UNORM_PACK16 => 3,
      DATA_FORMAT_B5G6R5_UNORM_PACK16 => 4,
      DATA_FORMAT_R5G5B5A1_UNORM_PACK16 => 5,
      DATA_FORMAT_B5G5R5A1_UNORM_PACK16 => 6,
      DATA_FORMAT_A1R5G5B5_UNORM_PACK16 => 7,
      DATA_FORMAT_R8_UNORM => 8,
      DATA_FORMAT_R8_SNORM => 9,
      DATA_FORMAT_R8_USCALED => 10,
      DATA_FORMAT_R8_SSCALED => 11,
      DATA_FORMAT_R8_UINT => 12,
      DATA_FORMAT_R8_SINT => 13,
      DATA_FORMAT_R8_SRGB => 14,
      DATA_FORMAT_R8G8_UNORM => 15,
      DATA_FORMAT_R8G8_SNORM => 16,
      DATA_FORMAT_R8G8_USCALED => 17,
      DATA_FORMAT_R8G8_SSCALED => 18,
      DATA_FORMAT_R8G8_UINT => 19,
      DATA_FORMAT_R8G8_SINT => 20,
      DATA_FORMAT_R8G8_SRGB => 21,
      DATA_FORMAT_R8G8B8_UNORM => 22,
      DATA_FORMAT_R8G8B8_SNORM => 23,
      DATA_FORMAT_R8G8B8_USCALED => 24,
      DATA_FORMAT_R8G8B8_SSCALED => 25,
      DATA_FORMAT_R8G8B8_UINT => 26,
      DATA_FORMAT_R8G8B8_SINT => 27,
      DATA_FORMAT_R8G8B8_SRGB => 28,
      DATA_FORMAT_B8G8R8_UNORM => 29,
      DATA_FORMAT_B8G8R8_SNORM => 30,
      DATA_FORMAT_B8G8R8_USCALED => 31,
      DATA_FORMAT_B8G8R8_SSCALED => 32,
      DATA_FORMAT_B8G8R8_UINT => 33,
      DATA_FORMAT_B8G8R8_SINT => 34,
      DATA_FORMAT_B8G8R8_SRGB => 35,
      DATA_FORMAT_R8G8B8A8_UNORM => 36,
      DATA_FORMAT_R8G8B8A8_SNORM => 37,
      DATA_FORMAT_R8G8B8A8_USCALED => 38,
      DATA_FORMAT_R8G8B8A8_SSCALED => 39,
      DATA_FORMAT_R8G8B8A8_UINT => 40,
      DATA_FORMAT_R8G8B8A8_SINT => 41,
      DATA_FORMAT_R8G8B8A8_SRGB => 42,
      DATA_FORMAT_B8G8R8A8_UNORM => 43,
      DATA_FORMAT_B8G8R8A8_SNORM => 44,
      DATA_FORMAT_B8G8R8A8_USCALED => 45,
      DATA_FORMAT_B8G8R8A8_SSCALED => 46,
      DATA_FORMAT_B8G8R8A8_UINT => 47,
      DATA_FORMAT_B8G8R8A8_SINT => 48,
      DATA_FORMAT_B8G8R8A8_SRGB => 49,
      DATA_FORMAT_A8B8G8R8_UNORM_PACK32 => 50,
      DATA_FORMAT_A8B8G8R8_SNORM_PACK32 => 51,
      DATA_FORMAT_A8B8G8R8_USCALED_PACK32 => 52,
      DATA_FORMAT_A8B8G8R8_SSCALED_PACK32 => 53,
      DATA_FORMAT_A8B8G8R8_UINT_PACK32 => 54,
      DATA_FORMAT_A8B8G8R8_SINT_PACK32 => 55,
      DATA_FORMAT_A8B8G8R8_SRGB_PACK32 => 56,
      DATA_FORMAT_A2R10G10B10_UNORM_PACK32 => 57,
      DATA_FORMAT_A2R10G10B10_SNORM_PACK32 => 58,
      DATA_FORMAT_A2R10G10B10_USCALED_PACK32 => 59,
      DATA_FORMAT_A2R10G10B10_SSCALED_PACK32 => 60,
      DATA_FORMAT_A2R10G10B10_UINT_PACK32 => 61,
      DATA_FORMAT_A2R10G10B10_SINT_PACK32 => 62,
      DATA_FORMAT_A2B10G10R10_UNORM_PACK32 => 63,
      DATA_FORMAT_A2B10G10R10_SNORM_PACK32 => 64,
      DATA_FORMAT_A2B10G10R10_USCALED_PACK32 => 65,
      DATA_FORMAT_A2B10G10R10_SSCALED_PACK32 => 66,
      DATA_FORMAT_A2B10G10R10_UINT_PACK32 => 67,
      DATA_FORMAT_A2B10G10R10_SINT_PACK32 => 68,
      DATA_FORMAT_R16_UNORM => 69,
      DATA_FORMAT_R16_SNORM => 70,
      DATA_FORMAT_R16_USCALED => 71,
      DATA_FORMAT_R16_SSCALED => 72,
      DATA_FORMAT_R16_UINT => 73,
      DATA_FORMAT_R16_SINT => 74,
      DATA_FORMAT_R16_SFLOAT => 75,
      DATA_FORMAT_R16G16_UNORM => 76,
      DATA_FORMAT_R16G16_SNORM => 77,
      DATA_FORMAT_R16G16_USCALED => 78,
      DATA_FORMAT_R16G16_SSCALED => 79,
      DATA_FORMAT_R16G16_UINT => 80,
      DATA_FORMAT_R16G16_SINT => 81,
      DATA_FORMAT_R16G16_SFLOAT => 82,
      DATA_FORMAT_R16G16B16_UNORM => 83,
      DATA_FORMAT_R16G16B16_SNORM => 84,
      DATA_FORMAT_R16G16B16_USCALED => 85,
      DATA_FORMAT_R16G16B16_SSCALED => 86,
      DATA_FORMAT_R16G16B16_UINT => 87,
      DATA_FORMAT_R16G16B16_SINT => 88,
      DATA_FORMAT_R16G16B16_SFLOAT => 89,
      DATA_FORMAT_R16G16B16A16_UNORM => 90,
      DATA_FORMAT_R16G16B16A16_SNORM => 91,
      DATA_FORMAT_R16G16B16A16_USCALED => 92,
      DATA_FORMAT_R16G16B16A16_SSCALED => 93,
      DATA_FORMAT_R16G16B16A16_UINT => 94,
      DATA_FORMAT_R16G16B16A16_SINT => 95,
      DATA_FORMAT_R16G16B16A16_SFLOAT => 96,
      DATA_FORMAT_R32_UINT => 97,
      DATA_FORMAT_R32_SINT => 98,
      DATA_FORMAT_R32_SFLOAT => 99,
      DATA_FORMAT_R32G32_UINT => 100,
      DATA_FORMAT_R32G32_SINT => 101,
      DATA_FORMAT_R32G32_SFLOAT => 102,
      DATA_FORMAT_R32G32B32_UINT => 103,
      DATA_FORMAT_R32G32B32_SINT => 104,
      DATA_FORMAT_R32G32B32_SFLOAT => 105,
      DATA_FORMAT_R32G32B32A32_UINT => 106,
      DATA_FORMAT_R32G32B32A32_SINT => 107,
      DATA_FORMAT_R32G32B32A32_SFLOAT => 108,
      DATA_FORMAT_R64_UINT => 109,
      DATA_FORMAT_R64_SINT => 110,
      DATA_FORMAT_R64_SFLOAT => 111,
      DATA_FORMAT_R64G64_UINT => 112,
      DATA_FORMAT_R64G64_SINT => 113,
      DATA_FORMAT_R64G64_SFLOAT => 114,
      DATA_FORMAT_R64G64B64_UINT => 115,
      DATA_FORMAT_R64G64B64_SINT => 116,
      DATA_FORMAT_R64G64B64_SFLOAT => 117,
      DATA_FORMAT_R64G64B64A64_UINT => 118,
      DATA_FORMAT_R64G64B64A64_SINT => 119,
      DATA_FORMAT_R64G64B64A64_SFLOAT => 120,
      DATA_FORMAT_B10G11R11_UFLOAT_PACK32 => 121,
      DATA_FORMAT_E5B9G9R9_UFLOAT_PACK32 => 122,
      DATA_FORMAT_D16_UNORM => 123,
      DATA_FORMAT_X8_D24_UNORM_PACK32 => 124,
      DATA_FORMAT_D32_SFLOAT => 125,
      DATA_FORMAT_S8_UINT => 126,
      DATA_FORMAT_D16_UNORM_S8_UINT => 127,
      DATA_FORMAT_D24_UNORM_S8_UINT => 128,
      DATA_FORMAT_D32_SFLOAT_S8_UINT => 129,
      DATA_FORMAT_BC1_RGB_UNORM_BLOCK => 130,
      DATA_FORMAT_BC1_RGB_SRGB_BLOCK => 131,
      DATA_FORMAT_BC1_RGBA_UNORM_BLOCK => 132,
      DATA_FORMAT_BC1_RGBA_SRGB_BLOCK => 133,
      DATA_FORMAT_BC2_UNORM_BLOCK => 134,
      DATA_FORMAT_BC2_SRGB_BLOCK => 135,
      DATA_FORMAT_BC3_UNORM_BLOCK => 136,
      DATA_FORMAT_BC3_SRGB_BLOCK => 137,
      DATA_FORMAT_BC4_UNORM_BLOCK => 138,
      DATA_FORMAT_BC4_SNORM_BLOCK => 139,
      DATA_FORMAT_BC5_UNORM_BLOCK => 140,
      DATA_FORMAT_BC5_SNORM_BLOCK => 141,
      DATA_FORMAT_BC6H_UFLOAT_BLOCK => 142,
      DATA_FORMAT_BC6H_SFLOAT_BLOCK => 143,
      DATA_FORMAT_BC7_UNORM_BLOCK => 144,
      DATA_FORMAT_BC7_SRGB_BLOCK => 145,
      DATA_FORMAT_ETC2_R8G8B8_UNORM_BLOCK => 146,
      DATA_FORMAT_ETC2_R8G8B8_SRGB_BLOCK => 147,
      DATA_FORMAT_ETC2_R8G8B8A1_UNORM_BLOCK => 148,
      DATA_FORMAT_ETC2_R8G8B8A1_SRGB_BLOCK => 149,
      DATA_FORMAT_ETC2_R8G8B8A8_UNORM_BLOCK => 150,
      DATA_FORMAT_ETC2_R8G8B8A8_SRGB_BLOCK => 151,
      DATA_FORMAT_EAC_R11_UNORM_BLOCK => 152,
      DATA_FORMAT_EAC_R11_SNORM_BLOCK => 153,
      DATA_FORMAT_EAC_R11G11_UNORM_BLOCK => 154,
      DATA_FORMAT_EAC_R11G11_SNORM_BLOCK => 155,
      DATA_FORMAT_ASTC_4x4_UNORM_BLOCK => 156,
      DATA_FORMAT_ASTC_4x4_SRGB_BLOCK => 157,
      DATA_FORMAT_ASTC_5x4_UNORM_BLOCK => 158,
      DATA_FORMAT_ASTC_5x4_SRGB_BLOCK => 159,
      DATA_FORMAT_ASTC_5x5_UNORM_BLOCK => 160,
      DATA_FORMAT_ASTC_5x5_SRGB_BLOCK => 161,
      DATA_FORMAT_ASTC_6x5_UNORM_BLOCK => 162,
      DATA_FORMAT_ASTC_6x5_SRGB_BLOCK => 163,
      DATA_FORMAT_ASTC_6x6_UNORM_BLOCK => 164,
      DATA_FORMAT_ASTC_6x6_SRGB_BLOCK => 165,
      DATA_FORMAT_ASTC_8x5_UNORM_BLOCK => 166,
      DATA_FORMAT_ASTC_8x5_SRGB_BLOCK => 167,
      DATA_FORMAT_ASTC_8x6_UNORM_BLOCK => 168,
      DATA_FORMAT_ASTC_8x6_SRGB_BLOCK => 169,
      DATA_FORMAT_ASTC_8x8_UNORM_BLOCK => 170,
      DATA_FORMAT_ASTC_8x8_SRGB_BLOCK => 171,
      DATA_FORMAT_ASTC_10x5_UNORM_BLOCK => 172,
      DATA_FORMAT_ASTC_10x5_SRGB_BLOCK => 173,
      DATA_FORMAT_ASTC_10x6_UNORM_BLOCK => 174,
      DATA_FORMAT_ASTC_10x6_SRGB_BLOCK => 175,
      DATA_FORMAT_ASTC_10x8_UNORM_BLOCK => 176,
      DATA_FORMAT_ASTC_10x8_SRGB_BLOCK => 177,
      DATA_FORMAT_ASTC_10x10_UNORM_BLOCK => 178,
      DATA_FORMAT_ASTC_10x10_SRGB_BLOCK => 179,
      DATA_FORMAT_ASTC_12x10_UNORM_BLOCK => 180,
      DATA_FORMAT_ASTC_12x10_SRGB_BLOCK => 181,
      DATA_FORMAT_ASTC_12x12_UNORM_BLOCK => 182,
      DATA_FORMAT_ASTC_12x12_SRGB_BLOCK => 183,
      DATA_FORMAT_G8B8G8R8_422_UNORM => 184,
      DATA_FORMAT_B8G8R8G8_422_UNORM => 185,
      DATA_FORMAT_G8_B8_R8_3PLANE_420_UNORM => 186,
      DATA_FORMAT_G8_B8R8_2PLANE_420_UNORM => 187,
      DATA_FORMAT_G8_B8_R8_3PLANE_422_UNORM => 188,
      DATA_FORMAT_G8_B8R8_2PLANE_422_UNORM => 189,
      DATA_FORMAT_G8_B8_R8_3PLANE_444_UNORM => 190,
      DATA_FORMAT_R10X6_UNORM_PACK16 => 191,
      DATA_FORMAT_R10X6G10X6_UNORM_2PACK16 => 192,
      DATA_FORMAT_R10X6G10X6B10X6A10X6_UNORM_4PACK16 => 193,
      DATA_FORMAT_G10X6B10X6G10X6R10X6_422_UNORM_4PACK16 => 194,
      DATA_FORMAT_B10X6G10X6R10X6G10X6_422_UNORM_4PACK16 => 195,
      DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_420_UNORM_3PACK16 => 196,
      DATA_FORMAT_G10X6_B10X6R10X6_2PLANE_420_UNORM_3PACK16 => 197,
      DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_422_UNORM_3PACK16 => 198,
      DATA_FORMAT_G10X6_B10X6R10X6_2PLANE_422_UNORM_3PACK16 => 199,
      DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_444_UNORM_3PACK16 => 200,
      DATA_FORMAT_R12X4_UNORM_PACK16 => 201,
      DATA_FORMAT_R12X4G12X4_UNORM_2PACK16 => 202,
      DATA_FORMAT_R12X4G12X4B12X4A12X4_UNORM_4PACK16 => 203,
      DATA_FORMAT_G12X4B12X4G12X4R12X4_422_UNORM_4PACK16 => 204,
      DATA_FORMAT_B12X4G12X4R12X4G12X4_422_UNORM_4PACK16 => 205,
      DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_420_UNORM_3PACK16 => 206,
      DATA_FORMAT_G12X4_B12X4R12X4_2PLANE_420_UNORM_3PACK16 => 207,
      DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_422_UNORM_3PACK16 => 208,
      DATA_FORMAT_G12X4_B12X4R12X4_2PLANE_422_UNORM_3PACK16 => 209,
      DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_444_UNORM_3PACK16 => 210,
      DATA_FORMAT_G16B16G16R16_422_UNORM => 211,
      DATA_FORMAT_B16G16R16G16_422_UNORM => 212,
      DATA_FORMAT_G16_B16_R16_3PLANE_420_UNORM => 213,
      DATA_FORMAT_G16_B16R16_2PLANE_420_UNORM => 214,
      DATA_FORMAT_G16_B16_R16_3PLANE_422_UNORM => 215,
      DATA_FORMAT_G16_B16R16_2PLANE_422_UNORM => 216,
      DATA_FORMAT_G16_B16_R16_3PLANE_444_UNORM => 217,
      DATA_FORMAT_ASTC_4x4_SFLOAT_BLOCK => 218,
      DATA_FORMAT_ASTC_5x4_SFLOAT_BLOCK => 219,
      DATA_FORMAT_ASTC_5x5_SFLOAT_BLOCK => 220,
      DATA_FORMAT_ASTC_6x5_SFLOAT_BLOCK => 221,
      DATA_FORMAT_ASTC_6x6_SFLOAT_BLOCK => 222,
      DATA_FORMAT_ASTC_8x5_SFLOAT_BLOCK => 223,
      DATA_FORMAT_ASTC_8x6_SFLOAT_BLOCK => 224,
      DATA_FORMAT_ASTC_8x8_SFLOAT_BLOCK => 225,
      DATA_FORMAT_ASTC_10x5_SFLOAT_BLOCK => 226,
      DATA_FORMAT_ASTC_10x6_SFLOAT_BLOCK => 227,
      DATA_FORMAT_ASTC_10x8_SFLOAT_BLOCK => 228,
      DATA_FORMAT_ASTC_10x10_SFLOAT_BLOCK => 229,
      DATA_FORMAT_ASTC_12x10_SFLOAT_BLOCK => 230,
      DATA_FORMAT_ASTC_12x12_SFLOAT_BLOCK => 231,
      DATA_FORMAT_MAX => 232);
   for DataFormat'Size use 64;

   type BarrierMask is new Interfaces.Unsigned_64;
   --  Vertex shader barrier mask.
   BARRIER_MASK_VERTEX       : constant BarrierMask := 1;
   --  Compute barrier mask.
   BARRIER_MASK_COMPUTE      : constant BarrierMask := 2;
   --  Transfer barrier mask.
   BARRIER_MASK_TRANSFER     : constant BarrierMask := 4;
   --  Fragment shader barrier mask.
   BARRIER_MASK_FRAGMENT     : constant BarrierMask := 8;
   --  Raster barrier mask (vertex and fragment). Equivalent to BARRIER_MASK_VERTEX | BARRIER_MASK_FRAGMENT.
   BARRIER_MASK_RASTER       : constant BarrierMask := 9;
   --  Barrier mask for all types (vertex, fragment, compute, transfer).
   BARRIER_MASK_ALL_BARRIERS : constant BarrierMask := 32767;
   --  No barrier for any type.
   BARRIER_MASK_NO_BARRIER   : constant BarrierMask := 32768;

   type TextureType is
      --  1-dimensional texture.
     (TEXTURE_TYPE_1D,
      --  2-dimensional texture.
      TEXTURE_TYPE_2D,
      --  3-dimensional texture.
      TEXTURE_TYPE_3D,
      --  Cubemap texture.
      TEXTURE_TYPE_CUBE,
      --  Array of 1-dimensional textures.
      TEXTURE_TYPE_1D_ARRAY,
      --  Array of 2-dimensional textures.
      TEXTURE_TYPE_2D_ARRAY,
      --  Array of Cubemap textures.
      TEXTURE_TYPE_CUBE_ARRAY,
      --  Represents the size of the TextureType enum.
      TEXTURE_TYPE_MAX);
   for TextureType use
     (TEXTURE_TYPE_1D => 0,
      TEXTURE_TYPE_2D => 1,
      TEXTURE_TYPE_3D => 2,
      TEXTURE_TYPE_CUBE => 3,
      TEXTURE_TYPE_1D_ARRAY => 4,
      TEXTURE_TYPE_2D_ARRAY => 5,
      TEXTURE_TYPE_CUBE_ARRAY => 6,
      TEXTURE_TYPE_MAX => 7);
   for TextureType'Size use 64;

   type TextureSamples is
      --  Perform 1 texture sample (this is the fastest but lowest-quality for antialiasing).
     (TEXTURE_SAMPLES_1,
      --  Perform 2 texture samples.
      TEXTURE_SAMPLES_2,
      --  Perform 4 texture samples.
      TEXTURE_SAMPLES_4,
      --  Perform 8 texture samples. Not supported on mobile GPUs (including Apple Silicon).
      TEXTURE_SAMPLES_8,
      --  Perform 16 texture samples. Not supported on mobile GPUs and many desktop GPUs.
      TEXTURE_SAMPLES_16,
      --  Perform 32 texture samples. Not supported on most GPUs.
      TEXTURE_SAMPLES_32,
      --  Perform 64 texture samples (this is the slowest but highest-quality for antialiasing). Not supported
      --  on most GPUs.
      TEXTURE_SAMPLES_64,
      --  Represents the size of the TextureSamples enum.
      TEXTURE_SAMPLES_MAX);
   for TextureSamples use
     (TEXTURE_SAMPLES_1 => 0,
      TEXTURE_SAMPLES_2 => 1,
      TEXTURE_SAMPLES_4 => 2,
      TEXTURE_SAMPLES_8 => 3,
      TEXTURE_SAMPLES_16 => 4,
      TEXTURE_SAMPLES_32 => 5,
      TEXTURE_SAMPLES_64 => 6,
      TEXTURE_SAMPLES_MAX => 7);
   for TextureSamples'Size use 64;

   type TextureUsageBits is new Interfaces.Unsigned_64;
   --  Texture can be sampled.
   TEXTURE_USAGE_SAMPLING_BIT                 : constant TextureUsageBits := 1;
   --  Texture can be used as a color attachment in a framebuffer.
   TEXTURE_USAGE_COLOR_ATTACHMENT_BIT         : constant TextureUsageBits := 2;
   --  Texture can be used as a depth/stencil attachment in a framebuffer.
   TEXTURE_USAGE_DEPTH_STENCIL_ATTACHMENT_BIT : constant TextureUsageBits := 4;
   --  Texture can be used as a storage image
   --  (https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#descriptorsets-storageimage).
   TEXTURE_USAGE_STORAGE_BIT                  : constant TextureUsageBits := 8;
   --  Texture can be used as a storage image
   --  (https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#descriptorsets-storageimage)
   --  with support for atomic operations.
   TEXTURE_USAGE_STORAGE_ATOMIC_BIT           : constant TextureUsageBits := 16;
   --  Texture can be read back on the CPU using Texture_Get_Data faster than without this bit, since it is
   --  always kept in the system memory.
   TEXTURE_USAGE_CPU_READ_BIT                 : constant TextureUsageBits := 32;
   --  Texture can be updated using Texture_Update.
   TEXTURE_USAGE_CAN_UPDATE_BIT               : constant TextureUsageBits := 64;
   --  Texture can be a source for Texture_Copy.
   TEXTURE_USAGE_CAN_COPY_FROM_BIT            : constant TextureUsageBits := 128;
   --  Texture can be a destination for Texture_Copy.
   TEXTURE_USAGE_CAN_COPY_TO_BIT              : constant TextureUsageBits := 256;
   --  Texture can be used as a input attachment
   --  (https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#descriptorsets-inputattachment)
   --  in a framebuffer.
   TEXTURE_USAGE_INPUT_ATTACHMENT_BIT         : constant TextureUsageBits := 512;
   --  Texture can be used as a depth/stencil resolve attachment in a framebuffer.
   TEXTURE_USAGE_DEPTH_RESOLVE_ATTACHMENT_BIT : constant TextureUsageBits := 4096;

   type TextureSwizzle is
      --  Return the sampled value as-is.
     (TEXTURE_SWIZZLE_IDENTITY,
      --  Always return 0.0 when sampling.
      TEXTURE_SWIZZLE_ZERO,
      --  Always return 1.0 when sampling.
      TEXTURE_SWIZZLE_ONE,
      --  Sample the red color channel.
      TEXTURE_SWIZZLE_R,
      --  Sample the green color channel.
      TEXTURE_SWIZZLE_G,
      --  Sample the blue color channel.
      TEXTURE_SWIZZLE_B,
      --  Sample the alpha channel.
      TEXTURE_SWIZZLE_A,
      --  Represents the size of the TextureSwizzle enum.
      TEXTURE_SWIZZLE_MAX);
   for TextureSwizzle use
     (TEXTURE_SWIZZLE_IDENTITY => 0,
      TEXTURE_SWIZZLE_ZERO => 1,
      TEXTURE_SWIZZLE_ONE => 2,
      TEXTURE_SWIZZLE_R => 3,
      TEXTURE_SWIZZLE_G => 4,
      TEXTURE_SWIZZLE_B => 5,
      TEXTURE_SWIZZLE_A => 6,
      TEXTURE_SWIZZLE_MAX => 7);
   for TextureSwizzle'Size use 64;

   type TextureSliceType is
      --  2-dimensional texture slice.
     (TEXTURE_SLICE_2D,
      --  Cubemap texture slice.
      TEXTURE_SLICE_CUBEMAP,
      --  3-dimensional texture slice.
      TEXTURE_SLICE_3D,
      --  2-dimensional texture array slice.
      TEXTURE_SLICE_2D_ARRAY);
   for TextureSliceType use
     (TEXTURE_SLICE_2D => 0,
      TEXTURE_SLICE_CUBEMAP => 1,
      TEXTURE_SLICE_3D => 2,
      TEXTURE_SLICE_2D_ARRAY => 3);
   for TextureSliceType'Size use 64;

   type SamplerFilter is
      --  Nearest-neighbor sampler filtering. Sampling at higher resolutions than the source will result in a
      --  pixelated look.
     (SAMPLER_FILTER_NEAREST,
      --  Bilinear sampler filtering. Sampling at higher resolutions than the source will result in a blurry
      --  look.
      SAMPLER_FILTER_LINEAR);
   for SamplerFilter use
     (SAMPLER_FILTER_NEAREST => 0,
      SAMPLER_FILTER_LINEAR => 1);
   for SamplerFilter'Size use 64;

   type SamplerRepeatMode is
      --  Sample with repeating enabled.
     (SAMPLER_REPEAT_MODE_REPEAT,
      --  Sample with mirrored repeating enabled. When sampling outside the [0.0, 1.0] range, return a
      --  mirrored version of the sampler. This mirrored version is mirrored again if sampling further away,
      --  with the pattern repeating indefinitely.
      SAMPLER_REPEAT_MODE_MIRRORED_REPEAT,
      --  Sample with repeating disabled. When sampling outside the [0.0, 1.0] range, return the color of the
      --  last pixel on the edge.
      SAMPLER_REPEAT_MODE_CLAMP_TO_EDGE,
      --  Sample with repeating disabled. When sampling outside the [0.0, 1.0] range, return the specified
      --  RDSamplerState.border_color.
      SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER,
      --  Sample with mirrored repeating enabled, but only once. When sampling in the [-1.0, 0.0] range,
      --  return a mirrored version of the sampler. When sampling outside the [-1.0, 1.0] range, return the
      --  color of the last pixel on the edge.
      SAMPLER_REPEAT_MODE_MIRROR_CLAMP_TO_EDGE,
      --  Represents the size of the SamplerRepeatMode enum.
      SAMPLER_REPEAT_MODE_MAX);
   for SamplerRepeatMode use
     (SAMPLER_REPEAT_MODE_REPEAT => 0,
      SAMPLER_REPEAT_MODE_MIRRORED_REPEAT => 1,
      SAMPLER_REPEAT_MODE_CLAMP_TO_EDGE => 2,
      SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER => 3,
      SAMPLER_REPEAT_MODE_MIRROR_CLAMP_TO_EDGE => 4,
      SAMPLER_REPEAT_MODE_MAX => 5);
   for SamplerRepeatMode'Size use 64;

   type SamplerBorderColor is
      --  Return a floating-point transparent black color when sampling outside the [0.0, 1.0] range. Only
      --  effective if the sampler repeat mode is SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER.
     (SAMPLER_BORDER_COLOR_FLOAT_TRANSPARENT_BLACK,
      --  Return an integer transparent black color when sampling outside the [0.0, 1.0] range. Only effective
      --  if the sampler repeat mode is SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER.
      SAMPLER_BORDER_COLOR_INT_TRANSPARENT_BLACK,
      --  Return a floating-point opaque black color when sampling outside the [0.0, 1.0] range. Only
      --  effective if the sampler repeat mode is SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER.
      SAMPLER_BORDER_COLOR_FLOAT_OPAQUE_BLACK,
      --  Return an integer opaque black color when sampling outside the [0.0, 1.0] range. Only effective if
      --  the sampler repeat mode is SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER.
      SAMPLER_BORDER_COLOR_INT_OPAQUE_BLACK,
      --  Return a floating-point opaque white color when sampling outside the [0.0, 1.0] range. Only
      --  effective if the sampler repeat mode is SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER.
      SAMPLER_BORDER_COLOR_FLOAT_OPAQUE_WHITE,
      --  Return an integer opaque white color when sampling outside the [0.0, 1.0] range. Only effective if
      --  the sampler repeat mode is SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER.
      SAMPLER_BORDER_COLOR_INT_OPAQUE_WHITE,
      --  Represents the size of the SamplerBorderColor enum.
      SAMPLER_BORDER_COLOR_MAX);
   for SamplerBorderColor use
     (SAMPLER_BORDER_COLOR_FLOAT_TRANSPARENT_BLACK => 0,
      SAMPLER_BORDER_COLOR_INT_TRANSPARENT_BLACK => 1,
      SAMPLER_BORDER_COLOR_FLOAT_OPAQUE_BLACK => 2,
      SAMPLER_BORDER_COLOR_INT_OPAQUE_BLACK => 3,
      SAMPLER_BORDER_COLOR_FLOAT_OPAQUE_WHITE => 4,
      SAMPLER_BORDER_COLOR_INT_OPAQUE_WHITE => 5,
      SAMPLER_BORDER_COLOR_MAX => 6);
   for SamplerBorderColor'Size use 64;

   type VertexFrequency is
      --  Vertex attribute addressing is a function of the vertex. This is used to specify the rate at which
      --  vertex attributes are pulled from buffers.
     (VERTEX_FREQUENCY_VERTEX,
      --  Vertex attribute addressing is a function of the instance index. This is used to specify the rate at
      --  which vertex attributes are pulled from buffers.
      VERTEX_FREQUENCY_INSTANCE);
   for VertexFrequency use
     (VERTEX_FREQUENCY_VERTEX => 0,
      VERTEX_FREQUENCY_INSTANCE => 1);
   for VertexFrequency'Size use 64;

   type IndexBufferFormat is
      --  Index buffer in 16-bit unsigned integer format. This limits the maximum index that can be specified
      --  to 65535.
     (INDEX_BUFFER_FORMAT_UINT16,
      --  Index buffer in 32-bit unsigned integer format. This limits the maximum index that can be specified
      --  to 4294967295.
      INDEX_BUFFER_FORMAT_UINT32);
   for IndexBufferFormat use
     (INDEX_BUFFER_FORMAT_UINT16 => 0,
      INDEX_BUFFER_FORMAT_UINT32 => 1);
   for IndexBufferFormat'Size use 64;

   type StorageBufferUsage is new Interfaces.Unsigned_64;
   STORAGE_BUFFER_USAGE_DISPATCH_INDIRECT : constant StorageBufferUsage := 1;

   type BufferCreationBits is new Interfaces.Unsigned_64;
   --  Optionally, set this flag if you wish to use Buffer_Get_Device_Address functionality. You must first check
   --  the GPU supports it:
   --
   --    rd = RenderingServer.get_rendering_device()
   --
   --    if rd.has_feature(RenderingDevice.SUPPORTS_BUFFER_DEVICE_ADDRESS):
   --        storage_buffer = rd.storage_buffer_create(bytes.size(), bytes, RenderingDevice.STORAGE_BUFFER_USAGE_SHADER_
   --  DEVICE_ADDRESS)
   --        storage_buffer_address = rd.buffer_get_device_address(storage_buffer)
   BUFFER_CREATION_DEVICE_ADDRESS_BIT                               : constant BufferCreationBits := 1;
   --  Set this flag so that it is created as storage. This is useful if Compute Shaders need access (for reading
   --  or writing) to the buffer, e.g. skeletal animations are processed in Compute Shaders which need access to
   --  vertex buffers, to be later consumed by vertex shaders as part of the regular rasterization pipeline.
   BUFFER_CREATION_AS_STORAGE_BIT                                   : constant BufferCreationBits := 2;
   --  Allows usage of this buffer as input data for an acceleration structure build operation. You must first
   --  check that the GPU supports it:
   --
   --    rd = RenderingServer.get_rendering_device()
   --
   --    if rd.has_feature(RenderingDevice.SUPPORTS_RAYTRACING_PIPELINE):
   --        storage_buffer = rd.storage_buffer_create(bytes.size(), bytes, RenderingDevice.BUFFER_CREATION_ACCELERATION
   --  _STRUCTURE_BUILD_INPUT_READ_ONLY_BIT)
   BUFFER_CREATION_ACCELERATION_STRUCTURE_BUILD_INPUT_READ_ONLY_BIT : constant BufferCreationBits := 8;

   type AccelerationStructureFlagBits is new Interfaces.Unsigned_64;
   --  Allows the acceleration structure to be updated after it has been built.
   ACCELERATION_STRUCTURE_ALLOW_UPDATE_BIT      : constant AccelerationStructureFlagBits := 1;
   --  Allows the acceleration structure to be compacted to reduce memory usage after it has been built.
   ACCELERATION_STRUCTURE_ALLOW_COMPACTION_BIT  : constant AccelerationStructureFlagBits := 2;
   --  Prioritizes ray traversal performance over build performance when building the acceleration structure.
   ACCELERATION_STRUCTURE_PREFER_FAST_TRACE_BIT : constant AccelerationStructureFlagBits := 4;
   --  Prioritizes build performance over ray traversal performance when building the acceleration structure.
   ACCELERATION_STRUCTURE_PREFER_FAST_BUILD_BIT : constant AccelerationStructureFlagBits := 8;
   --  Reduces the memory usage of the acceleration structure, potentially at the cost of reduced ray traversal
   --  performance.
   ACCELERATION_STRUCTURE_LOW_MEMORY_BIT        : constant AccelerationStructureFlagBits := 16;

   type AccelerationStructureGeometryFlagBits is new Interfaces.Unsigned_64;
   --  An opaque geometry does not invoke the any hit shaders.
   ACCELERATION_STRUCTURE_GEOMETRY_OPAQUE_BIT                          :
       constant AccelerationStructureGeometryFlagBits := 1;
   --  This geometry only calls the any hit shader a single time for each primitive.
   ACCELERATION_STRUCTURE_GEOMETRY_NO_DUPLICATE_ANY_HIT_INVOCATION_BIT :
       constant AccelerationStructureGeometryFlagBits := 2;

   type AccelerationStructureInstanceFlagBits is new Interfaces.Unsigned_64;
   --  Disables triangle face culling for this instance during ray traversal.
   ACCELERATION_STRUCTURE_INSTANCE_TRIANGLE_FACING_CULL_DISABLE_BIT : constant AccelerationStructureInstanceFlagBits :=
     1;
   --  Flips the triangle facing direction for this instance during ray traversal.
   ACCELERATION_STRUCTURE_INSTANCE_TRIANGLE_FLIP_FACING_BIT         : constant AccelerationStructureInstanceFlagBits :=
     2;
   --  Forces all geometries in this instance to be treated as opaque, preventing any hit shaders from being
   --  invoked.
   ACCELERATION_STRUCTURE_INSTANCE_FORCE_OPAQUE_BIT                 : constant AccelerationStructureInstanceFlagBits :=
     4;
   --  Forces all geometries in this instance to be treated as non-opaque, allowing any hit shaders to be
   --  invoked.
   ACCELERATION_STRUCTURE_INSTANCE_FORCE_NO_OPAQUE_BIT              : constant AccelerationStructureInstanceFlagBits :=
     8;

   type UniformType is
      --  Sampler uniform.
     (UNIFORM_TYPE_SAMPLER,
      --  Sampler uniform with a texture.
      UNIFORM_TYPE_SAMPLER_WITH_TEXTURE,
      --  Texture uniform.
      UNIFORM_TYPE_TEXTURE,
      --  Image uniform.
      UNIFORM_TYPE_IMAGE,
      --  Texture buffer uniform.
      UNIFORM_TYPE_TEXTURE_BUFFER,
      --  Sampler uniform with a texture buffer.
      UNIFORM_TYPE_SAMPLER_WITH_TEXTURE_BUFFER,
      --  Image buffer uniform.
      UNIFORM_TYPE_IMAGE_BUFFER,
      --  Uniform buffer uniform.
      UNIFORM_TYPE_UNIFORM_BUFFER,
      --  Storage buffer (https://vkguide.dev/docs/chapter-4/storage_buffers/) uniform.
      UNIFORM_TYPE_STORAGE_BUFFER,
      --  Input attachment uniform.
      UNIFORM_TYPE_INPUT_ATTACHMENT,
      --  Same as UNIFORM_TYPE_UNIFORM_BUFFER but for buffers created with
      --  BUFFER_CREATION_DYNAMIC_PERSISTENT_BIT.
      --  Note: This flag is not available to GD users due to being too dangerous (i.e. wrong usage can result
      --  in visual glitches).
      --  It's exposed in case GD users receive a buffer created with such flag from Godot.
      UNIFORM_TYPE_UNIFORM_BUFFER_DYNAMIC,
      --  Same as UNIFORM_TYPE_STORAGE_BUFFER but for buffers created with
      --  BUFFER_CREATION_DYNAMIC_PERSISTENT_BIT.
      --  Note: This flag is not available to GD users due to being too dangerous (i.e. wrong usage can result
      --  in visual glitches).
      --  It's exposed in case GD users receive a buffer created with such flag from Godot.
      UNIFORM_TYPE_STORAGE_BUFFER_DYNAMIC,
      --  Acceleration structure uniform.
      UNIFORM_TYPE_ACCELERATION_STRUCTURE,
      --  Represents the size of the UniformType enum.
      UNIFORM_TYPE_MAX);
   for UniformType use
     (UNIFORM_TYPE_SAMPLER => 0,
      UNIFORM_TYPE_SAMPLER_WITH_TEXTURE => 1,
      UNIFORM_TYPE_TEXTURE => 2,
      UNIFORM_TYPE_IMAGE => 3,
      UNIFORM_TYPE_TEXTURE_BUFFER => 4,
      UNIFORM_TYPE_SAMPLER_WITH_TEXTURE_BUFFER => 5,
      UNIFORM_TYPE_IMAGE_BUFFER => 6,
      UNIFORM_TYPE_UNIFORM_BUFFER => 7,
      UNIFORM_TYPE_STORAGE_BUFFER => 8,
      UNIFORM_TYPE_INPUT_ATTACHMENT => 9,
      UNIFORM_TYPE_UNIFORM_BUFFER_DYNAMIC => 10,
      UNIFORM_TYPE_STORAGE_BUFFER_DYNAMIC => 11,
      UNIFORM_TYPE_ACCELERATION_STRUCTURE => 12,
      UNIFORM_TYPE_MAX => 13);
   for UniformType'Size use 64;

   type RenderPrimitive is
      --  Point rendering primitive (with constant size, regardless of distance from camera).
     (RENDER_PRIMITIVE_POINTS,
      --  Line list rendering primitive. Lines are drawn separated from each other.
      RENDER_PRIMITIVE_LINES,
      --  Line list rendering primitive with adjacency. (https://registry.khronos.org/vulkan/specs/1.3-extensi
      --  ons/html/vkspec.html#drawing-line-lists-with-adjacency)
      --  Note: Adjacency is only useful with geometry shaders, which Godot does not expose.
      RENDER_PRIMITIVE_LINES_WITH_ADJACENCY,
      --  Line strip rendering primitive. Lines drawn are connected to the previous vertex.
      RENDER_PRIMITIVE_LINESTRIPS,
      --  Line strip rendering primitive with adjacency. (https://registry.khronos.org/vulkan/specs/1.3-extens
      --  ions/html/vkspec.html#drawing-line-strips-with-adjacency)
      --  Note: Adjacency is only useful with geometry shaders, which Godot does not expose.
      RENDER_PRIMITIVE_LINESTRIPS_WITH_ADJACENCY,
      --  Triangle list rendering primitive. Triangles are drawn separated from each other.
      RENDER_PRIMITIVE_TRIANGLES,
      --  Triangle list rendering primitive with adjacency. (https://registry.khronos.org/vulkan/specs/1.3-ext
      --  ensions/html/vkspec.html#drawing-triangle-lists-with-adjacency)
      --  Note: Adjacency is only useful with geometry shaders, which Godot does not expose.
      RENDER_PRIMITIVE_TRIANGLES_WITH_ADJACENCY,
      --  Triangle strip rendering primitive. Triangles drawn are connected to the previous triangle.
      RENDER_PRIMITIVE_TRIANGLE_STRIPS,
      --  Triangle strip rendering primitive with adjacency. (https://registry.khronos.org/vulkan/specs/1.3-ex
      --  tensions/html/vkspec.html#drawing-triangle-strips-with-adjacency)
      --  Note: Adjacency is only useful with geometry shaders, which Godot does not expose.
      RENDER_PRIMITIVE_TRIANGLE_STRIPS_WITH_AJACENCY,
      --  Triangle strip rendering primitive with primitive restart enabled. Triangles drawn are connected to
      --  the previous triangle, but a primitive restart index can be specified before drawing to create a
      --  second triangle strip after the specified index.
      --  Note: Only compatible with indexed draws.
      RENDER_PRIMITIVE_TRIANGLE_STRIPS_WITH_RESTART_INDEX,
      --  Tessellation patch rendering primitive. Only useful with tessellation shaders, which can be used to
      --  deform these patches.
      RENDER_PRIMITIVE_TESSELATION_PATCH,
      --  Represents the size of the RenderPrimitive enum.
      RENDER_PRIMITIVE_MAX);
   for RenderPrimitive use
     (RENDER_PRIMITIVE_POINTS => 0,
      RENDER_PRIMITIVE_LINES => 1,
      RENDER_PRIMITIVE_LINES_WITH_ADJACENCY => 2,
      RENDER_PRIMITIVE_LINESTRIPS => 3,
      RENDER_PRIMITIVE_LINESTRIPS_WITH_ADJACENCY => 4,
      RENDER_PRIMITIVE_TRIANGLES => 5,
      RENDER_PRIMITIVE_TRIANGLES_WITH_ADJACENCY => 6,
      RENDER_PRIMITIVE_TRIANGLE_STRIPS => 7,
      RENDER_PRIMITIVE_TRIANGLE_STRIPS_WITH_AJACENCY => 8,
      RENDER_PRIMITIVE_TRIANGLE_STRIPS_WITH_RESTART_INDEX => 9,
      RENDER_PRIMITIVE_TESSELATION_PATCH => 10,
      RENDER_PRIMITIVE_MAX => 11);
   for RenderPrimitive'Size use 64;

   type PolygonCullMode is
      --  Do not use polygon front face or backface culling.
     (POLYGON_CULL_DISABLED,
      --  Use polygon frontface culling (faces pointing towards the camera are hidden).
      POLYGON_CULL_FRONT,
      --  Use polygon backface culling (faces pointing away from the camera are hidden).
      POLYGON_CULL_BACK);
   for PolygonCullMode use
     (POLYGON_CULL_DISABLED => 0,
      POLYGON_CULL_FRONT => 1,
      POLYGON_CULL_BACK => 2);
   for PolygonCullMode'Size use 64;

   type PolygonFrontFace is
      --  Clockwise winding order to determine which face of a polygon is its front face.
     (POLYGON_FRONT_FACE_CLOCKWISE,
      --  Counter-clockwise winding order to determine which face of a polygon is its front face.
      POLYGON_FRONT_FACE_COUNTER_CLOCKWISE);
   for PolygonFrontFace use
     (POLYGON_FRONT_FACE_CLOCKWISE => 0,
      POLYGON_FRONT_FACE_COUNTER_CLOCKWISE => 1);
   for PolygonFrontFace'Size use 64;

   type StencilOperation is
      --  Keep the current stencil value.
     (STENCIL_OP_KEEP,
      --  Set the stencil value to 0.
      STENCIL_OP_ZERO,
      --  Replace the existing stencil value with the new one.
      STENCIL_OP_REPLACE,
      --  Increment the existing stencil value and clamp to the maximum representable unsigned value if
      --  reached. Stencil bits are considered as an unsigned integer.
      STENCIL_OP_INCREMENT_AND_CLAMP,
      --  Decrement the existing stencil value and clamp to the minimum value if reached. Stencil bits are
      --  considered as an unsigned integer.
      STENCIL_OP_DECREMENT_AND_CLAMP,
      --  Bitwise-invert the existing stencil value.
      STENCIL_OP_INVERT,
      --  Increment the stencil value and wrap around to 0 if reaching the maximum representable unsigned.
      --  Stencil bits are considered as an unsigned integer.
      STENCIL_OP_INCREMENT_AND_WRAP,
      --  Decrement the stencil value and wrap around to the maximum representable unsigned if reaching the
      --  minimum. Stencil bits are considered as an unsigned integer.
      STENCIL_OP_DECREMENT_AND_WRAP,
      --  Represents the size of the StencilOperation enum.
      STENCIL_OP_MAX);
   for StencilOperation use
     (STENCIL_OP_KEEP => 0,
      STENCIL_OP_ZERO => 1,
      STENCIL_OP_REPLACE => 2,
      STENCIL_OP_INCREMENT_AND_CLAMP => 3,
      STENCIL_OP_DECREMENT_AND_CLAMP => 4,
      STENCIL_OP_INVERT => 5,
      STENCIL_OP_INCREMENT_AND_WRAP => 6,
      STENCIL_OP_DECREMENT_AND_WRAP => 7,
      STENCIL_OP_MAX => 8);
   for StencilOperation'Size use 64;

   type CompareOperator is
      --  "Never" comparison (opposite of COMPARE_OP_ALWAYS).
     (COMPARE_OP_NEVER,
      --  "Less than" comparison.
      COMPARE_OP_LESS,
      --  "Equal" comparison.
      COMPARE_OP_EQUAL,
      --  "Less than or equal" comparison.
      COMPARE_OP_LESS_OR_EQUAL,
      --  "Greater than" comparison.
      COMPARE_OP_GREATER,
      --  "Not equal" comparison.
      COMPARE_OP_NOT_EQUAL,
      --  "Greater than or equal" comparison.
      COMPARE_OP_GREATER_OR_EQUAL,
      --  "Always" comparison (opposite of COMPARE_OP_NEVER).
      COMPARE_OP_ALWAYS,
      --  Represents the size of the CompareOperator enum.
      COMPARE_OP_MAX);
   for CompareOperator use
     (COMPARE_OP_NEVER => 0,
      COMPARE_OP_LESS => 1,
      COMPARE_OP_EQUAL => 2,
      COMPARE_OP_LESS_OR_EQUAL => 3,
      COMPARE_OP_GREATER => 4,
      COMPARE_OP_NOT_EQUAL => 5,
      COMPARE_OP_GREATER_OR_EQUAL => 6,
      COMPARE_OP_ALWAYS => 7,
      COMPARE_OP_MAX => 8);
   for CompareOperator'Size use 64;

   type LogicOperation is
      --  Clear logic operation (result is always 0). See also LOGIC_OP_SET.
     (LOGIC_OP_CLEAR,
      --  AND logic operation.
      LOGIC_OP_AND,
      --  AND logic operation with the destination operand being inverted. See also LOGIC_OP_AND_INVERTED.
      LOGIC_OP_AND_REVERSE,
      --  Copy logic operation (keeps the source value as-is). See also LOGIC_OP_COPY_INVERTED and
      --  LOGIC_OP_NO_OP.
      LOGIC_OP_COPY,
      --  AND logic operation with the source operand being inverted. See also LOGIC_OP_AND_REVERSE.
      LOGIC_OP_AND_INVERTED,
      --  No-op logic operation (keeps the destination value as-is). See also LOGIC_OP_COPY.
      LOGIC_OP_NO_OP,
      --  Exclusive or (XOR) logic operation.
      LOGIC_OP_XOR,
      --  OR logic operation.
      LOGIC_OP_OR,
      --  Not-OR (NOR) logic operation.
      LOGIC_OP_NOR,
      --  Not-XOR (XNOR) logic operation.
      LOGIC_OP_EQUIVALENT,
      --  Invert logic operation.
      LOGIC_OP_INVERT,
      --  OR logic operation with the destination operand being inverted. See also LOGIC_OP_OR_REVERSE.
      LOGIC_OP_OR_REVERSE,
      --  NOT logic operation (inverts the value). See also LOGIC_OP_COPY.
      LOGIC_OP_COPY_INVERTED,
      --  OR logic operation with the source operand being inverted. See also LOGIC_OP_OR_REVERSE.
      LOGIC_OP_OR_INVERTED,
      --  Not-AND (NAND) logic operation.
      LOGIC_OP_NAND,
      --  SET logic operation (result is always 1). See also LOGIC_OP_CLEAR.
      LOGIC_OP_SET,
      --  Represents the size of the LogicOperation enum.
      LOGIC_OP_MAX);
   for LogicOperation use
     (LOGIC_OP_CLEAR => 0,
      LOGIC_OP_AND => 1,
      LOGIC_OP_AND_REVERSE => 2,
      LOGIC_OP_COPY => 3,
      LOGIC_OP_AND_INVERTED => 4,
      LOGIC_OP_NO_OP => 5,
      LOGIC_OP_XOR => 6,
      LOGIC_OP_OR => 7,
      LOGIC_OP_NOR => 8,
      LOGIC_OP_EQUIVALENT => 9,
      LOGIC_OP_INVERT => 10,
      LOGIC_OP_OR_REVERSE => 11,
      LOGIC_OP_COPY_INVERTED => 12,
      LOGIC_OP_OR_INVERTED => 13,
      LOGIC_OP_NAND => 14,
      LOGIC_OP_SET => 15,
      LOGIC_OP_MAX => 16);
   for LogicOperation'Size use 64;

   type BlendFactor is
      --  Constant 0.0 blend factor.
     (BLEND_FACTOR_ZERO,
      --  Constant 1.0 blend factor.
      BLEND_FACTOR_ONE,
      --  Color blend factor is source color. Alpha blend factor is source alpha.
      BLEND_FACTOR_SRC_COLOR,
      --  Color blend factor is 1.0 - source color. Alpha blend factor is 1.0 - source alpha.
      BLEND_FACTOR_ONE_MINUS_SRC_COLOR,
      --  Color blend factor is destination color. Alpha blend factor is destination alpha.
      BLEND_FACTOR_DST_COLOR,
      --  Color blend factor is 1.0 - destination color. Alpha blend factor is 1.0 - destination alpha.
      BLEND_FACTOR_ONE_MINUS_DST_COLOR,
      --  Color and alpha blend factor is source alpha.
      BLEND_FACTOR_SRC_ALPHA,
      --  Color and alpha blend factor is 1.0 - source alpha.
      BLEND_FACTOR_ONE_MINUS_SRC_ALPHA,
      --  Color and alpha blend factor is destination alpha.
      BLEND_FACTOR_DST_ALPHA,
      --  Color and alpha blend factor is 1.0 - destination alpha.
      BLEND_FACTOR_ONE_MINUS_DST_ALPHA,
      --  Color blend factor is blend constant color. Alpha blend factor is blend constant alpha (see
      --  Draw_List_Set_Blend_Constants).
      BLEND_FACTOR_CONSTANT_COLOR,
      --  Color blend factor is 1.0 - blend constant color. Alpha blend factor is 1.0 - blend constant alpha
      --  (see Draw_List_Set_Blend_Constants).
      BLEND_FACTOR_ONE_MINUS_CONSTANT_COLOR,
      --  Color and alpha blend factor is blend constant alpha (see Draw_List_Set_Blend_Constants).
      BLEND_FACTOR_CONSTANT_ALPHA,
      --  Color and alpha blend factor is 1.0 - blend constant alpha (see Draw_List_Set_Blend_Constants).
      BLEND_FACTOR_ONE_MINUS_CONSTANT_ALPHA,
      --  Color blend factor is min(source alpha, 1.0 - destination alpha). Alpha blend factor is 1.0.
      BLEND_FACTOR_SRC_ALPHA_SATURATE,
      --  Color blend factor is second source color. Alpha blend factor is second source alpha. Only relevant
      --  for dual-source blending.
      BLEND_FACTOR_SRC1_COLOR,
      --  Color blend factor is 1.0 - second source color. Alpha blend factor is 1.0 - second source alpha.
      --  Only relevant for dual-source blending.
      BLEND_FACTOR_ONE_MINUS_SRC1_COLOR,
      --  Color and alpha blend factor is second source alpha. Only relevant for dual-source blending.
      BLEND_FACTOR_SRC1_ALPHA,
      --  Color and alpha blend factor is 1.0 - second source alpha. Only relevant for dual-source blending.
      BLEND_FACTOR_ONE_MINUS_SRC1_ALPHA,
      --  Represents the size of the BlendFactor enum.
      BLEND_FACTOR_MAX);
   for BlendFactor use
     (BLEND_FACTOR_ZERO => 0,
      BLEND_FACTOR_ONE => 1,
      BLEND_FACTOR_SRC_COLOR => 2,
      BLEND_FACTOR_ONE_MINUS_SRC_COLOR => 3,
      BLEND_FACTOR_DST_COLOR => 4,
      BLEND_FACTOR_ONE_MINUS_DST_COLOR => 5,
      BLEND_FACTOR_SRC_ALPHA => 6,
      BLEND_FACTOR_ONE_MINUS_SRC_ALPHA => 7,
      BLEND_FACTOR_DST_ALPHA => 8,
      BLEND_FACTOR_ONE_MINUS_DST_ALPHA => 9,
      BLEND_FACTOR_CONSTANT_COLOR => 10,
      BLEND_FACTOR_ONE_MINUS_CONSTANT_COLOR => 11,
      BLEND_FACTOR_CONSTANT_ALPHA => 12,
      BLEND_FACTOR_ONE_MINUS_CONSTANT_ALPHA => 13,
      BLEND_FACTOR_SRC_ALPHA_SATURATE => 14,
      BLEND_FACTOR_SRC1_COLOR => 15,
      BLEND_FACTOR_ONE_MINUS_SRC1_COLOR => 16,
      BLEND_FACTOR_SRC1_ALPHA => 17,
      BLEND_FACTOR_ONE_MINUS_SRC1_ALPHA => 18,
      BLEND_FACTOR_MAX => 19);
   for BlendFactor'Size use 64;

   type BlendOperation is
      --  Additive blending operation (source + destination).
     (BLEND_OP_ADD,
      --  Subtractive blending operation (source - destination).
      BLEND_OP_SUBTRACT,
      --  Reverse subtractive blending operation (destination - source).
      BLEND_OP_REVERSE_SUBTRACT,
      --  Minimum blending operation (keep the lowest value of the two).
      BLEND_OP_MINIMUM,
      --  Maximum blending operation (keep the highest value of the two).
      BLEND_OP_MAXIMUM,
      --  Represents the size of the BlendOperation enum.
      BLEND_OP_MAX);
   for BlendOperation use
     (BLEND_OP_ADD => 0,
      BLEND_OP_SUBTRACT => 1,
      BLEND_OP_REVERSE_SUBTRACT => 2,
      BLEND_OP_MINIMUM => 3,
      BLEND_OP_MAXIMUM => 4,
      BLEND_OP_MAX => 5);
   for BlendOperation'Size use 64;

   type PipelineDynamicStateFlags is new Interfaces.Unsigned_64;
   --  Allows dynamically changing the width of rendering lines.
   DYNAMIC_STATE_LINE_WIDTH           : constant PipelineDynamicStateFlags := 1;
   --  Allows dynamically changing the depth bias.
   DYNAMIC_STATE_DEPTH_BIAS           : constant PipelineDynamicStateFlags := 2;
   DYNAMIC_STATE_BLEND_CONSTANTS      : constant PipelineDynamicStateFlags := 4;
   DYNAMIC_STATE_DEPTH_BOUNDS         : constant PipelineDynamicStateFlags := 8;
   DYNAMIC_STATE_STENCIL_COMPARE_MASK : constant PipelineDynamicStateFlags := 16;
   DYNAMIC_STATE_STENCIL_WRITE_MASK   : constant PipelineDynamicStateFlags := 32;
   DYNAMIC_STATE_STENCIL_REFERENCE    : constant PipelineDynamicStateFlags := 64;

   type InitialAction is
      --  Load the previous contents of the framebuffer.
     (INITIAL_ACTION_LOAD,
      --  Clear the whole framebuffer or its specified region.
      INITIAL_ACTION_CLEAR,
      --  Ignore the previous contents of the framebuffer. This is the fastest option if you'll overwrite all
      --  of the pixels and don't need to read any of them.
      INITIAL_ACTION_DISCARD,
      --  Represents the size of the InitialAction enum.
      INITIAL_ACTION_MAX);
   for InitialAction use
     (INITIAL_ACTION_LOAD => 0,
      INITIAL_ACTION_CLEAR => 1,
      INITIAL_ACTION_DISCARD => 2,
      INITIAL_ACTION_MAX => 3);
   for InitialAction'Size use 64;
   INITIAL_ACTION_KEEP : constant InitialAction := INITIAL_ACTION_LOAD;
   INITIAL_ACTION_CONTINUE : constant InitialAction := INITIAL_ACTION_LOAD;
   INITIAL_ACTION_CLEAR_REGION : constant InitialAction := INITIAL_ACTION_CLEAR;
   INITIAL_ACTION_CLEAR_REGION_CONTINUE : constant InitialAction := INITIAL_ACTION_CLEAR;
   INITIAL_ACTION_DROP : constant InitialAction := INITIAL_ACTION_DISCARD;

   type FinalAction is
      --  Store the result of the draw list in the framebuffer. This is generally what you want to do.
     (FINAL_ACTION_STORE,
      --  Discard the contents of the framebuffer. This is the fastest option if you don't need to use the
      --  results of the draw list.
      FINAL_ACTION_DISCARD,
      --  Represents the size of the FinalAction enum.
      FINAL_ACTION_MAX);
   for FinalAction use
     (FINAL_ACTION_STORE => 0,
      FINAL_ACTION_DISCARD => 1,
      FINAL_ACTION_MAX => 2);
   for FinalAction'Size use 64;
   FINAL_ACTION_READ : constant FinalAction := FINAL_ACTION_STORE;
   FINAL_ACTION_CONTINUE : constant FinalAction := FINAL_ACTION_STORE;

   type ShaderStage is
      --  Vertex shader stage. This can be used to manipulate vertices from a shader (but not create new
      --  vertices).
     (SHADER_STAGE_VERTEX,
      --  Fragment shader stage (called "pixel shader" in Direct3D). This can be used to manipulate pixels
      --  from a shader.
      SHADER_STAGE_FRAGMENT,
      --  Tessellation control shader stage. This can be used to create additional geometry from a shader.
      SHADER_STAGE_TESSELATION_CONTROL,
      --  Tessellation evaluation shader stage. This can be used to create additional geometry from a shader.
      SHADER_STAGE_TESSELATION_EVALUATION,
      --  Compute shader stage. This can be used to run arbitrary computing tasks in a shader, performing them
      --  on the GPU instead of the CPU.
      SHADER_STAGE_COMPUTE,
      --  Ray generation shader stage. This can be used to generate primary rays.
      SHADER_STAGE_RAYGEN,
      --  Any hit shader stage. Invoked when ray intersections are not opaque. This can be used to specify
      --  what happens when a ray hits any of the geometry in the scene.
      SHADER_STAGE_ANY_HIT,
      --  Closest hit shader stage. This can be used to specify what happens when a ray hits the closest
      --  geometry in the scene.
      SHADER_STAGE_CLOSEST_HIT,
      --  Miss shader stage. This can be used to specify what happens if a ray does not hit anything in the
      --  scene.
      SHADER_STAGE_MISS,
      --  Intersection shader stage. The intersection shader for triangles is built-in. This can be used to
      --  compute ray intersections with primitives that are not triangles.
      SHADER_STAGE_INTERSECTION,
      --  Represents the size of the ShaderStage enum.
      SHADER_STAGE_MAX,
      --  Compute shader stage bit (see also SHADER_STAGE_COMPUTE).
      SHADER_STAGE_COMPUTE_BIT,
      --  Ray generation shader stage bit (see also SHADER_STAGE_RAYGEN).
      SHADER_STAGE_RAYGEN_BIT,
      --  Any hit shader stage bit (see also SHADER_STAGE_ANY_HIT).
      SHADER_STAGE_ANY_HIT_BIT,
      --  Closest hit shader stage bit (see also SHADER_STAGE_CLOSEST_HIT).
      SHADER_STAGE_CLOSEST_HIT_BIT,
      --  Miss shader stage bit (see also SHADER_STAGE_MISS).
      SHADER_STAGE_MISS_BIT,
      --  Intersection shader stage bit (see also SHADER_STAGE_INTERSECTION).
      SHADER_STAGE_INTERSECTION_BIT);
   for ShaderStage use
     (SHADER_STAGE_VERTEX => 0,
      SHADER_STAGE_FRAGMENT => 1,
      SHADER_STAGE_TESSELATION_CONTROL => 2,
      SHADER_STAGE_TESSELATION_EVALUATION => 3,
      SHADER_STAGE_COMPUTE => 4,
      SHADER_STAGE_RAYGEN => 5,
      SHADER_STAGE_ANY_HIT => 6,
      SHADER_STAGE_CLOSEST_HIT => 7,
      SHADER_STAGE_MISS => 8,
      SHADER_STAGE_INTERSECTION => 9,
      SHADER_STAGE_MAX => 10,
      SHADER_STAGE_COMPUTE_BIT => 16,
      SHADER_STAGE_RAYGEN_BIT => 32,
      SHADER_STAGE_ANY_HIT_BIT => 64,
      SHADER_STAGE_CLOSEST_HIT_BIT => 128,
      SHADER_STAGE_MISS_BIT => 256,
      SHADER_STAGE_INTERSECTION_BIT => 512);
   for ShaderStage'Size use 64;
   --  Vertex shader stage bit (see also SHADER_STAGE_VERTEX).
   SHADER_STAGE_VERTEX_BIT : constant ShaderStage := SHADER_STAGE_FRAGMENT;
   --  Fragment shader stage bit (see also SHADER_STAGE_FRAGMENT).
   SHADER_STAGE_FRAGMENT_BIT : constant ShaderStage := SHADER_STAGE_TESSELATION_CONTROL;
   --  Tessellation control shader stage bit (see also SHADER_STAGE_TESSELATION_CONTROL).
   SHADER_STAGE_TESSELATION_CONTROL_BIT : constant ShaderStage := SHADER_STAGE_COMPUTE;
   --  Tessellation evaluation shader stage bit (see also SHADER_STAGE_TESSELATION_EVALUATION).
   SHADER_STAGE_TESSELATION_EVALUATION_BIT : constant ShaderStage := SHADER_STAGE_MISS;

   type ShaderLanguage is
      --  Khronos' GLSL shading language (used natively by OpenGL and Vulkan). This is the language used for
      --  core Godot shaders.
     (SHADER_LANGUAGE_GLSL,
      --  Microsoft's High-Level Shading Language (used natively by Direct3D, but can also be used in Vulkan).
      SHADER_LANGUAGE_HLSL);
   for ShaderLanguage use
     (SHADER_LANGUAGE_GLSL => 0,
      SHADER_LANGUAGE_HLSL => 1);
   for ShaderLanguage'Size use 64;

   type PipelineSpecializationConstantType is
      --  Boolean specialization constant.
     (PIPELINE_SPECIALIZATION_CONSTANT_TYPE_BOOL,
      --  Integer specialization constant.
      PIPELINE_SPECIALIZATION_CONSTANT_TYPE_INT,
      --  Floating-point specialization constant.
      PIPELINE_SPECIALIZATION_CONSTANT_TYPE_FLOAT);
   for PipelineSpecializationConstantType use
     (PIPELINE_SPECIALIZATION_CONSTANT_TYPE_BOOL => 0,
      PIPELINE_SPECIALIZATION_CONSTANT_TYPE_INT => 1,
      PIPELINE_SPECIALIZATION_CONSTANT_TYPE_FLOAT => 2);
   for PipelineSpecializationConstantType'Size use 64;

   type Features is
      --  Support for MetalFX spatial upscaling.
     (SUPPORTS_METALFX_SPATIAL,
      --  Support for MetalFX temporal upscaling.
      SUPPORTS_METALFX_TEMPORAL,
      --  Features support for buffer device address extension.
      SUPPORTS_BUFFER_DEVICE_ADDRESS,
      --  Support for 32-bit image atomic operations.
      SUPPORTS_IMAGE_ATOMIC_32_BIT,
      --  Support for ray query extension.
      --  Note: This is currently only supported when using Vulkan. This is not supported on macOS and iOS
      --  (even on hardware supporting raytracing) due to MoltenVK limitations.
      SUPPORTS_RAY_QUERY,
      --  Support for raytracing pipeline extension.
      --  Note: This is currently only supported when using Vulkan. This is not supported on macOS and iOS
      --  (even on hardware supporting raytracing) due to MoltenVK limitations.
      SUPPORTS_RAYTRACING_PIPELINE,
      --  Support for high dynamic range (HDR) output.
      SUPPORTS_HDR_OUTPUT,
      --  Support for rasterization rate maps. The current implementation targets Metal on Apple platforms.
      --  This allows for foveated rendering, which is used by the visionOS XR module.
      SUPPORTS_RASTERIZATION_RATE_MAP);
   for Features use
     (SUPPORTS_METALFX_SPATIAL => 3,
      SUPPORTS_METALFX_TEMPORAL => 4,
      SUPPORTS_BUFFER_DEVICE_ADDRESS => 6,
      SUPPORTS_IMAGE_ATOMIC_32_BIT => 7,
      SUPPORTS_RAY_QUERY => 11,
      SUPPORTS_RAYTRACING_PIPELINE => 12,
      SUPPORTS_HDR_OUTPUT => 13,
      SUPPORTS_RASTERIZATION_RATE_MAP => 14);
   for Features'Size use 64;

   type Limit is
      --  Maximum number of uniform sets that can be bound at a given time.
     (LIMIT_MAX_BOUND_UNIFORM_SETS,
      --  Maximum number of color framebuffer attachments that can be used at a given time.
      LIMIT_MAX_FRAMEBUFFER_COLOR_ATTACHMENTS,
      --  Maximum number of textures that can be used per uniform set.
      LIMIT_MAX_TEXTURES_PER_UNIFORM_SET,
      --  Maximum number of samplers that can be used per uniform set.
      LIMIT_MAX_SAMPLERS_PER_UNIFORM_SET,
      --  Maximum number of storage buffers (https://vkguide.dev/docs/chapter-4/storage_buffers/) per uniform
      --  set.
      LIMIT_MAX_STORAGE_BUFFERS_PER_UNIFORM_SET,
      --  Maximum number of storage images per uniform set.
      LIMIT_MAX_STORAGE_IMAGES_PER_UNIFORM_SET,
      --  Maximum number of uniform buffers per uniform set.
      LIMIT_MAX_UNIFORM_BUFFERS_PER_UNIFORM_SET,
      --  Maximum index for an indexed draw command.
      LIMIT_MAX_DRAW_INDEXED_INDEX,
      --  Maximum height of a framebuffer (in pixels).
      LIMIT_MAX_FRAMEBUFFER_HEIGHT,
      --  Maximum width of a framebuffer (in pixels).
      LIMIT_MAX_FRAMEBUFFER_WIDTH,
      --  Maximum number of texture array layers.
      LIMIT_MAX_TEXTURE_ARRAY_LAYERS,
      --  Maximum supported 1-dimensional texture size (in pixels on a single axis).
      LIMIT_MAX_TEXTURE_SIZE_1D,
      --  Maximum supported 2-dimensional texture size (in pixels on a single axis).
      LIMIT_MAX_TEXTURE_SIZE_2D,
      --  Maximum supported 3-dimensional texture size (in pixels on a single axis).
      LIMIT_MAX_TEXTURE_SIZE_3D,
      --  Maximum supported cubemap texture size (in pixels on a single axis of a single face).
      LIMIT_MAX_TEXTURE_SIZE_CUBE,
      --  Maximum number of textures per shader stage.
      LIMIT_MAX_TEXTURES_PER_SHADER_STAGE,
      --  Maximum number of samplers per shader stage.
      LIMIT_MAX_SAMPLERS_PER_SHADER_STAGE,
      --  Maximum number of storage buffers (https://vkguide.dev/docs/chapter-4/storage_buffers/) per shader
      --  stage.
      LIMIT_MAX_STORAGE_BUFFERS_PER_SHADER_STAGE,
      --  Maximum number of storage images per shader stage.
      LIMIT_MAX_STORAGE_IMAGES_PER_SHADER_STAGE,
      --  Maximum number of uniform buffers per uniform set.
      LIMIT_MAX_UNIFORM_BUFFERS_PER_SHADER_STAGE,
      --  Maximum size of a push constant. A lot of devices are limited to 128 bytes, so try to avoid
      --  exceeding 128 bytes in push constants to ensure compatibility even if your GPU is reporting a higher
      --  value.
      LIMIT_MAX_PUSH_CONSTANT_SIZE,
      --  Maximum size of a uniform buffer.
      LIMIT_MAX_UNIFORM_BUFFER_SIZE,
      --  Maximum vertex input attribute offset.
      LIMIT_MAX_VERTEX_INPUT_ATTRIBUTE_OFFSET,
      --  Maximum number of vertex input attributes.
      LIMIT_MAX_VERTEX_INPUT_ATTRIBUTES,
      --  Maximum number of vertex input bindings.
      LIMIT_MAX_VERTEX_INPUT_BINDINGS,
      --  Maximum vertex input binding stride.
      LIMIT_MAX_VERTEX_INPUT_BINDING_STRIDE,
      --  Minimum uniform buffer offset alignment.
      LIMIT_MIN_UNIFORM_BUFFER_OFFSET_ALIGNMENT,
      --  Maximum shared memory size for compute shaders.
      LIMIT_MAX_COMPUTE_SHARED_MEMORY_SIZE,
      --  Maximum number of workgroups for compute shaders on the X axis.
      LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_X,
      --  Maximum number of workgroups for compute shaders on the Y axis.
      LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_Y,
      --  Maximum number of workgroups for compute shaders on the Z axis.
      LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_Z,
      --  Maximum number of workgroup invocations for compute shaders.
      LIMIT_MAX_COMPUTE_WORKGROUP_INVOCATIONS,
      --  Maximum workgroup size for compute shaders on the X axis.
      LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_X,
      --  Maximum workgroup size for compute shaders on the Y axis.
      LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_Y,
      --  Maximum workgroup size for compute shaders on the Z axis.
      LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_Z,
      --  Maximum viewport width (in pixels).
      LIMIT_MAX_VIEWPORT_DIMENSIONS_X,
      --  Maximum viewport height (in pixels).
      LIMIT_MAX_VIEWPORT_DIMENSIONS_Y,
      --  Returns the smallest value for ProjectSettings.rendering/scaling_3d/scale when using the MetalFX
      --  temporal upscaler.
      --  Note: The returned value is multiplied by a factor of 1000000 to preserve 6 digits of precision. It
      --  must be divided by 1000000.0 to convert the value to a floating point number.
      LIMIT_METALFX_TEMPORAL_SCALER_MIN_SCALE,
      --  Returns the largest value for ProjectSettings.rendering/scaling_3d/scale when using the MetalFX
      --  temporal upscaler.
      --  Note: The returned value is multiplied by a factor of 1000000 to preserve 6 digits of precision. It
      --  must be divided by 1000000.0 to convert the value to a floating point number.
      LIMIT_METALFX_TEMPORAL_SCALER_MAX_SCALE);
   for Limit use
     (LIMIT_MAX_BOUND_UNIFORM_SETS => 0,
      LIMIT_MAX_FRAMEBUFFER_COLOR_ATTACHMENTS => 1,
      LIMIT_MAX_TEXTURES_PER_UNIFORM_SET => 2,
      LIMIT_MAX_SAMPLERS_PER_UNIFORM_SET => 3,
      LIMIT_MAX_STORAGE_BUFFERS_PER_UNIFORM_SET => 4,
      LIMIT_MAX_STORAGE_IMAGES_PER_UNIFORM_SET => 5,
      LIMIT_MAX_UNIFORM_BUFFERS_PER_UNIFORM_SET => 6,
      LIMIT_MAX_DRAW_INDEXED_INDEX => 7,
      LIMIT_MAX_FRAMEBUFFER_HEIGHT => 8,
      LIMIT_MAX_FRAMEBUFFER_WIDTH => 9,
      LIMIT_MAX_TEXTURE_ARRAY_LAYERS => 10,
      LIMIT_MAX_TEXTURE_SIZE_1D => 11,
      LIMIT_MAX_TEXTURE_SIZE_2D => 12,
      LIMIT_MAX_TEXTURE_SIZE_3D => 13,
      LIMIT_MAX_TEXTURE_SIZE_CUBE => 14,
      LIMIT_MAX_TEXTURES_PER_SHADER_STAGE => 15,
      LIMIT_MAX_SAMPLERS_PER_SHADER_STAGE => 16,
      LIMIT_MAX_STORAGE_BUFFERS_PER_SHADER_STAGE => 17,
      LIMIT_MAX_STORAGE_IMAGES_PER_SHADER_STAGE => 18,
      LIMIT_MAX_UNIFORM_BUFFERS_PER_SHADER_STAGE => 19,
      LIMIT_MAX_PUSH_CONSTANT_SIZE => 20,
      LIMIT_MAX_UNIFORM_BUFFER_SIZE => 21,
      LIMIT_MAX_VERTEX_INPUT_ATTRIBUTE_OFFSET => 22,
      LIMIT_MAX_VERTEX_INPUT_ATTRIBUTES => 23,
      LIMIT_MAX_VERTEX_INPUT_BINDINGS => 24,
      LIMIT_MAX_VERTEX_INPUT_BINDING_STRIDE => 25,
      LIMIT_MIN_UNIFORM_BUFFER_OFFSET_ALIGNMENT => 26,
      LIMIT_MAX_COMPUTE_SHARED_MEMORY_SIZE => 27,
      LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_X => 28,
      LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_Y => 29,
      LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_Z => 30,
      LIMIT_MAX_COMPUTE_WORKGROUP_INVOCATIONS => 31,
      LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_X => 32,
      LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_Y => 33,
      LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_Z => 34,
      LIMIT_MAX_VIEWPORT_DIMENSIONS_X => 35,
      LIMIT_MAX_VIEWPORT_DIMENSIONS_Y => 36,
      LIMIT_METALFX_TEMPORAL_SCALER_MIN_SCALE => 46,
      LIMIT_METALFX_TEMPORAL_SCALER_MAX_SCALE => 47);
   for Limit'Size use 64;

   type MemoryType is
      --  Memory taken by textures.
     (MEMORY_TEXTURES,
      --  Memory taken by buffers.
      MEMORY_BUFFERS,
      --  Total memory taken. This is greater than the sum of MEMORY_TEXTURES and MEMORY_BUFFERS, as it also
      --  includes miscellaneous memory usage.
      MEMORY_TOTAL);
   for MemoryType use
     (MEMORY_TEXTURES => 0,
      MEMORY_BUFFERS => 1,
      MEMORY_TOTAL => 2);
   for MemoryType'Size use 64;

   type BreadcrumbMarker is
      --  No breadcrumb marker will be added.
     (NONE,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "REFLECTION_PROBES" for
      --  added context as to when the crash occurred.
      REFLECTION_PROBES,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "SKY_PASS" for added
      --  context as to when the crash occurred.
      SKY_PASS,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "LIGHTMAPPER_PASS" for
      --  added context as to when the crash occurred.
      LIGHTMAPPER_PASS,
      --  During a GPU crash in dev or debug mode, Godot's error message will include
      --  "SHADOW_PASS_DIRECTIONAL" for added context as to when the crash occurred.
      SHADOW_PASS_DIRECTIONAL,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "SHADOW_PASS_CUBE" for
      --  added context as to when the crash occurred.
      SHADOW_PASS_CUBE,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "OPAQUE_PASS" for added
      --  context as to when the crash occurred.
      OPAQUE_PASS,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "ALPHA_PASS" for added
      --  context as to when the crash occurred.
      ALPHA_PASS,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "TRANSPARENT_PASS" for
      --  added context as to when the crash occurred.
      TRANSPARENT_PASS,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "POST_PROCESSING_PASS"
      --  for added context as to when the crash occurred.
      POST_PROCESSING_PASS,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "BLIT_PASS" for added
      --  context as to when the crash occurred.
      BLIT_PASS,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "UI_PASS" for added
      --  context as to when the crash occurred.
      UI_PASS,
      --  During a GPU crash in dev or debug mode, Godot's error message will include "DEBUG_PASS" for added
      --  context as to when the crash occurred.
      DEBUG_PASS);
   for BreadcrumbMarker use
     (NONE => 0,
      REFLECTION_PROBES => 65536,
      SKY_PASS => 131072,
      LIGHTMAPPER_PASS => 196608,
      SHADOW_PASS_DIRECTIONAL => 262144,
      SHADOW_PASS_CUBE => 327680,
      OPAQUE_PASS => 393216,
      ALPHA_PASS => 458752,
      TRANSPARENT_PASS => 524288,
      POST_PROCESSING_PASS => 589824,
      BLIT_PASS => 655360,
      UI_PASS => 720896,
      DEBUG_PASS => 786432);
   for BreadcrumbMarker'Size use 64;

   type DrawFlags is new Interfaces.Unsigned_64;
   --  Do not clear or ignore any attachments.
   DRAW_DEFAULT_ALL       : constant DrawFlags := 0;
   --  Clear the first color attachment.
   DRAW_CLEAR_COLOR_0     : constant DrawFlags := 1;
   --  Clear the second color attachment.
   DRAW_CLEAR_COLOR_1     : constant DrawFlags := 2;
   --  Clear the third color attachment.
   DRAW_CLEAR_COLOR_2     : constant DrawFlags := 4;
   --  Clear the fourth color attachment.
   DRAW_CLEAR_COLOR_3     : constant DrawFlags := 8;
   --  Clear the fifth color attachment.
   DRAW_CLEAR_COLOR_4     : constant DrawFlags := 16;
   --  Clear the sixth color attachment.
   DRAW_CLEAR_COLOR_5     : constant DrawFlags := 32;
   --  Clear the seventh color attachment.
   DRAW_CLEAR_COLOR_6     : constant DrawFlags := 64;
   --  Clear the eighth color attachment.
   DRAW_CLEAR_COLOR_7     : constant DrawFlags := 128;
   --  Mask for clearing all color attachments.
   DRAW_CLEAR_COLOR_MASK  : constant DrawFlags := 255;
   --  Clear all color attachments.
   DRAW_CLEAR_COLOR_ALL   : constant DrawFlags := 255;
   --  Ignore the previous contents of the first color attachment.
   DRAW_IGNORE_COLOR_0    : constant DrawFlags := 256;
   --  Ignore the previous contents of the second color attachment.
   DRAW_IGNORE_COLOR_1    : constant DrawFlags := 512;
   --  Ignore the previous contents of the third color attachment.
   DRAW_IGNORE_COLOR_2    : constant DrawFlags := 1024;
   --  Ignore the previous contents of the fourth color attachment.
   DRAW_IGNORE_COLOR_3    : constant DrawFlags := 2048;
   --  Ignore the previous contents of the fifth color attachment.
   DRAW_IGNORE_COLOR_4    : constant DrawFlags := 4096;
   --  Ignore the previous contents of the sixth color attachment.
   DRAW_IGNORE_COLOR_5    : constant DrawFlags := 8192;
   --  Ignore the previous contents of the seventh color attachment.
   DRAW_IGNORE_COLOR_6    : constant DrawFlags := 16384;
   --  Ignore the previous contents of the eighth color attachment.
   DRAW_IGNORE_COLOR_7    : constant DrawFlags := 32768;
   --  Mask for ignoring all the previous contents of the color attachments.
   DRAW_IGNORE_COLOR_MASK : constant DrawFlags := 65280;
   --  Ignore the previous contents of all color attachments.
   DRAW_IGNORE_COLOR_ALL  : constant DrawFlags := 65280;
   --  Clear the depth attachment.
   DRAW_CLEAR_DEPTH       : constant DrawFlags := 65536;
   --  Ignore the previous contents of the depth attachment.
   DRAW_IGNORE_DEPTH      : constant DrawFlags := 131072;
   --  Clear the stencil attachment.
   DRAW_CLEAR_STENCIL     : constant DrawFlags := 262144;
   --  Clear all attachments.
   DRAW_CLEAR_ALL         : constant DrawFlags := 327935;
   --  Ignore the previous contents of the stencil attachment.
   DRAW_IGNORE_STENCIL    : constant DrawFlags := 524288;
   --  Ignore the previous contents of all attachments.
   DRAW_IGNORE_ALL        : constant DrawFlags := 720640;

   --  Creates a new texture. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  Note: Data takes an Array of PackedByteArrays. For TEXTURE_TYPE_1D, TEXTURE_TYPE_2D, and TEXTURE_TYPE_3D
   --  types, this array should only have one element, a PackedByteArray containing all the data for the texture.
   --  For _ARRAY and _CUBE types, the length should be the same as the number of RDTextureFormat.array_layers in
   --  Format.
   --  Note: Not to be confused with RenderingServer.Texture_2d_Create, which creates the Godot-specific
   --  Texture2D resource as opposed to the graphics API's own texture type.
   --  Godot types: Data is Array[PackedByteArray].
   function Texture_Create
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Format : Godot.RDTextureFormat.RDTextureFormat'Class;
      View   : Godot.RDTextureView.RDTextureView'Class;
      Data   : Godot.GArray := Godot.Empty) return Godot.RID;

   --  Creates a shared texture using the specified View and the texture information from With_Texture.
   --  This will be freed automatically when the With_Texture is freed.
   function Texture_Create_Shared
     (Self         : Godot.RenderingDevice.RenderingDevice;
      View         : Godot.RDTextureView.RDTextureView'Class;
      With_Texture : Godot.RID) return Godot.RID;

   --  Creates a shared texture using the specified View and the texture information from With_Texture's Layer
   --  and Mipmap. The number of included mipmaps from the original texture can be controlled using the Mipmaps
   --  parameter. The Layers parameter controls the number of included layers from the original texture for 2D
   --  texture arrays, and must be 0 for all other texture types. If Layers is 0 for a 2D texture array, Layer
   --  must also be 0, and all available layers will be included. Only relevant for textures with multiple
   --  layers, such as 3D textures, texture arrays and cubemaps. For single-layer textures, use
   --  Texture_Create_Shared.
   --  For 2D textures (which only have one layer), Layer must be 0.
   --  This will be freed automatically when the With_Texture is freed.
   function Texture_Create_Shared_From_Slice
     (Self         : Godot.RenderingDevice.RenderingDevice;
      View         : Godot.RDTextureView.RDTextureView'Class;
      With_Texture : Godot.RID;
      Layer        : Interfaces.Unsigned_32;
      Mipmap       : Interfaces.Unsigned_32;
      Mipmaps      : Interfaces.Unsigned_32 := 1;
      Slice_Type   : Godot.RenderingDevice.TextureSliceType := Godot.RenderingDevice.TEXTURE_SLICE_2D;
      Layers       : Interfaces.Unsigned_32 := 0) return Godot.RID;

   --  Returns an RID for an existing Image (VkImage) with the given Type_Value, Format, Samples, Usage_Flags,
   --  Width, Height, Depth, Layers, and Mipmaps. This can be used to allow Godot to render onto foreign images.
   function Texture_Create_From_Extension
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Type_Value  : Godot.RenderingDevice.TextureType;
      Format      : Godot.RenderingDevice.DataFormat;
      Samples     : Godot.RenderingDevice.TextureSamples;
      Usage_Flags : Godot.RenderingDevice.TextureUsageBits;
      Image       : Interfaces.Unsigned_64;
      Width       : Interfaces.Unsigned_64;
      Height      : Interfaces.Unsigned_64;
      Depth       : Interfaces.Unsigned_64;
      Layers      : Interfaces.Unsigned_64;
      Mipmaps     : Interfaces.Unsigned_64 := 1) return Godot.RID;

   --  Updates texture data with new data, replacing the previous data in place. The updated texture data must
   --  have the same dimensions and format. For 2D textures (which only have one layer), Layer must be 0. Returns
   --  @GlobalScope.OK if the update was successful, @GlobalScope.ERR_INVALID_PARAMETER otherwise.
   --  Note: Updating textures is forbidden during creation of a draw or compute list.
   --  Note: The existing Texture can't be updated while a draw list that uses it as part of a framebuffer is
   --  being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to
   --  FINAL_ACTION_CONTINUE) to update this texture.
   --  Note: The existing Texture requires the TEXTURE_USAGE_CAN_UPDATE_BIT to be updatable.
   function Texture_Update
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID;
      Layer   : Interfaces.Unsigned_32;
      Data    : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Texture_Update, raising Godot_Error unless the result is OK.
   procedure Texture_Update
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID;
      Layer   : Interfaces.Unsigned_32;
      Data    : Godot.PackedByteArray);

   --  Returns the Texture data for the specified Layer as raw binary data. For 2D textures (which only have one
   --  layer), Layer must be 0.
   --  Note: Texture can't be retrieved while a draw list that uses it as part of a framebuffer is being created.
   --  Ensure the draw list is finalized (and that the color/depth texture using it is not set to
   --  FINAL_ACTION_CONTINUE) to retrieve this texture. Otherwise, an error is printed and an empty
   --  PackedByteArray is returned.
   --  Note: Texture requires the TEXTURE_USAGE_CAN_COPY_FROM_BIT to be retrieved. Otherwise, an error is printed
   --  and an empty PackedByteArray is returned.
   --  Note: This method will block the GPU from working until the data is retrieved. Refer to
   --  Texture_Get_Data_Async for an alternative that returns the data in more performant way.
   function Texture_Get_Data
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID;
      Layer   : Interfaces.Unsigned_32) return Godot.PackedByteArray;

   --  Asynchronous version of Texture_Get_Data. RenderingDevice will call Callback in a certain amount of frames
   --  with the data the texture had at the time of the request.
   --  Note: At the moment, the delay corresponds to the amount of frames specified by
   --  ProjectSettings.rendering/rendering_device/vsync/frame_queue_size.
   --  Note: Downloading large textures can have a prohibitive cost for real-time even when using the
   --  asynchronous method due to hardware bandwidth limitations. When dealing with large resources, you can
   --  adjust settings such as
   --  ProjectSettings.rendering/rendering_device/staging_buffer/texture_download_region_size_px and
   --  ProjectSettings.rendering/rendering_device/staging_buffer/block_size_kb to improve the transfer speed at
   --  the cost of extra memory.
   --
   --    func _texture_get_data_callback(array):
   --        value = array.decode_u32(0)
   --
   --    ...
   --
   --    rd.texture_get_data_async(texture, 0, _texture_get_data_callback)
   function Texture_Get_Data_Async
     (Self     : Godot.RenderingDevice.RenderingDevice;
      Texture  : Godot.RID;
      Layer    : Interfaces.Unsigned_32;
      Callback : Godot.Callable) return Godot.Global_Scope.Error;

   --  Texture_Get_Data_Async, raising Godot_Error unless the result is OK.
   procedure Texture_Get_Data_Async
     (Self     : Godot.RenderingDevice.RenderingDevice;
      Texture  : Godot.RID;
      Layer    : Interfaces.Unsigned_32;
      Callback : Godot.Callable);

   --  Returns true if the specified Format is supported for the given Usage_Flags, false otherwise.
   function Texture_Is_Format_Supported_For_Usage
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Format      : Godot.RenderingDevice.DataFormat;
      Usage_Flags : Godot.RenderingDevice.TextureUsageBits) return Boolean;

   --  Returns true if the Texture is shared, false otherwise. See RDTextureView.
   function Texture_Is_Shared (Self : Godot.RenderingDevice.RenderingDevice; Texture : Godot.RID) return Boolean;

   --  Returns true if the Texture is valid, false otherwise.
   function Texture_Is_Valid (Self : Godot.RenderingDevice.RenderingDevice; Texture : Godot.RID) return Boolean;

   --  Updates the discardable property of Texture.
   --  If a texture is discardable, its contents do not need to be preserved between frames. This flag is only
   --  relevant when the texture is used as target in a draw list.
   --  This information is used by RenderingDevice to figure out if a texture's contents can be discarded,
   --  eliminating unnecessary writes to memory and boosting performance.
   procedure Texture_Set_Discardable
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Texture     : Godot.RID;
      Discardable : Boolean);

   --  Returns true if the Texture is discardable, false otherwise. See RDTextureFormat or
   --  Texture_Set_Discardable.
   function Texture_Is_Discardable (Self : Godot.RenderingDevice.RenderingDevice; Texture : Godot.RID) return Boolean;

   --  Copies the From_Texture to To_Texture with the specified From_Pos, To_Pos and Size coordinates. For
   --  2-dimensional textures, From_Pos and To_Pos must have a Z axis of 0, and Size must have a Z axis of 1.
   --  Source and destination mipmaps/layers must also be specified, with these parameters being 0 for textures
   --  without mipmaps or single-layer textures. Returns @GlobalScope.OK if the texture copy was successful or
   --  @GlobalScope.ERR_INVALID_PARAMETER otherwise.
   --  Note: From_Texture texture can't be copied while a draw list that uses it as part of a framebuffer is
   --  being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to
   --  FINAL_ACTION_CONTINUE) to copy this texture.
   --  Note: From_Texture texture requires the TEXTURE_USAGE_CAN_COPY_FROM_BIT to be retrieved.
   --  Note: To_Texture can't be copied while a draw list that uses it as part of a framebuffer is being created.
   --  Ensure the draw list is finalized (and that the color/depth texture using it is not set to
   --  FINAL_ACTION_CONTINUE) to copy this texture.
   --  Note: To_Texture requires the TEXTURE_USAGE_CAN_COPY_TO_BIT to be retrieved.
   --  Note: From_Texture and To_Texture must be of the same type (color or depth).
   function Texture_Copy
     (Self         : Godot.RenderingDevice.RenderingDevice;
      From_Texture : Godot.RID;
      To_Texture   : Godot.RID;
      From_Pos     : Godot.Vector3;
      To_Pos       : Godot.Vector3;
      Size         : Godot.Vector3;
      Src_Mipmap   : Interfaces.Unsigned_32;
      Dst_Mipmap   : Interfaces.Unsigned_32;
      Src_Layer    : Interfaces.Unsigned_32;
      Dst_Layer    : Interfaces.Unsigned_32) return Godot.Global_Scope.Error;

   --  Texture_Copy, raising Godot_Error unless the result is OK.
   procedure Texture_Copy
     (Self         : Godot.RenderingDevice.RenderingDevice;
      From_Texture : Godot.RID;
      To_Texture   : Godot.RID;
      From_Pos     : Godot.Vector3;
      To_Pos       : Godot.Vector3;
      Size         : Godot.Vector3;
      Src_Mipmap   : Interfaces.Unsigned_32;
      Dst_Mipmap   : Interfaces.Unsigned_32;
      Src_Layer    : Interfaces.Unsigned_32;
      Dst_Layer    : Interfaces.Unsigned_32);

   --  Clears the specified Texture by replacing all of its pixels with the specified Color. Base_Mipmap and
   --  Mipmap_Count determine which mipmaps of the texture are affected by this clear operation, while Base_Layer
   --  and Layer_Count determine which layers of a 3D texture (or texture array) are affected by this clear
   --  operation. For 2D textures (which only have one layer by design), Base_Layer must be 0 and Layer_Count
   --  must be 1.
   --  Note: Texture can't be cleared while a draw list that uses it as part of a framebuffer is being created.
   --  Ensure the draw list is finalized (and that the color/depth texture using it is not set to
   --  FINAL_ACTION_CONTINUE) to clear this texture.
   function Texture_Clear
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Texture      : Godot.RID;
      Color_Value  : Godot.Color;
      Base_Mipmap  : Interfaces.Unsigned_32;
      Mipmap_Count : Interfaces.Unsigned_32;
      Base_Layer   : Interfaces.Unsigned_32;
      Layer_Count  : Interfaces.Unsigned_32) return Godot.Global_Scope.Error;

   --  Texture_Clear, raising Godot_Error unless the result is OK.
   procedure Texture_Clear
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Texture      : Godot.RID;
      Color_Value  : Godot.Color;
      Base_Mipmap  : Interfaces.Unsigned_32;
      Mipmap_Count : Interfaces.Unsigned_32;
      Base_Layer   : Interfaces.Unsigned_32;
      Layer_Count  : Interfaces.Unsigned_32);

   --  Resolves the From_Texture texture onto To_Texture with multisample antialiasing enabled. This must be used
   --  when rendering a framebuffer for MSAA to work. Returns @GlobalScope.OK if successful,
   --  @GlobalScope.ERR_INVALID_PARAMETER otherwise.
   --  Note: From_Texture and To_Texture textures must have the same dimension, format and type (color or depth).
   --  Note: From_Texture can't be copied while a draw list that uses it as part of a framebuffer is being
   --  created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to
   --  FINAL_ACTION_CONTINUE) to resolve this texture.
   --  Note: From_Texture requires the TEXTURE_USAGE_CAN_COPY_FROM_BIT to be retrieved.
   --  Note: From_Texture must be multisampled and must also be 2D (or a slice of a 3D/cubemap texture).
   --  Note: To_Texture can't be copied while a draw list that uses it as part of a framebuffer is being created.
   --  Ensure the draw list is finalized (and that the color/depth texture using it is not set to
   --  FINAL_ACTION_CONTINUE) to resolve this texture.
   --  Note: To_Texture texture requires the TEXTURE_USAGE_CAN_COPY_TO_BIT to be retrieved.
   --  Note: To_Texture texture must not be multisampled and must also be 2D (or a slice of a 3D/cubemap
   --  texture).
   function Texture_Resolve_Multisample
     (Self         : Godot.RenderingDevice.RenderingDevice;
      From_Texture : Godot.RID;
      To_Texture   : Godot.RID) return Godot.Global_Scope.Error;

   --  Texture_Resolve_Multisample, raising Godot_Error unless the result is OK.
   procedure Texture_Resolve_Multisample
     (Self         : Godot.RenderingDevice.RenderingDevice;
      From_Texture : Godot.RID;
      To_Texture   : Godot.RID);

   --  Returns the data format used to create this texture.
   function Texture_Get_Format
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID) return Godot.RDTextureFormat.RDTextureFormat'Class;

   --  Returns the sample count that Texture_Create will use for Format. This is RDTextureFormat.samples if the
   --  driver supports that sample count for the format and usage, otherwise the nearest lower supported sample
   --  count. Use this to know the actual sample count in advance, for example when choosing a matching sample
   --  count for shaders or pipelines.
   function Texture_Get_Nearest_Supported_Samples
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Format : Godot.RDTextureFormat.RDTextureFormat'Class) return Godot.RenderingDevice.TextureSamples;

   --  Returns the internal graphics handle for this texture object. For use when communicating with third-party
   --  APIs mostly with GDExtension.
   --  Note: This function returns a uint64_t which internally maps to a GLuint (OpenGL) or VkImage (Vulkan).
   function Texture_Get_Native_Handle
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID) return Interfaces.Unsigned_64;

   --  Creates a new framebuffer format with the specified Attachments and View_Count. Returns the new
   --  framebuffer's unique framebuffer format ID.
   --  If View_Count is greater than or equal to 2, enables multiview which is used for VR rendering. This
   --  requires support for the Vulkan multiview extension.
   --  Godot types: Attachments is Array[RDAttachmentFormat].
   function Framebuffer_Format_Create
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Attachments : Godot.GArray;
      View_Count  : Interfaces.Unsigned_32 := 1) return Long_Long_Integer;

   --  Creates a multipass framebuffer format with the specified Attachments, Passes and View_Count and returns
   --  its ID. If View_Count is greater than or equal to 2, enables multiview which is used for VR rendering.
   --  This requires support for the Vulkan multiview extension.
   --  Godot types: Attachments is Array[RDAttachmentFormat]; Passes is Array[RDFramebufferPass].
   function Framebuffer_Format_Create_Multipass
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Attachments : Godot.GArray;
      Passes      : Godot.GArray;
      View_Count  : Interfaces.Unsigned_32 := 1) return Long_Long_Integer;

   --  Creates a new empty framebuffer format with the specified number of Samples and returns its ID.
   function Framebuffer_Format_Create_Empty
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Samples : Godot.RenderingDevice.TextureSamples := Godot.RenderingDevice.TEXTURE_SAMPLES_1)
     return Long_Long_Integer;

   --  Returns the number of texture samples used for the given framebuffer Format ID (returned by
   --  Framebuffer_Get_Format).
   function Framebuffer_Format_Get_Texture_Samples
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Format      : Long_Long_Integer;
      Render_Pass : Interfaces.Unsigned_32 := 0) return Godot.RenderingDevice.TextureSamples;

   --  Creates a new framebuffer. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  This will be freed automatically when any of the Textures is freed.
   --  Godot types: Textures is Array[RID].
   function Framebuffer_Create
     (Self                 : Godot.RenderingDevice.RenderingDevice;
      Textures             : Godot.GArray;
      Validate_With_Format : Long_Long_Integer := -1;
      View_Count           : Interfaces.Unsigned_32 := 1) return Godot.RID;

   --  Creates a new multipass framebuffer. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  This will be freed automatically when any of the Textures is freed.
   --  Godot types: Textures is Array[RID]; Passes is Array[RDFramebufferPass].
   function Framebuffer_Create_Multipass
     (Self                 : Godot.RenderingDevice.RenderingDevice;
      Textures             : Godot.GArray;
      Passes               : Godot.GArray;
      Validate_With_Format : Long_Long_Integer := -1;
      View_Count           : Interfaces.Unsigned_32 := 1) return Godot.RID;

   --  Creates a new empty framebuffer. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   function Framebuffer_Create_Empty
     (Self                 : Godot.RenderingDevice.RenderingDevice;
      Size                 : Godot.Vector2i;
      Samples              : Godot.RenderingDevice.TextureSamples := Godot.RenderingDevice.TEXTURE_SAMPLES_1;
      Validate_With_Format : Long_Long_Integer := -1) return Godot.RID;

   --  Returns the format ID of the framebuffer specified by the Framebuffer RID. This ID is guaranteed to be
   --  unique for the same formats and does not need to be freed.
   function Framebuffer_Get_Format
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Framebuffer : Godot.RID) return Long_Long_Integer;

   --  Returns true if the framebuffer specified by the Framebuffer RID is valid, false otherwise.
   function Framebuffer_Is_Valid
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Framebuffer : Godot.RID) return Boolean;

   --  Creates a new sampler. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   function Sampler_Create
     (Self  : Godot.RenderingDevice.RenderingDevice;
      State : Godot.RDSamplerState.RDSamplerState'Class) return Godot.RID;

   --  Returns true if implementation supports using a texture of Format with the given Sampler_Filter.
   function Sampler_Is_Format_Supported_For_Filter
     (Self           : Godot.RenderingDevice.RenderingDevice;
      Format         : Godot.RenderingDevice.DataFormat;
      Sampler_Filter : Godot.RenderingDevice.SamplerFilter) return Boolean;

   --  Creates a new vertex buffer. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   function Vertex_Buffer_Create
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Size_Bytes    : Interfaces.Unsigned_32;
      Data          : Godot.PackedByteArray := Godot.Empty;
      Creation_Bits : Godot.RenderingDevice.BufferCreationBits := Godot.RenderingDevice.BufferCreationBits (0))
     return Godot.RID;

   --  Creates a new vertex format with the specified Vertex_Descriptions. Returns a unique vertex format ID
   --  corresponding to the newly created vertex format.
   --  Godot types: Vertex_Descriptions is Array[RDVertexAttribute].
   function Vertex_Format_Create
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Vertex_Descriptions : Godot.GArray) return Long_Long_Integer;

   --  Creates a vertex array based on the specified buffers. Optionally, Offsets (in bytes) may be defined for
   --  each buffer.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  This will be freed automatically when any of the Src_Buffers is freed.
   --  Godot types: Src_Buffers is Array[RID].
   function Vertex_Array_Create
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Vertex_Count  : Interfaces.Unsigned_32;
      Vertex_Format : Long_Long_Integer;
      Src_Buffers   : Godot.GArray;
      Offsets       : Godot.PackedInt64Array := Godot.Empty) return Godot.RID;

   --  Creates a new index buffer. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   function Index_Buffer_Create
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Size_Indices        : Interfaces.Unsigned_32;
      Format              : Godot.RenderingDevice.IndexBufferFormat;
      Data                : Godot.PackedByteArray := Godot.Empty;
      Use_Restart_Indices : Boolean := False;
      Creation_Bits       : Godot.RenderingDevice.BufferCreationBits := Godot.RenderingDevice.BufferCreationBits (0))
     return Godot.RID;

   --  Creates a new index array. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  This will be freed automatically when the Index_Buffer is freed.
   function Index_Array_Create
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Index_Buffer : Godot.RID;
      Index_Offset : Interfaces.Unsigned_32;
      Index_Count  : Interfaces.Unsigned_32) return Godot.RID;

   --  Compiles a SPIR-V from the shader source code in Shader_Source and returns the SPIR-V as an RDShaderSPIRV.
   --  This intermediate language shader is portable across different GPU models and driver versions, but cannot
   --  be run directly by GPUs until compiled into a binary shader using Shader_Compile_Binary_From_Spirv.
   --  If Allow_Cache is true, make use of the shader cache generated by Godot. This avoids a potentially lengthy
   --  shader compilation step if the shader is already in cache. If Allow_Cache is false, Godot's shader cache
   --  is ignored and the shader will always be recompiled.
   function Shader_Compile_Spirv_From_Source
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Shader_Source : Godot.RDShaderSource.RDShaderSource'Class;
      Allow_Cache   : Boolean := True) return Godot.RDShaderSPIRV.RDShaderSPIRV'Class;

   --  Compiles a binary shader from Spirv_Data and returns the compiled binary data as a PackedByteArray. This
   --  compiled shader is specific to the GPU model and driver version used; it will not work on different GPU
   --  models or even different driver versions. See also Shader_Compile_Spirv_From_Source.
   --  Name is an optional human-readable name that can be given to the compiled shader for organizational
   --  purposes.
   function Shader_Compile_Binary_From_Spirv
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Spirv_Data : Godot.RDShaderSPIRV.RDShaderSPIRV'Class;
      Name       : Godot.GString := "") return Godot.PackedByteArray;

   --  Creates a new shader instance from SPIR-V intermediate code. It can be accessed with the RID that is
   --  returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  See also Shader_Compile_Spirv_From_Source and Shader_Create_From_Bytecode.
   function Shader_Create_From_Spirv
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Spirv_Data : Godot.RDShaderSPIRV.RDShaderSPIRV'Class;
      Name       : Godot.GString := "") return Godot.RID;

   --  Creates a new shader instance from a binary compiled shader. It can be accessed with the RID that is
   --  returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  See also Shader_Compile_Binary_From_Spirv and Shader_Create_From_Spirv.
   function Shader_Create_From_Bytecode
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Binary_Data     : Godot.PackedByteArray;
      Placeholder_Rid : Godot.RID := Godot.Empty) return Godot.RID;

   --  Create a placeholder RID by allocating an RID without initializing it for use in
   --  Shader_Create_From_Bytecode. This allows you to create an RID for a shader and pass it around, but defer
   --  compiling the shader to a later time.
   function Shader_Create_Placeholder (Self : Godot.RenderingDevice.RenderingDevice) return Godot.RID;

   --  Returns the internal vertex input mask. Internally, the vertex input mask is an unsigned integer
   --  consisting of the locations (specified in GLSL via. layout(location = ...)) of the input variables
   --  (specified in GLSL by the in keyword).
   function Shader_Get_Vertex_Input_Attribute_Mask
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Shader : Godot.RID) return Interfaces.Unsigned_64;

   --  Creates a new uniform buffer. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   function Uniform_Buffer_Create
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Size_Bytes    : Interfaces.Unsigned_32;
      Data          : Godot.PackedByteArray := Godot.Empty;
      Creation_Bits : Godot.RenderingDevice.BufferCreationBits := Godot.RenderingDevice.BufferCreationBits (0))
     return Godot.RID;

   --  Creates a storage buffer (https://vkguide.dev/docs/chapter-4/storage_buffers/) with the specified Data and
   --  Usage. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   function Storage_Buffer_Create
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Size_Bytes    : Interfaces.Unsigned_32;
      Data          : Godot.PackedByteArray := Godot.Empty;
      Usage         : Godot.RenderingDevice.StorageBufferUsage := Godot.RenderingDevice.StorageBufferUsage (0);
      Creation_Bits : Godot.RenderingDevice.BufferCreationBits := Godot.RenderingDevice.BufferCreationBits (0))
     return Godot.RID;

   --  Creates a new texture buffer. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   function Texture_Buffer_Create
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Size_Bytes : Interfaces.Unsigned_32;
      Format     : Godot.RenderingDevice.DataFormat;
      Data       : Godot.PackedByteArray := Godot.Empty) return Godot.RID;

   --  Creates a new uniform set. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  This will be freed automatically when the Shader or any of the RIDs in the Uniforms is freed.
   --  Godot types: Uniforms is Array[RDUniform].
   function Uniform_Set_Create
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Uniforms   : Godot.GArray;
      Shader     : Godot.RID;
      Shader_Set : Interfaces.Unsigned_32) return Godot.RID;

   --  Checks if the Uniform_Set is valid, i.e. is owned.
   function Uniform_Set_Is_Valid
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Uniform_Set : Godot.RID) return Boolean;

   --  Copies Size bytes from the Src_Buffer at Src_Offset into Dst_Buffer at Dst_Offset.
   --  Prints an error if:
   --  - Size exceeds the size of either Src_Buffer or Dst_Buffer at their corresponding offsets
   --  - a draw list is currently active (created by Draw_List_Begin)
   --  - a compute list is currently active (created by Compute_List_Begin)
   function Buffer_Copy
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Src_Buffer : Godot.RID;
      Dst_Buffer : Godot.RID;
      Src_Offset : Interfaces.Unsigned_32;
      Dst_Offset : Interfaces.Unsigned_32;
      Size       : Interfaces.Unsigned_32) return Godot.Global_Scope.Error;

   --  Buffer_Copy, raising Godot_Error unless the result is OK.
   procedure Buffer_Copy
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Src_Buffer : Godot.RID;
      Dst_Buffer : Godot.RID;
      Src_Offset : Interfaces.Unsigned_32;
      Dst_Offset : Interfaces.Unsigned_32;
      Size       : Interfaces.Unsigned_32);

   --  Updates a region of Size_Bytes bytes, starting at Offset, in the buffer, with the specified Data.
   --  Prints an error if:
   --  - the region specified by Offset + Size_Bytes exceeds the buffer
   --  - a draw list is currently active (created by Draw_List_Begin)
   --  - a compute list is currently active (created by Compute_List_Begin)
   function Buffer_Update
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Buffer     : Godot.RID;
      Offset     : Interfaces.Unsigned_32;
      Size_Bytes : Interfaces.Unsigned_32;
      Data       : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Buffer_Update, raising Godot_Error unless the result is OK.
   procedure Buffer_Update
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Buffer     : Godot.RID;
      Offset     : Interfaces.Unsigned_32;
      Size_Bytes : Interfaces.Unsigned_32;
      Data       : Godot.PackedByteArray);

   --  Clears the contents of the Buffer, clearing Size_Bytes bytes, starting at Offset.
   --  Prints an error if:
   --  - the size isn't a multiple of four
   --  - the region specified by Offset + Size_Bytes exceeds the buffer
   --  - a draw list is currently active (created by Draw_List_Begin)
   --  - a compute list is currently active (created by Compute_List_Begin)
   function Buffer_Clear
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Buffer     : Godot.RID;
      Offset     : Interfaces.Unsigned_32;
      Size_Bytes : Interfaces.Unsigned_32) return Godot.Global_Scope.Error;

   --  Buffer_Clear, raising Godot_Error unless the result is OK.
   procedure Buffer_Clear
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Buffer     : Godot.RID;
      Offset     : Interfaces.Unsigned_32;
      Size_Bytes : Interfaces.Unsigned_32);

   --  Returns a copy of the data of the specified Buffer, optionally Offset_Bytes and Size_Bytes can be set to
   --  copy only a portion of the buffer.
   --  Note: This method will block the GPU from working until the data is retrieved. Refer to
   --  Buffer_Get_Data_Async for an alternative that returns the data in more performant way.
   function Buffer_Get_Data
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Buffer       : Godot.RID;
      Offset_Bytes : Interfaces.Unsigned_32 := 0;
      Size_Bytes   : Interfaces.Unsigned_32 := 0) return Godot.PackedByteArray;

   --  Asynchronous version of Buffer_Get_Data. RenderingDevice will call Callback in a certain amount of frames
   --  with the data the buffer had at the time of the request.
   --  Note: At the moment, the delay corresponds to the amount of frames specified by
   --  ProjectSettings.rendering/rendering_device/vsync/frame_queue_size.
   --  Note: Downloading large buffers can have a prohibitive cost for real-time even when using the asynchronous
   --  method due to hardware bandwidth limitations. When dealing with large resources, you can adjust settings
   --  such as ProjectSettings.rendering/rendering_device/staging_buffer/block_size_kb to improve the transfer
   --  speed at the cost of extra memory.
   --
   --    func _buffer_get_data_callback(array):
   --        value = array.decode_u32(0)
   --
   --    ...
   --
   --    rd.buffer_get_data_async(buffer, _buffer_get_data_callback)
   function Buffer_Get_Data_Async
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Buffer       : Godot.RID;
      Callback     : Godot.Callable;
      Offset_Bytes : Interfaces.Unsigned_32 := 0;
      Size_Bytes   : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error;

   --  Buffer_Get_Data_Async, raising Godot_Error unless the result is OK.
   procedure Buffer_Get_Data_Async
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Buffer       : Godot.RID;
      Callback     : Godot.Callable;
      Offset_Bytes : Interfaces.Unsigned_32 := 0;
      Size_Bytes   : Interfaces.Unsigned_32 := 0);

   --  Returns the address of the given Buffer which can be passed to shaders in any way to access underlying
   --  data. Buffer must have been created with this feature enabled.
   --  Note: You must check that the GPU supports this functionality by calling Has_Feature with
   --  SUPPORTS_BUFFER_DEVICE_ADDRESS as a parameter.
   function Buffer_Get_Device_Address
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Buffer : Godot.RID) return Interfaces.Unsigned_64;

   --  Creates a new render pipeline. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  This will be freed automatically when the Shader is freed.
   --  Godot types: Specialization_Constants is Array[RDPipelineSpecializationConstant].
   function Render_Pipeline_Create
     (Self                     : Godot.RenderingDevice.RenderingDevice;
      Shader                   : Godot.RID;
      Framebuffer_Format       : Long_Long_Integer;
      Vertex_Format            : Long_Long_Integer;
      Primitive                : Godot.RenderingDevice.RenderPrimitive;
      Rasterization_State      : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState'Class;
      Multisample_State        : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState'Class;
      Stencil_State            : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState'Class;
      Color_Blend_State        : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState'Class;
      Dynamic_State_Flags      : Godot.RenderingDevice.PipelineDynamicStateFlags :=
        Godot.RenderingDevice.PipelineDynamicStateFlags (0);
      For_Render_Pass          : Interfaces.Unsigned_32 := 0;
      Specialization_Constants : Godot.GArray := Godot.Empty) return Godot.RID;

   --  Returns true if the render pipeline specified by the Render_Pipeline RID is valid, false otherwise.
   function Render_Pipeline_Is_Valid
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Render_Pipeline : Godot.RID) return Boolean;

   --  Creates a new compute pipeline. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  This will be freed automatically when the Shader is freed.
   --  Godot types: Specialization_Constants is Array[RDPipelineSpecializationConstant].
   function Compute_Pipeline_Create
     (Self                     : Godot.RenderingDevice.RenderingDevice;
      Shader                   : Godot.RID;
      Specialization_Constants : Godot.GArray := Godot.Empty) return Godot.RID;

   --  Returns true if the compute pipeline specified by the Compute_Pipeline RID is valid, false otherwise.
   function Compute_Pipeline_Is_Valid
     (Self             : Godot.RenderingDevice.RenderingDevice;
      Compute_Pipeline : Godot.RID) return Boolean;

   --  Creates a new raytracing pipeline. It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  Each shader must provide the required stage. All stages must use compatible pipeline layouts. The pipeline
   --  selects the required stage from each shader.
   --  Input order defines stable indices used by the API:
   --  - Raygen_Shaders is indexed in Raytracing_List_Trace_Rays.
   --  - Miss_Shaders is indexed in traceRayEXT.
   --  - Hit_Groups is indexed in Hit_Sbt_Range_Update.
   --  Godot types: Raygen_Shaders is Array[RDPipelineShader]; Miss_Shaders is Array[RDPipelineShader];
   --  Hit_Groups is Array[RDHitGroup].
   function Raytracing_Pipeline_Create
     (Self                      : Godot.RenderingDevice.RenderingDevice;
      Raygen_Shaders            : Godot.GArray;
      Miss_Shaders              : Godot.GArray;
      Hit_Groups                : Godot.GArray;
      Max_Trace_Recursion_Depth : Interfaces.Unsigned_32) return Godot.RID;

   --  Returns true if the raytracing pipeline specified by the Raytracing_Pipeline RID is valid, false
   --  otherwise.
   function Raytracing_Pipeline_Is_Valid
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Raytracing_Pipeline : Godot.RID) return Boolean;

   --  Creates a new Bottom-Level Acceleration Structure (BLAS). It can be accessed with the RID that is
   --  returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  Godot types: Geometries is Array[RDAccelerationStructureGeometry].
   function Blas_Create
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Geometries : Godot.GArray;
      Flags      : Godot.RenderingDevice.AccelerationStructureFlagBits) return Godot.RID;

   --  Creates a new Top-Level Acceleration Structure (TLAS). It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   function Tlas_Create
     (Self               : Godot.RenderingDevice.RenderingDevice;
      Max_Instance_Count : Interfaces.Unsigned_32;
      Flags              : Godot.RenderingDevice.AccelerationStructureFlagBits) return Godot.RID;

   --  Builds the Blas.
   function Blas_Build
     (Self : Godot.RenderingDevice.RenderingDevice;
      Blas : Godot.RID) return Godot.Global_Scope.Error;

   --  Blas_Build, raising Godot_Error unless the result is OK.
   procedure Blas_Build (Self : Godot.RenderingDevice.RenderingDevice; Blas : Godot.RID);

   --  Builds the Tlas. The contents of previous builds are discarded.
   --  Any BLAS provided through the RDAccelerationStructureInstance.blas member must already have been built
   --  using the Blas_Build method.
   --  The number of instances can be equal to or smaller than the maximum instance count provided in the
   --  Tlas_Create method.
   --  Note: Freeing or rebuilding any of the provided BLASes after this method invalidates the TLAS and requires
   --  it to be rebuilt.
   --  Godot types: Instances is Array[RDAccelerationStructureInstance].
   function Tlas_Build
     (Self      : Godot.RenderingDevice.RenderingDevice;
      Tlas      : Godot.RID;
      Instances : Godot.GArray) return Godot.Global_Scope.Error;

   --  Tlas_Build, raising Godot_Error unless the result is OK.
   procedure Tlas_Build
     (Self      : Godot.RenderingDevice.RenderingDevice;
      Tlas      : Godot.RID;
      Instances : Godot.GArray);

   --  Creates a new hit shader binding table (SBT). It can be accessed with the RID that is returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingDevice's Free_Rid method.
   --  This will be freed automatically when the Raytracing_Pipeline is freed.
   --  The hit SBT resizes itself as needed. Initial_Hit_Group_Capacity is used to allocate the initial backing
   --  memory.
   function Hit_Sbt_Create
     (Self                       : Godot.RenderingDevice.RenderingDevice;
      Raytracing_Pipeline        : Godot.RID;
      Initial_Hit_Group_Capacity : Interfaces.Unsigned_32) return Godot.RID;

   --  Sets a new Raytracing_Pipeline for Hit_Sbt.
   --  The new pipeline must be a superset of the previous one. Existing hit groups must keep the same order and
   --  new hit groups should be appended to the end. This preserves existing SBT entries.
   --  The previous pipeline must remain valid during the call.
   function Hit_Sbt_Set_Pipeline
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt             : Godot.RID;
      Raytracing_Pipeline : Godot.RID) return Godot.Global_Scope.Error;

   --  Hit_Sbt_Set_Pipeline, raising Godot_Error unless the result is OK.
   procedure Hit_Sbt_Set_Pipeline
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt             : Godot.RID;
      Raytracing_Pipeline : Godot.RID);

   --  Allocates a contiguous range of SBT entries from Hit_Sbt.
   --  The returned value should be assigned to RDAccelerationStructureInstance.hit_sbt_range.
   --  During ray traversal, hit group index is computed as:
   --  (geometry index in RDAccelerationStructureInstance.blas)
   --  x (SBT stride used in traceRayEXT)
   --  + (SBT offset used in traceRayEXT)
   --  + (range offset)
   --  Hit_Group_Count must be large enough to cover all SBT entries that may be indexed by this equation. This
   --  typically corresponds to:
   --  (geometry count in RDAccelerationStructureInstance.blas)
   --  x (SBT stride used in traceRayEXT)
   --  The allocated range is uninitialized and must be filled using Hit_Sbt_Range_Update.
   function Hit_Sbt_Range_Alloc
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt         : Godot.RID;
      Hit_Group_Count : Interfaces.Unsigned_32) return Long_Long_Integer;

   --  Frees a hit SBT range previously allocated with Hit_Sbt_Range_Alloc.
   --  The range must not be in use by any acceleration structure after being freed.
   function Hit_Sbt_Range_Free
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt     : Godot.RID;
      Range_Value : Long_Long_Integer) return Godot.Global_Scope.Error;

   --  Hit_Sbt_Range_Free, raising Godot_Error unless the result is OK.
   procedure Hit_Sbt_Range_Free
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt     : Godot.RID;
      Range_Value : Long_Long_Integer);

   --  Updates the contents of a hit SBT range.
   --  Hit_Group_Indices specifies indices into the hit group array provided in Raytracing_Pipeline_Create.
   --  The Offset parameter specifies where within the allocated range the writing begins. This allows partial
   --  updates of a range. However, the complete range must be fully initialized before it is used in a
   --  raytracing dispatch.
   function Hit_Sbt_Range_Update
     (Self              : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt           : Godot.RID;
      Range_Value       : Long_Long_Integer;
      Offset            : Interfaces.Unsigned_32;
      Hit_Group_Indices : Godot.PackedInt32Array) return Godot.Global_Scope.Error;

   --  Hit_Sbt_Range_Update, raising Godot_Error unless the result is OK.
   procedure Hit_Sbt_Range_Update
     (Self              : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt           : Godot.RID;
      Range_Value       : Long_Long_Integer;
      Offset            : Interfaces.Unsigned_32;
      Hit_Group_Indices : Godot.PackedInt32Array);

   --  Returns the window width matching the graphics API context for the given window ID (in pixels). Despite
   --  the parameter being named Screen, this returns the window size. See also Screen_Get_Height.
   --  Note: Only the main RenderingDevice returned by RenderingServer.Get_Rendering_Device has a width. If
   --  called on a local RenderingDevice, this method prints an error and returns INVALID_ID.
   function Screen_Get_Width (Self : Godot.RenderingDevice.RenderingDevice; Screen : Integer := 0) return Integer;

   --  Returns the window height matching the graphics API context for the given window ID (in pixels). Despite
   --  the parameter being named Screen, this returns the window size. See also Screen_Get_Width.
   --  Note: Only the main RenderingDevice returned by RenderingServer.Get_Rendering_Device has a height. If
   --  called on a local RenderingDevice, this method prints an error and returns INVALID_ID.
   function Screen_Get_Height (Self : Godot.RenderingDevice.RenderingDevice; Screen : Integer := 0) return Integer;

   --  Returns the framebuffer format of the given screen.
   --  Note: Only the main RenderingDevice returned by RenderingServer.Get_Rendering_Device has a format. If
   --  called on a local RenderingDevice, this method prints an error and returns INVALID_ID.
   function Screen_Get_Framebuffer_Format
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Screen : Integer := 0) return Long_Long_Integer;

   --  High-level variant of Draw_List_Begin, with the parameters automatically being adjusted for drawing onto
   --  the window specified by the Screen ID.
   --  Note: Cannot be used with local RenderingDevices, as these don't have a screen. If called on a local
   --  RenderingDevice, Draw_List_Begin_For_Screen returns INVALID_ID.
   function Draw_List_Begin_For_Screen
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Screen      : Integer := 0;
      Clear_Color : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 1.0)) return Long_Long_Integer;

   --  Starts a list of raster drawing commands created with the draw_* methods. The returned value should be
   --  passed to other draw_list_* functions.
   --  Multiple draw lists cannot be created at the same time; you must finish the previous draw list first using
   --  Draw_List_End.
   --  A simple drawing operation might look like this (code is not a complete example):
   --
   --    var rd = RenderingDevice.new()
   --    var clear_colors = PackedColorArray([Color(0, 0, 0, 0), Color(0, 0, 0, 0), Color(0, 0, 0, 0)])
   --    var draw_list = rd.draw_list_begin(framebuffers[i], RenderingDevice.CLEAR_COLOR_ALL, clear_colors, true, 1.0f, 
   --  true, 0, Rect2(), RenderingDevice.OPAQUE_PASS)
   --
   --    # Draw opaque.
   --    rd.draw_list_bind_render_pipeline(draw_list, raster_pipeline)
   --    rd.draw_list_bind_uniform_set(draw_list, raster_base_uniform, 0)
   --    rd.draw_list_set_push_constant(draw_list, raster_push_constant, raster_push_constant.size())
   --    rd.draw_list_draw(draw_list, false, 1, slice_triangle_count[i] * 3)
   --    # Draw wire.
   --    rd.draw_list_bind_render_pipeline(draw_list, raster_pipeline_wire)
   --    rd.draw_list_bind_uniform_set(draw_list, raster_base_uniform, 0)
   --    rd.draw_list_set_push_constant(draw_list, raster_push_constant, raster_push_constant.size())
   --    rd.draw_list_draw(draw_list, false, 1, slice_triangle_count[i] * 3)
   --
   --    rd.draw_list_end()
   --
   --  The Draw_Flags indicates if the texture attachments of the framebuffer should be cleared or ignored. Only
   --  one of the two flags can be used for each individual attachment. Ignoring an attachment means that any
   --  contents that existed before the draw list will be completely discarded, reducing the memory bandwidth
   --  used by the render pass but producing garbage results if the pixels aren't replaced. The default behavior
   --  allows the engine to figure out the right operation to use if the texture is discardable, which can result
   --  in increased performance. See RDTextureFormat or Texture_Set_Discardable.
   --  The Breadcrumb parameter can be an arbitrary 32-bit integer that is useful to diagnose GPU crashes. If
   --  Godot is built in dev or debug mode; when the GPU crashes Godot will dump all shaders that were being
   --  executed at the time of the crash and the breadcrumb is useful to diagnose what passes did those shaders
   --  belong to.
   --  It does not affect rendering behavior and can be set to 0. It is recommended to use BreadcrumbMarker
   --  enumerations for consistency but it's not required. It is also possible to use bitwise operations to add
   --  extra data. e.g.
   --
   --    rd.draw_list_begin(fb[i], RenderingDevice.CLEAR_COLOR_ALL, clear_colors, true, 1.0f, true, 0, Rect2(), Renderin
   --  gDevice.OPAQUE_PASS | 5)
   function Draw_List_Begin
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Framebuffer         : Godot.RID;
      Draw_Flags          : Godot.RenderingDevice.DrawFlags := Godot.RenderingDevice.DrawFlags (0);
      Clear_Color_Values  : Godot.PackedColorArray := Godot.Empty;
      Clear_Depth_Value   : Float := 1.0;
      Clear_Stencil_Value : Interfaces.Unsigned_32 := 0;
      Region              : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Breadcrumb          : Interfaces.Unsigned_32 := 0) return Long_Long_Integer;

   --  This method does nothing and always returns an empty PackedInt64Array.
   --  Godot types: Storage_Textures is Array[RID].
   function Draw_List_Begin_Split
     (Self                 : Godot.RenderingDevice.RenderingDevice;
      Framebuffer          : Godot.RID;
      Splits               : Interfaces.Unsigned_32;
      Initial_Color_Action : Godot.RenderingDevice.InitialAction;
      Final_Color_Action   : Godot.RenderingDevice.FinalAction;
      Initial_Depth_Action : Godot.RenderingDevice.InitialAction;
      Final_Depth_Action   : Godot.RenderingDevice.FinalAction;
      Clear_Color_Values   : Godot.PackedColorArray := Godot.Empty;
      Clear_Depth          : Float := 1.0;
      Clear_Stencil        : Interfaces.Unsigned_32 := 0;
      Region               : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Storage_Textures     : Godot.GArray := Godot.Empty) return Godot.PackedInt64Array;

   --  Sets blend constants for the specified Draw_List to Color. Blend constants are used only if the graphics
   --  pipeline is created with DYNAMIC_STATE_BLEND_CONSTANTS flag set.
   procedure Draw_List_Set_Blend_Constants
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Draw_List   : Long_Long_Integer;
      Color_Value : Godot.Color);

   --  Binds Render_Pipeline to the specified Draw_List.
   procedure Draw_List_Bind_Render_Pipeline
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Draw_List       : Long_Long_Integer;
      Render_Pipeline : Godot.RID);

   --  Binds Uniform_Set to the specified Draw_List. A Set_Index must also be specified, which is an identifier
   --  starting from 0 that must match the one expected by the draw list.
   procedure Draw_List_Bind_Uniform_Set
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Draw_List   : Long_Long_Integer;
      Uniform_Set : Godot.RID;
      Set_Index   : Interfaces.Unsigned_32);

   --  Binds Vertex_Array to the specified Draw_List.
   procedure Draw_List_Bind_Vertex_Array
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Draw_List    : Long_Long_Integer;
      Vertex_Array : Godot.RID);

   --  Binds a set of Vertex_Buffers directly to the specified Draw_List using Vertex_Format without creating a
   --  vertex array RID. Provide the number of vertices in Vertex_Count; optional per-buffer byte Offsets may
   --  also be supplied.
   --  Godot types: Vertex_Buffers is Array[RID].
   procedure Draw_List_Bind_Vertex_Buffers_Format
     (Self           : Godot.RenderingDevice.RenderingDevice;
      Draw_List      : Long_Long_Integer;
      Vertex_Format  : Long_Long_Integer;
      Vertex_Count   : Interfaces.Unsigned_32;
      Vertex_Buffers : Godot.GArray;
      Offsets        : Godot.PackedInt64Array := Godot.Empty);

   --  Binds Index_Array to the specified Draw_List.
   procedure Draw_List_Bind_Index_Array
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Draw_List   : Long_Long_Integer;
      Index_Array : Godot.RID);

   --  Sets the push constant data to Buffer for the specified Draw_List. The shader determines how this binary
   --  data is used. The buffer's size in bytes must also be specified in Size_Bytes (this can be obtained by
   --  calling the PackedByteArray.Size method on the passed Buffer).
   procedure Draw_List_Set_Push_Constant
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Draw_List  : Long_Long_Integer;
      Buffer     : Godot.PackedByteArray;
      Size_Bytes : Interfaces.Unsigned_32);

   --  Submits Draw_List for rendering on the GPU. This is the raster equivalent to Compute_List_Dispatch.
   procedure Draw_List_Draw
     (Self                    : Godot.RenderingDevice.RenderingDevice;
      Draw_List               : Long_Long_Integer;
      Use_Indices             : Boolean;
      Instances               : Interfaces.Unsigned_32;
      Procedural_Vertex_Count : Interfaces.Unsigned_32 := 0);

   --  Submits Draw_List for rendering on the GPU with the given parameters stored in the Buffer at Offset.
   --  Parameters being integers: vertex count, instance count, first vertex, first instance. And when using
   --  indices: index count, instance count, first index, vertex offset, first instance. Buffer must have been
   --  created with STORAGE_BUFFER_USAGE_DISPATCH_INDIRECT flag.
   procedure Draw_List_Draw_Indirect
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Draw_List   : Long_Long_Integer;
      Use_Indices : Boolean;
      Buffer      : Godot.RID;
      Offset      : Interfaces.Unsigned_32 := 0;
      Draw_Count  : Interfaces.Unsigned_32 := 1;
      Stride      : Interfaces.Unsigned_32 := 0);

   --  Creates a scissor rectangle and enables it for the specified Draw_List. Scissor rectangles are used for
   --  clipping by discarding fragments that fall outside a specified rectangular portion of the screen. See also
   --  Draw_List_Disable_Scissor.
   --  Note: The specified Rect is automatically intersected with the screen's dimensions, which means it cannot
   --  exceed the screen's dimensions.
   procedure Draw_List_Enable_Scissor
     (Self      : Godot.RenderingDevice.RenderingDevice;
      Draw_List : Long_Long_Integer;
      Rect      : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0)));

   --  Removes and disables the scissor rectangle for the specified Draw_List. See also Draw_List_Enable_Scissor.
   procedure Draw_List_Disable_Scissor (Self : Godot.RenderingDevice.RenderingDevice; Draw_List : Long_Long_Integer);

   --  Switches to the next draw pass.
   function Draw_List_Switch_To_Next_Pass (Self : Godot.RenderingDevice.RenderingDevice) return Long_Long_Integer;

   --  This method does nothing and always returns an empty PackedInt64Array.
   function Draw_List_Switch_To_Next_Pass_Split
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Splits : Interfaces.Unsigned_32) return Godot.PackedInt64Array;

   --  Finishes a list of raster drawing commands created with the draw_* methods.
   procedure Draw_List_End (Self : Godot.RenderingDevice.RenderingDevice);

   --  Starts a list of compute commands created with the compute_* methods. The returned value should be passed
   --  to other compute_list_* functions.
   --  Multiple compute lists cannot be created at the same time; you must finish the previous compute list first
   --  using Compute_List_End.
   --  A simple compute operation might look like this (code is not a complete example):
   --
   --    var rd = RenderingDevice.new()
   --    var compute_list = rd.compute_list_begin()
   --
   --    rd.compute_list_bind_compute_pipeline(compute_list, compute_shader_dilate_pipeline)
   --    rd.compute_list_bind_uniform_set(compute_list, compute_base_uniform_set, 0)
   --    rd.compute_list_bind_uniform_set(compute_list, dilate_uniform_set, 1)
   --
   --    for i in atlas_slices:
   --        rd.compute_list_set_push_constant(compute_list, push_constant, push_constant.size())
   --        rd.compute_list_dispatch(compute_list, group_size.x, group_size.y, group_size.z)
   --        # No barrier, let them run all together.
   --
   --    rd.compute_list_end()
   function Compute_List_Begin (Self : Godot.RenderingDevice.RenderingDevice) return Long_Long_Integer;

   --  Tells the GPU what compute pipeline to use when processing the compute list. If the shader has changed
   --  since the last time this function was called, Godot will unbind all descriptor sets and will re-bind them
   --  inside Compute_List_Dispatch.
   procedure Compute_List_Bind_Compute_Pipeline
     (Self             : Godot.RenderingDevice.RenderingDevice;
      Compute_List     : Long_Long_Integer;
      Compute_Pipeline : Godot.RID);

   --  Sets the push constant data to Buffer for the specified Compute_List. The shader determines how this
   --  binary data is used. The buffer's size in bytes must also be specified in Size_Bytes (this can be obtained
   --  by calling the PackedByteArray.Size method on the passed Buffer).
   procedure Compute_List_Set_Push_Constant
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer;
      Buffer       : Godot.PackedByteArray;
      Size_Bytes   : Interfaces.Unsigned_32);

   --  Binds the Uniform_Set to this Compute_List. Godot ensures that all textures in the uniform set have the
   --  correct Vulkan access masks. If Godot had to change access masks of textures, it will raise a Vulkan image
   --  memory barrier.
   procedure Compute_List_Bind_Uniform_Set
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer;
      Uniform_Set  : Godot.RID;
      Set_Index    : Interfaces.Unsigned_32);

   --  Submits the compute list for processing on the GPU. This is the compute equivalent to Draw_List_Draw.
   procedure Compute_List_Dispatch
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer;
      X_Groups     : Interfaces.Unsigned_32;
      Y_Groups     : Interfaces.Unsigned_32;
      Z_Groups     : Interfaces.Unsigned_32);

   --  Submits the compute list for processing on the GPU with the given group counts stored in the Buffer at
   --  Offset. Buffer must have been created with STORAGE_BUFFER_USAGE_DISPATCH_INDIRECT flag.
   procedure Compute_List_Dispatch_Indirect
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer;
      Buffer       : Godot.RID;
      Offset       : Interfaces.Unsigned_32);

   --  Raises a Vulkan compute barrier in the specified Compute_List.
   procedure Compute_List_Add_Barrier
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer);

   --  Finishes a list of compute commands created with the compute_* methods.
   procedure Compute_List_End (Self : Godot.RenderingDevice.RenderingDevice);

   --  Starts a list of raytracing commands. The returned value should be passed to other raytracing_list_*
   --  functions.
   --  Multiple raytracing lists cannot be created at the same time; you must finish the previous raytracing list
   --  first using Raytracing_List_End.
   --  A simple raytracing operation might look like this (code is not a complete example):
   --
   --    var rd = RenderingDevice.new()
   --    assert(rd.has_feature(RenderingDevice.SUPPORTS_RAYTRACING_PIPELINE))
   --
   --    # Create a BLAS for a mesh.
   --    var geometry = RDAccelerationStructureGeometry.new()
   --    geometry.flags = RenderingDevice.ACCELERATION_STRUCTURE_GEOMETRY_OPAQUE_BIT
   --    geometry.vertex_buffer = vertex_buffer
   --    geometry.vertex_stride = 12
   --    geometry.vertex_format = RenderingDevice.DATA_FORMAT_R32G32B32_SFLOAT
   --    geometry.vertex_count = 3
   --    geometry.index_buffer = index_buffer
   --    geometry.index_count = 3
   --    geometries.push_back(geometry)
   --
   --    blas = rd.blas_create([geometry], 0)
   --
   --    # Create TLAS.
   --    tlas = rd.tlas_create(1, 0)
   --
   --    # Build acceleration structures.
   --    rd.blas_build(blas)
   --
   --    var instance = RDAccelerationStructureInstance.new()
   --    instance.blas = blas
   --
   --    instance.hit_sbt_range = rd.hit_sbt_range_alloc(hit_sbt, 1)
   --    rd.hit_sbt_range_update(hit_sbt, instance.hit_sbt_range, 0, [0])
   --
   --    rd.tlas_build(tlas, [instance])
   --
   --    var raylist = rd.raytracing_list_begin()
   --
   --    # Bind pipeline and uniforms.
   --    rd.raytracing_list_bind_raytracing_pipeline(raylist, raytracing_pipeline)
   --    rd.raytracing_list_bind_uniform_set(raylist, uniform_set, 0)
   --
   --    # Trace rays.
   --    var width = get_viewport().size.x
   --    var height = get_viewport().size.y
   --    rd.raytracing_list_trace_rays(raylist, 0, hit_sbt, width, height, 1)
   --
   --    rd.raytracing_list_end()
   function Raytracing_List_Begin (Self : Godot.RenderingDevice.RenderingDevice) return Long_Long_Integer;

   --  Binds Raytracing_Pipeline to the specified Raytracing_List.
   procedure Raytracing_List_Bind_Raytracing_Pipeline
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Raytracing_List     : Long_Long_Integer;
      Raytracing_Pipeline : Godot.RID);

   --  Sets the push constant data to Buffer for the specified Raytracing_List. The shader determines how this
   --  binary data is used. The buffer's size in bytes must also be specified in Size_Bytes (this can be obtained
   --  by calling the PackedByteArray.Size method on the passed Buffer).
   procedure Raytracing_List_Set_Push_Constant
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Raytracing_List : Long_Long_Integer;
      Buffer          : Godot.PackedByteArray;
      Size_Bytes      : Interfaces.Unsigned_32);

   --  Binds the Uniform_Set to this Raytracing_List.
   procedure Raytracing_List_Bind_Uniform_Set
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Raytracing_List : Long_Long_Integer;
      Uniform_Set     : Godot.RID;
      Set_Index       : Interfaces.Unsigned_32);

   --  Initializes a raytracing dispatch for Raytracing_List, launching Width x Height x Depth rays.
   --  Raygen_Shader_Index selects the ray generation shader from the pipeline bound with
   --  Raytracing_List_Bind_Raytracing_Pipeline.
   --  Hit_Sbt must use the same pipeline bound to Raytracing_List.
   procedure Raytracing_List_Trace_Rays
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Raytracing_List     : Long_Long_Integer;
      Raygen_Shader_Index : Interfaces.Unsigned_32;
      Hit_Sbt             : Godot.RID;
      Width               : Interfaces.Unsigned_32;
      Height              : Interfaces.Unsigned_32;
      Depth               : Interfaces.Unsigned_32);

   --  Finishes a list of raytracing commands created with the raytracing_* methods.
   procedure Raytracing_List_End (Self : Godot.RenderingDevice.RenderingDevice);

   --  Tries to free an object in the RenderingDevice. To avoid memory leaks, this should be called after using
   --  an object as memory management does not occur automatically when using RenderingDevice directly.
   procedure Free_Rid (Self : Godot.RenderingDevice.RenderingDevice; Rid_Value : Godot.RID);

   --  Creates a timestamp marker with the specified Name. This is used for performance reporting with the
   --  Get_Captured_Timestamp_Cpu_Time, Get_Captured_Timestamp_Gpu_Time and Get_Captured_Timestamp_Name methods.
   procedure Capture_Timestamp (Self : Godot.RenderingDevice.RenderingDevice; Name : Godot.GString);

   --  Returns the total number of timestamps (rendering steps) available for profiling.
   function Get_Captured_Timestamps_Count
     (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_32;

   --  Returns the index of the last frame rendered that has rendering timestamps available for querying.
   function Get_Captured_Timestamps_Frame
     (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64;

   --  Returns the timestamp in GPU time for the rendering step specified by Index (in nanoseconds since the
   --  engine started). See also Get_Captured_Timestamp_Cpu_Time and Capture_Timestamp.
   function Get_Captured_Timestamp_Gpu_Time
     (Self  : Godot.RenderingDevice.RenderingDevice;
      Index : Interfaces.Unsigned_32) return Interfaces.Unsigned_64;

   --  Returns the timestamp in CPU time for the rendering step specified by Index (in microseconds since the
   --  engine started). See also Get_Captured_Timestamp_Gpu_Time and Capture_Timestamp.
   function Get_Captured_Timestamp_Cpu_Time
     (Self  : Godot.RenderingDevice.RenderingDevice;
      Index : Interfaces.Unsigned_32) return Interfaces.Unsigned_64;

   --  Returns the timestamp's name for the rendering step specified by Index. See also Capture_Timestamp.
   function Get_Captured_Timestamp_Name
     (Self  : Godot.RenderingDevice.RenderingDevice;
      Index : Interfaces.Unsigned_32) return Godot.GString;

   --  Returns true if the Feature is supported by the GPU.
   function Has_Feature
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Feature : Godot.RenderingDevice.Features) return Boolean;

   --  Returns the value of the specified Limit. This limit varies depending on the current graphics hardware
   --  (and sometimes the driver version). If the given limit is exceeded, rendering errors will occur.
   --  Limits for various graphics hardware can be found in the Vulkan Hardware Database
   --  (https://vulkan.gpuinfo.org/).
   function Limit_Get
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Limit_Value : Godot.RenderingDevice.Limit) return Interfaces.Unsigned_64;

   --  Returns the frame count kept by the graphics API. Higher values result in higher input lag, but with more
   --  consistent throughput. For the main RenderingDevice, frames are cycled (usually 3 with triple-buffered
   --  V-Sync enabled). However, local RenderingDevices only have 1 frame.
   function Get_Frame_Delay (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_32;

   --  Pushes the frame setup and draw command buffers then marks the local device as currently processing (which
   --  allows calling Sync).
   --  Note: Only available in local RenderingDevices.
   procedure Submit (Self : Godot.RenderingDevice.RenderingDevice);

   --  Forces a synchronization between the CPU and GPU, which may be required in certain cases. Only call this
   --  when needed, as CPU-GPU synchronization has a performance cost.
   --  Note: Only available in local RenderingDevices.
   --  Note: Sync can only be called after a Submit.
   procedure Sync (Self : Godot.RenderingDevice.RenderingDevice);

   --  This method does nothing.
   procedure Barrier
     (Self : Godot.RenderingDevice.RenderingDevice;
      From : Godot.RenderingDevice.BarrierMask := Godot.RenderingDevice.BarrierMask (32767);
      To   : Godot.RenderingDevice.BarrierMask := Godot.RenderingDevice.BarrierMask (32767));

   --  This method does nothing.
   procedure Full_Barrier (Self : Godot.RenderingDevice.RenderingDevice);

   --  Create a new local RenderingDevice. This is most useful for performing compute operations on the GPU
   --  independently from the rest of the engine.
   function Create_Local_Device
     (Self : Godot.RenderingDevice.RenderingDevice) return Godot.RenderingDevice.RenderingDevice'Class;

   --  Sets the resource name for Id to Name. This is used for debugging with third-party tools such as RenderDoc
   --  (https://renderdoc.org/).
   --  The following types of resources can be named: texture, sampler, vertex buffer, index buffer, uniform
   --  buffer, texture buffer, storage buffer, uniform set buffer, shader, render pipeline and compute pipeline.
   --  Framebuffers cannot be named. Attempting to name an incompatible resource type will print an error.
   --  Note: Resource names are only set when the engine runs in verbose mode (OS.Is_Stdout_Verbose = true), or
   --  when using an engine build compiled with the dev_mode=yes SCons option. The graphics driver must also
   --  support the VK_EXT_DEBUG_UTILS_EXTENSION_NAME Vulkan extension for named resources to work.
   procedure Set_Resource_Name
     (Self : Godot.RenderingDevice.RenderingDevice;
      Id   : Godot.RID;
      Name : Godot.GString);

   --  Create a command buffer debug label region that can be displayed in third-party tools such as RenderDoc
   --  (https://renderdoc.org/). All regions must be ended with a Draw_Command_End_Label call. When viewed from
   --  the linear series of submissions to a single queue, calls to Draw_Command_Begin_Label and
   --  Draw_Command_End_Label must be matched and balanced.
   --  The VK_EXT_DEBUG_UTILS_EXTENSION_NAME Vulkan extension must be available and enabled for command buffer
   --  debug label region to work. See also Draw_Command_End_Label.
   procedure Draw_Command_Begin_Label
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Name        : Godot.GString;
      Color_Value : Godot.Color);

   --  This method does nothing.
   procedure Draw_Command_Insert_Label
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Name        : Godot.GString;
      Color_Value : Godot.Color);

   --  Ends the command buffer debug label region started by a Draw_Command_Begin_Label call.
   procedure Draw_Command_End_Label (Self : Godot.RenderingDevice.RenderingDevice);

   --  Returns the vendor of the video adapter (e.g. "NVIDIA Corporation"). Equivalent to
   --  RenderingServer.Get_Video_Adapter_Vendor. See also Get_Device_Name.
   function Get_Device_Vendor_Name (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString;

   --  Returns the name of the video adapter (e.g. "GeForce GTX 1080/PCIe/SSE2"). Equivalent to
   --  RenderingServer.Get_Video_Adapter_Name. See also Get_Device_Vendor_Name.
   function Get_Device_Name (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString;

   --  Returns the universally unique identifier for the pipeline cache. This is used to cache shader files on
   --  disk, which avoids shader recompilations on subsequent engine runs. This UUID varies depending on the
   --  graphics card model, but also the driver version. Therefore, updating graphics drivers will invalidate the
   --  shader cache.
   function Get_Device_Pipeline_Cache_Uuid (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString;

   --  Returns the memory usage in bytes corresponding to the given Type_Value. When using Vulkan, these
   --  statistics are calculated by Vulkan Memory Allocator
   --  (https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator).
   function Get_Memory_Usage
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Godot.RenderingDevice.MemoryType) return Interfaces.Unsigned_64;

   --  Returns the unique identifier of the driver Resource for the specified Rid. Some driver resource types
   --  ignore the specified Rid. Index is always ignored but must be specified anyway.
   function Get_Driver_Resource
     (Self      : Godot.RenderingDevice.RenderingDevice;
      Resource  : Godot.RenderingDevice.DriverResource;
      Rid_Value : Godot.RID;
      Index     : Interfaces.Unsigned_64) return Interfaces.Unsigned_64;

   --  Returns a string with a performance report from the past frame. Updates every frame.
   function Get_Perf_Report (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString;

   --  Returns string report in CSV format using the following methods:
   --  - Get_Tracked_Object_Name
   --  - Get_Tracked_Object_Type_Count
   --  - Get_Driver_Total_Memory
   --  - Get_Driver_Allocation_Count
   --  - Get_Driver_Memory_By_Object_Type
   --  - Get_Driver_Allocs_By_Object_Type
   --  - Get_Device_Total_Memory
   --  - Get_Device_Allocation_Count
   --  - Get_Device_Memory_By_Object_Type
   --  - Get_Device_Allocs_By_Object_Type
   --  This is only used by Vulkan in debug builds. Godot must also be started with the
   --  --extra-gpu-memory-tracking command line argument ($DOCS_URL/tutorials/editor/command_line_tutorial.html).
   function Get_Driver_And_Device_Memory_Report (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString;

   --  Returns the name of the type of object for the given Type_Index. This value must be in range [0;
   --  get_tracked_object_type_count - 1]. If Get_Tracked_Object_Type_Count is 0, then type argument is ignored
   --  and always returns the same string.
   --  The return value is important because it gives meaning to the types passed to
   --  Get_Driver_Memory_By_Object_Type, Get_Driver_Allocs_By_Object_Type, Get_Device_Memory_By_Object_Type, and
   --  Get_Device_Allocs_By_Object_Type. Examples of strings it can return (not exhaustive):
   --  - DEVICE_MEMORY
   --  - PIPELINE_CACHE
   --  - SWAPCHAIN_KHR
   --  - COMMAND_POOL
   --  Thus if e.g. get_tracked_object_name(5) returns "COMMAND_POOL", then get_device_memory_by_object_type(5)
   --  returns the bytes used by the GPU for command pools.
   --  This is only used by Vulkan in debug builds. Godot must also be started with the
   --  --extra-gpu-memory-tracking command line argument ($DOCS_URL/tutorials/editor/command_line_tutorial.html).
   function Get_Tracked_Object_Name
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Index : Interfaces.Unsigned_32) return Godot.GString;

   --  Returns how many types of trackable objects there are.
   --  This is only used by Vulkan in debug builds. Godot must also be started with the
   --  --extra-gpu-memory-tracking command line argument ($DOCS_URL/tutorials/editor/command_line_tutorial.html).
   function Get_Tracked_Object_Type_Count
     (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64;

   --  Returns how much bytes the GPU driver is using for internal driver structures.
   --  This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or
   --  unknown.
   function Get_Driver_Total_Memory (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64;

   --  Returns how many allocations the GPU driver has performed for internal driver structures.
   --  This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or
   --  unknown.
   function Get_Driver_Allocation_Count (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64;

   --  Same as Get_Driver_Total_Memory but filtered for a given object type.
   --  The type argument must be in range [0; get_tracked_object_type_count - 1]. If
   --  Get_Tracked_Object_Type_Count is 0, then type argument is ignored and always returns 0.
   --  This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or
   --  unknown.
   function Get_Driver_Memory_By_Object_Type
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Interfaces.Unsigned_32) return Interfaces.Unsigned_64;

   --  Same as Get_Driver_Allocation_Count but filtered for a given object type.
   --  The type argument must be in range [0; get_tracked_object_type_count - 1]. If
   --  Get_Tracked_Object_Type_Count is 0, then type argument is ignored and always returns 0.
   --  This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or
   --  unknown.
   function Get_Driver_Allocs_By_Object_Type
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Interfaces.Unsigned_32) return Interfaces.Unsigned_64;

   --  Returns how much bytes the GPU is using.
   --  This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or
   --  unknown.
   function Get_Device_Total_Memory (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64;

   --  Returns how many allocations the GPU has performed for internal driver structures.
   --  This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or
   --  unknown.
   function Get_Device_Allocation_Count (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64;

   --  Same as Get_Device_Total_Memory but filtered for a given object type.
   --  The type argument must be in range [0; get_tracked_object_type_count - 1]. If
   --  Get_Tracked_Object_Type_Count is 0, then type argument is ignored and always returns 0.
   --  This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or
   --  unknown.
   function Get_Device_Memory_By_Object_Type
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Interfaces.Unsigned_32) return Interfaces.Unsigned_64;

   --  Same as Get_Device_Allocation_Count but filtered for a given object type.
   --  The type argument must be in range [0; get_tracked_object_type_count - 1]. If
   --  Get_Tracked_Object_Type_Count is 0, then type argument is ignored and always returns 0.
   --  This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or
   --  unknown.
   function Get_Device_Allocs_By_Object_Type
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Interfaces.Unsigned_32) return Interfaces.Unsigned_64;

   --  Make Extended, an Ada type derived from RenderingDevice, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderingDevice.RenderingDevice with private;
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
        (Extended, Name, "RenderingDevice", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RenderingDevice;
