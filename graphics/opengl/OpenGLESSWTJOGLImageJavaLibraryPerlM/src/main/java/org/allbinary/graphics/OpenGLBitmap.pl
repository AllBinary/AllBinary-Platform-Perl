# Generated Code Do Not Modify

package org::allbinary::graphics::OpenGLBitmap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::platform::graphics::PlatformBitmapBase';


sub _init_fields {
    my ($self) = @_;
    $self->{image} = undef unless exists $self->{image};
}


sub new {
    my ($class, $bitmap) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{image} = $bitmap;
    return $self;
}


sub getImage {
    my ($self) = @_;
    return $self->SUPER::getImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImage');
        return $self->{image};
}


sub getDepth {
    my ($self) = @_;
    return $self->SUPER::getDepth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDepth');
        if ($self->{image}->isMutable()) {
            my $mutableImage = $self->{image};
            return unpack('l', pack('L', ($mutableImage->getDepth()) & 0xffffffff));
        } else {
            my $immutableImage = $self->{image};
            return unpack('l', pack('L', ($immutableImage->getDepth()) & 0xffffffff));
        }
}


sub getPixels {
    my ($self, $pixels, $offset, $stride, $x, $y, $width, $height) = @_;
    return $self->SUPER::getPixels(@_[1..$#_]) if (@_ != 8) && __PACKAGE__->can('SUPER::getPixels');
        if ($self->{image}->isMutable()) {
            my $mutableImage = $self->{image};
            $mutableImage->getRGB($pixels, $offset, $stride, $x, $y, $width, $height);
        } else {
            my $immutableImage = $self->{image};
            $immutableImage->getRGB($pixels, $offset, $stride, $x, $y, $width, $height);
        }
}


sub setPixels {
    my ($self, $pixels, $offset, $stride, $x, $y, $width, $height) = @_;
    return $self->SUPER::setPixels(@_[1..$#_]) if (@_ != 8) && __PACKAGE__->can('SUPER::setPixels');
        $self->{image}->setRGB2($pixels, $offset, $height, $x, $y, $width, $height);
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return unpack('l', pack('L', ($self->{image}->getWidth()) & 0xffffffff));
}


sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
        return unpack('l', pack('L', ($self->{image}->getHeight()) & 0xffffffff));
}


sub recycle {
    my ($self) = @_;
    return $self->SUPER::recycle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::recycle');
        'org::allbinary::DisposalUtil'->getInstance()->disposeImage($self->{image});
}

use java::lang::Object ();
use javax::microedition::lcdui::Image ();
use org::allbinary::DisposalUtil ();
use org::allbinary::platform::graphics::PlatformBitmapBase ();
use org::microemu::device::swt::SwtImmutableImage ();
use org::microemu::device::swt::SwtMutableImage ();

1;

