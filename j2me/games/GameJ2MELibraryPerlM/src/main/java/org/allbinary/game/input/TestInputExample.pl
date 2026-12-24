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

package org::allbinary::game::input::TestInputExample;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::input::TestInputInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{testValue} = 0 unless exists $self->{testValue};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub up {
    my ($self) = @_;
}


sub down {
    my ($self) = @_;
}


sub left {
    my ($self) = @_;
        (++$self->{testValue} > 2147483647 && ($self->{testValue} = -2147483648));
}


sub right {
    my ($self) = @_;
        (--$self->{testValue} < -2147483648 && ($self->{testValue} = 2147483647));
}


sub strafeLeft {
    my ($self) = @_;
}


sub strafeRight {
    my ($self) = @_;
}


sub paint {
    my ($self, $graphics) = @_;
}


sub paintThreed {
    my ($self, $graphics) = @_;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::input::TestInputInterface ();

1;

