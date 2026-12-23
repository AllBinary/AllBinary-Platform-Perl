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

package org::allbinary::game::ag::ai::MultiKeyPressesAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ag::ai::KeyPressesAI';


sub _init_fields {
    my ($self) = @_;
    $self->{toggleTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(600);
    $self->{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance();
}


sub new {
    my ($class, $hashtable, $ownerLayerInterface, $gameInput) = @_;
    my $self = $class->SUPER::new($hashtable, $ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->update();
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
}


# throws Exception
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $gameInput = $self->getGameInput();
        my $keys = $self->{keys};
        my $size = scalar(@{$keys});
        if ($self->isOn()) {
            for (my $index = 0; $index < $size; $index++) {
                my $key = int($keys->[$index] // java::lang::Object::jnpe());
                if ($key != -1) {
                    $gameInput->add($self->{gameKeyEventFactory}->getInstanceForKey($self, $key));
                }
            }
        } else {
            for (my $index = 0; $index < $size; $index++) {
                my $key = int($keys->[$index] // java::lang::Object::jnpe());
                if ($key != -1) {
                    $gameInput->addForRemoval($self->{gameKeyEventFactory}->getInstanceForKey($self, $key));
                }
            }
        }
}


# throws Exception
sub toggle {
    my ($self) = @_;
    return $self->SUPER::toggle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toggle');
        if ($self->{toggleTimeHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
            $self->SUPER::toggle();
            $self->update();
        }
}


# throws Exception
sub disable {
    my ($self) = @_;
    return $self->SUPER::disable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::disable');
        if ($self->{toggleTimeHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
            $self->SUPER::disable();
            $self->update();
        }
}


# throws Exception
sub enable {
    my ($self) = @_;
    return $self->SUPER::enable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::enable');
        if ($self->{toggleTimeHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
            $self->SUPER::enable();
            $self->update();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::game::ag::ai::KeyPressesAI ();

1;

