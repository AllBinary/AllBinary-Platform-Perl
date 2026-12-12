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

package org::allbinary::game::ag::ai::scroller::TerrainPatrolAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ag::ai::scroller::PacePatrolAI';


sub _init_fields {
    my ($self) = @_;
    $self->{terrainEventListener} = ($java::lang::Object::jloaded{'org::allbinary::game::terrain::TerrainEventListener'} // java::lang::Object::jload('org::allbinary::game::terrain::TerrainEventListener'))->new();
    $self->{DOWN} = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{DOWN};
    $self->{CLIFF} = ($java::lang::Object::jloaded{'org::allbinary::game::terrain::BasicTerrainInfo'} // java::lang::Object::jload('org::allbinary::game::terrain::BasicTerrainInfo'))->new($self->{DOWN});
}


sub new {
    my ($class, $hashtable, $ownerLayerInterface, $gameInput) = @_;
    my $self = $class->SUPER::new($hashtable, $ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        ($java::lang::Object::jloaded{'org::allbinary::game::terrain::TerrainEventHandler'} // java::lang::Object::jload('org::allbinary::game::terrain::TerrainEventHandler'))->getInstance($ownerLayerInterface)->addListener($self->{terrainEventListener});
        $self->{terrainEventListener}->onTerrainEvent(($java::lang::Object::jloaded{'org::allbinary::game::terrain::TerrainEventCircularStaticPool'} // java::lang::Object::jload('org::allbinary::game::terrain::TerrainEventCircularStaticPool'))->getInstance()->getNext($self->{CLIFF}));
    return $self;
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::update();
        $self->changeDirectionIfCliffReached();
}


sub changeDirectionIfCliffReached {
    my ($self) = @_;
    return $self->SUPER::changeDirectionIfCliffReached(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::changeDirectionIfCliffReached');
        my $list = $self->{terrainEventListener}->getList();
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $terrainEvent = $list->removeAt($index);
            my $basicTerrainInfo = $terrainEvent->getBasicTerrainInfo();
            my $angle = $basicTerrainInfo->getAngle();
            if (java::lang::Object::jsame($angle, $self->{DOWN})
            ) {
                $self->nextDirection();
                if (!($self->{isFollowLimitedByTerrain})) {
                    $self->{logUtil}->putF("Following Limited", $self, "onTerrainEvent");
                    $self->{isFollowLimitedByTerrain} = 1;
                }
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::terrain::BasicTerrainInfo ();
# lazy: use org::allbinary::game::terrain::TerrainEvent ();
# lazy: use org::allbinary::game::terrain::TerrainEventCircularStaticPool ();
# lazy: use org::allbinary::game::terrain::TerrainEventHandler ();
# lazy: use org::allbinary::game::terrain::TerrainEventListener ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::math::Angle ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::ag::ai::scroller::PacePatrolAI ();

1;

