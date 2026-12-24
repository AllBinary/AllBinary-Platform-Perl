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

package org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{EVENT_POOL} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::AllBinaryEventCircularPool'} // java::lang::Object::jload('org::allbinary::logic::util::event::AllBinaryEventCircularPool'))->new(20);
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $combatGameCanvas) = @_;
        $self->{EVENT_POOL}->initAllBinaryEventCircularPool(($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::event::DestroyEventFactory'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::event::DestroyEventFactory'))->new($combatGameCanvas));
}


# throws Exception
sub getInstanceForLayer {
    my ($self, $layerInterface) = @_;
        my $destroyedEvent = $self->{EVENT_POOL}->getNextInstance();
        $destroyedEvent->setLayerInterfaceForCircularStaticPool($layerInterface);
        return $destroyedEvent;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventCircularPool ();
# lazy: use org::allbinary::game::combat::destroy::event::DestroyEventFactory ();

1;

