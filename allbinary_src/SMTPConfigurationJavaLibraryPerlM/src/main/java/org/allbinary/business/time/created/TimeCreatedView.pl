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

package org::allbinary::business::time::created::TimeCreatedView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{timeCreated} = undef unless exists $self->{timeCreated};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of TimeCreatedView takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::time::created::TimeCreated'));
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $timeCreated) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setTimeCreated($timeCreated);
    return $self;
}


sub _new1_2 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setTimeCreated(($java::lang::Object::jloaded{'org::allbinary::business::time::created::TimeCreated'} // java::lang::Object::jload('org::allbinary::business::time::created::TimeCreated'))->_new1_1(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($node)));
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createTextNode($document, ($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED}, java::lang::Object::jstring($self->getTimeCreated()));
}


sub getTimeCreated {
    my ($self) = @_;
        return $self->{timeCreated};
}


sub setTimeCreated {
    my ($self, $timeCreated) = @_;
        $self->{timeCreated} = $timeCreated;
}

use java::lang::Object ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::business::time::created::TimeCreated ();

1;

