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

package org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::TransformInfoHttp';



sub new {
    my ($class, $searchRequest) = @_;
    my $self = $class->SUPER::new($searchRequest->getPropertiesHashMap(), $searchRequest->getPageContext());
        # super(...) made $self above
        if (defined($searchRequest->getStoreFront()->getName())) {
            $self->setStoreName($searchRequest->getStoreFront()->getName());
        } else {
            $self->setStoreName(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        }
        my $dataFileName = $searchRequest->getXslFile();
        $self->setTemplateFile($dataFileName);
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

use java::lang::Object ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::control::search::SearchRequest ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::visual::transform::info::TransformInfoHttp ();

1;

