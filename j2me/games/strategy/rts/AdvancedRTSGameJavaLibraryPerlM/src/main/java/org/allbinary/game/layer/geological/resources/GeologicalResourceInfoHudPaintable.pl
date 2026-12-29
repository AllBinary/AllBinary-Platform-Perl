# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable';

our $RESOURCES = "Resources: ";

sub _init_fields {
    my ($self) = @_;
    $self->{keyvalueDrawString_pGeologicalResourceInfoHudPaintable} = undef unless exists $self->{keyvalueDrawString_pGeologicalResourceInfoHudPaintable};
    $self->{fontHeight} = 0;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'fontHeight'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{keyvalueDrawString_pGeologicalResourceInfoHudPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::draw::KeyValueDrawCharArray'} // java::lang::Object::jload('org::allbinary::graphics::draw::KeyValueDrawCharArray'))->new($org::allbinary::game::layer::geological::resources::GeologicalResourceInfoHudPaintable::RESOURCES, $self->{textX});
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        $self->SUPER::updateMeasurement($graphics);
        my $font = $graphics->getFont();
        $self->{fontHeight} = (((((2 * $font->getHeight()) & 4294967295) ^ 2147483648) - 2147483648));
}


sub updateSelectionInfo {
    my ($self) = @_;
    return $self->SUPER::updateSelectionInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateSelectionInfo');
        $self->SUPER::updateSelectionInfo();
        my $rtsLayer = $self->{rtsLayerP};
        my $list = $rtsLayer->{geographicMapCellPositionAreaBase}->getOccupyingGeographicMapCellPositionList();
        my $total = 0;
        for (my $index = $list->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            my $geographicMapCellPosition = $list->get($index);
            $total = (((($total + ($geographicMapCellPosition->getGeologicalResource()->getTotal())) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->{keyvalueDrawString_pGeologicalResourceInfoHudPaintable}->update($self->getPrimitiveLongUtil()->getCharArray($total), $self->getPrimitiveLongUtil()->getCurrentTotalDigits());
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
        $self->{keyvalueDrawString_pGeologicalResourceInfoHudPaintable}->paint($graphics, ((((($self->{y} + $self->{fontHeight}) & 4294967295) ^ 2147483648) - 2147483648)));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
use org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::graphics::draw::KeyValueDrawCharArray ();

1;

