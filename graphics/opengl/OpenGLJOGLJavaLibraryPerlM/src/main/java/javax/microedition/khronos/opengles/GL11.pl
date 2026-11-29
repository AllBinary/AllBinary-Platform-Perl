# Generated Code Do Not Modify

# Java interface
package javax::microedition::khronos::opengles::GL11;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::khronos::opengles::GL10';

our $GL_ACTIVE_TEXTURE = 34016;
our $GL_ADD_SIGNED = 34164;
our $GL_ALPHA_SCALE = 3356;
our $GL_ALPHA_TEST_FUNC = 3009;
our $GL_ALPHA_TEST_REF = 3010;
our $GL_ARRAY_BUFFER = 34962;
our $GL_ARRAY_BUFFER_BINDING = 34964;
our $GL_BLEND_DST = 3040;
our $GL_BLEND_SRC = 3041;
our $GL_BUFFER_ACCESS = 35003;
our $GL_BUFFER_SIZE = 34660;
our $GL_BUFFER_USAGE = 34661;
our $GL_CLIENT_ACTIVE_TEXTURE = 34017;
our $GL_CLIP_PLANE0 = 12288;
our $GL_CLIP_PLANE1 = 12289;
our $GL_CLIP_PLANE2 = 12290;
our $GL_CLIP_PLANE3 = 12291;
our $GL_CLIP_PLANE4 = 12292;
our $GL_CLIP_PLANE5 = 12293;
our $GL_COLOR_ARRAY_BUFFER_BINDING = 34968;
our $GL_COLOR_ARRAY_POINTER = 32912;
our $GL_COLOR_ARRAY_SIZE = 32897;
our $GL_COLOR_ARRAY_STRIDE = 32899;
our $GL_COLOR_ARRAY_TYPE = 32898;
our $GL_COLOR_CLEAR_VALUE = 3106;
our $GL_COLOR_WRITEMASK = 3107;
our $GL_COMBINE = 34160;
our $GL_COMBINE_ALPHA = 34162;
our $GL_COMBINE_RGB = 34161;
our $GL_CONSTANT = 34166;
our $GL_COORD_REPLACE_OES = 34914;
our $GL_CULL_FACE_MODE = 2885;
our $GL_CURRENT_COLOR = 2816;
our $GL_CURRENT_NORMAL = 2818;
our $GL_CURRENT_TEXTURE_COORDS = 2819;
our $GL_DEPTH_CLEAR_VALUE = 2931;
our $GL_DEPTH_FUNC = 2932;
our $GL_DEPTH_RANGE = 2928;
our $GL_DEPTH_WRITEMASK = 2930;
our $GL_DOT3_RGB = 34478;
our $GL_DOT3_RGBA = 34479;
our $GL_DYNAMIC_DRAW = 35048;
our $GL_ELEMENT_ARRAY_BUFFER = 34963;
our $GL_ELEMENT_ARRAY_BUFFER_BINDING = 34965;
our $GL_FRONT_FACE = 2886;
our $GL_GENERATE_MIPMAP = 33169;
our $GL_GENERATE_MIPMAP_HINT = 33170;
our $GL_INTERPOLATE = 34165;
our $GL_LINE_WIDTH = 2849;
our $GL_LOGIC_OP_MODE = 3056;
our $GL_MATRIX_MODE = 2976;
our $GL_MAX_CLIP_PLANES = 3378;
our $GL_MODELVIEW_MATRIX = 2982;
our $GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES = 35213;
our $GL_MODELVIEW_STACK_DEPTH = 2979;
our $GL_NORMAL_ARRAY_BUFFER_BINDING = 34967;
our $GL_NORMAL_ARRAY_POINTER = 32911;
our $GL_NORMAL_ARRAY_STRIDE = 32895;
our $GL_NORMAL_ARRAY_TYPE = 32894;
our $GL_OPERAND0_ALPHA = 34200;
our $GL_OPERAND0_RGB = 34192;
our $GL_OPERAND1_ALPHA = 34201;
our $GL_OPERAND1_RGB = 34193;
our $GL_OPERAND2_ALPHA = 34202;
our $GL_OPERAND2_RGB = 34194;
our $GL_POINT_DISTANCE_ATTENUATION = 33065;
our $GL_POINT_FADE_THRESHOLD_SIZE = 33064;
our $GL_POINT_SIZE = 2833;
our $GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES = 35743;
our $GL_POINT_SIZE_ARRAY_OES = 35740;
our $GL_POINT_SIZE_ARRAY_POINTER_OES = 35212;
our $GL_POINT_SIZE_ARRAY_STRIDE_OES = 35211;
our $GL_POINT_SIZE_ARRAY_TYPE_OES = 35210;
our $GL_POINT_SIZE_MAX = 33063;
our $GL_POINT_SIZE_MIN = 33062;
our $GL_POINT_SPRITE_OES = 34913;
our $GL_POLYGON_OFFSET_FACTOR = 32824;
our $GL_POLYGON_OFFSET_UNITS = 10752;
our $GL_PREVIOUS = 34168;
our $GL_PRIMARY_COLOR = 34167;
our $GL_PROJECTION_MATRIX = 2983;
our $GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES = 35214;
our $GL_PROJECTION_STACK_DEPTH = 2980;
our $GL_RGB_SCALE = 34163;
our $GL_SAMPLE_BUFFERS = 32936;
our $GL_SAMPLE_COVERAGE_INVERT = 32939;
our $GL_SAMPLE_COVERAGE_VALUE = 32938;
our $GL_SAMPLES = 32937;
our $GL_SCISSOR_BOX = 3088;
our $GL_SHADE_MODEL = 2900;
our $GL_SRC0_ALPHA = 34184;
our $GL_SRC0_RGB = 34176;
our $GL_SRC1_ALPHA = 34185;
our $GL_SRC1_RGB = 34177;
our $GL_SRC2_ALPHA = 34186;
our $GL_SRC2_RGB = 34178;
our $GL_STATIC_DRAW = 35044;
our $GL_STENCIL_CLEAR_VALUE = 2961;
our $GL_STENCIL_FAIL = 2964;
our $GL_STENCIL_FUNC = 2962;
our $GL_STENCIL_PASS_DEPTH_FAIL = 2965;
our $GL_STENCIL_PASS_DEPTH_PASS = 2966;
our $GL_STENCIL_REF = 2967;
our $GL_STENCIL_VALUE_MASK = 2963;
our $GL_STENCIL_WRITEMASK = 2968;
our $GL_SUBTRACT = 34023;
our $GL_TEXTURE_BINDING_2D = 32873;
our $GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING = 34970;
our $GL_TEXTURE_COORD_ARRAY_POINTER = 32914;
our $GL_TEXTURE_COORD_ARRAY_SIZE = 32904;
our $GL_TEXTURE_COORD_ARRAY_STRIDE = 32906;
our $GL_TEXTURE_COORD_ARRAY_TYPE = 32905;
our $GL_TEXTURE_MATRIX = 2984;
our $GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES = 35215;
our $GL_TEXTURE_STACK_DEPTH = 2981;
our $GL_VERTEX_ARRAY_BUFFER_BINDING = 34966;
our $GL_VERTEX_ARRAY_POINTER = 32910;
our $GL_VERTEX_ARRAY_SIZE = 32890;
our $GL_VERTEX_ARRAY_STRIDE = 32892;
our $GL_VERTEX_ARRAY_TYPE = 32891;
our $GL_VIEWPORT = 2978;
our $GL_WRITE_ONLY = 35001;


