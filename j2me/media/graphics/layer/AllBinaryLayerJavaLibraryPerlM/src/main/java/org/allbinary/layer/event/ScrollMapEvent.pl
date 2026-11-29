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

package org::allbinary::layer::event::ScrollMapEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
}


sub new {
    my ($class, $anyType) = @_;
    my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setDx {
    my ($self, $dx) = @_;
    return $self->SUPER::setDx(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDx');
        $self->{dx} = $dx;
}


sub getDx {
    my ($self) = @_;
    return $self->SUPER::getDx(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDx');
        return unpack('l', pack('L', ($self->{dx}) & 0xffffffff));
}


sub setDy {
    my ($self, $dy) = @_;
    return $self->SUPER::setDy(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDy');
        $self->{dy} = $dy;
}


sub getDy {
    my ($self) = @_;
    return $self->SUPER::getDy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDy');
        return unpack('l', pack('L', ($self->{dy}) & 0xffffffff));
}


sub setDxDy {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::setDxDy(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setDxDy');
        $self->{dx} = $dx;
        $self->{dy} = $dy;
}

use java::lang::Object ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

