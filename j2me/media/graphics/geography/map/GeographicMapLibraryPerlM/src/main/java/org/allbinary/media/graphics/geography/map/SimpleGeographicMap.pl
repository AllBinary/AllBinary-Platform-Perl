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

package org::allbinary::media::graphics::geography::map::SimpleGeographicMap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{id} = undef unless exists $self->{id};
    $self->{name} = undef unless exists $self->{name};
    $self->{cellTypeIdToGeographicMapCellType} = undef unless exists $self->{cellTypeIdToGeographicMapCellType};
    $self->{tiledLayer} = undef unless exists $self->{tiledLayer};
    $self->{foregroundBasicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{NULL_COLOR};
    $self->{backgroundBasicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{NULL_COLOR};
    $self->{geographicMapCellTypeFactory} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'))->getInstance();
}


sub new {
    my ($class, $id, $name, $cellTypeIdToGeographicMapCellType, $tiledLayer, $foregroundBasicColor, $backgroundBasicColor) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{id} = $id;
        $self->{name} = $name;
        $self->{cellTypeIdToGeographicMapCellType} = $cellTypeIdToGeographicMapCellType;
        $self->{tiledLayer} = $tiledLayer;
        $self->setBackgroundBasicColor($backgroundBasicColor);
        $self->setForegroundBasicColor($foregroundBasicColor);
    return $self;
}


sub getId {
    my ($self) = @_;
        return $self->{id};
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub reset {
    my ($self) = @_;
}


sub getAllBinaryTiledLayer {
    my ($self) = @_;
        return $self->{tiledLayer};
}


# throws Exception
sub getCellTypeAt {
    my ($self, $cellPosition) = @_;
        my $i_column = $cellPosition->getColumn();
        my $i_row = $cellPosition->getRow();
        my $cellTypeId = $self->{tiledLayer}->getCell($i_column, $i_row);
        if ($cellTypeId < 0) {
            $cellTypeId = $self->{tiledLayer}->getAnimatedTile($cellTypeId);
        }
        return $self->{geographicMapCellTypeFactory}->get($self->{cellTypeIdToGeographicMapCellType}->[$cellTypeId]);
}


sub getCellTypeFromMapCellTypeInt {
    my ($self, $cellTypeId) = @_;
        return $self->{cellTypeIdToGeographicMapCellType}->[$cellTypeId];
}


sub getForegroundBasicColor {
    my ($self) = @_;
        return $self->{foregroundBasicColor};
}


sub setForegroundBasicColor {
    my ($self, $foregroundBasicColor) = @_;
        $self->{foregroundBasicColor} = $foregroundBasicColor;
}


sub getBackgroundBasicColor {
    my ($self) = @_;
        return $self->{backgroundBasicColor};
}


sub setBackgroundBasicColor {
    my ($self, $backgroundBasicColor) = @_;
        $self->{backgroundBasicColor} = $backgroundBasicColor;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();

1;

