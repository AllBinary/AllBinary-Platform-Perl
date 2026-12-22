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

package org::allbinary::graphics::j2me::GraphicsException;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Exception';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{guiLog} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::GuiLog'} // java::lang::Object::jload('org::allbinary::logic::communication::log::GuiLog'))->getInstance();
}

sub new {
    my ($class, @arguments) = @_;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of GraphicsException takes " . scalar(@arguments) . " arguments";
}

sub _new3 {
    my ($class, @arguments) = @_;
    return _new3_1($class, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && !ref($arguments[2]);
    return _new3_2($class, @arguments);
}


sub _new3_1 {
    my ($class, $msg, $obj, $method) = @_;
    my $self = $class->SUPER::new($msg);
    _init_fields($self);
        # super(...) made $self above
        try {
            $self->{guiLog}->showDialog($msg);
            $self->{logUtil}->put($msg, $obj, $method, $self);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            } else { die $jexception; }}
    return $self;
}


sub _new3_2 {
    my ($class, $msg, $className, $method) = @_;
    my $self = $class->SUPER::new($msg);
    _init_fields($self);
        # super(...) made $self above
        try {
            $self->{guiLog}->showDialog($msg);
            $self->{logUtil}->put($msg, $className, $method, $self);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            } else { die $jexception; }}
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::GuiLog ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();

1;

