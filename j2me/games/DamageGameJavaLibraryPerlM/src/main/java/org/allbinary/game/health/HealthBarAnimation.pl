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

package org::allbinary::game::health::HealthBarAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::animation::Animation';


sub _init_fields {
    my ($self) = @_;
    $self->{basicColorFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
    $self->{x2} = 0 unless exists $self->{x2};
    $self->{thickness} = 0 unless exists $self->{thickness};
    $self->{location} = 0 unless exists $self->{location};
    $self->{allbinaryLayer} = undef unless exists $self->{allbinaryLayer};
}


sub new {
    my ($class, $layerInterface, $location) = @_;
    @{$java::lang::Object::jpre{$class}}{'x2', 'thickness', 'location'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{allbinaryLayer} = $layerInterface;
        $self->{location} = $location;
        my $basicHudFactory = ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance();
        if ($self->{location} != $basicHudFactory->{TOPLEFT} && $self->{location} != $basicHudFactory->{BOTTOMLEFT}) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Location Not Valid");
        }
        if ($layerInterface->getWidth() > 40) {
            $self->{thickness} = 3;
        } elsif ($layerInterface->getWidth() > 20) {
            $self->{thickness} = 2;
        } else {
            $self->{thickness} = 1;
        }
    return $self;
}


sub onHealthChange {
    my ($self, $newX2) = @_;
    return $self->SUPER::onHealthChange(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onHealthChange');
        $self->{x2} = $newX2;
        my $quarter = (do { use integer; $self->{allbinaryLayer}->getWidth() >> 2 });
        if ($self->{x2} > (((($quarter * 3) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{basicColor} = $self->{basicColorFactory}->{GREEN};
            $self->{colorP} = int($self->{basicColor} // java::lang::Object::jnpe());
        } elsif ($self->{x2} > (((($quarter * 2) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{basicColor} = $self->{basicColorFactory}->{YELLOW};
            $self->{colorP} = int($self->{basicColor} // java::lang::Object::jnpe());
        } elsif ($self->{x2} > $quarter) {
            $self->{basicColor} = $self->{basicColorFactory}->{ORANGE};
            $self->{colorP} = int($self->{basicColor} // java::lang::Object::jnpe());
        } else {
            $self->{basicColor} = $self->{basicColorFactory}->{RED};
            $self->{colorP} = int($self->{basicColor} // java::lang::Object::jnpe());
        }
}


sub getY {
    my ($self) = @_;
    return $self->SUPER::getY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY');
        my $basicHudFactory = ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance();
        if ($self->{location} == $basicHudFactory->{TOPLEFT}) {
            return (((($self->{allbinaryLayer}->getViewPosition()->getY() - 4) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif ($self->{location} == $basicHudFactory->{BOTTOMLEFT}) {
            return (((($self->{allbinaryLayer}->getViewPosition()->getY2() + 4) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return -1;
}

use java::lang::Object ();
use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::game::graphics::hud::BasicHudFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();

1;

