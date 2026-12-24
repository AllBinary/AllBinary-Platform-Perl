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

package org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputFactory;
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


# throws Exception
sub getInstance {
    my ($class, $node) = @_;
        my $profileActionScriptInputInterface = undef;
        if (defined(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'NAME')), $node->getChildNodes()))) {
            $profileActionScriptInputInterface = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput'))->new($node);
        } elsif (defined(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'NAME')), $node->getChildNodes()))) {
            $profileActionScriptInputInterface = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput'))->new($node);
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Such ActionScript Input");
        }
        return $profileActionScriptInputInterface;
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData ();
use org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput ();

1;

