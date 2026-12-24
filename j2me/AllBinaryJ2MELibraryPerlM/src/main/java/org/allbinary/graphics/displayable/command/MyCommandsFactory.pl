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

package org::allbinary::graphics::displayable::command::MyCommandsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::displayable::command::MyCommandsFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NO_COMMAND} = 'javax::microedition::lcdui::Command'->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, -1, -1);
    $self->{GAUGE_CHANGE} = 'javax::microedition::lcdui::Command'->new("GAUGE_CHANGE", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::ITEM // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'ITEM')), 1);
    $self->{SET_DISPLAYABLE} = 'javax::microedition::lcdui::Command'->new("Display", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 2);
    $self->{PAUSE_COMMAND} = 'javax::microedition::lcdui::Command'->new("Pause", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 0);
    $self->{RESUME_COMMAND} = 'javax::microedition::lcdui::Command'->new("Resume", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 0);
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::displayable::command::MyCommandsFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Command ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

