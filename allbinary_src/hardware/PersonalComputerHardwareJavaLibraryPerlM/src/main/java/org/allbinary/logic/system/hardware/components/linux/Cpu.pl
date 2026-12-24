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

package org::allbinary::logic::system::hardware::components::linux::Cpu;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::system::hardware::components::interfaces::CpuInterface','org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{CPUFILE} = "/proc/cpuinfo";
    $self->{cpuHashMap} = undef unless exists $self->{cpuHashMap};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of Cpu takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $filePath) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->init($filePath);
    return $self;
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->init($self->{CPUFILE});
    return $self;
}


# throws Exception
sub init_j1 {
    my ($self, $filePath) = @_;
        my $lineNumberReader = undef;
        try {
            $self->init($lineNumberReader, $filePath);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OS})) {
                $self->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Cpu Data: ")->append(java::lang::Object::jstring($self))), $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub init_j2 {
    my ($self, $lineNumberReader, $filePath) = @_;
        try {
            my $fileReader = 'java::io::FileReader'->new($filePath);
            $lineNumberReader = 'java::io::LineNumberReader'->new($fileReader);
            $self->{cpuHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            if (!defined($lineNumberReader)) {
                my $fileVector = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::SubDirectory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::SubDirectory'))->getInstance()->search($filePath, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance()->{PATH_START}));
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{OS})) {
                    $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Cpu File BasicArrayList Size: ")->appendint($fileVector->size())), $self, $self->{commonStrings}->{CONSTRUCTOR});
                }
                if (!($fileVector->isEmpty())) {
                    my $file = $fileVector->get(0);
                    $lineNumberReader = 'java::io::LineNumberReader'->new('java::io::FileReader'->new($file->getPath()));
                }
            }
            if (defined($lineNumberReader)) {
                my $nextLine = $lineNumberReader->readLine();
                while (defined($nextLine)) {
                    my $index = index($nextLine, ":");
                    if ($index >= 0) {
                        my $key = (($index) <= length($nextLine) && ($index) >= 0 ? substr($nextLine, 0, ($index)) : java::lang::Object::jsubstring($nextLine, 0, ($index)));
                        my $valueIndex = (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648);
                        my $value = (($valueIndex) >= 0 && (length($nextLine)) <= length($nextLine) && ($valueIndex) <= (length($nextLine)) ? substr($nextLine, ($valueIndex), (length($nextLine)) - ($valueIndex)) : java::lang::Object::jsubstring($nextLine, ($valueIndex), (length($nextLine))));
                        if (index($key, java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::PROCESSOR // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'PROCESSOR')))) >= 0) {
                            $self->{cpuHashMap}->put(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::PROCESSOR // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'PROCESSOR')), $value);
                        }
                        if (index($key, java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::VENDORID // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'VENDORID')))) >= 0) {
                            $self->{cpuHashMap}->put(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::VENDORID // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'VENDORID')), $value);
                        }
                        if (index($key, java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CPUFAMILY // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CPUFAMILY')))) >= 0) {
                            $self->{cpuHashMap}->put(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CPUFAMILY // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CPUFAMILY')), $value);
                        }
                        if (index($key, java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::MODEL // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'MODEL')))) >= 0) {
                            $self->{cpuHashMap}->put(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::MODEL // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'MODEL')), $value);
                        }
                        if (index($key, java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::MODELNAME // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'MODELNAME')))) >= 0) {
                            $self->{cpuHashMap}->put(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::MODELNAME // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'MODELNAME')), $value);
                        }
                        if (index($key, java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::STEPPING // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'STEPPING')))) >= 0) {
                            $self->{cpuHashMap}->put(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::STEPPING // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'STEPPING')), $value);
                        }
                        if (index($key, java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CPUMHZ // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CPUMHZ')))) >= 0) {
                            $self->{cpuHashMap}->put(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CPUMHZ // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CPUMHZ')), $value);
                        }
                        if (index($key, java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CACHESIZE // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CACHESIZE')))) >= 0) {
                            $self->{cpuHashMap}->put(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CACHESIZE // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CACHESIZE')), $value);
                        }
                    }
                    $nextLine = $lineNumberReader->readLine();
                }
            }
        } catch ($exception) { die $exception; } finally {
            if (defined($lineNumberReader)) {
                $lineNumberReader->close();
            }
        }
}

sub init {
    my ($invocant, @arguments) = @_;
    return init_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return init_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method init takes " . scalar(@arguments) . " arguments";
}


sub getProcessor {
    my ($self) = @_;
        return $self->{cpuHashMap}->get(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::PROCESSOR // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'PROCESSOR')));
}


sub getVendorId {
    my ($self) = @_;
        return $self->{cpuHashMap}->get(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::VENDORID // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'VENDORID')));
}


sub getCpuFamily {
    my ($self) = @_;
        return $self->{cpuHashMap}->get(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CPUFAMILY // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CPUFAMILY')));
}


sub getModel {
    my ($self) = @_;
        return $self->{cpuHashMap}->get(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::MODEL // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'MODEL')));
}


sub getModelName {
    my ($self) = @_;
        return $self->{cpuHashMap}->get(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::MODELNAME // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'MODELNAME')));
}


sub getStepping {
    my ($self) = @_;
        return $self->{cpuHashMap}->get(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::STEPPING // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'STEPPING')));
}


sub getCpuSpeed {
    my ($self) = @_;
        return $self->{cpuHashMap}->get(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CPUMHZ // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CPUMHZ')));
}


sub getCacheSize {
    my ($self) = @_;
        return $self->{cpuHashMap}->get(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CACHESIZE // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CACHESIZE')));
}


sub compareTo_j1_1 {
    my ($self, $cpuInterface) = @_;
        return 1;
}
BEGIN { *compareTo_jsig_CpuInterface = \&compareTo_j1_1; }


sub compareTo_j1_2 {
    my ($self, $componentInterface) = @_;
        return 1;
}
BEGIN { *compareTo_jsig_HardwareComponentInterface = \&compareTo_j1_2; }

sub compareTo {
    my ($invocant, @arguments) = @_;
    return compareTo_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method compareTo takes " . scalar(@arguments) . " arguments";
}

sub compareTo_j1 {
    my ($invocant, @arguments) = @_;
    return compareTo_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::system::hardware::components::interfaces::CpuInterface'));
    return compareTo_j1_2($invocant, @arguments);
}


sub toString {
    my ($self) = @_;
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringMaker->append(java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::PROCESSOR // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'PROCESSOR'))))->append($commonLabels->{COLON_SEP})->append($self->getProcessor());
        $stringMaker->append($commonSeps->{NEW_LINE});
        $stringMaker->append(java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::VENDORID // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'VENDORID'))))->append($commonLabels->{COLON_SEP})->append($self->getVendorId());
        $stringMaker->append($commonSeps->{NEW_LINE});
        $stringMaker->append(java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CPUFAMILY // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CPUFAMILY'))))->append($commonLabels->{COLON_SEP})->append($self->getCpuFamily());
        $stringMaker->append($commonSeps->{NEW_LINE});
        $stringMaker->append(java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::MODEL // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'MODEL'))))->append($commonLabels->{COLON_SEP})->append($self->getModel());
        $stringMaker->append($commonSeps->{NEW_LINE});
        $stringMaker->append(java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::MODELNAME // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'MODELNAME'))))->append($commonLabels->{COLON_SEP})->append($self->getModelName());
        $stringMaker->append($commonSeps->{NEW_LINE});
        $stringMaker->append(java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::STEPPING // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'STEPPING'))))->append($commonLabels->{COLON_SEP})->append($self->getStepping());
        $stringMaker->append($commonSeps->{NEW_LINE});
        $stringMaker->append(java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CPUMHZ // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CPUMHZ'))))->append($commonLabels->{COLON_SEP})->append($self->getCpuSpeed());
        $stringMaker->append($commonSeps->{NEW_LINE});
        $stringMaker->append(java::lang::Object::jstring(($org::allbinary::logic::system::hardware::components::linux::CpuInfo::CACHESIZE // java::lang::Object::jstatic('org::allbinary::logic::system::hardware::components::linux::CpuInfo', 'CACHESIZE'))))->append($commonLabels->{COLON_SEP})->append($self->getCacheSize());
        return java::lang::Object::jstring($stringMaker);
}

use java::lang::Object ();
# use java::io::FileReader ();
# use java::io::LineNumberReader ();
use java::util::HashMap ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();
# lazy: use org::allbinary::logic::io::file::directory::SubDirectory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::system::hardware::components::interfaces::CpuInterface ();
use org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::logic::system::hardware::components::linux::CpuInfo ();

1;

