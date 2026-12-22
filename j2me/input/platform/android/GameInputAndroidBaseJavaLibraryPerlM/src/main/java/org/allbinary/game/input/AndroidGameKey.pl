# Generated Code Do Not Modify

package org::allbinary::game::input::AndroidGameKey;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::Input';



sub new {
    my ($class, $keyCode, $name) = @_;
    my $self = $class->SUPER::new($keyCode, $name);
        # super(...) made $self above
        my $inputFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance();
        $inputFactory->{inputIntegerArray}->[$self->getId()] = $self;
    return $self;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return "AndroidGameKey: " . ($self->SUPER::toString() // 'null');
}


sub getString {
    my ($class, $keyCode) = @_;
        my $input = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->getInstanceById($keyCode);
        if (defined($input)) {
            return $input->getName();
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::InputFactory ();

1;

