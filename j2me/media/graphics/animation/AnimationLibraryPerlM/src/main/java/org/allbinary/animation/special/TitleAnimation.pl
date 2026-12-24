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

package org::allbinary::animation::special::TitleAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{systemWrapper} = ($java::lang::Object::jloaded{'org::allbinary::logic::ABSystemWrapper'} // java::lang::Object::jload('org::allbinary::logic::ABSystemWrapper'))->getInstance();
    $self->{deltaX} = 0.0 unless exists $self->{deltaX};
    $self->{deltaY} = 0.0 unless exists $self->{deltaY};
    $self->{deltaZ} = 0.0 unless exists $self->{deltaZ};
    $self->{basicColorArray} = undef unless exists $self->{basicColorArray};
    $self->{dxArray} = undef unless exists $self->{dxArray};
    $self->{dyArray} = undef unless exists $self->{dyArray};
    $self->{widthP} = 0 unless exists $self->{widthP};
    $self->{animationInterfaceArray} = undef unless exists $self->{animationInterfaceArray};
    $self->{sizeP} = 0 unless exists $self->{sizeP};
    $self->{y} = 0 unless exists $self->{y};
    $self->{lastFrameStartTime} = 0 unless exists $self->{lastFrameStartTime};
    $self->{displayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{CLEAR_COLOR} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{CLEAR_COLOR};
}


sub createAnimation {
    my ($class, $animationInterfaceArray, $basicColorArray, $dxArray, $dyArray, $y, $width) = @_;
        return 'org::allbinary::animation::special::TitleAnimation'->new($animationInterfaceArray, $basicColorArray, $dxArray, $dyArray, $y, $width, ($java::lang::Object::jloaded{'org::allbinary::animation::IndexedAnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::IndexedAnimationBehavior'))->new(1, 250));
}


sub new {
    my ($class, $animationInterfaceArray, $basicColorArray, $dxArray, $dyArray, $y, $width, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'deltaX', 'deltaY', 'deltaZ', 'widthP', 'sizeP', 'y', 'lastFrameStartTime'} = (0.0, 0.0, 0.0, 0, 0, 0, 0); my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{lastFrameStartTime} = $self->{systemWrapper}->currentTimeMillis();
        $self->{animationInterfaceArray} = $animationInterfaceArray;
        $self->{sizeP} = scalar(@{$self->{animationInterfaceArray}});
        $self->{basicColorArray} = $basicColorArray;
        $self->{dxArray} = $dxArray;
        $self->{dyArray} = $dyArray;
        $self->{y} = $y;
        $self->{widthP} = $width;
        $self->reset();
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        my $currentTime = $self->{systemWrapper}->currentTimeMillis();
        my $totalTimeElapsed = do { use integer; $currentTime - $self->{lastFrameStartTime} };
        my $indexedAnimationBehavior = $self->getAnimationBehavior();
        if ($totalTimeElapsed > $indexedAnimationBehavior->{frameDelayTime}) {
            $self->previousFrame();
            $self->{lastFrameStartTime} = $currentTime;
        }
        if ($self->{animationInterfaceArray}->[0]->getFrame() == 0) {
            (++$indexedAnimationBehavior->{loopIndex} > 2147483647 && ($indexedAnimationBehavior->{loopIndex} = -2147483648));
        }
}


sub isComplete {
    my ($self) = @_;
    return $self->SUPER::isComplete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isComplete');
        my $indexedAnimationBehavior = $self->getAnimationBehavior();
        if ($indexedAnimationBehavior->{loopTotal} == -1 || $indexedAnimationBehavior->{loopIndex} < $indexedAnimationBehavior->{loopTotal} || $self->getFrame() != 0) {
            return 0;
        } else {
            return 1;
        }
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


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return (((($self->{animationInterfaceArray}->[0]->getSize()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return (((($self->{animationInterfaceArray}->[0]->getFrame()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub setFrame {
    my ($self, $frame) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        for (my $index = 0; $index < $self->{sizeP}; $index++) {
            $self->{animationInterfaceArray}->[$index]->setFrame($frame);
        }
}


sub setLastFrame {
    my ($self) = @_;
    return $self->SUPER::setLastFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setLastFrame');
        $self->setFrame((((($self->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648));
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->setLastFrame();
        my $indexedAnimationBehavior = ($self->getAnimationBehavior());
        $indexedAnimationBehavior->reset();
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        for (my $index = 0; $index < $self->{sizeP}; $index++) {
            $self->{animationInterfaceArray}->[$index]->previousFrame();
        }
}


sub paintFrameXY {
    my ($self, $graphics, $frame, $x, $y) = @_;
    return $self->SUPER::paintFrameXY(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintFrameXY');
        $self->setFrame($frame);
        $self->paintXY($graphics, $x, $y);
}


sub paintXY {
    my ($self, $graphics, $ax, $ay) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        my $x = 0;
        if ($self->{widthP} != (-2147483648)) {
            $x = (int(((((($self->{displayInfoSingleton}->getLastWidth() - $self->{widthP}) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
        }
        my $deltaX = 0;
        my $deltaY = 0;
        for (my $index = 0; $index < $self->{sizeP}; $index++) {
            $deltaX = (((($self->{dxArray}->[$index] + $x) & 4294967295) ^ 2147483648) - 2147483648);
            $deltaY = (((($self->{dyArray}->[$index] + $self->{y}) & 4294967295) ^ 2147483648) - 2147483648);
            if (!java::lang::Object::jsame($self->{basicColorArray}->[$index], $self->{CLEAR_COLOR})
            ) {
                $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->{basicColorArray}->[$index]);
            }
            $self->{animationInterfaceArray}->[$index]->paintXY($graphics, $deltaX, $deltaY);
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::IndexedAnimationBehavior ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::logic::ABSystemWrapper ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
use org::allbinary::animation::special::SpecialAnimation ();

1;

