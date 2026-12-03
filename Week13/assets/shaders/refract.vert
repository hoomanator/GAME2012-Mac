#version 330 core

layout (location = 0) in vec3 aPosition;
layout (location = 1) in vec3 aNormal;


uniform mat4 u_mvp;
uniform mat4 u_world;

out vec3 position;
out vec3 normal;


void main()
{
   position = (u_world * vec4(aPosition, 1.0)).xyz;
   normal = mat3(transpose(inverse(u_world))) * aNormal;

   gl_Position = u_mvp * vec4(aPosition, 1.0);
}
