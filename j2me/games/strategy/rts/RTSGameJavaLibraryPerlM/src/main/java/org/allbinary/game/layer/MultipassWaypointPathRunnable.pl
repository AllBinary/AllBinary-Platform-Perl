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

package org::allbinary::game::layer::MultipassWaypointPathRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::WaypointPathRunnableBase';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
    $self->{multipassState} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::MultipassState'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::MultipassState'))->new();
    $self->{done} = 0;
    $self->{list} = $self->{basicArrayListUtil}->getImmutableInstance();
    $self->{pathFindingInfo} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
    $self->{FIRST_RUNNABLE} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::FirstRunnable'->new($self) };
    $self->{SECOND_RUNNABLE} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::SecondRunnable'->new($self) };
    $self->{END_RUNNABLE} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::EndRunnable'->new($self) };
    $self->{ALREADY_ENDED_RUNNABLE} = do {
        package org::allbinary::game::layer::MultipassWaypointPathRunnable::AnonymousN66915 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
        

        sub run {
            my ($self) = @_;
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
        }
        my $anonymous = 'org::allbinary::game::layer::MultipassWaypointPathRunnable::AnonymousN66915'->can('new') ? 'org::allbinary::game::layer::MultipassWaypointPathRunnable::AnonymousN66915'->new() : bless({}, 'org::allbinary::game::layer::MultipassWaypointPathRunnable::AnonymousN66915'); $anonymous
    };
    $self->{currentPassRunnable} = $self->{FIRST_RUNNABLE};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'done'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub setRunning {
    my ($self, $isRunning) = @_;
    return $self->SUPER::setRunning(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRunning');
        $self->{runningP} = $isRunning;
        if ($self->{runningP}) {
            $self->reset();
            $self->{done} = 0;
        }
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        try {
            $self->{currentPassRunnable}->run();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
            $self->setRunning(0);
            } else { die $jexception; }}
}


sub reset2 {
    my ($self) = @_;
    return $self->SUPER::reset2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset2');
        $self->{multipassState}->{step} = 0;
        $self->{multipassState}->{iteration} = 0;
        $self->{multipassState}->{iteration2} = 0;
        $self->{pathFindingInfo} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
}


sub finish {
    my ($self) = @_;
    return $self->SUPER::finish(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::finish');
        $self->reset2();
        $self->{currentPassRunnable} = $self->{ALREADY_ENDED_RUNNABLE};
        $self->{done} = 1;
}


sub isDone {
    my ($self) = @_;
    return $self->SUPER::isDone(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDone');
        return $self->{done};
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->reset2();
        $self->{currentPassRunnable} = $self->{FIRST_RUNNABLE};
        $self->{done} = 0;
}


sub processFirstRunnable {
    my ($self) = @_;
    return $self->SUPER::processFirstRunnable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processFirstRunnable');
        try {
            $self->{pathFindingLayer}->getWaypointRunnableLogHelper()->start($self->{pathFindingLayer});
            $self->reset2();
            my $geographicMapCellPosition = $self->{pathFindingLayer}->getCurrentGeographicMapCellPosition();
            if (!defined($geographicMapCellPosition)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Should never be running here");
            }
            $self->{pathFindingInfo} = $self->{targetPathFindingLayer}->getWaypointBehavior()->getWaypoint()->getPathFindingInfo($geographicMapCellPosition);
            my $localPathFindingInfo = $self->{pathFindingInfo};
            $self->{list} = $self->{targetPathFindingLayer}->getWaypointBehavior()->getWaypoint()->getPathsList($geographicMapCellPosition, $localPathFindingInfo, $self->{multipassState});
            if (!java::lang::Object::jsame(do { my $jc = $self->{list}; $jc }, $self->{basicArrayListUtil}->getImmutableInstance())
            ) {
                $self->{END_RUNNABLE}->run();
            } else {
                $self->{currentPassRunnable} = $self->{SECOND_RUNNABLE};
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
            $self->setRunning(0);
            $self->finish();
            } else { die $jexception; }}
}


sub processSecondRunnable {
    my ($self) = @_;
    return $self->SUPER::processSecondRunnable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processSecondRunnable');
        try {
            my $geographicMapCellPosition = $self->{pathFindingLayer}->getCurrentGeographicMapCellPosition();
            my $localPathFindingInfo = $self->{pathFindingInfo};
            $self->{list} = $self->{targetPathFindingLayer}->getWaypointBehavior()->getWaypoint()->getPathsList($geographicMapCellPosition, $localPathFindingInfo, $self->{multipassState});
            if (!java::lang::Object::jsame(do { my $jc = $self->{list}; $jc }, $self->{basicArrayListUtil}->getImmutableInstance())
            ) {
                $self->{END_RUNNABLE}->run();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
            $self->setRunning(0);
            $self->finish();
            } else { die $jexception; }}
}


sub processEndRunnable {
    my ($self) = @_;
    return $self->SUPER::processEndRunnable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processEndRunnable');
        try {
            my $waypointBehavior = $self->{pathFindingLayer}->getWaypointBehavior();
            $waypointBehavior->setWaypointPathsList($self->{list});
            $self->{pathFindingLayer}->getWaypointRunnableLogHelper()->end($self->{pathFindingLayer});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
            $self->setRunning(0);
            } else { die $jexception; }}
        $self->finish();
}
{
    package org::allbinary::game::layer::FirstRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::thread::ARunnable';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{multipassWaypointPathRunnable} = undef unless exists $self->{multipassWaypointPathRunnable};
    }
    

    sub new {
        my ($class, $multipassWaypointPathRunnable) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{multipassWaypointPathRunnable} = $multipassWaypointPathRunnable;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
        return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
            $self->{multipassWaypointPathRunnable}->processFirstRunnable();
    }
    }

{
    #    private boolean first = true;
    package org::allbinary::game::layer::SecondRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::thread::ARunnable';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{multipassWaypointPathRunnable} = undef unless exists $self->{multipassWaypointPathRunnable};
    }
    

    sub new {
        my ($class, $multipassWaypointPathRunnable) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{multipassWaypointPathRunnable} = $multipassWaypointPathRunnable;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
        return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
            $self->{multipassWaypointPathRunnable}->processSecondRunnable();
    }
    }

{
    package org::allbinary::game::layer::EndRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::thread::ARunnable';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{multipassWaypointPathRunnable} = undef unless exists $self->{multipassWaypointPathRunnable};
    }
    

    sub new {
        my ($class, $multipassWaypointPathRunnable) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{multipassWaypointPathRunnable} = $multipassWaypointPathRunnable;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
        return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
            $self->{multipassWaypointPathRunnable}->processEndRunnable();
    }
    }


use java::lang::Object ();
# lazy: use org::allbinary::logic::NullUtil ();
use org::allbinary::thread::ARunnable ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::MultipassState ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::layer::WaypointPathRunnableBase ();

1;

