# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

package org::allbinary::animation::ShapeTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::ShapeTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{KEY_LINE} = "line";
    $self->{KEY_CIRCLE} = "circle";
    $self->{KEY_RECTANGLE} = "rectangle";
    $self->{KEY_RECT} = "rect";
    $self->{LINE} = undef unless exists $self->{LINE};
    $self->{CIRCLE} = undef unless exists $self->{CIRCLE};
    $self->{RECTANGLE} = undef unless exists $self->{RECTANGLE};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::ShapeTypeFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{LINE} = ($java::lang::Object::jloaded{'org::allbinary::animation::ShapeType'} // java::lang::Object::jload('org::allbinary::animation::ShapeType'))->new($self->{KEY_LINE});
        $self->{CIRCLE} = ($java::lang::Object::jloaded{'org::allbinary::animation::ShapeType'} // java::lang::Object::jload('org::allbinary::animation::ShapeType'))->new($self->{KEY_CIRCLE});
        $self->{RECTANGLE} = ($java::lang::Object::jloaded{'org::allbinary::animation::ShapeType'} // java::lang::Object::jload('org::allbinary::animation::ShapeType'))->new($self->{KEY_RECTANGLE});
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::ShapeType ();

1;

