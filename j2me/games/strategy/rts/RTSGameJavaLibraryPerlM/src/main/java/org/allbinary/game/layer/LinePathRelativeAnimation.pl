# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::layer::LinePathRelativeAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::LinePathAnimation';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::LinePathRelativeAnimation'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::LinePathRelativeAnimation::instanceC;
}


sub paint {
    my ($self, $graphics, $point, $nextPoint, $tiledLayer) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::GPoint')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::GPoint')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::Layer'))) && __PACKAGE__->can('SUPER::paint');
        $graphics->drawLine((((($nextPoint->getX() - $tiledLayer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($nextPoint->getY() - $tiledLayer->getYP()) & 4294967295) ^ 2147483648) - 2147483648), (((($point->getX() - $tiledLayer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($point->getY() - $tiledLayer->getYP()) & 4294967295) ^ 2147483648) - 2147483648));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::layer::Layer ();
use org::allbinary::game::layer::LinePathAnimation ();

1;

