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

package org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory;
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
        my $profileActionScriptConditionInterface = undef;
        if (defined(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'NAME')), $node->getChildNodes()))) {
            $profileActionScriptConditionInterface = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition'))->new($node);
        } elsif (defined(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData', 'NAME')), $node->getChildNodes()))) {
            $profileActionScriptConditionInterface = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition'))->new($node);
        } elsif (defined(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData', 'NAME')), $node->getChildNodes()))) {
            $profileActionScriptConditionInterface = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition'))->new($node);
        }
        return $profileActionScriptConditionInterface;
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData ();
use org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData ();
use org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData ();
# lazy: use org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition ();
# lazy: use org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition ();
# lazy: use org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition ();

1;

