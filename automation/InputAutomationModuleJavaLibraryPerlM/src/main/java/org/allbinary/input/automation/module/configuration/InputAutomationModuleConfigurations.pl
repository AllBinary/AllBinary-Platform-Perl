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

package org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{hashMap} = undef unless exists $self->{hashMap};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of InputAutomationModuleConfigurations takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return _new2_2($class, @arguments);
}


sub _new2_1 {
    my ($class, $abeClientInformation, $file) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setHashMap('java::util::HashMap'->new());
        my $bytes = [(0) x (100000)];
        my $idFile = 'java::io::FileInputStream'->new($file);
        my $length = $idFile->read($bytes);
        my $data = pack("C*", @{$bytes});
        my $endIndex = rindex($data, ">");
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create((($endIndex + 1) <= length($data) && ($endIndex + 1) >= 0 ? substr($data, 0, ($endIndex + 1)) : java::lang::Object::jsubstring($data, 0, ($endIndex + 1))));
        my $nodeList = $document->getElementsByTagName(($org::allbinary::input::automation::module::NewInputAutomationModulesData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::NewInputAutomationModulesData', 'NAME')));
        if ($nodeList->getLength() > 0) {
            my $nameNodeList = $document->getElementsByTagName(($org::allbinary::input::automation::module::InputAutomationModuleData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::InputAutomationModuleData', 'NAME')));
            $self->{logUtil}->putF("Number Of Module(s) Specified: " . $nameNodeList->getLength(), $self, "Contructor");
            for (my $index = 0; $index < $nameNodeList->getLength(); $index++) {
                my $node = $nameNodeList->item($index);
                $self->add(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration'} // java::lang::Object::jload('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration'))->new($abeClientInformation, $node));
            }
        }
    return $self;
}


sub _new2_2 {
    my ($class, $abeClientInformation, $document) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setHashMap('java::util::HashMap'->new());
        my $nameNodeList = $document->getElementsByTagName(($org::allbinary::input::automation::module::InputAutomationModuleData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::InputAutomationModuleData', 'NAME')));
        $self->{logUtil}->putF("Number Of Module(s) Specified: " . $nameNodeList->getLength(), $self, "Contructor");
        for (my $index = 0; $index < $nameNodeList->getLength(); $index++) {
            my $node = $nameNodeList->item($index);
            $self->add(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration'} // java::lang::Object::jload('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration'))->new($abeClientInformation, $node));
        }
    return $self;
}


sub _new1 {
    my ($class, $inputAutomationModuleConfigurationList) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setHashMap('java::util::HashMap'->new());
        my $size = $inputAutomationModuleConfigurationList->size();
        my $inputAutomationModuleConfiguration = undef;
        for (my $index = 0; $index < $size; $index++) {
            $inputAutomationModuleConfiguration = $inputAutomationModuleConfigurationList->get($index);
            $self->add($inputAutomationModuleConfiguration);
        }
    return $self;
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setHashMap('java::util::HashMap'->new());
    return $self;
}


sub add {
    my ($self, $inputAutomationModuleConfiguration) = @_;
        $self->getHashMap()->put($inputAutomationModuleConfiguration->getClassName(), $inputAutomationModuleConfiguration);
}


sub remove {
    my ($self, $inputAutomationModuleConfiguration) = @_;
        $self->getHashMap()->remove($inputAutomationModuleConfiguration->getClassName());
}


sub getHashMap {
    my ($self) = @_;
        return $self->{hashMap};
}


sub setHashMap {
    my ($self, $hashMap) = @_;
        $self->{hashMap} = $hashMap;
}

use java::lang::Object ();
use java::io::File ();
use java::io::FileInputStream ();
use java::util::HashMap ();
# use java::util::List ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
use org::allbinary::input::automation::module::InputAutomationModuleData ();
use org::allbinary::input::automation::module::NewInputAutomationModulesData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration ();

1;

