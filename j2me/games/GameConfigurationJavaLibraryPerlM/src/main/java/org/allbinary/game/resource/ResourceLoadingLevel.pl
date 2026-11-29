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

package org::allbinary::game::resource::ResourceLoadingLevel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{level} = undef unless exists $self->{level};
}


sub new {
    my ($class, $name, $level) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{level} = $level;
    return $self;
}


sub getLevel {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{level}) & 0xffffffff));
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}

use java::lang::Object ();

1;

