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

package org::allbinary::game::score::remote::RemoteHighScoresData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::score::remote::RemoteHighScoresData'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{HIGH_SCORES} = "HIGH_SCORES";
    $self->{CUSTOMER_USER_NAME} = "CUSTOMER_USER_NAME";
    $self->{DISPLAY_NAME} = "DISPLAY_NAME";
    $self->{SCORE} = "SCORE";
    $self->{GAME_INFO} = "GAME_INFO";
    $self->{GAME_CONFIGURATION} = "GAME_CONFIGURATION";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::score::remote::RemoteHighScoresData::SINGLETON;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

