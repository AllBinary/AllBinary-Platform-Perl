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

package org::allbinary::direction::DirectionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::direction::DirectionFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NAME} = "DIRECTION";
    $self->{LEFT} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{LEFT}, "WEST", 0, 1);
    $self->{RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{RIGHT}, "EAST", 1, 0);
    $self->{DOWN} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{DOWN}, "SOUTH", 2, 0);
    $self->{UP} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{UP}, "NORTH", 3, 0);
    $self->{UP_LEFT} = undef unless exists $self->{UP_LEFT};
    $self->{UP_RIGHT} = undef unless exists $self->{UP_RIGHT};
    $self->{DOWN_LEFT} = undef unless exists $self->{DOWN_LEFT};
    $self->{DOWN_RIGHT} = undef unless exists $self->{DOWN_RIGHT};
    $self->{NOT_BORDERED_WITH} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0);
    $self->{NO_DIRECTION} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("NO_DIRECTION", "NO_DIRECTION", 9, 0);
    $self->{TOP} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("TOP", "TOP", 10, 0);
    $self->{BOTTOM} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("BOTTOM", "BOTTOM", 11, 0);
    $self->{ALL_DIRECTION} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("ALL_DIRECTION", "ALL_DIRECTION", 12, 0);
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::direction::DirectionFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $self->{UP_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("UP LEFT", java::lang::Object::jstring($stringBuffer->append($self->{UP}->getOtherName())->append($commonSeps->{SPACE})->append($self->{LEFT}->getOtherName())), 4, 0);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $self->{UP_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("UP RIGHT", java::lang::Object::jstring($stringBuffer->append($self->{UP}->getOtherName())->append($commonSeps->{SPACE})->append($self->{RIGHT}->getOtherName())), 5, 0);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $self->{DOWN_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("DOWN LEFT", java::lang::Object::jstring($stringBuffer->append($self->{DOWN}->getOtherName())->append($commonSeps->{SPACE})->append($self->{LEFT}->getOtherName())), 6, 0);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $self->{DOWN_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::direction::Direction'} // java::lang::Object::jload('org::allbinary::direction::Direction'))->new("DOWN RIGHT", java::lang::Object::jstring($stringBuffer->append($self->{DOWN}->getOtherName())->append($commonSeps->{SPACE})->append($self->{RIGHT}->getOtherName())), 7, 0);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::direction::Direction ();

1;

