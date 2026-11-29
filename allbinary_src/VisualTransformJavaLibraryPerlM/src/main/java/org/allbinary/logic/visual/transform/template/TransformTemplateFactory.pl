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

package org::allbinary::logic::visual::transform::template::TransformTemplateFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::transform::template::TransformTemplateFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::visual::transform::template::TransformTemplateFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance_j4 {
    my ($self, $abeClientInformation, $templateName, $propertiesHashMap, $pageContext) = @_;
        try {
            my $transformInfoEntity = 'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'->getInstance();
            my $transformInfoInterface = $transformInfoEntity->get($templateName, $propertiesHashMap, $pageContext);
            return 'org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory'->getInstance()->getInstance($abeClientInformation, $transformInfoInterface);
        } catch ($e) {
            my $error = "Failed To Get Instance";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{TAGHELPERFACTORYERROR})) {
                $self->{logUtil}->put($error . $templateName . "->TemplateFactory", $self, "getInstance(viewName, HashMap, PageContext)", $e);
            }
            die $e;
        }
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
use org::allbinary::data::tables::transform::info::TransformInfoEntity ();
use org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

