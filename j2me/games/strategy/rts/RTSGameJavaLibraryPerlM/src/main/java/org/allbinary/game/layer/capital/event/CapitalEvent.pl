# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify

package org::allbinary::game::layer::capital::event::CapitalEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{value} = 0 unless exists $self->{value};
}


sub new {
    my ($class, $anyType) = @_;
    @{$java::lang::Object::jpre{$class}}{'value'} = (0); my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("CapitalEvent: Value: \n");
        $stringBuffer->appendint($self->getValue());
        return java::lang::Object::jstring($stringBuffer);
}


sub getValue {
    my ($self) = @_;
    return $self->SUPER::getValue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getValue');
        return $self->{value};
}


sub setValue {
    my ($self, $value) = @_;
    return $self->SUPER::setValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setValue');
        $self->{value} = $value;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

