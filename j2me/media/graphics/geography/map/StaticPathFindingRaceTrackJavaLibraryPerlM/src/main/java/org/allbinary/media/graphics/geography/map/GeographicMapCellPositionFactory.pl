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

package org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory';

tie our $hashtable, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable() };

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
sub getInstance {
    my ($self, $geographicMapInterface) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        my $geographicMapCellPositionFactoryCanBeNull = $org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory::hashtable->get($allBinaryTiledLayer->getDataId());
        if (!defined($geographicMapCellPositionFactoryCanBeNull)) {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Creating GeographicMapCellPositionFactory for TileLayer: ")->appendint(int(int($allBinaryTiledLayer->getDataId() // java::lang::Object::jnpe())))), $self, $commonStrings->{GET_INSTANCE});
            $geographicMapCellPositionFactoryCanBeNull = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory'))->new($geographicMapInterface);
            $org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory::hashtable->put($allBinaryTiledLayer->getDataId(), $geographicMapCellPositionFactoryCanBeNull);
            return $geographicMapCellPositionFactoryCanBeNull;
        } else {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Reusing GeographicMapCellPositionFactory for TileLayer: ")->appendint(int(int($allBinaryTiledLayer->getDataId() // java::lang::Object::jnpe())))), $self, $commonStrings->{GET_INSTANCE});
            return $geographicMapCellPositionFactoryCanBeNull;
        }
}


sub getHashtable {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory::hashtable;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();

1;

