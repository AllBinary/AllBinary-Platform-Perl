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

package org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{geographicMapCellPositionEvent} = undef unless exists $self->{geographicMapCellPositionEvent};
    $self->{geographicMapCellPositionEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler'))->getInstance();
}


sub new {
    my ($class, $anyType) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{geographicMapCellPositionEvent} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent'))->new($anyType, ($java::lang::Object::jloaded{'org::allbinary::graphics::CellPositionFactory'} // java::lang::Object::jload('org::allbinary::graphics::CellPositionFactory'))->getInstance()->{NONE});
    return $self;
}


# throws Exception
sub update {
    my ($self, $geographicMapCellPositionTracking) = @_;
        $self->{geographicMapCellPositionEvent}->setGeographicMapCellPosition($geographicMapCellPositionTracking->getCurrentGeographicMapCellPosition());
        $self->{geographicMapCellPositionEventHandler}->fireEvent($self->{geographicMapCellPositionEvent});
}


# throws Exception
sub remove {
    my ($self, $geographicMapCellPositionTracking) = @_;
        $self->{geographicMapCellPositionEvent}->setGeographicMapCellPosition($geographicMapCellPositionTracking->getCurrentGeographicMapCellPosition());
        $self->{geographicMapCellPositionEventHandler}->fireRemoveEvent($self->{geographicMapCellPositionEvent});
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::CellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionTracking ();
# lazy: use org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler ();
# lazy: use org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent ();

1;

