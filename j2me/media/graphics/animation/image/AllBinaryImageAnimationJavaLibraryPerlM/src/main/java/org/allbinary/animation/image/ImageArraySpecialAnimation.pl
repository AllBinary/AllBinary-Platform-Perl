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

package org::allbinary::animation::image::ImageArraySpecialAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::animation::image::ImageArrayAnimation','org::allbinary::animation::special::SpecialAnimationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(270);
    $self->{loopCount} = 0;
    $self->{loopCountTotal} = 1;
}


sub new {
    my ($class, $imageArray, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'loopCount', 'loopCountTotal'} = (0, 0); my $self = $class->SUPER::new($imageArray, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->reset();
    return $self;
}


sub getLoopCount {
    my ($self) = @_;
    return $self->SUPER::getLoopCount(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLoopCount');
        return $self->{loopCount};
}


sub setLastFrame {
    my ($self) = @_;
    return $self->SUPER::setLastFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setLastFrame');
        $self->{circularIndexUtil}->setIndex((((($self->{circularIndexUtil}->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648));
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->setFrame((((($self->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{loopCount} = 0;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        if ($self->getFrame() > 0) {
            if ($self->{timeDelayHelper}->isTime(($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime})) {
                $self->previousFrame();
                if ($self->getFrame() == 0) {
                    (++$self->{loopCount} > 2147483647 && ($self->{loopCount} = -2147483648));
                }
            }
        }
}


sub isComplete {
    my ($self) = @_;
    return $self->SUPER::isComplete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isComplete');
        if ($self->{loopCount} < $self->{loopCountTotal} || $self->getFrame() != 0) {
            return 0;
        } else {
            return 1;
        }
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $x = ((((($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance()->getLastHalfWidth() - (do { use integer; $self->getImage($self->{circularIndexUtil}->getIndex())->getWidth() >> 1 })) & 4294967295) ^ 2147483648) - 2147483648);
        $y = 5;
        $self->SUPER::paintXY($graphics, $x, $y);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimationInterface ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::animation::image::ImageArrayAnimation ();

1;

