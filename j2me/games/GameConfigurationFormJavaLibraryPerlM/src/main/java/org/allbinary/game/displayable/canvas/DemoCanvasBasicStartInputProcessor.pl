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

package org::allbinary::game::displayable::canvas::DemoCanvasBasicStartInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::BasicMenuInputProcessor';



sub new {
    my ($class, $gameKeyEventList, $gameCanvas) = @_;
    my $self = $class->SUPER::new($gameKeyEventList, -1, $gameCanvas);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub processInputList {
    my ($self) = @_;
    return $self->SUPER::processInputList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processInputList');
        my $list = $self->getGameKeyEventList();
        my $size = $list->size();
        my $gameKeyEvent = undef;
        for (my $index = 0; $index < $size; $index++) {
            $gameKeyEvent = $list->{objectArray}->[$index];
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Start GameKey: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($gameKeyEvent))), $self, ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputStrings'} // java::lang::Object::jload('org::allbinary::game::input::GameInputStrings'))->getInstance()->{PROCESS_INPUT});
        }
        $self->getCanvas()->getCustomCommandListener()->commandAction(($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{START_COMMAND}, ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS')));
        return unpack('l', pack('L', ($size) & 0xffffffff));
}

use java::lang::Object ();
use javax::microedition::lcdui::NullCanvas ();
# lazy: use org::allbinary::canvas::RunnableCanvas ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::input::GameInputStrings ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::displayable::canvas::BasicMenuInputProcessor ();

1;

