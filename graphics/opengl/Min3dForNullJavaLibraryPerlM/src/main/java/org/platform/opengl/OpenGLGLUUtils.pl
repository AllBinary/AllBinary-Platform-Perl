# Generated Code Do Not Modify

package org::platform::opengl::OpenGLGLUUtils;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::platform::opengl::OpenGLGLUUtils'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::platform::opengl::OpenGLGLUUtils::instance;
}


sub makeByteBuffer {
    my ($self, $bmp, $flip) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub texImage2D_j8_1 {
    my ($self, $gl, $glVersion, $target, $level, $generateMipMap, $openGLESImage, $border, $flip) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}
BEGIN { *texImage2D_jsig_GL10_String_INT_INT_BOOLEAN_OpenGLESImage_INT_BOOLEAN = \&texImage2D_j8_1; }


sub texImage2D_j8_2 {
    my ($self, $gl, $glVersion, $target, $level, $generateMipMap, $bitmap, $border, $flip) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}
BEGIN { *texImage2D_jsig_GL10_String_INT_INT_BOOLEAN_OpenGLBitmap_INT_BOOLEAN = \&texImage2D_j8_2; }

sub texImage2D {
    my ($invocant, @arguments) = @_;
    return texImage2D_j8($invocant, @arguments) if scalar(@arguments) == 8;
    die "No method texImage2D takes " . scalar(@arguments) . " arguments";
}

sub texImage2D_j8 {
    my ($invocant, @arguments) = @_;
    return texImage2D_j8_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'javax::microedition::khronos::opengles::GL10')) && !ref($arguments[1]) && !ref($arguments[2]) && !ref($arguments[3]) && !ref($arguments[4]) && (!defined($arguments[5]) || UNIVERSAL::isa($arguments[5], 'org::allbinary::image::opengles::OpenGLESImage')) && !ref($arguments[6]) && !ref($arguments[7]);
    return texImage2D_j8_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::nio::ByteBuffer ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use org::allbinary::graphics::OpenGLBitmap ();
# lazy: use org::allbinary::image::opengles::OpenGLESImage ();

1;

