shader_type canvas_item;

uniform vec4 colour_palette[3];

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 colour = texture(TEXTURE, UV);
	if (colour == vec4(0.0, 0.0, 0.0, 1.0)){
		COLOR = colour_palette[0];
	}else if (colour == vec4(128.0/255.0, 128.0/255.0, 128.0/255.0, 1.0)){
		COLOR = colour_palette[1];
	}else if(colour == vec4(1.0, 1.0, 1.0, 1.0)){
		COLOR = colour_palette[2];
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
