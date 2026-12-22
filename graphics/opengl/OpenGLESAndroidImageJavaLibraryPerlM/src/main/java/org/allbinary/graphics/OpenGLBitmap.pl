# Generated Code Do Not Modify

package org::allbinary::graphics::OpenGLBitmap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::platform::graphics::PlatformBitmapBase';


sub _init_fields {
    my ($self) = @_;
    $self->{bitmap} = undef unless exists $self->{bitmap};
}


sub new {
    my ($class, $bitmap) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{bitmap} = $bitmap;
    return $self;
}


sub getPixels {
    my ($self, $pixels, $offset, $stride, $x, $y, $width, $height) = @_;
    return $self->SUPER::getPixels(@_[1..$#_]) if (@_ != 8) && __PACKAGE__->can('SUPER::getPixels');
        $self->{bitmap}->getPixels($pixels, $offset, $stride, $x, $y, $width, $height);
}


sub setPixels {
    my ($self, $pixels, $offset, $stride, $x, $y, $width, $height) = @_;
    return $self->SUPER::setPixels(@_[1..$#_]) if (@_ != 8) && __PACKAGE__->can('SUPER::setPixels');
        $self->{bitmap}->setPixels($pixels, $offset, $stride, $x, $y, $width, $height);
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return (((($self->{bitmap}->getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
        return (((($self->{bitmap}->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub recycle {
    my ($self) = @_;
    return $self->SUPER::recycle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::recycle');
        $self->{bitmap}->recycle();
}

use java::lang::Object ();
# use android::graphics::Bitmap ();
use org::allbinary::platform::graphics::PlatformBitmapBase ();

1;

