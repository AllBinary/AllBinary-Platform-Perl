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

package org::allbinary::game::configuration::InGameOptionsFormFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{SINGLETON} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::CommandForm'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::CommandForm'))->getNullCommandForm();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::configuration::InGameOptionsFormFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::configuration::InGameOptionsFormFactory::instance = 'org::allbinary::game::configuration::InGameOptionsFormFactory'->new();
        }
        return $org::allbinary::game::configuration::InGameOptionsFormFactory::instance;
}


sub init {
    my ($self, $commandListener, $initInterface, $title, $backgrounBasicColor, $foregroundBasicColor) = @_;
        try {
            if (java::lang::Object::jsame($self->{SINGLETON}, ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::CommandForm'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::CommandForm'))->getNullCommandForm())
            ) {
                $initInterface->init();
                $self->{SINGLETON} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::InGameOptionsForm'} // java::lang::Object::jload('org::allbinary::game::configuration::InGameOptionsForm'))->new($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{INIT}, $e);
            } else { die $jexception; }}
}


sub get {
    my ($self) = @_;
        return $self->{SINGLETON};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::screen::CommandForm ();
# lazy: use org::allbinary::init::Init ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::configuration::InGameOptionsForm ();

1;

