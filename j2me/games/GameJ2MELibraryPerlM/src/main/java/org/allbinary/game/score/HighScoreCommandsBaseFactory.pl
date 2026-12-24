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

package org::allbinary::game::score::HighScoreCommandsBaseFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{HIGH_SCORE_COMMANDS} = undef unless exists $self->{HIGH_SCORE_COMMANDS};
}


sub new {
    my ($class, $HIGH_SCORE_COMMANDS) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{HIGH_SCORE_COMMANDS} = $HIGH_SCORE_COMMANDS;
    return $self;
}


sub isHighScoreCommand {
    my ($self, $command) = @_;
        for (my $index = ((((scalar(@{$self->{HIGH_SCORE_COMMANDS}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if (java::lang::Object::jsame($command, $self->{HIGH_SCORE_COMMANDS}->[$index])
            ) {
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub getIndex {
    my ($self, $command) = @_;
        for (my $index = ((((scalar(@{$self->{HIGH_SCORE_COMMANDS}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if (java::lang::Object::jsame($command, $self->{HIGH_SCORE_COMMANDS}->[$index])
            ) {
                return $index;
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "No Such Command");
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();

1;

