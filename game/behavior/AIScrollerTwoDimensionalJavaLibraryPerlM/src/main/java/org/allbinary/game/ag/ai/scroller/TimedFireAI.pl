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

package org::allbinary::game::ag::ai::scroller::TimedFireAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';

tie our $TIME, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(1) };

sub _init_fields {
    my ($self) = @_;
    $self->{maxFireDelayTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
    $self->{delay} = 0 unless exists $self->{delay};
}


sub new {
    my ($class, $delay, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'delay'} = (0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{delay} = $delay;
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        my $timeFiredInterface = $self->getOwnerLayerInterface();
        if ($self->{maxFireDelayTimeHelper}->isTime(($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime}) && do { use integer; $timeFiredInterface->getLastFireTime() + $self->{maxFireDelayTimeHelper}->{delay} } < $self->{maxFireDelayTimeHelper}->getStartTime()) {
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')));
            $self->{maxFireDelayTimeHelper}->{delay} = $self->{delay};
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();

1;

