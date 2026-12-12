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

package org::allbinary::canvas::RunnableCanvasRefreshHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::Processor';


sub _init_fields {
    my ($self) = @_;
    $self->{runnableCanvas} = undef unless exists $self->{runnableCanvas};
}


sub new {
    my ($class, $runnableCanvas) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{runnableCanvas} = $runnableCanvas;
    return $self;
}


sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        $self->{runnableCanvas}->repaint();
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
use org::allbinary::canvas::Processor ();

1;

