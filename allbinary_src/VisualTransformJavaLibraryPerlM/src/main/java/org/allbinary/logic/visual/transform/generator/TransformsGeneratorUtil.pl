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

package org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub generateComponentsFromObjectConfig_j3 {
    my ($self, $abeClientInformation, $transformInfoInterface, $group) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Started Group: " . ($group // 'null'), $self, "generateComponentsFromObjectConfig(2)");
        }
        my $transformInfoObjectConfigInterface = $transformInfoInterface->getObjectConfigInterface();
        my $result = $self->generateComponentsFromObjectConfig($abeClientInformation, $transformInfoObjectConfigInterface, $transformInfoInterface, $group);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("End Group: " . ($group // 'null'), $self, "generateComponentsFromObjectConfig(2)");
        }
        return $result;
}


# throws Exception
sub generateComponentsFromObjectConfig_j4 {
    my ($self, $abeClientInformation, $transformInfoObjectConfigInterface, $transformInfoInterface, $group) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Started Group: " . ($group // 'null'), $self, "generateComponentsFromObjectConfig()");
        }
        my $transformInfoObjectConfigComponentVector = $transformInfoObjectConfigInterface->getTransformsGroup($group);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Processing ");
            $stringBuffer->appendint($transformInfoObjectConfigComponentVector->size());
            $stringBuffer->append(" Components Group: ");
            $stringBuffer->append($group);
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "generateComponentsFromObjectConfig()");
        }
        if ($transformInfoObjectConfigComponentVector->size() < 1) {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Pages Generated For Template.");
        }
        my $size = $transformInfoObjectConfigComponentVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $transformInfoObjectConfigComponent = $transformInfoObjectConfigComponentVector->get($index);
            ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil'))->getInstance()->generate_jsig_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface($abeClientInformation, $transformInfoObjectConfigComponent, $transformInfoInterface);
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Done Group: " . ($group // 'null'), $self, "generateComponentsFromObjectConfig()");
        }
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("<!-- Generated all template views successfully for View: ");
        $stringBuffer->append($transformInfoInterface->getName());
        $stringBuffer->append("-->");
        return java::lang::Object::jstring($stringBuffer);
}

sub generateComponentsFromObjectConfig {
    my ($invocant, @arguments) = @_;
    return generateComponentsFromObjectConfig_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return generateComponentsFromObjectConfig_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method generateComponentsFromObjectConfig takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoDomNode ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil ();

1;

