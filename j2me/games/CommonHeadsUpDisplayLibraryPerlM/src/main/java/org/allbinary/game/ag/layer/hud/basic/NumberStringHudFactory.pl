# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance() };

sub _init_fields {
    my ($self) = @_;
    $self->{NULL_NUMBER_STRING_HUD} = $self->createHud();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance())
            ) {
            $org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory::instance = 'org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory'->new();
        }
        return $org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory::instance;
}


sub createHud {
    my ($self) = @_;
        try {
            return ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::hud::basic::NumberStringHud'} // java::lang::Object::jload('org::allbinary::game::ag::layer::hud::basic::NumberStringHud'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, 9, ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance()->{ABSOLUTE}, 1, 0, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{NULL_COLOR});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, $e);
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::graphics::hud::BasicHudFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::ag::layer::hud::basic::NumberStringHud ();

1;

