extends Node2D;

## create local rendering device
var rd := RenderingServer.create_local_rendering_device();

## load shader
var shader_file: RDShaderFile = load("uid://bnhs7jap5uhhc");
var shader_spirv: RDShaderSPIRV = shader_file.get_spirv();
var shader: RID = rd.shader_create_from_spirv(shader_spirv);

## prepare data; floats, by shader design, require a 32bit array
var input := PackedFloat32Array([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
var input_bytes: PackedByteArray = input.to_byte_array();

## create storage buffer for holding values
## each float has 4 bytes (32 bit); 4 * 10 = 40 bytes
var buffer: RID = rd.storage_buffer_create(input_bytes.size(), input_bytes);

## create uniform to assign the buffer to rendering device
## initialized later
var uniform := RDUniform.new();
var uniform_set: RID;

## create compute pipeline
var pipeline: RID = rd.compute_pipeline_create(shader);
var compute_list: int = rd.compute_list_begin();

## NOTE
@warning_ignore("standalone_expression")
"""
Ideally, you would not call sync() to synchronize the RenderingDevice right away 
as it will cause the CPU to wait for the GPU to finish working. In our example, 
we synchronize right away because we want our data available for reading 
right away. In general, you will want to wait at least 2 or 3 frames 
before synchronizing so that the GPU is able to run in parallel with the CPU.
"""
func execute() -> void:
	_init_uniform();
	_init_compute_pipeline();
	
	## submit to GPU and wait for sync
	rd.submit();
	rd.sync();

func retrieve() -> void:
	## read back data from buffer
	var output_bytes := rd.buffer_get_data(buffer);
	var output := output_bytes.to_float32_array();
	
	print("Input: ", input);
	print("Output: ", output);

## The order of freeing is important; an RID may be utilized by another
func end() -> void:
	rd.free_rid(uniform_set);
	rd.free_rid(pipeline);
	rd.free_rid(buffer);

func _ready() -> void:
	execute();
	retrieve();
	end();

func _init_uniform() -> void:
	uniform.uniform_type = RenderingDevice.UNIFORM_TYPE_STORAGE_BUFFER;
	uniform.binding = 0; ## matches binding in glsl file
	uniform.add_id(buffer);
	uniform_set = rd.uniform_set_create([uniform], shader, 0); ## last val matches set in glsl file

## 1. create compute pipeline (done above)
## 2. begin list of instructions for GPU to execute
## 3. Bind compute list to pipeline
## 4. Bind buffer uniform to pipeline
## 5. Specify number of workgroups to use
## 6. End list of instructions

## NOTE 
@warning_ignore("standalone_expression")
"""
If you read or write to indices outside of the range of your buffer, 
you may access memory outside of your shaders control or parts of other 
variables which may cause issues on some hardware.
"""
func _init_compute_pipeline() -> void:
	rd.compute_list_bind_compute_pipeline(compute_list, pipeline);
	rd.compute_list_bind_uniform_set(compute_list, uniform_set, 0);
	rd.compute_list_dispatch(compute_list, 5, 1, 1);
	rd.compute_list_end();
