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
            return (((($mutableImage->getDepth()) & 4294967295) ^ 2147483648) - 2147483648);
        } else {
            my $immutableImage = $self->{image};
            return (((($immutableImage->getDepth()) & 4294967295) ^ 2147483648) - 2147483648);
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
        return $self->{image}->getWidth();
}


sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
        return $self->{image}->getHeight();
}


sub recycle {
    my ($self) = @_;
    return $self->SUPER::recycle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::recycle');
        ($java::lang::Object::jloaded{'org::allbinary::DisposalUtil'} // java::lang::Object::jload('org::allbinary::DisposalUtil'))->getInstance()->disposeImage($self->{image});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::DisposalUtil ();
use org::allbinary::platform::graphics::PlatformBitmapBase ();
# lazy: use org::microemu::device::swt::SwtImmutableImage ();
# lazy: use org::microemu::device::swt::SwtMutableImage ();

1;

