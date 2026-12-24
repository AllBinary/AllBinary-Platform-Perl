# Generated Code Do Not Modify

package org::allbinary::game::input::PlatformKeyFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{androidKeyFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::ActivityFractureControllerUtilFactory'} // java::lang::Object::jload('org::allbinary::game::input::ActivityFractureControllerUtilFactory'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::input::PlatformKeyFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::input::PlatformKeyFactory::instance = 'org::allbinary::game::input::PlatformKeyFactory'->new();
        }
        return $org::allbinary::game::input::PlatformKeyFactory::instance;
}


sub getString {
    my ($self, $keyCode) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::input::AndroidGameKey'} // java::lang::Object::jload('org::allbinary::game::input::AndroidGameKey'))->getString($keyCode);
}


sub isSubmission {
    my ($self, $input) = @_;
        return $self->{androidKeyFactory}->isSubmission($input);
}


sub isDelete {
    my ($self, $input) = @_;
        return $self->{androidKeyFactory}->isDelete($input);
}


sub isBackSpace {
    my ($self, $input) = @_;
        return $self->{androidKeyFactory}->isBackSpace($input);
}


sub isLeft {
    my ($self, $input) = @_;
        return $self->{androidKeyFactory}->isLeft($input);
}


sub isRight {
    my ($self, $input) = @_;
        return $self->{androidKeyFactory}->isRight($input);
}


sub isUp {
    my ($self, $input) = @_;
        return $self->{androidKeyFactory}->isUp($input);
}


sub isDown {
    my ($self, $input) = @_;
        return $self->{androidKeyFactory}->isDown($input);
}


sub isEnter {
    my ($self, $input) = @_;
        return $self->{androidKeyFactory}->isEnter($input);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::game::input::ActivityFractureControllerUtilFactory ();
# lazy: use org::allbinary::game::input::AndroidGameKey ();

1;

