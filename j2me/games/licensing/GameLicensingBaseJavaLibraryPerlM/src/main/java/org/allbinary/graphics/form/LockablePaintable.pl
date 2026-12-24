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

package org::allbinary::graphics::form::LockablePaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::ItemPaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockedResources'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockedResources'))->getInstance()->{LOCKED_DEMO_GAME_FEATURE_RESOURCE})->getInstance(0);
    $self->{lockedIndex} = 0 unless exists $self->{lockedIndex};
}


sub new {
    my ($class, $lockedIndex) = @_;
    @{$java::lang::Object::jpre{$class}}{'lockedIndex'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{lockedIndex} = $lockedIndex;
    return $self;
}


sub paint {
    my ($self, $graphics, $currentIndex, $x, $y) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paint');
        if (($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockedUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockedUtil'))->getInstance()->isLocked() && $currentIndex >= $self->getLockedIndex()) {
            $self->getAnimation()->paintXY($graphics, $x, $y);
        }
}


sub getLockedIndex {
    my ($self) = @_;
    return $self->SUPER::getLockedIndex(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLockedIndex');
        return $self->{lockedIndex};
}


sub getAnimation {
    my ($self) = @_;
    return $self->SUPER::getAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimation');
        return $self->{animation};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::LockedResources ();
# lazy: use org::allbinary::logic::system::security::licensing::LockedUtil ();
use org::allbinary::graphics::form::ItemPaintable ();

1;

