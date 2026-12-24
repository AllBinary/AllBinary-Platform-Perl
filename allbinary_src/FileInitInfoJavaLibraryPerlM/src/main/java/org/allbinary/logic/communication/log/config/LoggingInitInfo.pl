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

package org::allbinary::logic::communication::log::config::LoggingInitInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $INITFILENAME = "logConfig.xml";
tie our $PACKAGE, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH} };
our $logConfigInfoList = undef;
our $hasRead = 0;


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getDoc {
    my ($class) = @_;
        my $path = (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($org::allbinary::logic::communication::log::config::LoggingInitInfo::PACKAGE // 'null');
        my $FILEABPATH = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($path, $INITFILENAME);
        my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($FILEABPATH);
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create(($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new($file));
        return $document;
}


# throws Exception
sub write {
    my ($class) = @_;
        try {
            $org::allbinary::logic::communication::log::config::LoggingInitInfo::hasRead = 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub read {
    my ($class) = @_;
        try {
            my $document = 'org::allbinary::logic::communication::log::config::LoggingInitInfo'->getDoc();
            my $logConfigsNodeList = $document->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::LogConfigsData'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::LogConfigsData'))->getInstance()->{NAME});
            my $logConfigsNode = $logConfigsNodeList->item(0);
            my $logConfigNodeVector = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::LogConfigData'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::LogConfigData'))->getInstance()->{NAME}, $logConfigsNode->getChildNodes());
            $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $size = $logConfigNodeVector->size();
            for (my $i = 0; $i < $size; $i++) {
                my $node = $logConfigNodeVector->get($i);
                my $logConfigInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::LogConfig'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::LogConfig'))->new($node);
                $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList->add($logConfigInfo);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


sub setHasRead {
    my ($class, $value) = @_;
        $org::allbinary::logic::communication::log::config::LoggingInitInfo::hasRead = $value;
}


# throws Exception
sub updateIfNeeded {
    my ($class) = @_;
        if (!($org::allbinary::logic::communication::log::config::LoggingInitInfo::hasRead)) {
            'org::allbinary::logic::communication::log::config::LoggingInitInfo'->read();
            $org::allbinary::logic::communication::log::config::LoggingInitInfo::hasRead = 1;
            if (!defined($org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Read Failed");
            }
        }
}


sub isValid {
    my ($self) = @_;
        try {
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return 0;
            } else { die $jexception; }}
}


sub set {
    my ($class, $logConfigInfoVector) = @_;
        $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList = $logConfigInfoVector;
}


# throws Exception
sub get {
    my ($class) = @_;
        'org::allbinary::logic::communication::log::config::LoggingInitInfo'->updateIfNeeded();
        return $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList;
}


# throws Exception
sub getTypeNameList {
    my ($class) = @_;
        'org::allbinary::logic::communication::log::config::LoggingInitInfo'->updateIfNeeded();
        my $allLogTypeVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList->size();
        for (my $index = 0; $index < $size; $index++) {
            my $logConfigInfo = $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList->{objectArray}->[$index];
            my $logTypeVector = $logConfigInfo->getTypeVector();
            if ($logConfigInfo->isEnabled()) {
                $allLogTypeVector->addAllList($logTypeVector);
            }
        }
        return $allLogTypeVector;
}


# throws Exception
sub getTypeList {
    my ($class) = @_;
        'org::allbinary::logic::communication::log::config::LoggingInitInfo'->updateIfNeeded();
        my $allLogTypeVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList->size();
        for (my $index = 0; $index < $size; $index++) {
            my $logConfigInfo = $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList->{objectArray}->[$index];
            my $logTypeVector = $logConfigInfo->getTypeVector();
            if ($logConfigInfo->isEnabled()) {
                $allLogTypeVector->addAllList($logTypeVector);
            }
        }
        return $allLogTypeVector;
}


# throws Exception
sub getNumberOfLogConfigs {
    my ($self) = @_;
        return $org::allbinary::logic::communication::log::config::LoggingInitInfo::logConfigInfoList->size();
}


sub toString {
    my ($self) = @_;
        try {
            my $document = 'org::allbinary::logic::communication::log::config::LoggingInitInfo'->getDoc();
            return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($document);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return "Error";
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::io::AbFileLocalInputStream ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::LogConfigsData ();
# lazy: use org::allbinary::logic::communication::log::config::LogConfigData ();
# lazy: use org::allbinary::logic::communication::log::config::LogConfig ();

1;

