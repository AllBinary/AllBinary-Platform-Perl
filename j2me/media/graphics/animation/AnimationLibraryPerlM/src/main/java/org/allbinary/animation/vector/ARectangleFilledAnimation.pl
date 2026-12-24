# Generated Code Do Not Modify

package org::allbinary::animation::vector::ARectangleFilledAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::vector::RectangleFilledAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'x', 'y'} = (0, 0); my $self = $class->SUPER::new(0, 0, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK});
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}


sub paintXY {
    my ($self, $graphics, $unusedX, $unusedY) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->SUPER::paintXY($graphics, $self->{x}, $self->{y});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::animation::vector::RectangleFilledAnimation ();

1;

