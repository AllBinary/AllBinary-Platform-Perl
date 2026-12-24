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

package org::allbinary::animation::caption::CaptionIndexedAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
    $self->{movieIndexedAnimationInterface} = undef unless exists $self->{movieIndexedAnimationInterface};
    $self->{captionDx} = 0 unless exists $self->{captionDx};
    $self->{captionDy} = 0 unless exists $self->{captionDy};
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
    $self->{time} = 0 unless exists $self->{time};
    $self->{END_EVENT} = undef unless exists $self->{END_EVENT};
    $self->{timeDelayHelper} = undef unless exists $self->{timeDelayHelper};
    $self->{player} = undef unless exists $self->{player};
}


sub new {
    my ($class, $animationInterface, $movieIndexedAnimationInterface, $player, $captionDx, $captionDy, $dx, $dy, $time, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'captionDx', 'captionDy', 'dx', 'dy', 'time'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{animationInterface} = $animationInterface;
        $self->{movieIndexedAnimationInterface} = $movieIndexedAnimationInterface;
        $self->{captionDx} = $captionDx;
        $self->{captionDy} = $captionDy;
        $self->{dx} = $dx;
        $self->{dy} = $dy;
        $self->{time} = $time;
        $self->{END_EVENT} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::AllBinaryEventObject'} // java::lang::Object::jload('org::allbinary::logic::util::event::AllBinaryEventObject'))->new($self);
        my $timePerFrame = ((((int((0 + $self->{time}) / $self->getSize())) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new($timePerFrame);
        $self->{player} = $player;
        $self->{player}->start();
    return $self;
}


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        if ($self->{timeDelayHelper}->isTime(($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime})) {
            $self->{movieIndexedAnimationInterface}->nextFrame();
        }
        if ($self->isLastFrame()) {
            ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationEventHandler'} // java::lang::Object::jload('org::allbinary::animation::AnimationEventHandler'))->getInstance()->fireEvent($self->{END_EVENT});
        }
}


sub isLastFrame {
    my ($self) = @_;
    return $self->SUPER::isLastFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isLastFrame');
        if ($self->{movieIndexedAnimationInterface}->getFrame() == (((($self->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return 1;
        } else {
            return 0;
        }
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        $self->{movieIndexedAnimationInterface}->previousFrame();
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->{movieIndexedAnimationInterface}->setFrame($index);
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return $self->{movieIndexedAnimationInterface}->getFrame();
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return $self->{movieIndexedAnimationInterface}->getSize();
}


sub setSequence {
    my ($self, $sequence) = @_;
    return $self->SUPER::setSequence(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSequence');
}


sub getSequence {
    my ($self) = @_;
    return $self->SUPER::getSequence(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSequence');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance();
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{animationInterface}->paintXY($graphics, (((($x + $self->{captionDx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{captionDy}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{movieIndexedAnimationInterface}->paintXY($graphics, (((($x + $self->{captionDx} + $self->{dx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{captionDy} + $self->{dy}) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
        $self->{animationInterface}->paintThreedXYZ($graphics, (((($x + $self->{captionDx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{captionDy}) & 4294967295) ^ 2147483648) - 2147483648), $z);
        $self->{movieIndexedAnimationInterface}->paintThreedXYZ($graphics, (((($x + $self->{captionDx} + $self->{dx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{captionDy} + $self->{dy}) & 4294967295) ^ 2147483648) - 2147483648), $z);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::media::Player ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::AnimationEventHandler ();
use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();

1;

