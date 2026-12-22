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

package org::allbinary::logic::visual::transform::info::TransformInfoHttp;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::TransformInfo','org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abContext} = undef unless exists $self->{abContext};
}

sub new {
    my ($class, @arguments) = @_;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of TransformInfoHttp takes " . scalar(@arguments) . " arguments";
}

sub _new3 {
    my ($class, @arguments) = @_;
    return _new3_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && !ref($arguments[2]);
    return _new3_2($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && (!defined($arguments[2]) || (ref($arguments[2]) && ref($arguments[2]) ne 'ARRAY'));
    return _new3_3($class, @arguments);
}


sub _new3_1 {
    my ($class, $propertiesHashMap, $pageContext, $crud) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{abContext} = ($java::lang::Object::jloaded{'org::allbinary::business::context::AbContext'} // java::lang::Object::jload('org::allbinary::business::context::AbContext'))->new($propertiesHashMap, $pageContext);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Properties HashMap: " . (java::lang::Object::jstring($propertiesHashMap) // 'null'), $self, "Constructor(HashMap, PageContext, boolean)");
        }
        $self->override($propertiesHashMap);
    return $self;
}


sub _new3_2 {
    my ($class, $request, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{abContext} = ($java::lang::Object::jloaded{'org::allbinary::business::context::AbContext'} // java::lang::Object::jload('org::allbinary::business::context::AbContext'))->new($propertiesHashMap, $pageContext);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Properties HashMap: " . (java::lang::Object::jstring($propertiesHashMap) // 'null'), $self, "Constructor(HttpServletRequest, HashMap, PageContext)");
        }
        $self->set(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->new($request)->toHashMap());
        $self->override($propertiesHashMap);
    return $self;
}


sub _new3_3 {
    my ($class, $databaseHashMap, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{abContext} = ($java::lang::Object::jloaded{'org::allbinary::business::context::AbContext'} // java::lang::Object::jload('org::allbinary::business::context::AbContext'))->new($propertiesHashMap, $pageContext);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Properties HashMap: " . (java::lang::Object::jstring($propertiesHashMap) // 'null'), $self, "Constructor(HashMap, HashMap, PageContext)");
        }
        $self->set($databaseHashMap);
    return $self;
}


sub _new2 {
    my ($class, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{abContext} = ($java::lang::Object::jloaded{'org::allbinary::business::context::AbContext'} // java::lang::Object::jload('org::allbinary::business::context::AbContext'))->new($propertiesHashMap, $pageContext);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Properties HashMap: " . (java::lang::Object::jstring($propertiesHashMap) // 'null'), $self, "Constructor(HashMap, PageContext)");
        }
        $self->set($propertiesHashMap);
    return $self;
}


sub _new1 {
    my ($class, $parentViewOfThisTransformInfoInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{abContext} = ($java::lang::Object::jloaded{'org::allbinary::business::context::AbContext'} // java::lang::Object::jload('org::allbinary::business::context::AbContext'))->new($parentViewOfThisTransformInfoInterface->getPropertiesHashMap(), $parentViewOfThisTransformInfoInterface->getPageContext());
    return $self;
}


# throws Exception
sub set {
    my ($self, $hashMap) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Properties HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "set()");
        }
        my $transformInfoData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance();
        $self->setName($hashMap->get($transformInfoData->{NAME}));
        $self->setStoreName($hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}));
        $self->setObjectFile($hashMap->get($transformInfoData->{OBJECTFILENAME}));
        $self->setObject($hashMap->get($transformInfoData->{OBJECT}));
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        my $objectConfigString = $hashMap->get($transformInfoData->{OBJECTCONFIG});
        if ($stringValidationUtil->isValidRequired($objectConfigString, 10, ($org::allbinary::logic::communication::sql::AbSqlData::MAXBLOB // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXBLOB')))) {
            $self->setObjectConfig($objectConfigString);
        } else {
            $self->setObjectConfig(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig'))->new($self)));
        }
        if (!($stringValidationUtil->isEmpty($hashMap->get($transformInfoData->{OBJECTCONFIGFILENAME})))) {
            $self->setObjectConfigFile($hashMap->get($transformInfoData->{OBJECTCONFIGFILENAME}));
        }
        $self->setTemplateFile($hashMap->get($transformInfoData->{TEMPLATEFILENAME}));
        $self->setTemplate($hashMap->get($transformInfoData->{TEMPLATE}));
        $self->setDataFile($hashMap->get($transformInfoData->{DATAFILENAME}));
        $self->setData($hashMap->get($transformInfoData->{DATA}));
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
            $self->{logUtil}->putF($self->log(), $self, "set()");
        }
}


sub getWeblisketSession {
    my ($self) = @_;
    return $self->SUPER::getWeblisketSession(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWeblisketSession');
        return $self->{abContext}->getWeblisketSession();
}


sub getPageContext {
    my ($self) = @_;
    return $self->SUPER::getPageContext(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPageContext');
        return $self->{abContext}->getPageContext();
}


sub getPropertiesHashMap {
    my ($self) = @_;
    return $self->SUPER::getPropertiesHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPropertiesHashMap');
        return $self->{abContext}->getPropertiesHashMap();
}


# throws Exception
sub getTemplateFilePath {
    my ($self) = @_;
    return $self->SUPER::getTemplateFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplateFilePath');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH} // 'null'), $self->getTemplateFile());
}


# throws Exception
sub getObjectConfigFilePath {
    my ($self) = @_;
    return $self->SUPER::getObjectConfigFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObjectConfigFilePath');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH} // 'null'), $self->getObjectConfigFile());
}


# throws Exception
sub getDataFilePath {
    my ($self) = @_;
    return $self->SUPER::getDataFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataFilePath');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH} // 'null'), $self->getDataFile());
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::AbContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::http::request::RequestParams ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlData ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::transform::info::TransformInfo ();
use org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();

1;

