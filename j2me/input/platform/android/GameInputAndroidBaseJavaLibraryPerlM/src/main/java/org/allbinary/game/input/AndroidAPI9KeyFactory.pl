# Generated Code Do Not Modify

package org::allbinary::game::input::AndroidAPI9KeyFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::AndroidKeyFactory';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::input::AndroidAPI9KeyFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::input::AndroidAPI9KeyFactory::instance = 'org::allbinary::game::input::AndroidAPI9KeyFactory'->new();
        }
        return $org::allbinary::game::input::AndroidAPI9KeyFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
        $self->{KEYCODE_BUTTON_L1} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_L1 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_L1')), "BUTTON L1");
        $self->{KEYCODE_BUTTON_R1} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_R1 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_R1')), "BUTTON R1");
        $self->{KEYCODE_BUTTON_THUMBR} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_THUMBR // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_THUMBR')), "BUTTON THUMBR");
        $self->{KEYCODE_BUTTON_THUMBL} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_THUMBL // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_THUMBL')), "BUTTON THUMBL");
        $self->{KEYCODE_BUTTON_START} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_START // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_START')), "BUTTON START");
        $self->{KEYCODE_BUTTON_MODE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_MODE // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_MODE')), "BUTTON MODE");
        $self->{KEYCODE_BUTTON_B} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_B // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_B')), "BUTTON B");
        $self->{KEYCODE_BUTTON_A} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_A // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_A')), "BUTTON A");
        $self->{KEYCODE_BUTTON_X} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_X // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_X')), "BUTTON X");
        $self->{KEYCODE_BUTTON_Y} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_Y // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_Y')), "BUTTON Y");
        $self->{KEYCODE_BUTTON_L2} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_L2 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_L2')), "BUTTON L2");
        $self->{KEYCODE_BUTTON_R2} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_R2 // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_R2')), "BUTTON R2");
        $self->{KEYCODE_BUTTON_SELECT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_SELECT // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_SELECT')), "BUTTON SELECT");
        $self->{KEYCODE_BUTTON_C} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_C // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_C')), "BUTTON C");
        $self->{KEYCODE_BUTTON_Z} = ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->new(($android::view::KeyEvent::KEYCODE_BUTTON_Z // java::lang::Object::jstatic('android::view::KeyEvent', 'KEYCODE_BUTTON_Z')), "BUTTON Z");
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::view::KeyEvent ();
# lazy: use org::allbinary::logic::NullUtil ();
use org::allbinary::game::input::AndroidKeyFactory ();
# lazy: use org::allbinary::game::input::AndroidGameKey ();

1;

