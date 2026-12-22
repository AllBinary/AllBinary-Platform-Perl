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

#AndroidToJ2ME
package org::allbinary::midlet::ProgressMidlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::midlet::AllBinaryMidlet';


sub _init_fields {
    my ($self) = @_;
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
}


sub new {
    my ($class, $clientInformationFactory) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        ($java::lang::Object::jloaded{'org::allbinary::globals::Globals'} // java::lang::Object::jload('org::allbinary::globals::Globals'))->getInstance()->init(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->getClassClassLoader($self), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        $self->preInit();
        $self->{abeClientInformation} = $clientInformationFactory->getInstance();
    return $self;
}


sub preInit {
    my ($self) = @_;
    return $self->SUPER::preInit(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::preInit');
}


sub exitProgress {
    my ($self, $isProgress) = @_;
    return $self->SUPER::exitProgress(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::exitProgress');
        my $processor = ($java::lang::Object::jloaded{'org::allbinary::midlet::MidletExitProcessorFactory'} // java::lang::Object::jload('org::allbinary::midlet::MidletExitProcessorFactory'))->getInstance()->getExitInstance($self);
        try {
            my $primaryThreadPool = ($java::lang::Object::jloaded{'org::allbinary::thread::PrimaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PrimaryThreadPool'))->getInstance();
            my $runnable = ($java::lang::Object::jloaded{'org::allbinary::midlet::ExitRunnable'} // java::lang::Object::jload('org::allbinary::midlet::ExitRunnable'))->new($self, $processor, $isProgress);
            $primaryThreadPool->runTask($runnable);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "exit", $e);
            try {
                $processor->process();
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e2 = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "exit", $e);
                } else { die $jexception; }
        }
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::globals::Globals ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ClientInformationFactory ();
# lazy: use org::allbinary::thread::PrimaryThreadPool ();
# lazy: use org::allbinary::thread::ThreadPool ();
use org::allbinary::midlet::AllBinaryMidlet ();
# lazy: use org::allbinary::midlet::MidletExitProcessorFactory ();
# lazy: use org::allbinary::midlet::ExitRunnable ();

1;

