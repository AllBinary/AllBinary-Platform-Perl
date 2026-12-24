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

package org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{cssProperty} = undef unless exists $self->{cssProperty};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of CssPropertyView takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && !ref($arguments[0]);
    return _new1_2($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Node'));
    return _new1_3($class, @arguments);
}


sub _new1_1 {
    my ($class, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{cssProperty} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssProperty'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty'))->_new1_1($name);
    return $self;
}


sub _new1_2 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{cssProperty} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssProperty'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty'))->_new1_2($node);
    return $self;
}


sub _new1_3 {
    my ($class, $cssProperty) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{cssProperty} = $cssProperty;
    return $self;
}


sub getProperty {
    my ($self) = @_;
        return $self->{cssProperty};
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        return $self->{cssProperty}->toXmlNode($document);
}

use java::lang::Object ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::property::CssProperty ();

1;

