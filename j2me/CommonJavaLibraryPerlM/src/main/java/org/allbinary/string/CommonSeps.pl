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

package org::allbinary::string::CommonSeps;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::string::CommonSeps'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NEW_LINE} = "\n";
    $self->{SEMICOLON} = ";";
    $self->{EQUALS} = "=";
    $self->{SPACE} = " ";
    $self->{COMMA} = ",";
    $self->{COLON} = ":";
    $self->{PERIOD} = ".";
    $self->{UNDERSCORE} = "_";
    $self->{COLON_SEP} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{COLON})->append($self->{SPACE}));
    $self->{COMMA_SEP} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{COMMA})->append($self->{SPACE}));
    $self->{PARENTHESIS_OPEN} = "(";
    $self->{PARENTHESIS_CLOSE} = ")";
    $self->{BRACE_OPEN} = "{";
    $self->{BRACE_CLOSE} = "}";
    $self->{BRACKET_OPEN} = "[";
    $self->{BRACKET_CLOSE} = "]";
    $self->{DASH} = "-";
    $self->{PERCENT} = "%";
    $self->{AMPERSAND} = "&";
    $self->{FORWARD_SLASH} = "/";
    $self->{BACK_SLASH} = "\\";
    $self->{QUESTION} = "?";
    $self->{QUOTE} = "\"";
    $self->{QUOTE_END} = "\",";
    $self->{COMMENT} = "//";
    $self->{INDENT} = "    ";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::string::CommonSeps::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsProperty ();

1;

