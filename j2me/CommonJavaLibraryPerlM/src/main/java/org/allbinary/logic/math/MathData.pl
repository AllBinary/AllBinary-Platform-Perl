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

package org::allbinary::logic::math::MathData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::math::MathData'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{EQUALS} = undef unless exists $self->{EQUALS};
    $self->{PLUS} = "+";
    $self->{GREATER_THAN} = ">";
    $self->{MINUS} = undef unless exists $self->{MINUS};
    $self->{DIVIDE} = undef unless exists $self->{DIVIDE};
    $self->{MULTIPLY} = undef unless exists $self->{MULTIPLY};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::math::MathData::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $self->{EQUALS} = $commonSeps->{EQUALS};
        $self->{MINUS} = $commonSeps->{DASH};
        $self->{DIVIDE} = $commonSeps->{FORWARD_SLASH};
        $self->{MULTIPLY} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{STAR};
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

