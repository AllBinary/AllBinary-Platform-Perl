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

package org::allbinary::layer::AllBinaryLayerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::layer::AllBinaryLayerFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{rectangle} = undef unless exists $self->{rectangle};
}


sub new {
    my ($class, $rectangle) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{rectangle} = $rectangle;
    return $self;
}


sub getInstance {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::layer::AllBinaryLayer'} // java::lang::Object::jload('org::allbinary::layer::AllBinaryLayer'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, $self->{rectangle}, ($java::lang::Object::jloaded{'org::allbinary::view::ViewPosition'} // java::lang::Object::jload('org::allbinary::view::ViewPosition'))->getInstanceD());
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::view::ViewPosition ();
use org::allbinary::layer::AllBinaryLayerFactoryInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();

1;

