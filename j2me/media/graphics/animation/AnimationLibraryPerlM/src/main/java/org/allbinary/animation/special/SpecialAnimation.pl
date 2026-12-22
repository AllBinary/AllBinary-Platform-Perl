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

package org::allbinary::animation::special::SpecialAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation','org::allbinary::animation::special::SpecialAnimationInterface';

tie our $NULL_SPECIAL_ANIMATION, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::special::SpecialAnimation'->new(($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehavior'))->new(1, 250)) };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::special::SpecialAnimation::NULL_SPECIAL_ANIMATION;
}


sub new {
    my ($class, $animationBehavior) = @_;
    my $self = $class->SUPER::new($animationBehavior);
        # super(...) made $self above
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        my $indexedAnimationBehavior = ($self->{animationBehaviorP});
        (++$indexedAnimationBehavior->{loopIndex} > 2147483647 && ($indexedAnimationBehavior->{loopIndex} = -2147483648));
}


sub setLastFrame {
    my ($self) = @_;
    return $self->SUPER::setLastFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setLastFrame');
}


sub isComplete {
    my ($self) = @_;
    return $self->SUPER::isComplete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isComplete');
        return 0;
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
}


sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::IndexedAnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimationInterface ();

1;