sub glBindBuffer {
    my ($self, $target, $buffer) = @_;
    return $self->SUPER::glBindBuffer(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::glBindBuffer');
    die "abstract method glBindBuffer";
}


sub glBufferData {
    my ($self, $target, $size, $data, $usage) = @_;
    return $self->SUPER::glBufferData(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glBufferData');
    die "abstract method glBufferData";
}


sub glBufferSubData {
    my ($self, $target, $offset, $size, $data) = @_;
    return $self->SUPER::glBufferSubData(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glBufferSubData');
    die "abstract method glBufferSubData";
}


sub glClipPlanef_j3 {
    my ($self, $plane, $equation, $offset) = @_;
    die "abstract method glClipPlanef";
}


sub glClipPlanef_j2 {
    my ($self, $plane, $equation) = @_;
    die "abstract method glClipPlanef";
}

sub glClipPlanef {
    my ($invocant, @arguments) = @_;
    return glClipPlanef_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glClipPlanef_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glClipPlanef(@arguments) if __PACKAGE__->can('SUPER::glClipPlanef');
    die "No method glClipPlanef takes " . scalar(@arguments) . " arguments";
}


sub glColor4ub {
    my ($self, $red, $green, $blue, $alpha) = @_;
    return $self->SUPER::glColor4ub(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glColor4ub');
    die "abstract method glColor4ub";
}


sub glColorPointer {
    my ($self, $size, $type, $stride, $offset) = @_;
    return $self->SUPER::glColorPointer(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glColorPointer');
    die "abstract method glColorPointer";
}


sub glDeleteBuffers_j3 {
    my ($self, $n, $buffers, $offset) = @_;
    die "abstract method glDeleteBuffers";
}


sub glDeleteBuffers_j2 {
    my ($self, $n, $buffers) = @_;
    die "abstract method glDeleteBuffers";
}

sub glDeleteBuffers {
    my ($invocant, @arguments) = @_;
    return glDeleteBuffers_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glDeleteBuffers_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glDeleteBuffers(@arguments) if __PACKAGE__->can('SUPER::glDeleteBuffers');
    die "No method glDeleteBuffers takes " . scalar(@arguments) . " arguments";
}


sub glDrawElements {
    my ($self, $mode, $count, $type, $offset) = @_;
    return $self->SUPER::glDrawElements(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glDrawElements');
    die "abstract method glDrawElements";
}


sub glGenBuffers_j3 {
    my ($self, $n, $buffers, $offset) = @_;
    die "abstract method glGenBuffers";
}


sub glGenBuffers_j2 {
    my ($self, $n, $buffers) = @_;
    die "abstract method glGenBuffers";
}

sub glGenBuffers {
    my ($invocant, @arguments) = @_;
    return glGenBuffers_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glGenBuffers_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glGenBuffers(@arguments) if __PACKAGE__->can('SUPER::glGenBuffers');
    die "No method glGenBuffers takes " . scalar(@arguments) . " arguments";
}


sub glGetBufferParameteriv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
    die "abstract method glGetBufferParameteriv";
}


sub glGetBufferParameteriv_j3 {
    my ($self, $target, $pname, $params) = @_;
    die "abstract method glGetBufferParameteriv";
}

sub glGetBufferParameteriv {
    my ($invocant, @arguments) = @_;
    return glGetBufferParameteriv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetBufferParameteriv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetBufferParameteriv(@arguments) if __PACKAGE__->can('SUPER::glGetBufferParameteriv');
    die "No method glGetBufferParameteriv takes " . scalar(@arguments) . " arguments";
}


sub glGetClipPlanef_j3 {
    my ($self, $pname, $eqn, $offset) = @_;
    die "abstract method glGetClipPlanef";
}


sub glGetClipPlanef_j2 {
    my ($self, $pname, $eqn) = @_;
    die "abstract method glGetClipPlanef";
}

sub glGetClipPlanef {
    my ($invocant, @arguments) = @_;
    return glGetClipPlanef_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glGetClipPlanef_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glGetClipPlanef(@arguments) if __PACKAGE__->can('SUPER::glGetClipPlanef');
    die "No method glGetClipPlanef takes " . scalar(@arguments) . " arguments";
}


sub glGetFloatv_j3 {
    my ($self, $pname, $params, $offset) = @_;
    die "abstract method glGetFloatv";
}


sub glGetFloatv_j2 {
    my ($self, $pname, $params) = @_;
    die "abstract method glGetFloatv";
}

sub glGetFloatv {
    my ($invocant, @arguments) = @_;
    return glGetFloatv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glGetFloatv_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glGetFloatv(@arguments) if __PACKAGE__->can('SUPER::glGetFloatv');
    die "No method glGetFloatv takes " . scalar(@arguments) . " arguments";
}


sub glGetLightfv_j4 {
    my ($self, $light, $pname, $params, $offset) = @_;
    die "abstract method glGetLightfv";
}


sub glGetLightfv_j3 {
    my ($self, $light, $pname, $params) = @_;
    die "abstract method glGetLightfv";
}

sub glGetLightfv {
    my ($invocant, @arguments) = @_;
    return glGetLightfv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetLightfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetLightfv(@arguments) if __PACKAGE__->can('SUPER::glGetLightfv');
    die "No method glGetLightfv takes " . scalar(@arguments) . " arguments";
}


sub glGetMaterialfv_j4 {
    my ($self, $face, $pname, $params, $offset) = @_;
    die "abstract method glGetMaterialfv";
}


sub glGetMaterialfv_j3 {
    my ($self, $face, $pname, $params) = @_;
    die "abstract method glGetMaterialfv";
}

sub glGetMaterialfv {
    my ($invocant, @arguments) = @_;
    return glGetMaterialfv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetMaterialfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetMaterialfv(@arguments) if __PACKAGE__->can('SUPER::glGetMaterialfv');
    die "No method glGetMaterialfv takes " . scalar(@arguments) . " arguments";
}


sub glGetTexEnviv_j4 {
    my ($self, $env, $pname, $params, $offset) = @_;
    die "abstract method glGetTexEnviv";
}


sub glGetTexEnviv_j3 {
    my ($self, $env, $pname, $params) = @_;
    die "abstract method glGetTexEnviv";
}

sub glGetTexEnviv {
    my ($invocant, @arguments) = @_;
    return glGetTexEnviv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetTexEnviv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetTexEnviv(@arguments) if __PACKAGE__->can('SUPER::glGetTexEnviv');
    die "No method glGetTexEnviv takes " . scalar(@arguments) . " arguments";
}


sub glGetTexParameterfv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
    die "abstract method glGetTexParameterfv";
}


sub glGetTexParameterfv_j3 {
    my ($self, $target, $pname, $params) = @_;
    die "abstract method glGetTexParameterfv";
}

sub glGetTexParameterfv {
    my ($invocant, @arguments) = @_;
    return glGetTexParameterfv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetTexParameterfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetTexParameterfv(@arguments) if __PACKAGE__->can('SUPER::glGetTexParameterfv');
    die "No method glGetTexParameterfv takes " . scalar(@arguments) . " arguments";
}


sub glGetTexParameteriv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
    die "abstract method glGetTexParameteriv";
}


sub glGetTexParameteriv_j3 {
    my ($self, $target, $pname, $params) = @_;
    die "abstract method glGetTexParameteriv";
}

sub glGetTexParameteriv {
    my ($invocant, @arguments) = @_;
    return glGetTexParameteriv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetTexParameteriv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetTexParameteriv(@arguments) if __PACKAGE__->can('SUPER::glGetTexParameteriv');
    die "No method glGetTexParameteriv takes " . scalar(@arguments) . " arguments";
}


sub glIsBuffer {
    my ($self, $buffer) = @_;
    return $self->SUPER::glIsBuffer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::glIsBuffer');
    die "abstract method glIsBuffer";
}


sub glIsEnabled {
    my ($self, $cap) = @_;
    return $self->SUPER::glIsEnabled(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::glIsEnabled');
    die "abstract method glIsEnabled";
}


sub glIsTexture {
    my ($self, $texture) = @_;
    return $self->SUPER::glIsTexture(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::glIsTexture');
    die "abstract method glIsTexture";
}


sub glNormalPointer {
    my ($self, $type, $stride, $offset) = @_;
    return $self->SUPER::glNormalPointer(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::glNormalPointer');
    die "abstract method glNormalPointer";
}


sub glPointParameterf {
    my ($self, $pname, $param) = @_;
    return $self->SUPER::glPointParameterf(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::glPointParameterf');
    die "abstract method glPointParameterf";
}


sub glPointParameterfv_j3 {
    my ($self, $pname, $params, $offset) = @_;
    die "abstract method glPointParameterfv";
}


sub glPointParameterfv_j2 {
    my ($self, $pname, $params) = @_;
    die "abstract method glPointParameterfv";
}

sub glPointParameterfv {
    my ($invocant, @arguments) = @_;
    return glPointParameterfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glPointParameterfv_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glPointParameterfv(@arguments) if __PACKAGE__->can('SUPER::glPointParameterfv');
    die "No method glPointParameterfv takes " . scalar(@arguments) . " arguments";
}


sub glTexCoordPointer {
    my ($self, $size, $type, $stride, $offset) = @_;
    return $self->SUPER::glTexCoordPointer(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glTexCoordPointer');
    die "abstract method glTexCoordPointer";
}


sub glTexEnvi {
    my ($self, $target, $pname, $param) = @_;
    return $self->SUPER::glTexEnvi(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::glTexEnvi');
    die "abstract method glTexEnvi";
}


sub glTexEnviv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
    die "abstract method glTexEnviv";
}


sub glTexEnviv_j3 {
    my ($self, $target, $pname, $params) = @_;
    die "abstract method glTexEnviv";
}

sub glTexEnviv {
    my ($invocant, @arguments) = @_;
    return glTexEnviv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glTexEnviv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glTexEnviv(@arguments) if __PACKAGE__->can('SUPER::glTexEnviv');
    die "No method glTexEnviv takes " . scalar(@arguments) . " arguments";
}


sub glTexParameterfv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
    die "abstract method glTexParameterfv";
}


sub glTexParameterfv_j3 {
    my ($self, $target, $pname, $params) = @_;
    die "abstract method glTexParameterfv";
}

sub glTexParameterfv {
    my ($invocant, @arguments) = @_;
    return glTexParameterfv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glTexParameterfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glTexParameterfv(@arguments) if __PACKAGE__->can('SUPER::glTexParameterfv');
    die "No method glTexParameterfv takes " . scalar(@arguments) . " arguments";
}


sub glTexParameteri {
    my ($self, $target, $pname, $param) = @_;
    return $self->SUPER::glTexParameteri(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::glTexParameteri');
    die "abstract method glTexParameteri";
}


sub glTexParameteriv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
    die "abstract method glTexParameteriv";
}


sub glTexParameteriv_j3 {
    my ($self, $target, $pname, $params) = @_;
    die "abstract method glTexParameteriv";
}

sub glTexParameteriv {
    my ($invocant, @arguments) = @_;
    return glTexParameteriv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glTexParameteriv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glTexParameteriv(@arguments) if __PACKAGE__->can('SUPER::glTexParameteriv');
    die "No method glTexParameteriv takes " . scalar(@arguments) . " arguments";
}


sub glVertexPointer {
    my ($self, $size, $type, $stride, $offset) = @_;
    return $self->SUPER::glVertexPointer(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glVertexPointer');
    die "abstract method glVertexPointer";
}

# use java::nio::Buffer ();
# use java::nio::FloatBuffer ();
# use java::nio::IntBuffer ();
use javax::microedition::khronos::opengles::GL10 ();

1;

