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

package org::allbinary::game::health::HealthBar;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable','org::allbinary::game::health::HealthListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
    $self->{healthInterface} = undef unless exists $self->{healthInterface};
    $self->{allbinaryLayer} = undef unless exists $self->{allbinaryLayer};
}


sub new {
    my ($class, $layerInterface, $healthInterface, $animationInterface, $direction) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{allbinaryLayer} = $layerInterface;
        $self->{animationInterface} = $animationInterface;
        $self->{healthInterface} = $healthInterface;
        $self->{healthInterface}->addListener($self);
        $self->onHealthChange();
    return $self;
}


sub onHealthChange {
    my ($self) = @_;
    return $self->SUPER::onHealthChange(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::onHealthChange');
        $self->{animationInterface}->onHealthChange(((((int((((($self->{healthInterface}->getHealth() * $self->{allbinaryLayer}->getWidth()) & 4294967295) ^ 2147483648) - 2147483648) / $self->{healthInterface}->getMaxHealth())) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{animationInterface}->paintXY($graphics, 0, 0);
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
        $self->{animationInterface}->paintThreedXYZ($graphics, 0, 0, 0);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::game::health::HealthListenerInterface ();

1;

