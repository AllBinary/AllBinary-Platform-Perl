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

package org::allbinary::game::paint::OverScanColorFillPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::paint::ColorFillPaintable';



sub new {
    my ($class, $basicColor) = @_;
    my $self = $class->SUPER::new($basicColor);
        # super(...) made $self above
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $graphics->setColor($self->{colorP});
        $graphics->fillRect(((((-($graphics->getClipX())) & 4294967295) ^ 2147483648) - 2147483648), ((((-($graphics->getClipY())) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{displayInfoSingleton}->getLastWidth() + ((((($graphics->getClipX() * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{displayInfoSingleton}->getLastHeight() + ((((($graphics->getClipY() * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::game::paint::ColorFillPaintable ();

1;

