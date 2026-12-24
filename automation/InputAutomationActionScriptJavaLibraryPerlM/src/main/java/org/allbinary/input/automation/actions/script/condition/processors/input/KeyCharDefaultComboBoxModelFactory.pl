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

package org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory;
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


sub getInstance {
    my ($class) = @_;
        my $defaultComboBoxModel = 'javax::swing::DefaultComboBoxModel'->new();
        my $keyArray = ($java::lang::Object::jloaded{'org::allbinary::input::KeySingletonFactory'} // java::lang::Object::jload('org::allbinary::input::KeySingletonFactory'))->getArray();
        for (my $index = 0; $index < scalar(@{$keyArray}); $index++) {
            my $nextKey = $keyArray->[$index];
            my $keyStroke = 'javax::swing::KeyStroke'->getKeyStroke(int($nextKey // java::lang::Object::jnpe()), 0);
            my $keyChar = 'abbot::tester::KeyStrokeMap'->getChar($keyStroke);
            $defaultComboBoxModel->addElement(("" . ($keyChar)));
        }
        return $defaultComboBoxModel;
}

use java::lang::Object ();
# use javax::swing::DefaultComboBoxModel ();
# use javax::swing::KeyStroke ();
use abbot::tester::KeyStrokeMap ();
# lazy: use org::allbinary::input::KeySingletonFactory ();

1;

