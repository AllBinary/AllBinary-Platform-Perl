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

package org::allbinary::layer::AllBinaryLayerManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::LayerManager';


sub _init_fields {
    my ($self) = @_;
    $self->{layerManagerEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEventHandler'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEventHandler'))->getInstance();
    $self->{createLayerManagerEvent} = ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEvent'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEvent'))->new($self, $self->{layerManagerEventHandler}->{CREATE});
    $self->{deleteLayerManagerEvent} = ($java::lang::Object::jloaded{'org::allbinary::layer::event::LayerManagerEvent'} // java::lang::Object::jload('org::allbinary::layer::event::LayerManagerEvent'))->new($self, $self->{layerManagerEventHandler}->{DELETE});
    $self->{basicLayerProcessorArray} = [(undef) x (0)];
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::layer::LayerManagerNoDebug'} // java::lang::Object::jload('org::allbinary::layer::LayerManagerNoDebug'))->getInstance());
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getLayerProcessorArray {
    my ($self) = @_;
    return $self->SUPER::getLayerProcessorArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLayerProcessorArray');
        return $self->{basicLayerProcessorArray};
}


sub setLayerProcessorArray {
    my ($self, $layerProcessorArray) = @_;
    return $self->SUPER::setLayerProcessorArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLayerProcessorArray');
        $self->{basicLayerProcessorArray} = $layerProcessorArray;
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        my $size = scalar(@{$self->{basicLayerProcessorArray}});
        for (my $index = 0; $index < $size; $index++) {
            my $layerProcessorInterface = $self->{basicLayerProcessorArray}->[$index];
        }
}


# throws Exception
sub append {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::append(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::append');
        if (!($self->contains($layerInterface))) {
            $self->appendProcessors($layerInterface);
            $self->SUPER::append($layerInterface);
        }
}


# throws Exception
sub appendAt {
    my ($self, $layerInterface, $index) = @_;
    return $self->SUPER::appendAt(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::appendAt');
        if (!($self->contains($layerInterface))) {
            $self->appendProcessors($layerInterface);
            $self->SUPER::appendAt($layerInterface, $index);
        }
}


# throws Exception
sub appendProcessors {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::appendProcessors(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::appendProcessors');
        $self->{createLayerManagerEvent}->setLayerInterface($layerInterface);
        $self->{layerManagerEventHandler}->fireEvent($self->{createLayerManagerEvent});
        my $layerProcessorInterface = undef;
        for (my $index = scalar(@{$self->{basicLayerProcessorArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $layerProcessorInterface = $self->{basicLayerProcessorArray}->[$index];
            if ($layerProcessorInterface->isProcessorLayer($layerInterface)) {
                $layerProcessorInterface->getLayerManager()->append($layerInterface);
            }
        }
}


# throws Exception
sub remove {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::remove');
        $self->{deleteLayerManagerEvent}->setLayerInterface($layerInterface);
        $self->{layerManagerEventHandler}->fireDeleteEvent($self->{deleteLayerManagerEvent});
        my $layerProcessorInterface = undef;
        for (my $index = scalar(@{$self->{basicLayerProcessorArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $layerProcessorInterface = $self->{basicLayerProcessorArray}->[$index];
            $layerProcessorInterface->getLayerManager()->remove($layerInterface);
        }
        $self->SUPER::remove($layerInterface);
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        my $layerProcessorInterface = undef;
        my $size = scalar(@{$self->{basicLayerProcessorArray}});
        for (my $index = 0; $index < $size; $index++) {
            $layerProcessorInterface = $self->{basicLayerProcessorArray}->[$index];
            $layerProcessorInterface->process($self);
        }
}


# throws Exception
sub cleanup {
    my ($self) = @_;
    return $self->SUPER::cleanup(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::cleanup');
        my $layerProcessorInterface = undef;
        my $size = scalar(@{$self->{basicLayerProcessorArray}});
        for (my $index = 0; $index < $size; $index++) {
            $layerProcessorInterface = $self->{basicLayerProcessorArray}->[$index];
            $layerProcessorInterface->getLayerManager()->cleanup();
        }
        $self->SUPER::cleanup();
}

use java::lang::Object ();
# lazy: use org::allbinary::layer::event::LayerManagerEvent ();
# lazy: use org::allbinary::layer::event::LayerManagerEventHandler ();
use org::allbinary::layer::LayerManager ();
# lazy: use org::allbinary::layer::LayerManagerNoDebug ();

1;

