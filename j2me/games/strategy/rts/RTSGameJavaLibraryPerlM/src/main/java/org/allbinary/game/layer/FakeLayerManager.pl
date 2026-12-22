# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify

package org::allbinary::game::layer::FakeLayerManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::AllBinaryGameLayerManager','org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{geographicMapInterfaceArray} = ($org::allbinary::media::graphics::geography::map::BasicGeographicMap::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::BasicGeographicMap', 'NULL_BASIC_GEOGRAPHIC_MAP_ARRAY'));
    $self->{cachedGeographicMapCellTypes} = ($org::allbinary::media::graphics::geography::map::GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::GeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY'));
}


sub new {
    my ($class, $gameInfo) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE}, $gameInfo);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getGeographicMapInterface {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapInterface');
        return $self->{geographicMapInterfaceArray};
}


sub setGeographicMapInterface {
    my ($self, $geographicMapInterfaceArray) = @_;
    return $self->SUPER::setGeographicMapInterface(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGeographicMapInterface');
        $self->{geographicMapInterfaceArray} = $geographicMapInterfaceArray;
        $self->{cachedGeographicMapCellTypes} = [(undef) x (scalar(@{$self->{geographicMapInterfaceArray}}))];
}


sub geographicMapCellTypeArray {
    my ($self) = @_;
    return $self->SUPER::geographicMapCellTypeArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::geographicMapCellTypeArray');
        return $self->{cachedGeographicMapCellTypes};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();

1;

