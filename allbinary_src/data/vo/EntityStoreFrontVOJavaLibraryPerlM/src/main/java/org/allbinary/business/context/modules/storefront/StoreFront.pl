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

package org::allbinary::business::context::modules::storefront::StoreFront;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::context::modules::storefront::StoreFrontInterface';

tie our $RESOURCES, 'java::lang::LazyStatic', sub { " Resources" . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null') };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{directory} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{abPathUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathUtil'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathUtil'))->getInstance();
    $self->{name} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{basketName} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{homeHostName} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{homeHostNamePath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{hostName} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{hostNamePath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{testHomeHostName} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{testHomeHostNamePath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{testHostName} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{testHostNamePath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{imagePath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{staticPath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{categoryPath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{inventoryControl} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{contextConfigurationInterface} = undef unless exists $self->{contextConfigurationInterface};
    $self->{subStores} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{tagLocation} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{packageLocation} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{ftp} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{ftpPath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{ftpUserName} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{ftpPassword} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{testFtp} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{testFtpPath} = $self->{abPathUtil}->{NO_ABPATH};
    $self->{testFtpUserName} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{testFtpPassword} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{timeCreated} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{lastModified} = $self->{stringUtil}->{EMPTY_STRING};
    $self->{MINCHAR} = 0;
    $self->{MINSTORENAMELENGTH} = 1;
    $self->{MAXCHAR} = 255;
    $self->{EMPTY_STRING} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{ONE_EMPTY_STRING_ARRAY} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{ONE_EMPTY_STRING_ARRAY};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of StoreFront takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return _new1_2($class, @arguments);
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{contextConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfiguration'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfiguration'))->new();
    return $self;
}


sub _new1_1 {
    my ($class, $request) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->getFormData(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->new($request)->toHashMap());
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            $self->{logUtil}->putF("TWB- needs update for adding and updating context configuration - currently defaults to admin context config", $self, "StoreFront");
        }
        $self->setContextConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory'))->getInstance()->getInstance("Admin"));
    return $self;
}


sub _new1_2 {
    my ($class, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->getFormData($hashMap);
        my $domDocumentString = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{CONFIGURATION});
        if (!defined($domDocumentString)) {
            my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($domDocumentString);
            $self->setContextConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory'))->getInstance()->getInstance($document));
        }
    return $self;
}


sub isColumn {
    my ($self, $columnName) = @_;
        if (($columnName cmp ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}) == 0 || ($columnName cmp ($org::allbinary::business::user::UserData::MAINEMAIL // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAINEMAIL'))) == 0) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub createPath_j2 {
    my ($self, $key, $hashMap) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($self->create($self->{EMPTY_STRING}, $key, $hashMap), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


# throws Exception
sub createPath_j3 {
    my ($self, $append, $key, $hashMap) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($self->create($append, $key, $hashMap), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}

sub createPath {
    my ($invocant, @arguments) = @_;
    return createPath_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return createPath_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method createPath takes " . scalar(@arguments) . " arguments";
}


sub get {
    my ($self, $key, $hashMap) = @_;
        return $self->create($self->{EMPTY_STRING}, $key, $hashMap);
}


sub create {
    my ($self, $append, $key, $hashMap) = @_;
        my $path = $hashMap->get($key);
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($path)) {
            return $self->{EMPTY_STRING};
        } else {
            if ($self->isColumn($path)) {
                return ($hashMap->get($path) // 'null') . ($append // 'null');
            } else {
                return $path;
            }
        }
}


# throws Exception
sub getFormData {
    my ($self, $storeHashMap) = @_;
        my $storeFrontData = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance();
        $self->{name} = $storeHashMap->get($storeFrontData->{NAME});
        $self->{basketName} = $storeHashMap->get($storeFrontData->{NAME});
        $self->{homeHostName} = $storeHashMap->get($storeFrontData->{HOMEHOSTNAME});
        $self->{homeHostNamePath} = $self->createPath($storeFrontData->{HOMEHOSTNAMEPATH}, $storeHashMap);
        $self->{hostName} = $storeHashMap->get($storeFrontData->{HOSTNAME});
        $self->{hostNamePath} = $self->createPath($storeFrontData->{HOSTNAMEPATH}, $storeHashMap);
        $self->{testHomeHostName} = $storeHashMap->get($storeFrontData->{TESTHOMEHOSTNAME});
        $self->{testHomeHostNamePath} = $self->createPath($storeFrontData->{TESTHOMEHOSTNAMEPATH}, $storeHashMap);
        $self->{testHostName} = $storeHashMap->get($storeFrontData->{TESTHOSTNAME});
        $self->{testHostNamePath} = $self->createPath($storeFrontData->{TESTHOSTNAMEPATH}, $storeHashMap);
        $self->{imagePath} = $self->createPath($org::allbinary::business::context::modules::storefront::StoreFront::RESOURCES, $storeFrontData->{IMAGEPATH}, $storeHashMap);
        $self->{staticPath} = $self->createPath(" Products" . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null'), $storeFrontData->{STATICPATH}, $storeHashMap);
        $self->{categoryPath} = $self->createPath($org::allbinary::business::context::modules::storefront::StoreFront::RESOURCES, $storeFrontData->{CATEGORYPATH}, $storeHashMap);
        $self->{inventoryControl} = $storeHashMap->get($storeFrontData->{INVENTORYCONTROL});
        $self->{subStores} = $storeHashMap->get($storeFrontData->{SUBSTORES});
        $self->{tagLocation} = $storeHashMap->get($storeFrontData->{TAGLOCATION});
        $self->{packageLocation} = $storeHashMap->get($storeFrontData->{PACKAGELOCATION});
        $self->{ftp} = $storeHashMap->get($storeFrontData->{FTP});
        $self->{ftpPath} = $self->createPath($storeFrontData->{FTPPATH}, $storeHashMap);
        $self->{ftpUserName} = $storeHashMap->get($storeFrontData->{FTPUSERNAME});
        $self->{ftpPassword} = $storeHashMap->get($storeFrontData->{FTPPASSWORD});
        $self->{testFtp} = $storeHashMap->get($storeFrontData->{TESTFTP});
        $self->{testFtpPath} = $self->createPath($storeFrontData->{TESTFTPPATH}, $storeHashMap);
        $self->{testFtpUserName} = $storeHashMap->get($storeFrontData->{TESTFTPUSERNAME});
        $self->{testFtpPassword} = $storeHashMap->get($storeFrontData->{TESTFTPPASSWORD});
        $self->{timeCreated} = $storeHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED});
        $self->{lastModified} = $storeHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED});
}


sub isNameValid {
    my ($self) = @_;
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($self->{name}, $self->{MINSTORENAMELENGTH}, $self->{MAXCHAR}))) {
            return 0;
        } else {
            my $isEscapedCharactersContained = 0;
            my $storeNameEscaped = ($java::lang::Object::jloaded{'org::apache::commons::lang3::StringEscapeUtils'} // java::lang::Object::jload('org::apache::commons::lang3::StringEscapeUtils'))->escapeHtml3($self->{name});
            if (($self->{name} cmp $storeNameEscaped) != 0) {
                $isEscapedCharactersContained = 1;
            }
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            my $isSpacesContained = 0;
            if ($stringValidationUtil->containsSpaces($self->{name})) {
                $isSpacesContained = 1;
            }
            if ($isSpacesContained || $isEscapedCharactersContained) {
                my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::string::SpecialCharacterUtil'} // java::lang::Object::jload('org::allbinary::logic::string::SpecialCharacterUtil'))->getHashMap();
                $hashMap->put([($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE}], $self->{ONE_EMPTY_STRING_ARRAY});
                $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($hashMap)->all($self->{name});
            }
        }
        return 1;
}


sub isValid {
    my ($self) = @_;
        my $valid = 1;
        $valid = $self->isNameValid();
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if (!($stringValidationUtil->isValidRequired($self->{basketName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{homeHostName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{homeHostNamePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{hostName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidRequired(java::lang::Object::jstring($self->{hostNamePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{testHomeHostName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{testHomeHostNamePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{testHostName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{testHostNamePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidRequired(java::lang::Object::jstring($self->{imagePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidRequired(java::lang::Object::jstring($self->{staticPath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidRequired(java::lang::Object::jstring($self->{categoryPath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{inventoryControl}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{subStores}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{tagLocation}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{packageLocation}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{ftp}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{ftpPath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{ftpUserName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{ftpPassword}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{testFtp}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{testFtpPath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{testFtpUserName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{testFtpPassword}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            $valid = 0;
        }
        if (($valid // java::lang::Object::jnpe()) == 1) {
            return 1;
        } else {
            return 0;
        }
}


sub nameValidationInfo {
    my ($self) = @_;
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if (!($stringValidationUtil->isValidRequired($self->{name}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Name is invalid. Must be < ");
            $stringBuffer->appendint($self->{MAXCHAR});
            $stringBuffer->append(" and > 0 characters.<br>");
            return java::lang::Object::jstring($stringBuffer);
        }
        return $self->{EMPTY_STRING};
}


sub validationInfo {
    my ($self) = @_;
        try {
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->nameValidationInfo());
            if (!($stringValidationUtil->isValidRequired($self->{basketName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Basket name is invalid. Must be < ");
                $stringBuffer->appendint($self->{MAXCHAR});
                $stringBuffer->append(" and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidRequired($self->{homeHostName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Home host name is invalid. Must be < ");
                $stringBuffer->appendint($self->{MAXCHAR});
                $stringBuffer->append(" and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{homeHostNamePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Home host name path is invalid. Must be < ");
                $stringBuffer->appendint($self->{MAXCHAR});
                $stringBuffer->append(" and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidRequired($self->{hostName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Host name is invalid. Must be < ");
                $stringBuffer->appendint($self->{MAXCHAR});
                $stringBuffer->append(" and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidRequired(java::lang::Object::jstring($self->{hostNamePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Host name path is invalid. Must be < ");
                $stringBuffer->appendint($self->{MAXCHAR});
                $stringBuffer->append(" and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{testHomeHostName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Test home host name is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{testHomeHostNamePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Test home host name path is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{testHostName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Test host name is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{testHostNamePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Test host name path is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidRequired(java::lang::Object::jstring($self->{imagePath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Image path is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidRequired(java::lang::Object::jstring($self->{staticPath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Static path is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidRequired(java::lang::Object::jstring($self->{categoryPath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Category path is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidRequired($self->{inventoryControl}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Inventory control is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{subStores}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Sub stores is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{tagLocation}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Tag location is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidRequired($self->{packageLocation}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Package location is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{ftp}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Ftp is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{ftpPath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Ftp path is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{ftpUserName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Ftp username is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{ftpPassword}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Ftp password is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{testFtp}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Test ftp is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired(java::lang::Object::jstring($self->{testFtpPath}), $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Test ftp Path is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{testFtpUserName}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Test ftp username is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            if (!($stringValidationUtil->isValidNotRequired($self->{testFtpPassword}, $self->{MINCHAR}, $self->{MAXCHAR}))) {
                $stringBuffer->append("Test ftp password is invalid. Must be < " . $self->{MAXCHAR} . " and > 0 characters.<br>");
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Validating Form";
            } else { die $jexception; }}
}


sub getTestHtmlPath {
    my ($self) = @_;
        return (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getTestHtmlPath() // 'null') . ($self->getCurrentHostNamePath() // 'null');
}


sub getCurrentHostName {
    my ($self) = @_;
        my $location = $self->{EMPTY_STRING};
        if (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->isTestingMode()) {
            $location = $self->getTestHostName();
        } else {
            $location = $self->getHostName();
        }
        return $location;
}


sub getCurrentHostNamePath {
    my ($self) = @_;
        my $location = $self->{EMPTY_STRING};
        if (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->isTestingMode()) {
            $location = $self->getTestHostNamePath();
        } else {
            $location = $self->getHostNamePath();
        }
        return $location;
}


sub getCurrentHomeHostName {
    my ($self) = @_;
        my $location = $self->{EMPTY_STRING};
        if (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->isTestingMode()) {
            $location = $self->getTestHomeHostName();
        } else {
            $location = $self->getHomeHostName();
        }
        return $location;
}


sub getCurrentHomeHostNamePath {
    my ($self) = @_;
        my $location = $self->{EMPTY_STRING};
        if (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->isTestingMode()) {
            $location = $self->getTestHomeHostNamePath();
        } else {
            $location = $self->getHomeHostNamePath();
        }
        return $location;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getBasketName {
    my ($self) = @_;
        return $self->{basketName};
}


sub getHomeHostName {
    my ($self) = @_;
        return $self->{homeHostName};
}


sub getHomeHostNamePath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{homeHostNamePath});
}


sub getHostName {
    my ($self) = @_;
        return $self->{hostName};
}


sub getHostNamePath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{hostNamePath});
}


sub getTestHomeHostName {
    my ($self) = @_;
        return $self->{testHomeHostName};
}


sub getTestHomeHostNamePath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{testHomeHostNamePath});
}


sub getTestHostName {
    my ($self) = @_;
        return $self->{testHostName};
}


sub getTestHostNamePath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{testHostNamePath});
}


sub getStaticPath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{staticPath});
}


sub getCategoryPath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{categoryPath});
}


sub getInventoryControl {
    my ($self) = @_;
        return $self->{inventoryControl};
}


# throws Exception
sub getSubStores {
    my ($self) = @_;
        try {
            my $tokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SEMICOLON});
            my $subStoreVector = $tokenizer->getTokensFromString(do { my $jc = $self->{subStores}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
            return $subStoreVector;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


sub getTagLocation {
    my ($self) = @_;
        return $self->{tagLocation};
}


sub getPackageLocation_j0 {
    my ($self) = @_;
        return $self->{packageLocation};
}


sub getFtp {
    my ($self) = @_;
        return $self->{ftp};
}


sub getFtpUserName {
    my ($self) = @_;
        return $self->{ftpUserName};
}


sub getFtpPassword {
    my ($self) = @_;
        return $self->{ftpPassword};
}


sub getTestFtp {
    my ($self) = @_;
        return $self->{testFtp};
}


sub getTestFtpUserName {
    my ($self) = @_;
        return $self->{testFtpUserName};
}


sub getTestFtpPassword {
    my ($self) = @_;
        return $self->{testFtpPassword};
}


sub getFtpPath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{ftpPath});
}


sub getTestFtpPath {
    my ($self) = @_;
        return java::lang::Object::jstring($self->{testFtpPath});
}


sub getTimeCreated {
    my ($self) = @_;
        return $self->{timeCreated};
}


sub getLastModified {
    my ($self) = @_;
        return $self->{lastModified};
}


sub setName {
    my ($self, $value) = @_;
        $self->{name} = $value;
}


sub setBasketName {
    my ($self, $value) = @_;
        $self->{basketName} = $value;
}


sub setHomeHostName {
    my ($self, $value) = @_;
        $self->{homeHostName} = $value;
}


# throws Exception
sub setHomeHostNamePath {
    my ($self, $value) = @_;
        $self->{homeHostNamePath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


sub setHostName {
    my ($self, $value) = @_;
        $self->{hostName} = $value;
}


# throws Exception
sub setHostNamePath {
    my ($self, $value) = @_;
        $self->{hostNamePath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


sub setTestHomeHostName {
    my ($self, $value) = @_;
        $self->{testHomeHostName} = $value;
}


# throws Exception
sub setTestHomeHostNamePath {
    my ($self, $value) = @_;
        $self->{testHomeHostNamePath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


sub setTestHostName {
    my ($self, $value) = @_;
        $self->{testHostName} = $value;
}


# throws Exception
sub setTestHostNamePath {
    my ($self, $value) = @_;
        $self->{testHostNamePath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


# throws Exception
sub setImagePath {
    my ($self, $value) = @_;
        $self->{imagePath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


# throws Exception
sub setStaticPath {
    my ($self, $value) = @_;
        $self->{staticPath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


# throws Exception
sub setCategoryPath {
    my ($self, $value) = @_;
        $self->{categoryPath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


sub setSubStores {
    my ($self, $value) = @_;
        $self->{subStores} = $value;
}


sub setTagLocation {
    my ($self, $value) = @_;
        $self->{tagLocation} = $value;
}


sub setPackageLocation {
    my ($self, $value) = @_;
        $self->{packageLocation} = $value;
}


sub setInventoryControl {
    my ($self, $value) = @_;
        $self->{inventoryControl} = $value;
}


sub getPackageLocation_j1 {
    my ($self, $value) = @_;
        $self->{packageLocation} = $value;
}

sub getPackageLocation {
    my ($invocant, @arguments) = @_;
    return getPackageLocation_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getPackageLocation_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getPackageLocation takes " . scalar(@arguments) . " arguments";
}


sub setFtp {
    my ($self, $value) = @_;
        $self->{ftp} = $value;
}


sub setFtpUserName {
    my ($self, $value) = @_;
        $self->{ftpUserName} = $value;
}


sub setFtpPassword {
    my ($self, $value) = @_;
        $self->{ftpPassword} = $value;
}


sub setTestFtp {
    my ($self, $value) = @_;
        $self->{testFtp} = $value;
}


sub setTestFtpUserName {
    my ($self, $value) = @_;
        $self->{testFtpUserName} = $value;
}


sub setTestFtpPassword {
    my ($self, $value) = @_;
        $self->{testFtpPassword} = $value;
}


sub setTimeCreated {
    my ($self, $value) = @_;
        $self->{timeCreated} = $value;
}


sub setLastModified {
    my ($self, $value) = @_;
        $self->{lastModified} = $value;
}


# throws Exception
sub setFtpPath {
    my ($self, $value) = @_;
        $self->{ftpPath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


# throws Exception
sub setTestFtpPath {
    my ($self, $value) = @_;
        $self->{testFtpPath} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($value, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


# throws Exception
sub createDirectories {
    my ($self) = @_;
        my $storeAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($self->getCurrentHomeHostNamePath() // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        if (!($self->{directory}->create($storeAbPath))) {
            return 0;
        }
        if (!($self->{directory}->create(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(($storeAbPath // 'null') . ($self->getCategoryPath() // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING})))) {
            return 0;
        }
        if (!($self->{directory}->create(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(($storeAbPath // 'null') . ($self->getStaticPath() // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING})))) {
            return 0;
        }
        return 1;
}


# throws Exception
sub install {
    my ($self, $current, $total) = @_;
        try {
            if (!($self->createDirectories())) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Unable to create store directories");
            }
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH});
            my $viewPath = java::lang::Object::jstring($stringBuffer);
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append($viewPath);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{INSTALLPATH});
            my $fromDirectoryAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append($viewPath);
            $stringBuffer->append("special");
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
            my $fromSpecialDirectoryAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append($viewPath);
            $stringBuffer->append($self->getName());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
            my $toDirectoryAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            if ($current == 0) {
                if (!($self->{directory}->create($toDirectoryAbPath))) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Unable to create store view directory: " . (java::lang::Object::jstring($toDirectoryAbPath) // 'null'));
                }
            }
            my $viewTotal = int(((((($total * 85) & 4294967295) ^ 2147483648) - 2147483648)) / 100);
            my $installTotal = int(((((($total * 93) & 4294967295) ^ 2147483648) - 2147483648)) / 100);
            if ($current < $viewTotal) {
                my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($fromSpecialDirectoryAbPath);
                if ($file->isDirectory()) {
                    my $halfViewTotal = int($viewTotal / 2);
                    if ($current < $halfViewTotal) {
                        $self->installViews($fromSpecialDirectoryAbPath, $toDirectoryAbPath, $current, $halfViewTotal);
                    } elsif ($current < $viewTotal) {
                        $self->installViews($fromDirectoryAbPath, $toDirectoryAbPath, (((($current - $halfViewTotal) & 4294967295) ^ 2147483648) - 2147483648), (((($viewTotal - $halfViewTotal) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                } else {
                    $self->installViews($fromDirectoryAbPath, $toDirectoryAbPath, $current, $viewTotal);
                }
            } elsif ($current < $installTotal) {
                $self->installResources($fromDirectoryAbPath, (((($current - $viewTotal) & 4294967295) ^ 2147483648) - 2147483648), (((($installTotal - $viewTotal) & 4294967295) ^ 2147483648) - 2147483648));
            } else {
                $self->installMedia($fromDirectoryAbPath, (((($current - $installTotal) & 4294967295) ^ 2147483648) - 2147483648), (((($total - $installTotal) & 4294967295) ^ 2147483648) - 2147483648));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "install()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub installViews {
    my ($self, $fromDirectoryAbPath, $toDirectoryAbPath, $current, $total) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance()->copyDirectoryPortion($fromDirectoryAbPath, $toDirectoryAbPath, 1, 0, $current, $total);
}


# throws Exception
sub installResources {
    my ($self, $fromDirectoryAbPath, $current, $total) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(java::lang::Object::jstring($fromDirectoryAbPath));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        $stringBuffer->append("Resources");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        my $installCategoryAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath());
        $stringBuffer->append($self->getCurrentHomeHostNamePath());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        $stringBuffer->append($self->getCategoryPath());
        my $categoryAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance()->copyDirectoryPortion($installCategoryAbPath, $categoryAbPath, 1, 0, $current, $total);
}


# throws Exception
sub installMedia {
    my ($self, $fromDirectoryAbPath, $current, $total) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(java::lang::Object::jstring($fromDirectoryAbPath));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{TEMPLATEPATH});
        $stringBuffer->append("images");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        my $viewStoreImagesDirectoryAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        my $storeAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($self->getCurrentHomeHostNamePath() // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance()->copyDirectoryPortion($viewStoreImagesDirectoryAbPath, $storeAbPath, 1, 0, $current, $total);
}


# throws Exception
sub toVector {
    my ($self) = @_;
        my $dataVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $dataVector->add($self->{name});
        $dataVector->add($self->{homeHostName});
        $dataVector->add(java::lang::Object::jstring($self->{homeHostNamePath}));
        $dataVector->add($self->{hostName});
        $dataVector->add(java::lang::Object::jstring($self->{hostNamePath}));
        $dataVector->add($self->{testHomeHostName});
        $dataVector->add(java::lang::Object::jstring($self->{testHomeHostNamePath}));
        $dataVector->add($self->{testHostName});
        $dataVector->add(java::lang::Object::jstring($self->{testHostNamePath}));
        $dataVector->add(java::lang::Object::jstring($self->{imagePath}));
        $dataVector->add(java::lang::Object::jstring($self->{staticPath}));
        $dataVector->add(java::lang::Object::jstring($self->{categoryPath}));
        $dataVector->add($self->{inventoryControl});
        my $contextConfigurationDomDocumentMapping = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping'))->new($self->getContextConfigurationInterface());
        $dataVector->add($contextConfigurationDomDocumentMapping->toDomDocumentString());
        $dataVector->add($self->{subStores});
        $dataVector->add($self->{tagLocation});
        $dataVector->add($self->{packageLocation});
        $dataVector->add($self->{ftp});
        $dataVector->add(java::lang::Object::jstring($self->{ftpPath}));
        $dataVector->add($self->{ftpUserName});
        $dataVector->add($self->{ftpPassword});
        $dataVector->add($self->{testFtp});
        $dataVector->add(java::lang::Object::jstring($self->{testFtpPath}));
        $dataVector->add($self->{testFtpUserName});
        $dataVector->add($self->{testFtpPassword});
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . ("" . ($calendar->getTimeInMillis())));
        $dataVector->add($time);
        $dataVector->add($time);
        return $dataVector;
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
        my $storeFrontData = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance();
        my $dataHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $dataHashMap->put($storeFrontData->{NAME}, $self->{name});
        $dataHashMap->put($storeFrontData->{HOMEHOSTNAME}, $self->{homeHostName});
        $dataHashMap->put($storeFrontData->{HOMEHOSTNAMEPATH}, java::lang::Object::jstring($self->{homeHostNamePath}));
        $dataHashMap->put($storeFrontData->{HOSTNAME}, $self->{hostName});
        $dataHashMap->put($storeFrontData->{HOSTNAMEPATH}, java::lang::Object::jstring($self->{hostNamePath}));
        $dataHashMap->put($storeFrontData->{TESTHOMEHOSTNAME}, $self->{testHomeHostName});
        $dataHashMap->put($storeFrontData->{TESTHOMEHOSTNAMEPATH}, java::lang::Object::jstring($self->{testHomeHostNamePath}));
        $dataHashMap->put($storeFrontData->{TESTHOSTNAME}, $self->{testHostName});
        $dataHashMap->put($storeFrontData->{TESTHOSTNAMEPATH}, java::lang::Object::jstring($self->{testHostNamePath}));
        $dataHashMap->put($storeFrontData->{IMAGEPATH}, java::lang::Object::jstring($self->{imagePath}));
        $dataHashMap->put($storeFrontData->{STATICPATH}, java::lang::Object::jstring($self->{staticPath}));
        $dataHashMap->put($storeFrontData->{CATEGORYPATH}, java::lang::Object::jstring($self->{categoryPath}));
        $dataHashMap->put($storeFrontData->{INVENTORYCONTROL}, $self->{inventoryControl});
        my $contextConfigurationDomDocumentMapping = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping'))->new($self->getContextConfigurationInterface());
        $dataHashMap->put($storeFrontData->{CONFIGURATION}, $contextConfigurationDomDocumentMapping->toDomDocumentString());
        $dataHashMap->put($storeFrontData->{SUBSTORES}, $self->{subStores});
        $dataHashMap->put($storeFrontData->{TAGLOCATION}, $self->{tagLocation});
        $dataHashMap->put($storeFrontData->{PACKAGELOCATION}, $self->{packageLocation});
        $dataHashMap->put($storeFrontData->{FTP}, $self->{ftp});
        $dataHashMap->put($storeFrontData->{FTPPATH}, java::lang::Object::jstring($self->{ftpPath}));
        $dataHashMap->put($storeFrontData->{FTPUSERNAME}, $self->{ftpUserName});
        $dataHashMap->put($storeFrontData->{FTPPASSWORD}, $self->{ftpPassword});
        $dataHashMap->put($storeFrontData->{TESTFTP}, $self->{testFtp});
        $dataHashMap->put($storeFrontData->{TESTFTPPATH}, java::lang::Object::jstring($self->{testFtpPath}));
        $dataHashMap->put($storeFrontData->{TESTFTPUSERNAME}, $self->{testFtpUserName});
        $dataHashMap->put($storeFrontData->{TESTFTPPASSWORD}, $self->{testFtpPassword});
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . ("" . ($calendar->getTimeInMillis())));
        $dataHashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}, $time);
        return $dataHashMap;
}


sub getKey {
    my ($self) = @_;
        return $self->getName();
}


sub getContextConfigurationInterface {
    my ($self) = @_;
        return $self->{contextConfigurationInterface};
}


sub setContextConfigurationInterface {
    my ($self, $contextConfigurationInterface) = @_;
        $self->{contextConfigurationInterface} = $contextConfigurationInterface;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::Calendar ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::business::context::configuration::ContextConfiguration ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationInterface ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::UserData ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::request::RequestParams ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileUtil ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::io::path::AbPathUtil ();
# lazy: use org::allbinary::logic::string::SpecialCharacterUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::logic::string::tokens::Tokenizer ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::apache::commons::lang3::StringEscapeUtils ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();

1;

