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

package org::allbinary::logic::visual::transform::info::TransformInfoHttpStore;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::TransformInfoHttp','org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of TransformInfoHttpStore takes " . scalar(@arguments) . " arguments";
}

sub _new3 {
    my ($class, @arguments) = @_;
    return _new3_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && (!defined($arguments[2]) || (ref($arguments[2]) && ref($arguments[2]) ne 'ARRAY'));
    return _new3_2($class, @arguments);
}


sub _new2 {
    my ($class, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new($propertiesHashMap, $pageContext, 1);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Properties HashMap: " . (java::lang::Object::jstring($propertiesHashMap) // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


sub _new3_1 {
    my ($class, $databaseHashMap, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new($databaseHashMap, $propertiesHashMap, $pageContext);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Database HashMap: ");
            $stringBuffer->append(java::lang::Object::jstring($databaseHashMap));
            $stringBuffer->append("\nProperties HashMap: ");
            $stringBuffer->append(java::lang::Object::jstring($propertiesHashMap));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "Constructor(HashMap, HashMap , PageContext)");
        }
        $self->setStoreName($databaseHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}));
    return $self;
}


sub _new3_2 {
    my ($class, $storeFrontInterface, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new($propertiesHashMap, $pageContext);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Properties HashMap: " . (java::lang::Object::jstring($propertiesHashMap) // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->setStoreName($storeFrontInterface->getName());
    return $self;
}


# throws Exception
sub getPath {
    my ($self) = @_;
    return $self->SUPER::getPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPath');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH});
        $stringBuffer->append($self->getStoreName());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        return java::lang::Object::jstring($stringBuffer);
}


# throws Exception
sub getTemplateFilePath {
    my ($self) = @_;
    return $self->SUPER::getTemplateFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplateFilePath');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($self->getPath(), $self->getTemplateFile());
}


# throws Exception
sub getObjectConfigFilePath {
    my ($self) = @_;
    return $self->SUPER::getObjectConfigFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObjectConfigFilePath');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($self->getPath(), $self->getObjectConfigFile());
}


# throws Exception
sub getDataFilePath {
    my ($self) = @_;
    return $self->SUPER::getDataFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataFilePath');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($self->getPath(), $self->getDataFile());
}


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
        $self->SUPER::setStoreName($value);
}


sub getStoreName {
    my ($self) = @_;
    return $self->SUPER::getStoreName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStoreName');
        return $self->SUPER::getStoreName();
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::transform::info::TransformInfoHttp ();
use org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface ();

1;

