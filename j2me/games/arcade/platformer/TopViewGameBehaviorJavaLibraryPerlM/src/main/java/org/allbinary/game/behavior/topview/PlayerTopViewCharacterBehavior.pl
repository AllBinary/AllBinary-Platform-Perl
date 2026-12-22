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

package org::allbinary::game::behavior::topview::PlayerTopViewCharacterBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::behavior::topview::TopViewCharacterBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub terrainEvent {
    my ($self, $layer, $direction, $x, $y, $geographicMapInterfaceArray, $geographicMapCellPosition) = @_;
    return $self->SUPER::terrainEvent(@_[1..$#_]) if (@_ != 7 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::direction::Direction')) || (defined($_[6]) && !UNIVERSAL::isa($_[6], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::terrainEvent');
        ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->fireEvent(($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventCircularStaticPool'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventCircularStaticPool'))->getInstance()->getNextInstance($layer));
}


sub terrainMove {
    my ($self, $layer, $geographicMapInterfaceArray, $x, $y) = @_;
    return $self->SUPER::terrainMove(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::terrainMove');
        my $basicGeographicMapUtil = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil'))->getInstance();
        $basicGeographicMapUtil->setPosition($geographicMapInterfaceArray, $x, $y);
}


sub moveIfOnScreen {
    my ($self, $layer, $ax, $ay) = @_;
    return $self->SUPER::moveIfOnScreen(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::moveIfOnScreen');
}


sub isTiledLayerMoveable {
    my ($self, $terrainTiledLayer, $x, $y) = @_;
    return $self->SUPER::isTiledLayerMoveable(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryTiledLayer'))) && __PACKAGE__->can('SUPER::isTiledLayerMoveable');
        return ((((($terrainTiledLayer->getXP() + ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance()->getLastWidth()) & 4294967295) ^ 2147483648) - 2147483648) < $terrainTiledLayer->getWidth() || $x < 0) && ($terrainTiledLayer->getXP() > 0 || $x > 0);
}

use java::lang::Object ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::tracking::TrackingEventCircularStaticPool ();
# lazy: use org::allbinary::game::tracking::TrackingEventHandler ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::game::behavior::topview::TopViewCharacterBehavior ();

1;

