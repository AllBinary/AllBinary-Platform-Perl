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

package org::allbinary::game::midlet::LicenseLoadingTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::midlet::LicenseLoadingTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{INITIAL_LOADING} = ($java::lang::Object::jloaded{'org::allbinary::game::midlet::LicenseLoadingType'} // java::lang::Object::jload('org::allbinary::game::midlet::LicenseLoadingType'))->new("Initial Loading");
    $self->{GAME_START} = ($java::lang::Object::jloaded{'org::allbinary::game::midlet::LicenseLoadingType'} // java::lang::Object::jload('org::allbinary::game::midlet::LicenseLoadingType'))->new("Game Start");
    $self->{LOGIN} = ($java::lang::Object::jloaded{'org::allbinary::game::midlet::LicenseLoadingType'} // java::lang::Object::jload('org::allbinary::game::midlet::LicenseLoadingType'))->new("Login");
    $self->{OTHER} = ($java::lang::Object::jloaded{'org::allbinary::game::midlet::LicenseLoadingType'} // java::lang::Object::jload('org::allbinary::game::midlet::LicenseLoadingType'))->new("Other/Usually The First Non Demo Level");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getIntance {
    my ($class) = @_;
        return $org::allbinary::game::midlet::LicenseLoadingTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::midlet::LicenseLoadingType ();

1;

