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

package org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{geographicMapCellPositionArray} = undef unless exists $self->{geographicMapCellPositionArray};
    $self->{geographicMapInterface} = undef unless exists $self->{geographicMapInterface};
    $self->{geographicMapCellPositionFactoryInterface} = undef unless exists $self->{geographicMapCellPositionFactoryInterface};
    $self->{columns} = 0 unless exists $self->{columns};
    $self->{rows} = 0 unless exists $self->{rows};
    $self->{tiledLayer} = undef unless exists $self->{tiledLayer};
}


sub new {
    my ($class, $geographicMapInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{geographicMapInterface} = $geographicMapInterface;
        $self->{geographicMapCellPositionFactoryInterface} = $self->{geographicMapInterface}->getGeographicMapCellPositionFactoryInterface();
        $self->{tiledLayer} = $self->{geographicMapInterface}->getAllBinaryTiledLayer();
        $self->{columns} = $self->{tiledLayer}->getColumns();
        $self->{rows} = $self->{tiledLayer}->getRows();
        $self->{geographicMapCellPositionArray} = [map { [(undef) x ($self->{columns})] } 1 .. ($self->{rows})];
        $self->init();
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
        my $tiledLayer = $self->{tiledLayer};
        my $columns = $self->getColumns();
        my $rows = $self->getRows();
        my $width = $tiledLayer->getCellWidth();
        my $height = $tiledLayer->getCellHeight();
        for (my $column = 0; $column < $columns; $column++) {
            for (my $row = 0; $row < $rows; $row++) {
                $self->createInstance($column, $row, $width, $height);
            }
        }
}


# throws Exception
sub visit {
    my ($self, $geographicMapCelPositionFactoryInitVisitorInterface) = @_;
        my $tiledLayer = $self->{tiledLayer};
        my $columns = $self->getColumns();
        my $rows = $self->getRows();
        try {
            my $cellPosition = undef;
            for (my $column = 0; $column < $columns; $column++) {
                for (my $row = 0; $row < $rows; $row++) {
                    $cellPosition = $self->getAt($column, $row);
                    $geographicMapCelPositionFactoryInitVisitorInterface->visit($tiledLayer, $cellPosition);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
            $self->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($commonSeps->{BRACKET_OPEN})->appendint($rows)->append($commonSeps->{BRACKET_CLOSE})->append($commonSeps->{BRACKET_OPEN})->appendint($columns)->append($commonSeps->{BRACKET_CLOSE})), $self, "visit", $e);
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub getAt {
    my ($self, $i_column, $i_row) = @_;
        return $self->{geographicMapCellPositionArray}->[$i_row]->[$i_column];
}


# throws Exception
sub getInstance {
    my ($self, $anotherMapGeographicMapCellPosition) = @_;
        return $self->getAt($anotherMapGeographicMapCellPosition->getColumn(), $anotherMapGeographicMapCellPosition->getRow());
}


# throws Exception
sub createInstance {
    my ($self, $i_column, $i_row, $width, $height) = @_;
        my $cellPositionCanBeNull = $self->{geographicMapCellPositionArray}->[$i_row]->[$i_column];
        if (!defined($cellPositionCanBeNull)) {
            $cellPositionCanBeNull = $self->{geographicMapCellPositionFactoryInterface}->getInstance($self->{geographicMapInterface}, $i_column, $i_row, $self->{columns}, $self->{rows}, $width, $height);
            $self->{geographicMapCellPositionArray}->[$i_row]->[$i_column] = $cellPositionCanBeNull;
        }
        return $cellPositionCanBeNull;
}


sub getColumns {
    my ($self) = @_;
        return $self->{columns};
}


sub getRows {
    my ($self) = @_;
        return $self->{rows};
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

