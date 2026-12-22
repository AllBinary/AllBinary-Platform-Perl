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

package org::allbinary::input::motion::button::FullTouchButton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::input::motion::button::TouchButton';



# throws Exception
sub createButton {
    my ($class, $touchButtonInput, $touchButtonResource, $rawRectangle, $cellPosition, $xBorder, $yBorder) = @_;
        return 'org::allbinary::input::motion::button::FullTouchButton'->new($touchButtonInput, ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get($touchButtonResource->{RESOURCE})->getInstance(0), ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get($touchButtonResource->{HINT})->getInstance(0), $rawRectangle, $cellPosition, $xBorder, $yBorder);
}


sub new {
    my ($class, $touchButtonInput, $animationInterface, $hintAnimationInterface, $rawRectangle, $cellPosition, $xBorder, $yBorder) = @_;
    my $self = $class->SUPER::new($touchButtonInput, $animationInterface, $hintAnimationInterface, $rawRectangle, $cellPosition, $xBorder, $yBorder);
        # super(...) made $self above
    return $self;
}


sub updateRectangle {
    my ($self) = @_;
    return $self->SUPER::updateRectangle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateRectangle');
        try {
            my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
            my $x = (((($self->{rawRectangle}->getWidth() * $self->{cellPositionP}->getColumn()) & 4294967295) ^ 2147483648) - 2147483648);
            my $y = (((($self->{rawRectangle}->getHeight() * $self->{cellPositionP}->getRow()) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{rectangleP} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new($pointFactory->createXY($x, $y), (((($self->{rawRectangle}->getWidth() + (((((2 * $self->{xBorder}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{rawRectangle}->getHeight() + (((((2 * $self->{yBorder}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648));
            my $point = $self->{rectangleP}->getPoint();
            $self->{animationX} = (((($point->getX() + $self->{xBorder}) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{animationY} = (((($point->getY() + $self->{yBorder}) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{hintAnimationY} = do { use integer; (((((0 + $self->{animationY}) - $self->{rectangleP}->getHeight()) & 4294967295) ^ 2147483648) - 2147483648) >> 1 };
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "updateRectangle", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::graphics::CellPosition ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::input::motion::button::TouchButton ();

1;

