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

package org::allbinary::graphics::color::BasicColorArrayIndexer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{basicColorArray} = undef unless exists $self->{basicColorArray};
    $self->{circularIndexUtil} = undef unless exists $self->{circularIndexUtil};
}


sub new {
    my ($class, $basicColorArray) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{basicColorArray} = $basicColorArray;
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(scalar(@{$self->{basicColorArray}}));
    return $self;
}


sub next {
    my ($self) = @_;
        $self->{circularIndexUtil}->next();
}


sub get {
    my ($self) = @_;
        return $self->{basicColorArray}->[$self->{circularIndexUtil}->getIndex()];
}


sub getBasicColorArray {
    my ($self) = @_;
        return $self->{basicColorArray};
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();

1;

