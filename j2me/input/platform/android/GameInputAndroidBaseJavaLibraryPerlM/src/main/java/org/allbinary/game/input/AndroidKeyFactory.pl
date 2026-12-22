# Generated Code Do Not Modify

package org::allbinary::game::input::AndroidKeyFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::ActivityFractureUtil';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{UNKNOWN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_UNKNOWN // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_UNKNOWN')), "UNKNOWN");
    $self->{KEYCODE_BUTTON_L1} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_R1} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_THUMBR} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_THUMBL} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_START} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_MODE} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_B} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_A} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_X} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_Y} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_L2} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_R2} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_SELECT} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_C} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_Z} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_1} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_10} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_11} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_12} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_13} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_14} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_15} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_16} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_2} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_3} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_4} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_5} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_6} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_7} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_8} = $self->{UNKNOWN};
    $self->{KEYCODE_BUTTON_9} = $self->{UNKNOWN};
    $self->{SOFT_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SOFT_LEFT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SOFT_LEFT')), "SOFT_LEFT");
    $self->{SOFT_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SOFT_RIGHT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SOFT_RIGHT')), "SOFT_RIGHT");
    $self->{HOME} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_HOME // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_HOME')), "HOME");
    $self->{BACK} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BACK // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BACK')), "BACK");
    $self->{CALL} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_CALL // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_CALL')), "CALL");
    $self->{ENDCALL} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_ENDCALL // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_ENDCALL')), "ENDCALL");
    $self->{ZERO} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_0 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_0')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
    $self->{ONE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_1 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_1')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ONE});
    $self->{TWO} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_2 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_2')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{TWO});
    $self->{THREE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_3 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_3')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{THREE});
    $self->{FOUR} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_4 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_4')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FOUR});
    $self->{FIVE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_5 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_5')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FIVE});
    $self->{SIX} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_6 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_6')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{SIX});
    $self->{SEVEN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_7 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_7')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{SEVEN});
    $self->{EIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_8 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_8')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{EIGHT});
    $self->{NINE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_9 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_9')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{NINE});
    $self->{STAR} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_STAR // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_STAR')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{STAR});
    $self->{POUND} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_POUND // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_POUND')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{POUND});
    $self->{DPAD_UP} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_DPAD_UP // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_DPAD_UP')), "UP");
    $self->{DPAD_DOWN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_DPAD_DOWN // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_DPAD_DOWN')), "DOWN");
    $self->{DPAD_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_DPAD_LEFT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_DPAD_LEFT')), "LEFT");
    $self->{DPAD_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_DPAD_RIGHT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_DPAD_RIGHT')), "RIGHT");
    $self->{DPAD_CENTER} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_DPAD_CENTER // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_DPAD_CENTER')), "CENTER");
    $self->{VOLUME_UP} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_VOLUME_UP // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_VOLUME_UP')), "VOLUME_UP");
    $self->{VOLUME_DOWN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_VOLUME_DOWN // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_VOLUME_DOWN')), "VOLUME_DOWN");
    $self->{POWER} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_POWER // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_POWER')), "POWER");
    $self->{CAMERA} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_CAMERA // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_CAMERA')), "CAMERA");
    $self->{CLEAR} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_CLEAR // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_CLEAR')), "CLEAR");
    $self->{A} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_A // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_A')), "A");
    $self->{B} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_B // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_B')), "B");
    $self->{C} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_C // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_C')), "C");
    $self->{D} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_D // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_D')), "D");
    $self->{E} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_E // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_E')), "E");
    $self->{F} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_F // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_F')), "F");
    $self->{G} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_G // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_G')), "G");
    $self->{H} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_H // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_H')), "H");
    $self->{I} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_I // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_I')), "I");
    $self->{J} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_J // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_J')), "J");
    $self->{K} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_K // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_K')), "K");
    $self->{L} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_L // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_L')), "L");
    $self->{M} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_M // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_M')), "M");
    $self->{N} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_N // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_N')), "N");
    $self->{O} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_O // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_O')), "O");
    $self->{P} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_P // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_P')), "P");
    $self->{Q} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_Q // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_Q')), "Q");
    $self->{R} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_R // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_R')), "R");
    $self->{S} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_S // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_S')), "S");
    $self->{T} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_T // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_T')), "T");
    $self->{U} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_U // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_U')), "U");
    $self->{V} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_V // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_V')), "V");
    $self->{W} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_W // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_W')), "W");
    $self->{X} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_X // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_X')), "X");
    $self->{Y} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_Y // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_Y')), "Y");
    $self->{Z} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_Z // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_Z')), "Z");
    $self->{COMMA} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_COMMA // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_COMMA')), "COMMA");
    $self->{PERIOD} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_PERIOD // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_PERIOD')), ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
    $self->{ALT_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_ALT_LEFT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_ALT_LEFT')), "ALT_LEFT");
    $self->{ALT_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_ALT_RIGHT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_ALT_RIGHT')), "ALT_RIGHT");
    $self->{SHIFT_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SHIFT_LEFT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SHIFT_LEFT')), "SHIFT_LEFT");
    $self->{SHIFT_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SHIFT_RIGHT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SHIFT_RIGHT')), "SHIFT_RIGHT");
    $self->{TAB} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_TAB // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_TAB')), "TAB");
    $self->{SPACE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SPACE // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SPACE')), "SPACE");
    $self->{SYM} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SYM // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SYM')), "SYM");
    $self->{EXPLORER} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_EXPLORER // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_EXPLORER')), "EXPLORER");
    $self->{ENVELOPE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_ENVELOPE // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_ENVELOPE')), "ENVELOPE");
    $self->{ENTER} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_ENTER // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_ENTER')), "ENTER");
    $self->{DEL} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_DEL // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_DEL')), "DEL");
    $self->{GRAVE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_GRAVE // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_GRAVE')), "GRAVE");
    $self->{MINUS} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_MINUS // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_MINUS')), "MINUS");
    $self->{EQUALS} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_EQUALS // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_EQUALS')), "EQUALS");
    $self->{LEFT_BRACKET} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_LEFT_BRACKET // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_LEFT_BRACKET')), "LEFT_BRACKET");
    $self->{RIGHT_BRACKET} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_RIGHT_BRACKET // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_RIGHT_BRACKET')), "RIGHT_BRACKET");
    $self->{BACKSLASH} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BACKSLASH // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BACKSLASH')), "BACKSLASH");
    $self->{SEMICOLON} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SEMICOLON // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SEMICOLON')), "SEMICOLON");
    $self->{APOSTROPHE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_APOSTROPHE // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_APOSTROPHE')), "APOSTROPHE");
    $self->{SLASH} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SLASH // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SLASH')), "SLASH");
    $self->{AT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_AT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_AT')), "AT");
    $self->{NUM} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_NUM // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_NUM')), "NUM");
    $self->{HEADSETHOOK} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_HEADSETHOOK // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_HEADSETHOOK')), "HEADSETHOOK");
    $self->{FOCUS} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_FOCUS // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_FOCUS')), "FOCUS");
    $self->{PLUS} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_PLUS // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_PLUS')), "PLUS");
    $self->{MENU} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_MENU // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_MENU')), "MENU");
    $self->{NOTIFICATION} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_NOTIFICATION // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_NOTIFICATION')), "NOTIFICATION");
    $self->{SEARCH} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_SEARCH // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_SEARCH')), "SEARCH");
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF("Start/End", $self, $commonStrings->{INIT});
}


sub isSubmission {
    my ($self, $input) = @_;
    return $self->SUPER::isSubmission(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isSubmission');
        if (java::lang::Object::jsame($input, $self->{ENTER})
            ) {
            return 1;
        } elsif (java::lang::Object::jsame($input, $self->{DPAD_CENTER})
            ) {
            return 1;
        }
        return 0;
}


sub isDelete {
    my ($self, $input) = @_;
    return $self->SUPER::isDelete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isDelete');
        return 0;
}


sub isBackSpace {
    my ($self, $input) = @_;
    return $self->SUPER::isBackSpace(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isBackSpace');
        if (java::lang::Object::jsame($input, $self->{DEL})
            ) {
            return 1;
        }
        return 0;
}


sub isLeft {
    my ($self, $input) = @_;
    return $self->SUPER::isLeft(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isLeft');
        if (java::lang::Object::jsame($input, $self->{DPAD_LEFT})
            ) {
            return 1;
        }
        return 0;
}


sub isRight {
    my ($self, $input) = @_;
    return $self->SUPER::isRight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isRight');
        if (java::lang::Object::jsame($input, $self->{DPAD_RIGHT})
            ) {
            return 1;
        }
        return 0;
}


sub isUp {
    my ($self, $input) = @_;
    return $self->SUPER::isUp(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isUp');
        if (java::lang::Object::jsame($input, $self->{DPAD_UP})
            ) {
            return 1;
        }
        return 0;
}


sub isDown {
    my ($self, $input) = @_;
    return $self->SUPER::isDown(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isDown');
        if (java::lang::Object::jsame($input, $self->{DPAD_DOWN})
            ) {
            return 1;
        }
        return 0;
}


sub isEnter {
    my ($self, $input) = @_;
    return $self->SUPER::isEnter(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isEnter');
        if (java::lang::Object::jsame($input, $self->{DPAD_CENTER})
            ) {
            return 1;
        } elsif (java::lang::Object::jsame($input, $self->{ENTER})
            ) {
            return 1;
        } elsif (java::lang::Object::jsame($input, $self->{CALL})
            ) {
            return 1;
        }
        return 0;
}

use java::lang::Object ();
# use android::view::KeyEvent ();
use org::allbinary::android::ActivityFractureUtil ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::input::AndroidGameKey ();

1;

