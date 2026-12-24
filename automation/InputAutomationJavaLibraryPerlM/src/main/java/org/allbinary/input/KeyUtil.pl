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

package org::allbinary::input::KeyUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub isNormallyDisplayed {
    my ($class, $keyCode) = @_;
        for my $switch_value ($keyCode) {
            my $switch_start = 1;
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_SPACE // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_SPACE'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_COMMA // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_COMMA'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_MINUS // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_MINUS'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_PERIOD // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_PERIOD'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_SLASH // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_SLASH'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_0 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_0'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_1 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_1'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_2 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_2'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_3 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_3'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_4 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_4'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_5 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_5'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_6 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_6'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_7 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_7'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_8 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_8'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_9 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_9'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_SEMICOLON // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_SEMICOLON'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_EQUALS // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_EQUALS'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_A // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_A'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_B // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_B'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_C // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_C'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_D // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_D'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_E // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_E'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_F // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_F'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_G // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_G'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_H // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_H'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_I // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_I'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_J // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_J'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_K // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_K'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_L // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_L'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_M // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_M'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_N // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_N'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_O // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_O'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_P // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_P'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_Q // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_Q'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_R // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_R'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_S // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_S'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_T // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_T'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_U // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_U'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_V // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_V'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_W // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_W'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_X // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_X'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_Y // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_Y'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_Z // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_Z'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_OPEN_BRACKET // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_OPEN_BRACKET'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_BACK_SLASH // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_BACK_SLASH'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_CLOSE_BRACKET // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_CLOSE_BRACKET'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD0 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD0'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD1 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD1'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD2 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD2'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD3 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD3'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD4 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD4'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD5 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD5'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD6 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD6'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD7 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD7'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD8 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD8'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_NUMPAD9 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_NUMPAD9'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_MULTIPLY // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_MULTIPLY'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_ADD // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_ADD'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_SEPARATER // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_SEPARATER'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_SUBTRACT // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_SUBTRACT'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_DECIMAL // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_DECIMAL'));
                $switch_start = 0 if $switch_value == ($java::awt::event::KeyEvent::VK_DIVIDE // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_DIVIDE'));
            if ($switch_start <= 0) {
                return 1;
            }
            if ($switch_start <= 1) {
                return 0;
            }
        }
}

use java::lang::Object ();
# use java::awt::event::KeyEvent ();

1;

