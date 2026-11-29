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

package org::allbinary::media::image::comparison::motion::MotionRectanglesResultsEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{frame} = undef unless exists $self->{frame};
    $self->{motionRectangles} = undef unless exists $self->{motionRectangles};
}


sub new {
    my ($class, $anyType, $frame, $motionRectangles) = @_;
    my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
        $self->{frame} = $frame;
        $self->setMotionRectangles($motionRectangles);
    return $self;
}


sub getMotionRectangles {
    my ($self) = @_;
    return $self->SUPER::getMotionRectangles(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMotionRectangles');
        return $self->{motionRectangles};
}


sub setMotionRectangles {
    my ($self, $motionRectangles) = @_;
    return $self->SUPER::setMotionRectangles(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMotionRectangles');
        $self->{motionRectangles} = $motionRectangles;
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return $self->{frame};
}

use java::lang::Object ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

