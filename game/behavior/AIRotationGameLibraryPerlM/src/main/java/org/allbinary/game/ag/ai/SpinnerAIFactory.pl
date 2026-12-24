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

package org::allbinary::game::ag::ai::SpinnerAIFactory;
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


sub getInstance {
    my ($self, $hashtable, $ownerLayerInterface, $gameInput) = @_;
        my $direction = [($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))];
        return ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::SpinnerAI'} // java::lang::Object::jload('org::allbinary::game::ag::ai::SpinnerAI'))->new($direction, $ownerLayerInterface, $gameInput);
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
use org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::ag::ai::SpinnerAI ();

1;

