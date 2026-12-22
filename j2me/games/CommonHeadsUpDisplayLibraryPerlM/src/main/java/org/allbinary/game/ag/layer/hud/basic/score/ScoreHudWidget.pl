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

package org::allbinary::game::ag::layer::hud::basic::score::ScoreHudWidget;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ag::layer::hud::basic::NumberStringHud';



# throws Exception
sub getInstance {
    my ($class, $maxscore, $location, $direction) = @_;
        return 'org::allbinary::game::ag::layer::hud::basic::score::ScoreHudWidget'->new($maxscore, $location, $direction, 2, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREY});
}


sub new {
    my ($class, $maxscore, $location, $direction, $bufferZone, $basicColor) = @_;
    my $self = $class->SUPER::new("Pts ", $maxscore, $location, $direction, $bufferZone, $basicColor);
        # super(...) made $self above
        $self->{updateMaxHeight} = 14;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{updateMaxWidth} = (((($font->getSize() * 5) & 4294967295) ^ 2147483648) - 2147483648);
        $self->SUPER::updateMeasurement($graphics);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::ag::layer::hud::basic::NumberStringHud ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();

1;

