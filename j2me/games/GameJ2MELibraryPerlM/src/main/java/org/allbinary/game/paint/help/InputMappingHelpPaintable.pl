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

package org::allbinary::game::paint::help::InputMappingHelpPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::paint::help::HelpPaintable';

our $AND = " and ";
our $SEP = ", ";
our $MORE_THAN_TWO_IN_LIST_AND = ", and ";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{basicColorFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance()->{NONE};
    $self->{EMPTY_STRING} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{gameInputMappingArray} = undef unless exists $self->{gameInputMappingArray};
    $self->{keyMappingArray} = [(undef) x (0)];
    $self->{actionBasicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->{ZERO_ARRAY};
    $self->{inputBasicColorArray} = [map { [(undef) x (0)] } 1 .. (0)];
    $self->{selectedBasicColor} = undef unless exists $self->{selectedBasicColor};
    $self->{updateMyFontProperties} = ($java::lang::Object::jloaded{'org::allbinary::game::paint::help::UpdateMyFontProperties'} // java::lang::Object::jload('org::allbinary::game::paint::help::UpdateMyFontProperties'))->new();
}


sub new {
    my ($class, $gameInputMappingArray, $backgroundBasicColor, $basicColor) = @_;
    my $self = $class->SUPER::new("Input Mapping", $backgroundBasicColor, $basicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{gameInputMappingArray} = $gameInputMappingArray;
        $self->update($self->{NONE}, $self->{NONE});
        if (java::lang::Object::jsame($backgroundBasicColor, $self->{basicColorFactory}->{WHITE})
             || java::lang::Object::jsame($basicColor, $self->{basicColorFactory}->{WHITE})
            ) {
            $self->{selectedBasicColor} = $self->{basicColorFactory}->{RED};
        } else {
            $self->{selectedBasicColor} = $self->{basicColorFactory}->{WHITE};
        }
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        my $updateMyFontProperties = ($java::lang::Object::jloaded{'org::allbinary::game::paint::help::UpdateMyFontProperties'} // java::lang::Object::jload('org::allbinary::game::paint::help::UpdateMyFontProperties'))->new();
        $updateMyFontProperties->{charHeight} = $font->getHeight();
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $inputInfo = $self->{inputInfo};
        my $size = scalar(@{$inputInfo});
        $updateMyFontProperties->{actionStringArray} = [(undef) x ($size)];
        $updateMyFontProperties->{keymappingBeginWidthArray} = [(0) x ($size)];
        $updateMyFontProperties->{actionStringDeltaXArray} = [(0) x ($size)];
        $updateMyFontProperties->{inputDeltaXArray} = [map { [(0) x (0)] } 1 .. ($size)];
        $updateMyFontProperties->{sepArray} = [map { [(undef) x (0)] } 1 .. ($size)];
        $updateMyFontProperties->{sepWidthArray} = [map { [(0) x (0)] } 1 .. ($size)];
        my $list = undef;
        my $keyMappings = undef;
        my $actionString = undef;
        my $input = undef;
        my $size2 = 0;
        for (my $index = 0; $index < $size; $index++) {
            $list = $self->{keyMappingArray}->[$index];
            $keyMappings = $self->get($list);
            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
            $actionString = java::lang::Object::jstring($stringMaker->append($inputInfo->[$index])->append($self->{commonSeps}->{COLON})->append($self->{commonSeps}->{SPACE})->append($self->{commonSeps}->{SPACE}));
            $updateMyFontProperties->{actionStringArray}->[$index] = $actionString;
            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
            do { my $ja = $updateMyFontProperties->{keymappingBeginWidthArray}; my $ji = $index; $ja->[$ji] = (do { use integer; $font->stringWidth(java::lang::Object::jstring($stringMaker->append($updateMyFontProperties->{actionStringArray}->[$index])->append($keyMappings))) >> 1 }) };
            do { my $ja = $updateMyFontProperties->{actionStringDeltaXArray}; my $ji = $index; $ja->[$ji] = $font->stringWidth($actionString) };
            $size2 = $list->size();
            $updateMyFontProperties->{inputDeltaXArray}->[$index] = [(0) x ($size2)];
            $updateMyFontProperties->{sepArray}->[$index] = [(undef) x ($size2)];
            $updateMyFontProperties->{sepWidthArray}->[$index] = [(0) x ($size2)];
            for (my $index2 = 0; $index2 < $size2; $index2++) {
                $input = $list->{objectArray}->[$index2];
                do { my $ja = $updateMyFontProperties->{inputDeltaXArray}->[$index]; my $ji = $index2; $ja->[$ji] = $font->stringWidth($input->getName()) };
                $updateMyFontProperties->{sepArray}->[$index]->[$index2] = $self->{EMPTY_STRING};
                if ((((($index2 + 1) & 4294967295) ^ 2147483648) - 2147483648) < $list->size()) {
                    if ($list->size() == 2) {
                        $updateMyFontProperties->{sepArray}->[$index]->[$index2] = $org::allbinary::game::paint::help::InputMappingHelpPaintable::AND;
                    } else {
                        if ((((($index2 + 2) & 4294967295) ^ 2147483648) - 2147483648) == $list->size()) {
                            $updateMyFontProperties->{sepArray}->[$index]->[$index2] = $org::allbinary::game::paint::help::InputMappingHelpPaintable::MORE_THAN_TWO_IN_LIST_AND;
                        } else {
                            $updateMyFontProperties->{sepArray}->[$index]->[$index2] = $org::allbinary::game::paint::help::InputMappingHelpPaintable::SEP;
                        }
                    }
                }
                if (($updateMyFontProperties->{sepArray}->[$index]->[$index2] // "\x{110000}") ne ($self->{EMPTY_STRING} // "\x{110000}")) {
                    do { my $ja = $updateMyFontProperties->{sepWidthArray}->[$index]; my $ji = $index2; $ja->[$ji] = $font->stringWidth($updateMyFontProperties->{sepArray}->[$index]->[$index2]) };
                }
            }
        }
        $self->{updateMyFontProperties} = $updateMyFontProperties;
        $self->SUPER::updateMeasurement($graphics);
}


sub update {
    my ($self, $selectedGameKey, $selectedInput) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::GameKey')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::Input'))) && __PACKAGE__->can('SUPER::update');
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append("selected GameKey: ")->append($self->{stringUtil}->toString($selectedGameKey))->append(" Input: ")->append($self->{stringUtil}->toString($selectedInput))), $self, $self->{commonStrings}->{UPDATE});
        my $gameKeyMapping = ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformInputMappingFactory'))->getInstance()->getPersistentInputMappingInstance();
        my $size = scalar(@{$self->{gameInputMappingArray}});
        my $keyInfo = [(undef) x ($size)];
        my $keyMappingArray = [(undef) x ($size)];
        my $actionBasicColor = [(undef) x ($size)];
        my $inputBasicColorArray = [(undef) x ($size)];
        my $gameInputMapping = undef;
        my $gameKey = undef;
        my $list = undef;
        for (my $index = 0; $index < $size; $index++) {
            $gameInputMapping = $self->{gameInputMappingArray}->[$index];
            $gameKey = $gameInputMapping->getGameKey();
            $list = $gameKeyMapping->getInputMapping()->getMappedInput($gameKey);
            my $size2 = $list->size();
            $inputBasicColorArray->[$index] = [(undef) x ($size2)];
            for (my $index2 = 0; $index2 < $size2; $index2++) {
                $inputBasicColorArray->[$index]->[$index2] = $self->{basicColor};
            }
            if (java::lang::Object::jsame($gameKey, $selectedGameKey)
            ) {
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append("Found: selected GameKey: ")->append($self->{stringUtil}->toString($selectedGameKey))), $self, $self->{commonStrings}->{UPDATE});
                $actionBasicColor->[$index] = $self->{selectedBasicColor};
                my $indexOfSelectedInput = $list->indexOf($selectedInput);
                if ($indexOfSelectedInput >= 0) {
                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append("Found: selected Input: ")->append($self->{stringUtil}->toString($selectedInput))), $self, $self->{commonStrings}->{UPDATE});
                    $inputBasicColorArray->[$index]->[$indexOfSelectedInput] = $self->{selectedBasicColor};
                }
            } else {
                $actionBasicColor->[$index] = $self->{basicColor};
            }
            $keyInfo->[$index] = $gameInputMapping->getName();
            $keyMappingArray->[$index] = $list;
        }
        $self->{keyMappingArray} = $keyMappingArray;
        $self->{actionBasicColor} = $actionBasicColor;
        $self->{inputBasicColorArray} = $inputBasicColorArray;
        $self->SUPER::setInputInfoP($keyInfo);
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


