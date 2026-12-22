# Generated Code Do Not Modify

package org::allbinary::device::OpenGLESGraphics;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::lcdui::Graphics','org::allbinary::image::opengles::OpenGLSurfaceChangedInterface','org::allbinary::device::GraphicsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{gl} = ($org::allbinary::device::NullGL10::NULL_GL10 // java::lang::Object::jstatic('org::allbinary::device::NullGL10', 'NULL_GL10'));
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub updateGL {
    my ($self, $gl) = @_;
    return $self->SUPER::updateGL(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateGL');
}


sub set {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
}


# throws Exception
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
}


sub setOrthoginalMode {
    my ($self) = @_;
    return $self->SUPER::setOrthoginalMode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setOrthoginalMode');
}


sub setCameraMode {
    my ($self) = @_;
    return $self->SUPER::setCameraMode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setCameraMode');
}


sub getGl10 {
    my ($self) = @_;
    return $self->SUPER::getGl10(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGl10');
        return $self->{gl};
}


sub setFontDebug {
    my ($self, $font, $fontDebug) = @_;
    return $self->SUPER::setFontDebug(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::font::FontDebugBase'))) && __PACKAGE__->can('SUPER::setFontDebug');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Font ();
use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::font::FontDebugBase ();
use org::allbinary::image::opengles::OpenGLSurfaceChangedInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::device::GraphicsInterface ();
use org::allbinary::device::NullGL10 ();

1;

