# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::WaypointPathRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::game::layer::WaypointPathRunnableBase';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        try {
            $self->{pathFindingLayer}->getWaypointRunnableLogHelper()->start($self->{pathFindingLayer});
            my $waypointBehavior = $self->{pathFindingLayer}->getWaypointBehavior();
            my $geographicMapCellPosition = $self->{pathFindingLayer}->getCurrentGeographicMapCellPosition();
            if (!defined($geographicMapCellPosition)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Should never be running here");
            }
            $waypointBehavior->setWaypointPathsList($self->{targetPathFindingLayer}->getWaypointBehavior()->getWaypoint()->getPathsListRunnable($geographicMapCellPosition));
            $self->{pathFindingLayer}->getWaypointRunnableLogHelper()->end($self->{pathFindingLayer});
            'java::lang::Thread'->sleep(do { use integer; 15 + ((((($self->{priorityP} * 2) & 4294967295) ^ 2147483648) - 2147483648)) });
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
            $self->setRunning(0);
            } else { die $jexception; }}
}


sub isDone {
    my ($self) = @_;
    return $self->SUPER::isDone(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDone');
        return 1;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::game::layer::WaypointPathRunnableBase ();
use java::lang::Thread ();

1;

