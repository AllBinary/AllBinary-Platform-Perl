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

package org::allbinary::game::combat::damage::AnimationDamageFloaters;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::combat::damage::DamageFloaters';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{layerInterface} = undef unless exists $self->{layerInterface};
    $self->{animationInterfaceArray} = undef unless exists $self->{animationInterfaceArray};
    $self->{circularIndexUtil} = undef unless exists $self->{circularIndexUtil};
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
}


sub new {
    my ($class, $layerInterface, $animationInterfaceArray, $dx, $dy) = @_;
    @{$java::lang::Object::jpre{$class}}{'dx', 'dy'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{animationInterfaceArray} = $animationInterfaceArray;
        for (my $index = ((((scalar(@{$self->{animationInterfaceArray}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->{animationInterfaceArray}->[$index]->setFrame($self->{animationInterfaceArray}->[$index]->getSize() - 1);
        }
        $self->{layerInterface} = $layerInterface;
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(scalar(@{$self->{animationInterfaceArray}}));
        $self->{dx} = $dx;
        $self->{dy} = $dy;
    return $self;
}


sub add {
    my ($self, $damage) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::add');
        my $i = $self->{circularIndexUtil}->getIndex();
        $self->{animationInterfaceArray}->[$i]->setFrame(0);
        $self->{circularIndexUtil}->next();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        try {
            my $viewPosition = $self->{layerInterface}->getViewPosition();
            my $x = $viewPosition->getX();
            my $y = $viewPosition->getY();
            for (my $index = 0; $index < scalar(@{$self->{animationInterfaceArray}}); $index++) {
                my $animationInterface = $self->{animationInterfaceArray}->[$index];
                if ($animationInterface->getFrame() < (((($animationInterface->getAnimationSize() - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    my $delta = (((($animationInterface->getFrame() * 20) & 4294967295) ^ 2147483648) - 2147483648);
                    $animationInterface->paintXY($graphics, (((($x + $self->{dx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y - $delta + $self->{dy}) & 4294967295) ^ 2147483648) - 2147483648));
                    $animationInterface->nextFrame();
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            my $canvasStrings = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $canvasStrings->{PAINT}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
# lazy: use org::allbinary::view::ViewPosition ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::combat::damage::DamageFloaters ();

1;