sub get {
    my ($self, $keyList) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::get');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $key = undef;
        my $size = $keyList->size();
        for (my $index = 0; $index < $size; $index++) {
            $key = $keyList->{objectArray}->[$index];
            $stringBuffer->append($key->getName());
            if ((((($index + 1) & 4294967295) ^ 2147483648) - 2147483648) < $keyList->size()) {
                if ($keyList->size() == 2) {
                    $stringBuffer->append($org::allbinary::game::paint::help::InputMappingHelpPaintable::AND);
                } else {
                    if ((((($index + 2) & 4294967295) ^ 2147483648) - 2147483648) == $keyList->size()) {
                        $stringBuffer->append($org::allbinary::game::paint::help::InputMappingHelpPaintable::MORE_THAN_TWO_IN_LIST_AND);
                    } else {
                        $stringBuffer->append($org::allbinary::game::paint::help::InputMappingHelpPaintable::SEP);
                    }
                }
            }
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        my $halfWidth = $self->{displayInfo}->getLastHalfWidth();
        $graphics->setColor(int($self->{basicColor} // java::lang::Object::jnpe()));
        $graphics->drawString($self->{title}, (((($halfWidth - $self->{titleBeginWidth}) & 4294967295) ^ 2147483648) - 2147483648), $self->{updateMyFontProperties}->{charHeight}, $self->{anchor});
        my $inputInfo = $self->{inputInfo};
        my $size = scalar(@{$inputInfo});
        my $y = 0;
        my $deltaX = 0;
        my $size2 = 0;
        my $actionString = undef;
        my $input = undef;
        my $list = undef;
        my $sep = undef;
        my $beginWidth = 0;
        for (my $index = 0; $index < $size; $index++) {
            $y = ((((((((($index + 3) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{updateMyFontProperties}->{charHeight}) & 4294967295) ^ 2147483648) - 2147483648);
            $deltaX = 0;
            $list = $self->{keyMappingArray}->[$index];
            $size2 = $list->size();
            $beginWidth = $self->{updateMyFontProperties}->{keymappingBeginWidthArray}->[$index];
            $graphics->setColor(int($self->{actionBasicColor}->[$index] // java::lang::Object::jnpe()));
            $actionString = $self->{updateMyFontProperties}->{actionStringArray}->[$index];
            $graphics->drawString($actionString, (((($halfWidth - $beginWidth + $deltaX) & 4294967295) ^ 2147483648) - 2147483648), $y, $self->{anchor});
            $deltaX = (((($deltaX + ($self->{updateMyFontProperties}->{actionStringDeltaXArray}->[$index])) & 4294967295) ^ 2147483648) - 2147483648);
            for (my $index2 = 0; $index2 < $size2; $index2++) {
                $input = $list->{objectArray}->[$index2];
                $graphics->setColor(int($self->{inputBasicColorArray}->[$index]->[$index2] // java::lang::Object::jnpe()));
                $graphics->drawString($input->getName(), (((($halfWidth - $beginWidth + $deltaX) & 4294967295) ^ 2147483648) - 2147483648), $y, $self->{anchor});
                $deltaX = (((($deltaX + ($self->{updateMyFontProperties}->{inputDeltaXArray}->[$index]->[$index2])) & 4294967295) ^ 2147483648) - 2147483648);
                $sep = $self->{updateMyFontProperties}->{sepArray}->[$index]->[$index2];
                $graphics->setColor(int($self->{basicColor} // java::lang::Object::jnpe()));
                $graphics->drawString($sep, (((($halfWidth - $beginWidth + $deltaX) & 4294967295) ^ 2147483648) - 2147483648), $y, $self->{anchor});
                $deltaX = (((($deltaX + ($self->{updateMyFontProperties}->{sepWidthArray}->[$index]->[$index2])) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::PlatformInputMappingFactory ();
# lazy: use org::allbinary::game::input::mapping::GameInputMapping ();
# lazy: use org::allbinary::game::input::mapping::PersistentInputMapping ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::paint::help::HelpPaintable ();
# lazy: use org::allbinary::game::paint::help::UpdateMyFontProperties ();

1;

