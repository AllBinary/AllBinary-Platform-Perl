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

package org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub init {
    my ($self, $geographicMapInterface, $pathFindingInfo, $mapArray) = @_;
        {
        package org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellPositionFactoryInitVisitor;
        use strict;
        use warnings;
        use feature 'try';
        no warnings 'experimental::try';
        use parent -norequire,'java::lang::Object','org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInitVisitorInterface';
        

        sub _init_fields {
            my ($self) = @_;
            $self->{startLineId} = 0 unless exists $self->{startLineId};
            $self->{finishLineId} = 0 unless exists $self->{finishLineId};
            $self->{pathFindingInfoFactory} = undef unless exists $self->{pathFindingInfoFactory};
            $self->{geographicMapInterface} = undef unless exists $self->{geographicMapInterface};
            $self->{pathFindingInfo} = undef unless exists $self->{pathFindingInfo};
            $self->{mapArray} = undef unless exists $self->{mapArray};
        }
        

        sub new {
            my ($class, $pathFindingInfoFactory, $geographicMapInterface, $pathFindingInfo, $mapArray) = @_;
            my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jcaptures} = $java::lang::Object::jcaptures;
            _init_fields($self);
                $self->{pathFindingInfoFactory} = $pathFindingInfoFactory;
                $self->{geographicMapInterface} = $geographicMapInterface;
                $self->{pathFindingInfo} = $pathFindingInfo;
                $self->{mapArray} = $mapArray;
                my $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface->getGeographicMapCellTypeFactory();
                $self->{startLineId} = $raceTrackGeographicMapCellTypeFactory->getStartType();
                $self->{finishLineId} = $raceTrackGeographicMapCellTypeFactory->getEndType();
            return $self;
        }
        

        # throws Exception
        sub visit {
            my ($self, $tiledLayer, $cellPosition) = @_;
                my $row = $cellPosition->getRow();
                my $column = $cellPosition->getColumn();
                try {
                    my $cellTypeId = $self->{mapArray}->[$row]->[$column];
                    my $geographicCellType = $self->{geographicMapInterface}->getCellTypeFromMapCellTypeInt($cellTypeId);
                    if ($geographicCellType == $self->{startLineId}) {
                        $self->{pathFindingInfoFactory}->addStartPathFindingNode($self->{pathFindingInfo}, $cellPosition);
                    }
                    if ($geographicCellType == $self->{finishLineId}) {
                        if ($geographicCellType == $self->{startLineId}) {
                            $self->{pathFindingInfoFactory}->addEndPathFindingNode(do { my $jc = $self->{pathFindingInfo}; $jc }, $self->{geographicMapInterface}->getGeographicMapCellPositionFactoryInterface()->getInstance($self->{geographicMapInterface}, $cellPosition->getColumn(), $cellPosition->getRow(), $tiledLayer->getColumns(), $tiledLayer->getRows(), $tiledLayer->getCellWidth(), $tiledLayer->getCellHeight()));
                        } else {
                            $self->{pathFindingInfoFactory}->addEndPathFindingNode($self->{pathFindingInfo}, $cellPosition);
                        }
                    }
                    my $raceTrackGeographicMapCellTypeFactory = $self->{geographicMapInterface}->getGeographicMapCellTypeFactory();
                    my $geographicMapCellTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'))->getInstance();
                    if ($raceTrackGeographicMapCellTypeFactory->isPath($geographicMapCellTypeFactory->get($geographicCellType))) {
                        ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'))->getInstance()->track($cellPosition);
                    } else {
                    }
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
                    $self->{pathFindingInfoFactory}->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($commonSeps->{BRACKET_OPEN})->appendint($row)->append($commonSeps->{BRACKET_CLOSE})->append($commonSeps->{BRACKET_OPEN})->appendint($column)->append("] in [")->appendint(scalar(@{$self->{mapArray}}))->append($commonSeps->{BRACKET_CLOSE})->append($commonSeps->{BRACKET_OPEN})->appendint(scalar(@{$self->{mapArray}->[0]}))->append($commonSeps->{BRACKET_CLOSE})), $self, "visit", $e);
                    die $e;
                    } else { die $jexception; }
        }
        }
        }

        $geographicMapInterface->getGeographicMapCellPositionFactory()->visit(do { local $java::lang::Object::jcaptures = {}; local $java::lang::Object::jouter = $self; 'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellPositionFactoryInitVisitor'->new($self, $geographicMapInterface, $pathFindingInfo, $mapArray) });
}


# throws Exception
sub addStartPathFindingNode {
    my ($self, $pathFindingInfo, $startGeographicMapCellPosition) = @_;
        $pathFindingInfo->addStartPathFindingNode(($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingNode'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingNode'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT}, $startGeographicMapCellPosition));
}


# throws Exception
sub addEndPathFindingNode {
    my ($self, $pathFindingInfo, $endGeographicMapCellPosition) = @_;
        $pathFindingInfo->addEndPathFindingNode(($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingNode'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingNode'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT}, $endGeographicMapCellPosition));
}


# throws Exception
sub getInstancePathFindingInfo {
    my ($self, $geographicMapInterface, $graphArray) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNode ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInitVisitorInterface ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory ();

1;

