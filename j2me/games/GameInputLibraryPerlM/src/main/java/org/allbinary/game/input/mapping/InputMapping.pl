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

package org::allbinary::game::input::mapping::InputMapping;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
    $self->{mappedList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getTotalMapped {
    my ($self) = @_;
        return $self->{hashtable}->size();
}


sub isDefaultNew {
    my ($self) = @_;
        return 0;
}


sub getDefault {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::InputToGameKeyMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::InputToGameKeyMapping'))->getNullInstance();
}


sub removeAll {
    my ($self) = @_;
        $self->{hashtable}->clear();
        $self->{mappedList}->clear();
}


sub remove {
    my ($self, $input, $mappedToInput) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL});
        $stringBuffer->append($stringUtil->toString($input));
        $stringBuffer->append(" == ");
        $stringBuffer->append($stringUtil->toString($mappedToInput));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "InputMapping::remove");
        my $list = $self->getMappedInput($input);
        if ($list->contains($mappedToInput)) {
            $list->remove($mappedToInput);
            $self->{mappedList}->remove($mappedToInput);
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append("Removed: ");
            $stringBuffer->append($stringUtil->toString($input));
            $stringBuffer->append(" == ");
            $stringBuffer->append($stringUtil->toString($mappedToInput));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "InputMapping::remove");
        } else {
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append("Not Deleted: ");
            $stringBuffer->append($stringUtil->toString($input));
            $stringBuffer->append(" == ");
            $stringBuffer->append($stringUtil->toString($mappedToInput));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "InputMapping::remove");
        }
}


# throws Exception
sub addMapping {
    my ($self, $inputToGameKeyMapping) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub add {
    my ($self, $input, $mappedToInput) = @_;
        my $list = $self->getMappedInput($input);
        if (!($list->contains($mappedToInput))) {
            $list->add($mappedToInput);
            $self->{mappedList}->add($mappedToInput);
        }
}


sub isMapped {
    my ($self, $input) = @_;
        return $self->{mappedList}->contains($input);
}


sub getMappedInput {
    my ($self, $id) = @_;
        my $mappingInputCanBeNullList = $self->{hashtable}->get($id);
        if (!defined($mappingInputCanBeNullList)) {
            my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $self->{hashtable}->put($id, $list);
            return $list;
        }
        return $mappingInputCanBeNullList;
}


sub getHashtable {
    my ($self) = @_;
        return $self->{hashtable};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();

1;

