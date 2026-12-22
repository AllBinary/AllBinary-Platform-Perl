# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

package org::allbinary::graphics::displayable::screen::CommandForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::lcdui::Form','org::allbinary::graphics::displayable::command::MyCommandInterface','org::allbinary::game::displayable::canvas::MenuListener';

tie our $NULL_COMMAND_FORM, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{repaintProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory'))->getInstance()->create($self);
    $self->{commandStack} = undef unless exists $self->{commandStack};
}


sub getNullCommandForm {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::graphics::displayable::screen::CommandForm::NULL_COMMAND_FORM, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::graphics::displayable::screen::CommandForm::NULL_COMMAND_FORM = 'org::allbinary::graphics::displayable::screen::CommandForm'->new(($javax::microedition::lcdui::NullCommandListener::NULL_COMMAND_LISTENER // java::lang::Object::jstatic('javax::microedition::lcdui::NullCommandListener', 'NULL_COMMAND_LISTENER')), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
        }
        return $org::allbinary::graphics::displayable::screen::CommandForm::NULL_COMMAND_FORM;
}


sub new {
    my ($class, $commandListener, $formTitle, $backgrounBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($formTitle);
    _init_fields($self);
        # super(...) made $self above
        $self->{commandStack} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createStack();
        try {
            $self->{repaintProcessor}->process();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "open");
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CLOSE});
}


# throws Exception
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->{repaintProcessor}->process();
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return 0;
}


sub addCommand {
    my ($self, $command) = @_;
    return $self->SUPER::addCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addCommand');
        $self->{commandStack}->push($command);
        $self->SUPER::addCommand($command);
}


sub removeAllCommands {
    my ($self) = @_;
    return $self->SUPER::removeAllCommands(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeAllCommands');
        my $size = $self->{commandStack}->size();
        for (my $index = 0; $index < $size; $index++) {
            $self->SUPER::removeCommand($self->{commandStack}->pop());
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
use javax::microedition::lcdui::Form ();
use javax::microedition::lcdui::NullCommandListener ();
# lazy: use org::allbinary::canvas::Processor ();
use org::allbinary::game::displayable::canvas::MenuListener ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::displayable::command::MyCommandInterface ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABStack ();
# lazy: use org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory ();

1;

