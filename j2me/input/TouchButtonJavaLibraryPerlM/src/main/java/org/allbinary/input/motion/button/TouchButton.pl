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

package org::allbinary::input::motion::button::TouchButton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{touchButtonInput} = undef unless exists $self->{touchButtonInput};
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
    $self->{hintAnimationInterface} = undef unless exists $self->{hintAnimationInterface};
    $self->{rawRectangle} = undef unless exists $self->{rawRectangle};
    $self->{xBorder} = 0 unless exists $self->{xBorder};
    $self->{yBorder} = 0 unless exists $self->{yBorder};
    $self->{rectangleP} = ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON'));
    $self->{cellPositionP} = undef unless exists $self->{cellPositionP};
    $self->{animationX} = 0 unless exists $self->{animationX};
    $self->{animationY} = 0 unless exists $self->{animationY};
    $self->{hintAnimationY} = 0 unless exists $self->{hintAnimationY};
}


# throws Exception
sub createButton {
    my ($class, $touchButtonInput, $touchButtonResource, $rawRectangle, $cellPosition, $xBorder, $yBorder) = @_;
        return 'org::allbinary::input::motion::button::TouchButton'->new($touchButtonInput, ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get($touchButtonResource->{RESOURCE})->getInstance(0), ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get($touchButtonResource->{HINT})->getInstance(0), $rawRectangle, $cellPosition, $xBorder, $yBorder);
}


sub new {
    my ($class, $touchButtonInput, $animationInterface, $hintAnimationInterface, $rawRectangle, $cellPosition, $xBorder, $yBorder) = @_;
    @{$java::lang::Object::jpre{$class}}{'xBorder', 'yBorder', 'animationX', 'animationY', 'hintAnimationY'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{touchButtonInput} = $touchButtonInput;
        $self->{animationInterface} = $animationInterface;
        $self->{hintAnimationInterface} = $hintAnimationInterface;
        $self->{rawRectangle} = $rawRectangle;
        $self->{cellPositionP} = $cellPosition;
        $self->{xBorder} = $xBorder;
        $self->{yBorder} = $yBorder;
        $self->updateRectangle();
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Created: ")->append(java::lang::Object::jstring($self))), $self, $self->{commonStrings}->{CONSTRUCTOR});
    return $self;
}


sub paintHint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintHint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintHint');
        $self->{hintAnimationInterface}->paintXY($graphics, $self->{animationX}, $self->{hintAnimationY});
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{animationInterface}->paintXY($graphics, $self->{animationX}, $self->{animationY});
}


sub updateRectangle {
    my ($self) = @_;
    return $self->SUPER::updateRectangle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateRectangle');
        try {
            my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
            my $x = (((($self->{rawRectangle}->getWidth() * $self->{cellPositionP}->getColumn()) & 4294967295) ^ 2147483648) - 2147483648);
            my $y = (((($self->{rawRectangle}->getHeight() * $self->{cellPositionP}->getRow()) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{rectangleP} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new($pointFactory->createXY((((($x + $self->{xBorder}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{yBorder}) & 4294967295) ^ 2147483648) - 2147483648)), $self->{rawRectangle}->getWidth(), $self->{rawRectangle}->getHeight());
            my $point = $self->{rectangleP}->getPoint();
            $self->{animationX} = $point->getX();
            $self->{animationY} = $point->getY();
            $self->{hintAnimationY} = (((($self->{animationY} - 32) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "updateRectangle", $e);
            } else { die $jexception; }}
}


sub getCellPosition {
    my ($self) = @_;
    return $self->SUPER::getCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCellPosition');
        return $self->{cellPositionP};
}


sub getRectangle {
    my ($self) = @_;
    return $self->SUPER::getRectangle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRectangle');
        return $self->{rectangleP};
}


sub getTouchButtonInput {
    my ($self) = @_;
    return $self->SUPER::getTouchButtonInput(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTouchButtonInput');
        return $self->{touchButtonInput};
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        $stringBuffer->append("TouchButton: ");
        $stringBuffer->append($stringUtil->toString($self->getRectangle()));
        $stringBuffer->append(" CellPosition: ");
        $stringBuffer->append($stringUtil->toString($self->{cellPositionP}));
        $stringBuffer->append(" xBorder: ");
        $stringBuffer->appendint($self->{xBorder});
        $stringBuffer->append(" yBorder: ");
        $stringBuffer->appendint($self->{yBorder});
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::graphics::CellPosition ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

