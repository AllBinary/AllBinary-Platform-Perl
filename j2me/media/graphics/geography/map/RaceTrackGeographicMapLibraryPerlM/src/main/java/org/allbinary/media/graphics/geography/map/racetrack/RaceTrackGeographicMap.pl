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

package org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap';


sub _init_fields {
    my ($self) = @_;
    $self->{customMapGenerator} = undef unless exists $self->{customMapGenerator};
}


sub new {
    my ($class, $raceTrackInfo, $raceTrackData, $tiledLayerFactoryInterface, $geographicMapCellPositionFactoryInterface, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory, $customMapGeneratorBaseFactory) = @_;
    my $self = $class->SUPER::new($raceTrackInfo, $raceTrackData, $tiledLayerFactoryInterface->getInstance($raceTrackInfo, $raceTrackData), ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory'))->new()->getInstance($raceTrackInfo, $raceTrackData, $tiledLayerFactoryInterface, $geographicMapCellPositionFactoryInterface, $geographicMapCellTypeFactory), $geographicMapCellPositionFactoryInterface, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{customMapGenerator} = $customMapGeneratorBaseFactory->create($self);
    return $self;
}


sub getCustomMapGenerator {
    my ($self) = @_;
    return $self->SUPER::getCustomMapGenerator(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCustomMapGenerator');
        return $self->{customMapGenerator};
}


# throws Exception
sub isValid {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::isValid');
        my $customMapArray = $self->{customMapGenerator}->getCustomMapArray();
        if ($geographicMapCellPosition->getColumn() >= scalar(@{$customMapArray->[0]})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Column: ");
            $stringBuffer->appendint($geographicMapCellPosition->getColumn());
            $stringBuffer->append(" not in: ");
            $stringBuffer->appendint(scalar(@{$customMapArray->[0]}));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
            if ($geographicMapCellPosition->getColumn() == scalar(@{$customMapArray->[0]})) {
                return 1;
            } else {
                return 0;
            }
        } elsif ($geographicMapCellPosition->getRow() > scalar(@{$customMapArray})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Row: ");
            $stringBuffer->appendint($geographicMapCellPosition->getRow());
            $stringBuffer->append(" not in: ");
            $stringBuffer->appendint(scalar(@{$customMapArray}));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
            if ($geographicMapCellPosition->getRow() == scalar(@{$customMapArray})) {
                return 1;
            } else {
                return 0;
            }
        }
        return 1;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
use org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory ();

1;

