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

package org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::displayable::canvas::GameCommandCanvas';

tie our $DISPLAY, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Help", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1) };
tie our $CLOSE, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Close", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1) };
our $NAME = "GameInputMappingInstructionsCanvas";

sub _init_fields {
    my ($self) = @_;
    $self->{drawStringUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::draw::DrawStringUtil'} // java::lang::Object::jload('org::allbinary::graphics::draw::DrawStringUtil'))->getInstance();
    $self->{TITLE} = "Input Instructions";
    $self->{instructions} = ["Add Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the '1' key to select the Fire action)", "2. Make the newly desired input for the selected action.", "(Example: Press 'f' to add it to the selected action)", "Note: If the input is already mapped to another action then it will not be added. You", "will need to deleted from the other action before adding it to another.", "Warning: Not all keys map for a given platform and show as Unknown.", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, "Remove Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the key '1' to select the Fire action)", "2. Select a mapped input for the selected action.", "(Example: Press the key '1' to select the '1' key input for the selected Fire action)", "3. Press the Delete Key."];
    $self->{colorFillPaintable} = undef unless exists $self->{colorFillPaintable};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub new {
    my ($class, $commandListener, $allBinaryGameLayerManager) = @_;
    @{$java::lang::Object::jpre{$class}}{'anchor'} = (0); my $self = $class->SUPER::new($commandListener, $org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas::NAME, $allBinaryGameLayerManager->getBackgroundBasicColor(), $allBinaryGameLayerManager->getForegroundBasicColor());
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{colorFillPaintable} = ($java::lang::Object::jloaded{'org::allbinary::game::paint::ColorFillPaintableFactory'} // java::lang::Object::jload('org::allbinary::game::paint::ColorFillPaintableFactory'))->getInstance()->getInstance($allBinaryGameLayerManager->getBackgroundBasicColor(), 0);
    return $self;
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->removeAllCommands();
        $self->addCommand($org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas::CLOSE);
        $self->setCommandListener($cmdListener);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        $self->{colorFillPaintable}->paint($graphics);
        my $halfWidth = $self->{displayInfo}->getLastHalfWidth();
        my $beginWidth = (do { use integer; $graphics->getFont()->stringWidth($self->{TITLE}) >> 1 });
        $graphics->setColor($self->{foregroundColor});
        $graphics->drawString($self->{TITLE}, (((($halfWidth - $beginWidth) & 4294967295) ^ 2147483648) - 2147483648), $self->{fontHeight}, $self->{anchor});
        $self->{drawStringUtil}->drawCenterStrings($graphics, $self->{instructions}, $self->{displayInfo}->getLastWidth(), $self->{fontHeight}, $halfWidth, ((((3 * $self->{fontHeight}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->SUPER::paint($graphics);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::paint::ColorFillBasePaintable ();
# lazy: use org::allbinary::game::paint::ColorFillPaintableFactory ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::draw::DrawStringUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::game::displayable::canvas::GameCommandCanvas ();

1;

