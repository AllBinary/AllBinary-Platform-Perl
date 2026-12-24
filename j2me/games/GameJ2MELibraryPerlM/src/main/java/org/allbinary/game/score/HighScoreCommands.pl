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

package org::allbinary::game::score::HighScoreCommands;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::score::HighScoreCommands'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{DISPLAY} = 'javax::microedition::lcdui::Command'->new("Scores", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{PERSONAL} = 'javax::microedition::lcdui::Command'->new("Personal", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
    $self->{WORLD} = 'javax::microedition::lcdui::Command'->new("World", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1);
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::score::HighScoreCommands::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Command ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

