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

package org::allbinary::logic::communication::log::config::LogConfigData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::log::config::LogConfigData'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NAME} = "LOG_CONFIG_NAME";
    $self->{DESCRIPTION} = "LOG_CONFIG_DESCRIPTION";
    $self->{FILE} = "LOG_CONFIG_FILE";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::log::config::LogConfigData::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

