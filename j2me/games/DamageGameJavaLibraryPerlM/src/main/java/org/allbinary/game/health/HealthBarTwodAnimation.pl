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

package org::allbinary::game::health::HealthBarTwodAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::health::HealthBarAnimation';



sub new {
    my ($class, $layerInterface, $location) = @_;
    my $self = $class->SUPER::new($layerInterface, $location);
        # super(...) made $self above
    return $self;
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        my $ax = $self->{allbinaryLayer}->getViewPosition()->getX();
        $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->{basicColor}, $self->{colorP});
        $graphics->fillRect($ax, (((($self->getY() - 1) & 4294967295) ^ 2147483648) - 2147483648), $self->{x2}, $self->{thickness});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::game::health::HealthBarAnimation ();

1;

