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

package org::allbinary::business::user::UserDomNode;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{dataMappingInterface} = undef unless exists $self->{dataMappingInterface};
}


sub new {
    my ($class, $dataMappingInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{dataMappingInterface} = $dataMappingInterface;
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $EMPTY_STRING = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        my $hashMap = $self->{dataMappingInterface}->toHashMap();
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}, $EMPTY_STRING);
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENCRYPTION}, $EMPTY_STRING);
        $hashMap->put(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD')), $EMPTY_STRING);
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::UserData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'NAME')), $hashMap);
}


# throws Exception
sub toXmlDoc {
    my ($self) = @_;
        return undef;
}


# throws Exception
sub view {
    my ($self) = @_;
        return undef;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::data::tables::TableMappingInterface ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::business::user::UserData ();

1;

