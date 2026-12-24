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

#Note: if request is destroyed or messed up this will not work. Use fileRequestParams
package org::allbinary::logic::communication::http::request::RequestParams;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{map} = undef unless exists $self->{map};
    $self->{KEY} = "Key: ";
    $self->{VALUE} = " Value: ";
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of RequestParams takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return _new1_2($class, @arguments);
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF("New RequestParams Size: 0", $self, $self->{commonStrings}->{CONSTRUCTOR});
    return $self;
}


sub _new1_1 {
    my ($class, $request) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{map} = $request->getParameterMap();
        $self->{logUtil}->putF("RequestParams Size: " . $self->getMap()->keySet()->size(), $self, $self->{commonStrings}->{CONSTRUCTOR});
    return $self;
}


sub _new1_2 {
    my ($class, $pageContext) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{map} = $pageContext->getRequest()->getParameterMap();
        $self->{logUtil}->putF("Request Params Size: " . $self->getMap()->keySet()->size(), $self, $self->{commonStrings}->{CONSTRUCTOR});
    return $self;
}


sub setMap {
    my ($self, $map) = @_;
        $self->{map} = $map;
}


sub getMap {
    my ($self) = @_;
        return $self->{map};
}


sub toXmlNode {
    my ($self, $document) = @_;
        try {
            my $node = $document->createElement(($org::allbinary::logic::communication::http::request::RequestData::REQUEST // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::RequestData', 'REQUEST')));
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $keys = $self->{map}->keySet();
            my $keyArray = $keys->toArray();
            my $size = scalar(@{$keyArray});
            for (my $i = 0; $i < $size; $i++) {
                my $key = $keyArray->[$i];
                my $values = $self->{map}->get($key);
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($self->{KEY});
                $stringBuffer->append($key);
                $stringBuffer->append($self->{VALUE});
                $stringBuffer->append($values->[0]);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "toXmlNode(document)");
                $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::logic::communication::http::request::RequestData::PARAMETER // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::RequestData', 'PARAMETER')), ("" . $key), ("" . $values->[0])));
            }
            return $node;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "toXmlNode(document)", $e);
            return undef;
            } else { die $jexception; }}
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $keys = $self->{map}->keySet();
        my $keyArray = $keys->toArray();
        my $size = scalar(@{$keyArray});
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        for (my $i = 0; $i < $size; $i++) {
            my $key = $keyArray->[$i];
            my $values = $self->{map}->get($key);
            $hashMap->put(("" . $key), ("" . $values->[0]));
        }
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append("RequestParams: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{map}));
        $stringBuffer->append("\ntoHashMap: ");
        $stringBuffer->append(java::lang::Object::jstring($hashMap));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "toHashMap()");
        return $hashMap;
}

use java::lang::Object ();
use java::util::HashMap ();
# use java::util::Map ();
use java::util::Set ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::logic::communication::http::request::RequestData ();

1;

