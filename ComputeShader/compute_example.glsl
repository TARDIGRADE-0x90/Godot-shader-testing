#[compute]
#version 450

// Invocations in (x, y, z) dimension
// Defines number of workgroups; workgroups run parallel, though cannot access each other
// However, invocations in the same workgroup may have limited access to other invocations
layout(local_size_x=2, local_size_y=1, local_size_z=1) in;

// Binding to buffer that is created in script
// Restrict means this buffer will only be accessed from one place; nice for optimization
layout(set=0, binding=0, std430) restrict buffer MyDataBuffer {
	float data[];
}
my_data_buffer;

// Code that is to be executed each invocation
void main() {
	// gl_GlobalInvocationID.x uniquely identifies invocation across all work groups
	my_data_buffer.data[gl_GlobalInvocationID.x] *= 2.0;
}