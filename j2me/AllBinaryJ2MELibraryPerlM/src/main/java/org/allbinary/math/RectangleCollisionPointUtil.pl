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

package org::allbinary::math::RectangleCollisionPointUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub allPointsInside {
    my ($class, $rectX1, $rectY1, $rectX2, $rectY2, $list) = @_;
        my $rectangleCollisionUtil = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance();
        my $point = undef;
        for (my $index = $list->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $point = $list->{objectArray}->[$index];
            if (!($rectangleCollisionUtil->isInside($rectX1, $rectY1, $rectX2, $rectY2, $point->getX(), $point->getY()))) {
                return 0;
            }
        }
        return 1;
}


sub allPointsInsideCell {
    my ($class, $rectX1, $rectY1, $rectX2, $rectY2, $list, $xCellSize, $yCellSize) = @_;
        my $rectangleCollisionUtil = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance();
        my $point = undef;
        for (my $index = $list->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $point = $list->{objectArray}->[$index];
            if (!($rectangleCollisionUtil->isInside($rectX1, $rectY1, $rectX2, $rectY2, (((($point->getX() * $xCellSize) & 4294967295) ^ 2147483648) - 2147483648), (((($point->getY() * $yCellSize) & 4294967295) ^ 2147483648) - 2147483648)))) {
                return 0;
            }
        }
        return 1;
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();

1;

