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

package org::allbinary::logic::system::hardware::android::AndroidHardware;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::system::hardware::HardwareInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{componentInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{PROC_BUS_INPUT_DIRECTORY} = "/proc/bus/input/";
    $self->{DEVICES} = ($self->{PROC_BUS_INPUT_DIRECTORY} // 'null') . "devices/";
    $self->{MINHARDWARE} = 3;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->init($self->{DEVICES});
        my $size = $self->{componentInterfaceVector}->size();
        if ($size < $self->{MINHARDWARE}) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Enough Data For A Valid License On Linux");
        }
    return $self;
}


# throws Exception
sub init {
    my ($self, $filePath) = @_;
        my $lineNumberReader = ($org::allbinary::logic::io::NullCloseable::NULL_CLOSEABLE // java::lang::Object::jstatic('org::allbinary::logic::io::NullCloseable', 'NULL_CLOSEABLE'));
        try {
            $lineNumberReader = $self->get($filePath);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Hardware Data: " . (java::lang::Object::jstring($self) // 'null'), $self, $self->{commonStrings}->{INIT}, $e);
            die $e;
            } else { die $jexception; }} finally {
            if (defined($lineNumberReader)) {
                $lineNumberReader->close();
            }
        }
}


# throws Exception
sub get {
    my ($self, $filePath) = @_;
        $self->{componentInterfaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $pciFile = 'java::io::FileReader'->new($filePath);
        my $lineNumberReader = 'java::io::LineNumberReader'->new($pciFile);
        $self->{logUtil}->putF("File Found", $self, $self->{commonStrings}->{CONSTRUCTOR});
        my $nextLine = $lineNumberReader->readLine();
        while (defined($nextLine)) {
            $nextLine = $lineNumberReader->readLine();
            if (defined($nextLine)) {
                $self->{componentInterfaceVector}->add(($java::lang::Object::jloaded{'org::allbinary::logic::system::hardware::components::android::UnknownHardware'} // java::lang::Object::jload('org::allbinary::logic::system::hardware::components::android::UnknownHardware'))->new($nextLine));
            }
        }
        return $lineNumberReader;
}


sub getComponent {
    my ($self, $index) = @_;
        return $self->{componentInterfaceVector}->get($index);
}


sub toString {
    my ($self) = @_;
        my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $size = $self->{componentInterfaceVector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $componentInterface = $self->{componentInterfaceVector}->get($index);
            $stringBuilder->append(java::lang::Object::jstring($componentInterface));
            $stringBuilder->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE});
        }
        return java::lang::Object::jstring($stringBuilder);
}


sub compareTo {
    my ($self, $hardwareInterface) = @_;
        return 1;
}


sub difference {
    my ($self, $hardwareInterface) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->{NULL_TABLE};
}

use java::lang::Object ();
# use java::io::Closeable ();
# use java::io::FileReader ();
# use java::io::LineNumberReader ();
use org::allbinary::logic::io::NullCloseable ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::system::hardware::HardwareInterface ();
# lazy: use org::allbinary::logic::system::hardware::components::android::UnknownHardware ();
# lazy: use org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

