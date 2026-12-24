# Generated Code Do Not Modify

package org::allbinary::animation::FillAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{pixelBuffer} = undef unless exists $self->{pixelBuffer};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
}


sub new {
    my ($class, $pixelBuffer, $width, $height, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'width', 'height'} = (0, 0); my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{width} = 100;
        $self->{height} = 100;
        $self->{pixelBuffer} = $pixelBuffer;
    return $self;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        my $changed = 0;
        if (!defined($self->getBasicColorP()) || int($self->getBasicColorP() // java::lang::Object::jnpe()) != int($basicColor // java::lang::Object::jnpe())) {
            $changed = 1;
        }
        $self->SUPER::setBasicColorP($basicColor);
        if ($changed) {
            $self->updateModifiers();
        }
}


sub changeBasicColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::changeBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::changeBasicColor');
        my $changed = 0;
        if (!defined($self->getChangeBasicColor()) || int($self->getChangeBasicColor() // java::lang::Object::jnpe()) != int($basicColor // java::lang::Object::jnpe())) {
            $changed = 1;
        }
        $self->SUPER::changeBasicColor($basicColor);
        if ($changed) {
            $self->updateModifiers();
        }
}


sub setAlpha {
    my ($self, $alpha) = @_;
    return $self->SUPER::setAlpha(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAlpha');
        my $changed = 0;
        if ($self->{alphaP} != $alpha) {
            $changed = 1;
        }
        $self->SUPER::setAlpha($alpha);
        if ($changed) {
            $self->updateModifiers();
        }
}


sub setScale {
    my ($self, $scaleX, $scaleY) = @_;
    return $self->SUPER::setScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setScale');
}


sub setMaxScale {
    my ($self, $maxScaleX, $maxScaleY) = @_;
    return $self->SUPER::setMaxScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setMaxScale');
}


sub updateModifiers {
    my ($self) = @_;
    return $self->SUPER::updateModifiers(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateModifiers');
}


sub paint {
    my ($self, $g) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $g->drawRGB($self->{pixelBuffer}, 0, $self->{width}, 0, 0, $self->{width}, $self->{height}, 1);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::animation::IndexedAnimation ();

1;

