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

package org::allbinary::game::displayable::canvas::BasicPaintablesCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::GameCommandCanvas';


sub _init_fields {
    my ($self) = @_;
    $self->{paintableArray} = undef unless exists $self->{paintableArray};
    $self->{colorFillPaintable} = undef unless exists $self->{colorFillPaintable};
}


sub new {
    my ($class, $cmdListener, $name, $allBinaryGameLayerManager, $paintableArray) = @_;
    my $self = $class->SUPER::new($cmdListener, $name, $allBinaryGameLayerManager->getBackgroundBasicColor(), $allBinaryGameLayerManager->getForegroundBasicColor());
    _init_fields($self);
        # super(...) made $self above
        $self->{paintableArray} = $paintableArray;
        $self->{colorFillPaintable} = ($java::lang::Object::jloaded{'org::allbinary::game::paint::ColorFillPaintableFactory'} // java::lang::Object::jload('org::allbinary::game::paint::ColorFillPaintableFactory'))->getInstance()->getInstance($allBinaryGameLayerManager->getBackgroundBasicColor(), 0);
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{colorFillPaintable}->paint($graphics);
        $graphics->setColor($self->{foregroundColor});
        for (my $index = ((((scalar(@{$self->{paintableArray}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->{paintableArray}->[$index]->paint($graphics);
        }
        $self->SUPER::paint($graphics);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::paint::ColorFillBasePaintable ();
# lazy: use org::allbinary::game::paint::ColorFillPaintableFactory ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
use org::allbinary::game::displayable::canvas::GameCommandCanvas ();

1;

