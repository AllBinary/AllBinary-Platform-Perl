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

package org::allbinary::graphics::opengles::renderer::EmulatorCustomRenderer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{renderStrings} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::renderer::RendererStrings'} // java::lang::Object::jload('org::allbinary::graphics::opengles::renderer::RendererStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub onSurfaceCreated {
    my ($self, $gl, $eglConfig) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{renderStrings}->{ON_SURFACE_CREATED});
        my $initEmulatorFactory = ($java::lang::Object::jloaded{'org::allbinary::emulator::InitEmulatorFactory'} // java::lang::Object::jload('org::allbinary::emulator::InitEmulatorFactory'))->getInstance();
        if (!($initEmulatorFactory->isInitEmulator())) {
            try {
                my $WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization";
                while (!($initEmulatorFactory->isInitEmulator())) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($WAIT_FOR_EMULATOR, $self, $self->{renderStrings}->{ON_SURFACE_CREATED});
                    'java::lang::Thread'->sleep(180);
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{renderStrings}->{ON_SURFACE_CREATED}, $e);
                } else { die $jexception; }
        }
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::egl::EGLConfig ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use org::allbinary::emulator::InitEmulatorFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::graphics::opengles::renderer::RendererStrings ();
use java::lang::Thread ();

1;

