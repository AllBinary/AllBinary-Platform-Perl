#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::game::ag::layer::hud::basic::life::LivesHudWidget;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::graphics::hud::BasicHud','org::allbinary::graphics::paint::PaintableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{lifeInterface} = undef unless exists $self->{lifeInterface};
    $self->{xArray} = undef unless exists $self->{xArray};
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
}


sub new {
    my ($class, $animationInterface, $lifeInterface, $location, $direction) = @_;
    my $self = $class->SUPER::new($location, $direction, 2, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
    _init_fields($self);
        # super(...) made $self above
        $self->{lifeInterface} = $lifeInterface;
        my $size = $self->getLifeInterface()->getMaxlives();
        $self->{xArray} = [(0) x ($size)];
        $self->{animationInterface} = $animationInterface;
        $self->{updateMaxWidth} = (((($self->{lifeInterface}->getMaxlives() * 16) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{updateMaxHeight} = 16;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        $self->SUPER::updateMeasurement($graphics);
        my $maxLives = $self->getLifeInterface()->getMaxlives();
        for (my $index = 0; $index < $maxLives; $index++) {
            do { my $ja = $self->{xArray}; my $ji = $index; $ja->[$ji] = (((($self->getX() + ((((($index * 16) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) };
        }
}


sub onDisplayChangeEvent {
    my ($self, $displayChangeEvent) = @_;
    return $self->SUPER::onDisplayChangeEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::displayable::event::DisplayChangeEvent'))) && __PACKAGE__->can('SUPER::onDisplayChangeEvent');
        $self->SUPER::onDisplayChangeEvent($displayChangeEvent);
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


sub setX {
    my ($self, $x) = @_;
    return $self->SUPER::setX(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setX');
        $self->SUPER::setX($x);
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        for (my $index = $self->getLifeInterface()->get(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationInterface}->paintXY($graphics, $self->{xArray}->[$index], $self->getY());
        }
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
}


sub getLifeInterface {
    my ($self) = @_;
    return $self->SUPER::getLifeInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLifeInterface');
        return $self->{lifeInterface};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::game::ag::life::Life ();
use org::allbinary::game::graphics::hud::BasicHud ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
use org::allbinary::graphics::paint::PaintableInterface ();

1;

