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

package org::allbinary::logic::visual::transform::info::TransformInfoHttpContext;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::TransformInfoHttp';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
}

sub new {
    my ($class, @arguments) = @_;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of TransformInfoHttpContext takes " . scalar(@arguments) . " arguments";
}


sub _new3 {
    my ($class, $databaseHashMap, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new($databaseHashMap, $propertiesHashMap, $pageContext);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEW})) {
            my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
            $stringBuffer->append("Database HashMap: ");
            $stringBuffer->append(java::lang::Object::jstring($databaseHashMap));
            $stringBuffer->append("\nProperties HashMap: ");
            $stringBuffer->append(java::lang::Object::jstring($propertiesHashMap));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->setStoreName('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING});
    return $self;
}


sub _new2 {
    my ($class, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new($propertiesHashMap, $pageContext);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Properties HashMap: " . java::lang::Object::jstring($propertiesHashMap), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->setStoreName('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING});
    return $self;
}


# throws Exception
sub getPath {
    my ($self) = @_;
    return $self->SUPER::getPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPath');
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append('org::allbinary::globals::URLGLOBALS'->getMainPath());
        $stringBuffer->append('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'->getInstance()->{XSLPATH});
        $stringBuffer->append('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'->getInstance()->{INSTALLPATH});
        $stringBuffer->append($self->getStoreName());
        $stringBuffer->append('org::allbinary::logic::io::path::AbPathData'->getInstance()->{SEPARATOR});
        return java::lang::Object::jstring($stringBuffer);
}


# throws Exception
sub getTemplateFilePath {
    my ($self) = @_;
    return $self->SUPER::getTemplateFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTemplateFilePath');
        return 'org::allbinary::logic::io::path::AbPath'->new($self->getPath(), $self->getTemplateFile());
}


# throws Exception
sub getObjectConfigFilePath {
    my ($self) = @_;
    return $self->SUPER::getObjectConfigFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObjectConfigFilePath');
        return 'org::allbinary::logic::io::path::AbPath'->new($self->getPath(), $self->getObjectConfigFile());
}


# throws Exception
sub getDataFilePath {
    my ($self) = @_;
    return $self->SUPER::getDataFilePath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataFilePath');
        return 'org::allbinary::logic::io::path::AbPath'->new($self->getPath(), $self->getDataFile());
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
use org::allbinary::globals::URLGLOBALS ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::io::path::AbPath ();
use org::allbinary::logic::io::path::AbPathData ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::transform::info::TransformInfoHttp ();

1;

