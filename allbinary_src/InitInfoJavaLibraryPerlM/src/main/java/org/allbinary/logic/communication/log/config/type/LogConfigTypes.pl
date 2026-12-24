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

package org::allbinary::logic::communication::log::config::type::LogConfigTypes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $JSP_ERROR_NO_FUNCTION = "in JSP Not In Function";
tie our $LOGGING, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };


{ # Java static initializer
        'org::allbinary::logic::communication::log::config::type::LogConfigTypes'->init();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub init {
    my ($class) = @_;
        try {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Initialize LogconfigTypes", "LogConfigTypes", "init()");
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance();
            my $loggingInitInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::LoggingInitInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::LoggingInitInfo'))->new();
            my $logConfigTypeVector = $loggingInitInfo->getTypeList();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Number Of Log Configs: " . $loggingInitInfo->getNumberOfLogConfigs(), "LogConfigTypes", "init()");
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Number Of Log Config Type Names: " . $logConfigTypeVector->size(), "LogConfigTypes", "init()");
            $org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING->addAllList($logConfigTypeVector);
            $org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING->add(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{NETBEANS_MODULE});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putSE("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", $e);
            } else { die $jexception; }}
}


# throws Exception
sub getInstance {
    my ($class, $node) = @_;
        my $nameValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeData'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeData'))->getInstance()->{NAME}, $node->getChildNodes());
        my $name = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($nameValueNode);
        my $descriptionValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeData'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeData'))->getInstance()->{DESCRIPTION}, $node->getChildNodes());
        if (defined($descriptionValueNode)) {
            my $description = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($descriptionValueNode);
        }
        my $availableLogConfigTypes = ($org::allbinary::logic::communication::log::config::type::LogConfigType::availableLogConfigTypes // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigType', 'availableLogConfigTypes'));
        my $size = $availableLogConfigTypes->size();
        my $logConfigType = undef;
        for (my $index = 0; $index < $size; $index++) {
            $logConfigType = $availableLogConfigTypes->get($index);
            if (($logConfigType->getName() cmp $name) == 0) {
                return $logConfigType;
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "No Such LogConfigType: " . ($name // 'null'));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::LoggingInitInfo ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeData ();
use org::allbinary::logic::communication::log::config::type::LogConfigType ();

1;

