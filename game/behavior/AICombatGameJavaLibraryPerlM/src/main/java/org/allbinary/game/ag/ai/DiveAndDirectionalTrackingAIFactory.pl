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

package org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAIFactory;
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
        my $visitorCanBeNull = $hashtable->get(($org::allbinary::game::ai::BasicAI::AI_VISITOR // java::lang::Object::jstatic('org::allbinary::game::ai::BasicAI', 'AI_VISITOR')));
        if (!defined($visitorCanBeNull)) {
            $visitorCanBeNull = ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::ThrustAIVisitorFactory'} // java::lang::Object::jload('org::allbinary::game::ag::ai::ThrustAIVisitorFactory'))->getInstance();
        }
        my $hashtable2 = ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory'} // java::lang::Object::jload('org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory'))->new()->getInstance();
        $hashtable2->put(($org::allbinary::game::ai::BasicAI::AI_VISITOR // java::lang::Object::jstatic('org::allbinary::game::ai::BasicAI', 'AI_VISITOR')), ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::LastKeyAIVisitorFactory'} // java::lang::Object::jload('org::allbinary::game::ag::ai::LastKeyAIVisitorFactory'))->getInstance());
        my $artificialIntelligenceInterface = ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::tactical::BasicRandomAIFactory'} // java::lang::Object::jload('org::allbinary::game::ag::ai::tactical::BasicRandomAIFactory'))->new()->getInstance($hashtable2, $ownerLayerInterface, $gameInput);
        return ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI'} // java::lang::Object::jload('org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI'))->new($ownerLayerInterface, $artificialIntelligenceInterface, $gameInput, $visitorCanBeNull);
}

use java::lang::Object ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
# lazy: use org::allbinary::game::ag::ai::tactical::BasicRandomAIFactory ();
use org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::util::visitor::Visitor ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::ag::ai::ThrustAIVisitorFactory ();
# lazy: use org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory ();
# lazy: use org::allbinary::game::ag::ai::LastKeyAIVisitorFactory ();
# lazy: use org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI ();

1;

