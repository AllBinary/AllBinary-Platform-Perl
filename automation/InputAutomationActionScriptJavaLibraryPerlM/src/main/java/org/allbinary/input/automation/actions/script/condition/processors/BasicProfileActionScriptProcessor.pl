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

package org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'org::allbinary::input::automation::actions::script::ProfileActionScriptItem','org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface';


sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of BasicProfileActionScriptProcessor takes " . scalar(@arguments) . " arguments";
}


sub _new2 {
    my ($class, $label, $node) = @_;
    my $self = $class->SUPER::new($label, $node);
        # super(...) made $self above
    return $self;
}


sub _new1 {
    my ($class, $label) = @_;
    my $self = $class->SUPER::new($label);
        # super(...) made $self above
    return $self;
}


sub actionPerformed {
    my ($self, $actionEvent) = @_;
    return $self->SUPER::actionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::actionPerformed');
        $self->SUPER::actionPerformed($actionEvent);
        if ($actionEvent->getActionCommand()->compareTo(java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor', 'DELETE')) == 0) {
            if ((Scalar::Util::blessed($self->getParent()) && $self->getParent()->isa('org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface'))) {
                my $profileActionScriptConditionInterface = $self->getParent();
                $profileActionScriptConditionInterface->removeProcessor($self);
                ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::JTreeInterfaceFactory'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory'))->getInstance()->getJTreeInterface()->updateJTree();
            }
        }
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $document->createElement(($org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData', 'NAME')));
        return $node;
}

use java::lang::Object ();
# use java::awt::event::ActionEvent ();
# lazy: use org::allbinary::input::automation::actions::script::JTreeInterfaceFactory ();
use org::allbinary::input::automation::actions::script::ProfileActionScriptItem ();
# lazy: use org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface ();
use org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData ();

1;

