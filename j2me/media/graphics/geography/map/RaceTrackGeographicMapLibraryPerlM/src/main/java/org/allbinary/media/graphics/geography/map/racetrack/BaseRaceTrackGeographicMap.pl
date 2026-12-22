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

package org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::BasicGeographicMap','org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{raceTrackInfo} = undef unless exists $self->{raceTrackInfo};
    $self->{raceTrackData} = undef unless exists $self->{raceTrackData};
    $self->{miniGeographicMap} = undef unless exists $self->{miniGeographicMap};
}


sub new {
    my ($class, $raceTrackInfo, $raceTrackData, $tiledLayer, $miniGeographicMap, $geographicMapCellPositionFactoryInterface, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory) = @_;
    my $self = $class->SUPER::new($raceTrackInfo->getId(), $raceTrackInfo->getName(), $raceTrackData->getCellTypeIdToGeographicMapCellTypeArray(), $tiledLayer, $raceTrackInfo->getForegroundBasicColor(), $raceTrackInfo->getBackgroundBasicColor(), $geographicMapCellPositionFactoryInterface, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{raceTrackInfo} = $raceTrackInfo;
        $self->{raceTrackData} = $raceTrackData;
        $self->{miniGeographicMap} = $miniGeographicMap;
        my $miniTiledLayer = $self->{miniGeographicMap}->getAllBinaryTiledLayer();
        if ($miniTiledLayer->getColumns() != $self->getGeographicMapCellPositionFactory()->getColumns()) {
            my $error = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("RaceTrackMap has incorrect Mini Map columns: ")->appendint($miniTiledLayer->getColumns())->append(" != ")->appendint($self->getGeographicMapCellPositionFactory()->getColumns()));
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR});
            die java::lang::Throwable::jnew('java::lang::Exception', $error);
        }
        if ($miniTiledLayer->getRows() != $self->getGeographicMapCellPositionFactory()->getRows()) {
            my $error = "RaceTrackMap has incorrect Mini Map rows";
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR});
            die java::lang::Throwable::jnew('java::lang::Exception', $error);
        }
    return $self;
}


sub getRaceTrackInfo {
    my ($self) = @_;
    return $self->SUPER::getRaceTrackInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRaceTrackInfo');
        return $self->{raceTrackInfo};
}


sub setRaceTrackInfo {
    my ($self, $aRaceTrackInfo) = @_;
    return $self->SUPER::setRaceTrackInfo(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRaceTrackInfo');
        $self->{raceTrackInfo} = $aRaceTrackInfo;
}


sub setMiniBasicGeographicMap {
    my ($self, $miniBasicGeographicMap) = @_;
    return $self->SUPER::setMiniBasicGeographicMap(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::setMiniBasicGeographicMap');
        $self->{miniGeographicMap} = $miniBasicGeographicMap;
}


sub getMiniBasicGeographicMap {
    my ($self) = @_;
    return $self->SUPER::getMiniBasicGeographicMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMiniBasicGeographicMap');
        return $self->{miniGeographicMap};
}


sub getRaceTrackData {
    my ($self) = @_;
    return $self->SUPER::getRaceTrackData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRaceTrackData');
        return $self->{raceTrackData};
}


sub setRaceTrackData {
    my ($self, $raceTrackData) = @_;
    return $self->SUPER::setRaceTrackData(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRaceTrackData');
        $self->{raceTrackData} = $raceTrackData;
}


sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
        return $self->SUPER::getId();
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $self->SUPER::getName();
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->SUPER::reset();
}


sub getAllBinaryTiledLayer {
    my ($self) = @_;
    return $self->SUPER::getAllBinaryTiledLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAllBinaryTiledLayer');
        return $self->SUPER::getAllBinaryTiledLayer();
}


sub getCellTypeFromMapCellTypeInt {
    my ($self, $cellTypeId) = @_;
    return $self->SUPER::getCellTypeFromMapCellTypeInt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getCellTypeFromMapCellTypeInt');
        return (((($self->SUPER::getCellTypeFromMapCellTypeInt($cellTypeId)) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub getCellTypeAt {
    my ($self, $cellPosition) = @_;
    return $self->SUPER::getCellTypeAt(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getCellTypeAt');
        return $self->SUPER::getCellTypeAt($cellPosition);
}


sub getForegroundBasicColor {
    my ($self) = @_;
    return $self->SUPER::getForegroundBasicColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getForegroundBasicColor');
        return $self->SUPER::getForegroundBasicColor();
}


sub getBackgroundBasicColor {
    my ($self) = @_;
    return $self->SUPER::getBackgroundBasicColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBackgroundBasicColor');
        return $self->SUPER::getBackgroundBasicColor();
}

use java::lang::Object ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface ();

1;

