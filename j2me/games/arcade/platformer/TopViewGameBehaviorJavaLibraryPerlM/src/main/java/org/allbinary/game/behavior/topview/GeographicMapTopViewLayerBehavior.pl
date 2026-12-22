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

package org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::behavior::topview::TopViewGameLayerBehavior';



sub new {
    my ($class, $maxGravityActionIndex) = @_;
    my $self = $class->SUPER::new($maxGravityActionIndex);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y) = @_;
    return $self->SUPER::getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(@_[1..$#_]) if (@_ != 7 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation');
        return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
}


# throws Exception
sub getGeographicMapCellPositionIfNotSolidBlockOrOffMap {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer) = @_;
    return $self->SUPER::getGeographicMapCellPositionIfNotSolidBlockOrOffMap(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionIfNotSolidBlockOrOffMap');
        return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
}


# throws Exception
sub getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPositionList, $velocityProperties, $layer) = @_;
    return $self->SUPER::getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap');
        return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
}


# throws Exception
sub gravity {
    my ($self, $velocityProperties, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) = @_;
    return $self->SUPER::gravity(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::gravity');
}


# throws Exception
sub left {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer) = @_;
    return $self->SUPER::left(@_[1..$#_]) if (@_ != 5 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::left');
}


# throws Exception
sub move {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y) = @_;
    return $self->SUPER::move(@_[1..$#_]) if (@_ != 7 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::move');
        return 0;
}


# throws Exception
sub moveAndLand {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer, $x, $y) = @_;
    return $self->SUPER::moveAndLand(@_[1..$#_]) if (@_ != 8 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::moveAndLand');
}


# throws Exception
sub right {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer) = @_;
    return $self->SUPER::right(@_[1..$#_]) if (@_ != 5 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::right');
}


sub hasSolidBlock {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray) = @_;
    return $self->SUPER::hasSolidBlock(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::hasSolidBlock');
        my $size = scalar(@{$geographicMapInterfaceArray});
        my $basicTopViewGeographicMapCellTypeFactory = undef;
        for (my $index = 0; $index < $size; $index++) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray->[$index]->getGeographicMapCellTypeFactory();
            if ($basicTopViewGeographicMapCellTypeFactory->{BLOCK_CELL_TYPE}->isType($geographicMapCellTypeArray->[$index])) {
                return 1;
            }
        }
        return 0;
}


sub isOffMap {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray) = @_;
    return $self->SUPER::isOffMap(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::isOffMap');
        my $size = scalar(@{$geographicMapInterfaceArray});
        my $basicTopViewGeographicMapCellTypeFactory = undef;
        for (my $index = 0; $index < $size; $index++) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray->[$index]->getGeographicMapCellTypeFactory();
            if ($basicTopViewGeographicMapCellTypeFactory->{OFF_MAP_CELL_TYPE}->isType($geographicMapCellTypeArray->[$index])) {
                return 1;
            }
        }
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellTypeFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::behavior::topview::TopViewGameLayerBehavior ();

1;

