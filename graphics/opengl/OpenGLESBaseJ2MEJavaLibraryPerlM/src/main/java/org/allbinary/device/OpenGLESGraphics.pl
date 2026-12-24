# Generated Code Do Not Modify

package org::allbinary::device::OpenGLESGraphics;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::image::opengles::OpenGLSurfaceChangedInterface','org::allbinary::device::GraphicsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{gl} = ($org::allbinary::device::NullGL10::NULL_GL10 // java::lang::Object::jstatic('org::allbinary::device::NullGL10', 'NULL_GL10'));
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub updateGL {
    my ($self, $gl) = @_;
}


sub set {
    my ($self, $gl) = @_;
}


# throws Exception
sub init {
    my ($self) = @_;
}


# throws Exception
sub update {
    my ($self) = @_;
}


sub setOrthoginalMode {
    my ($self) = @_;
}


sub setCameraMode {
    my ($self) = @_;
}


sub getGlP {
    my ($self) = @_;
        return $self->{gl};
}


sub setFontDebug {
    my ($self, $font, $fontDebug) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use org::allbinary::graphics::font::FontDebugBase ();
use org::allbinary::image::opengles::OpenGLSurfaceChangedInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::device::GraphicsInterface ();
use org::allbinary::device::NullGL10 ();

1;

