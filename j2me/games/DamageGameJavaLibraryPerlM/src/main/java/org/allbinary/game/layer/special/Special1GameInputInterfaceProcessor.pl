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

package org::allbinary::game::layer::special::Special1GameInputInterfaceProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor';



sub new {
    my ($class, $collidableDestroyableDamageableLayer) = @_;
    my $self = $class->SUPER::new($collidableDestroyableDamageableLayer);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub processEvent {
    my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
    return $self->SUPER::processEvent(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::processEvent');
        $self->{specialGameInputInterface}->special1($allbinaryLayerManager, $gameKeyEvent);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor ();

1;

