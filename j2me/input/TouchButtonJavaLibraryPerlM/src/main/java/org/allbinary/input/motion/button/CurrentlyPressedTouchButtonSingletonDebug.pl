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

package org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{string} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{listString} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{appendText} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{PRESSED_AND_FIRED} = "pressed & fired";
    $self->{PRESSED_AND_NOT_FIRED} = "pressed in button but not fired";
    $self->{ASSOCIATED_RELEASED_AND_FIRED} = "assoc. rel & fired";
    $self->{RELEASED_AND_FIRED} = "rel & fired 1";
    $self->{RELEASED_AND_FIRED_2} = "rel & fired 2";
    $self->{RELEASED_AND_NOT_FIRED} = "rel & not fired";
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug::instanceC;
}


sub appendTouchButtonInput {
    my ($self, $append, $touchButtonInput) = @_;
    return $self->SUPER::appendTouchButtonInput(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::appendTouchButtonInput');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(java::lang::Object::jstring($touchButtonInput));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($append);
        $self->{appendText} = java::lang::Object::jstring($stringBuffer);
        $self->{string} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{listString})->append($self->{appendText}));
}


sub append {
    my ($self, $append) = @_;
    return $self->SUPER::append(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::append');
        $self->{appendText} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{appendText})->append($append));
        $self->{string} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{listString})->append($self->{appendText}));
}


sub clearLog {
    my ($self, $x, $y) = @_;
    return $self->SUPER::clearLog(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::clearLog');
        $self->{appendText} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::graphics::GPoint'} // java::lang::Object::jload('org::allbinary::graphics::GPoint'))->toStringStatic($x, $y, 0))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE}));
        $self->{string} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{listString})->append($self->{appendText}));
}


sub releaseAndNotFired {
    my ($self) = @_;
    return $self->SUPER::releaseAndNotFired(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::releaseAndNotFired');
        $self->append($self->{RELEASED_AND_NOT_FIRED});
}


sub releaseAndFired {
    my ($self, $touchButtonInput) = @_;
    return $self->SUPER::releaseAndFired(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::releaseAndFired');
        $self->appendTouchButtonInput($self->{RELEASED_AND_FIRED}, $touchButtonInput);
}


sub releaseAndFired2 {
    my ($self, $touchButtonInput) = @_;
    return $self->SUPER::releaseAndFired2(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::releaseAndFired2');
        $self->appendTouchButtonInput($self->{RELEASED_AND_FIRED_2}, $touchButtonInput);
}


sub releaseAndFiredAssociated {
    my ($self, $touchButtonInput) = @_;
    return $self->SUPER::releaseAndFiredAssociated(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::releaseAndFiredAssociated');
        $self->appendTouchButtonInput($self->{ASSOCIATED_RELEASED_AND_FIRED}, $touchButtonInput);
}


sub pressedAndFired {
    my ($self, $touchButtonInput) = @_;
    return $self->SUPER::pressedAndFired(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::pressedAndFired');
        $self->appendTouchButtonInput($self->{PRESSED_AND_FIRED}, $touchButtonInput);
}


sub pressedAndNotFired {
    my ($self, $touchButtonInput) = @_;
    return $self->SUPER::pressedAndNotFired(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::pressedAndNotFired');
        $self->appendTouchButtonInput($self->{PRESSED_AND_NOT_FIRED}, $touchButtonInput);
}


sub removeAt {
    my ($self, $index) = @_;
    return $self->SUPER::removeAt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeAt');
        my $touchButtonInput = $self->SUPER::removeAt($index);
        $self->{listString} = java::lang::Object::jstring($self->{list});
        $self->{string} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{listString})->append($self->{appendText}));
        return $touchButtonInput;
}


sub remove {
    my ($self, $touchButtonInput) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::remove');
        my $isRemoved = $self->SUPER::remove($touchButtonInput);
        $self->{listString} = java::lang::Object::jstring($self->{list});
        $self->{string} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{listString})->append($self->{appendText}));
        return $isRemoved;
}


sub add {
    my ($self, $touchButtonInput) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::add');
        $self->SUPER::add($touchButtonInput);
        $self->{listString} = java::lang::Object::jstring($self->{list});
        $self->{string} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{listString})->append($self->{appendText}));
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return $self->{string};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
use org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton ();

1;

