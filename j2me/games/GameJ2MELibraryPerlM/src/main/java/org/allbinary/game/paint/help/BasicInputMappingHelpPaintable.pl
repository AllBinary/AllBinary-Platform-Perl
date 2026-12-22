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

package org::allbinary::game::paint::help::BasicInputMappingHelpPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::paint::help::HelpPaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{gameInputMappingArray} = undef unless exists $self->{gameInputMappingArray};
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance()->{NONE};
}


sub new {
    my ($class, $gameInputMappingArray, $basicColor) = @_;
    my $self = $class->SUPER::new("Help Screen", ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, $basicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{gameInputMappingArray} = $gameInputMappingArray;
        $self->update($self->{NONE}, $self->{NONE});
    return $self;
}


sub update {
    my ($self, $selectedGameKey, $selectedInput) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::GameKey')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::Input'))) && __PACKAGE__->can('SUPER::update');
        my $gameKeyMapping = ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformInputMappingFactory'))->getInstance()->getPersistentInputMappingInstance();
        my $EQUAL = " = ";
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $size = scalar(@{$self->{gameInputMappingArray}});
        my $keyInfo = [(undef) x ($size)];
        my $gameInputMapping = undef;
        my $gameKey = undef;
        my $list = undef;
        for (my $index = 0; $index < $size; $index++) {
            $gameInputMapping = $self->{gameInputMappingArray}->[$index];
            $gameKey = $gameInputMapping->getGameKey();
            $list = $gameKeyMapping->getInputMapping()->getMappedInput($gameKey);
            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
            $keyInfo->[$index] = java::lang::Object::jstring($stringMaker->append($gameInputMapping->getName())->append($EQUAL)->append($self->get($list)));
        }
        $self->SUPER::setInputInfoP($keyInfo);
}


sub get {
    my ($self, $keyList) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::get');
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $AND = "and ";
        my $key = undef;
        my $size = $keyList->size();
        for (my $index = 0; $index < $size; $index++) {
            $key = $keyList->{objectArray}->[$index];
            $stringBuffer->append($key->getName());
            if ((((($index + 1) & 4294967295) ^ 2147483648) - 2147483648) < $keyList->size()) {
                if ($keyList->size() == 2) {
                    $stringBuffer->append($commonSeps->{SPACE})->append($AND);
                } else {
                    if ((((($index + 2) & 4294967295) ^ 2147483648) - 2147483648) == $keyList->size()) {
                        $stringBuffer->append($commonSeps->{COMMA_SEP});
                        $stringBuffer->append($AND);
                    } else {
                        $stringBuffer->append($commonSeps->{COMMA_SEP});
                    }
                }
            }
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::PlatformInputMappingFactory ();
# lazy: use org::allbinary::game::input::mapping::GameInputMapping ();
# lazy: use org::allbinary::game::input::mapping::PersistentInputMapping ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::paint::help::HelpPaintable ();

1;

