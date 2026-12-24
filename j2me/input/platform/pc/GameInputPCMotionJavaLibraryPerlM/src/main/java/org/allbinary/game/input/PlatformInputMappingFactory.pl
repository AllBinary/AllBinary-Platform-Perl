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

package org::allbinary::game::input::PlatformInputMappingFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::PlatformInputMappingFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{inputToGameKeyMapping} = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::PersistentInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::PersistentInputMapping'))->getNullInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::PlatformInputMappingFactory::instance;
}


sub getPersistentInputMappingInstance {
    my ($self) = @_;
        try {
            if (java::lang::Object::jsame(do { my $jc = $self->{inputToGameKeyMapping}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::PersistentInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::PersistentInputMapping'))->getNullInstance())
            ) {
                $self->{inputToGameKeyMapping} = ($java::lang::Object::jloaded{'org::allbinary::game::input::MotionLaptopGameInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::MotionLaptopGameInputMapping'))->new();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            } else { die $jexception; }}
        return $self->{inputToGameKeyMapping};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::mapping::PersistentInputMapping ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::input::MotionLaptopGameInputMapping ();

1;

