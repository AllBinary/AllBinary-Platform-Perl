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

package org::allbinary::game::ag::ai::scroller::RandomPatrolFlockingFiringAIFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $hashtable, $ownerLayerInterface, $gameInput) = @_;
        my $artificialIntelligenceInterface = [(undef) x (2)];
        $artificialIntelligenceInterface->[0] = ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::scroller::RandomPatrolAI'} // java::lang::Object::jload('org::allbinary::game::ag::ai::scroller::RandomPatrolAI'))->new($hashtable, $ownerLayerInterface, $gameInput);
        $artificialIntelligenceInterface->[1] = ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::scroller::TimedFireAI'} // java::lang::Object::jload('org::allbinary::game::ag::ai::scroller::TimedFireAI'))->new(1800, $ownerLayerInterface, $gameInput);
        return ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::ArrayAI'} // java::lang::Object::jload('org::allbinary::game::ag::ai::ArrayAI'))->new($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
}

use java::lang::Object ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
# lazy: use org::allbinary::game::ag::ai::ArrayAI ();
use org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::ag::ai::scroller::RandomPatrolAI ();
# lazy: use org::allbinary::game::ag::ai::scroller::TimedFireAI ();

1;

