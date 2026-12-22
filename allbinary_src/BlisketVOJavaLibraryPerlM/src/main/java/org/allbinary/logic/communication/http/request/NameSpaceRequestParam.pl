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

package org::allbinary::logic::communication::http::request::NameSpaceRequestParam;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{nameSpaceVector} = undef unless exists $self->{nameSpaceVector};
    $self->{nameSpacePropertiesHashMap} = undef unless exists $self->{nameSpacePropertiesHashMap};
    $self->{value} = undef unless exists $self->{value};
}


sub new {
    my ($class, $nameSpace, $value) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{nameSpaceVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{nameSpacePropertiesHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $self->{value} = $value;
        my $beginIndex = index($nameSpace, ($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'NAME')));
        if ($beginIndex < 0) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not a NameSpaceRequest");
        }
        my $packages = (($beginIndex + java::lang::Object::jstring_call(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'NAME')), 'length') + java::lang::Object::jstring_call(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::SEP // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'SEP')), 'length')) >= 0 && ($beginIndex + java::lang::Object::jstring_call(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'NAME')), 'length') + java::lang::Object::jstring_call(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::SEP // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'SEP')), 'length')) <= length($nameSpace) ? substr($nameSpace, ($beginIndex + java::lang::Object::jstring_call(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'NAME')), 'length') + java::lang::Object::jstring_call(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::SEP // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'SEP')), 'length'))) : java::lang::Object::jsubstring($nameSpace, ($beginIndex + java::lang::Object::jstring_call(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'NAME')), 'length') + java::lang::Object::jstring_call(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::SEP // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'SEP')), 'length'))));
        my $sepTokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::SEP // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'SEP')));
        my $nameSpaceWithPropertiesVector = $sepTokenizer->getTokensFromString($packages, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("\nSep Tokens: " . (java::lang::Object::jstring($nameSpaceWithPropertiesVector) // 'null'), $self, "NameSpaceRequestParam()");
        }
        my $nameSpaceAndPropertiesTokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::PROPERTIES // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'PROPERTIES')));
        my $packageIndex = 0;
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $index = 0;
        my $size = $nameSpaceWithPropertiesVector->size();
        while ($index < $size) {
            my $nameSpaceWithProperties = $nameSpaceWithPropertiesVector->get(($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
            $list->clear();
            my $nameSpaceAndPropertiesVector = $nameSpaceAndPropertiesTokenizer->getTokensFromString($nameSpaceWithProperties, $list);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
                $self->{logUtil}->putF("\nPackageName and PackageName Properties Tokens: " . (java::lang::Object::jstring($nameSpaceAndPropertiesVector) // 'null'), $self, "NameSpaceRequestParam()");
            }
            if ($nameSpaceAndPropertiesVector->size() > 0) {
                my $packageName = $nameSpaceAndPropertiesVector->get(0);
                if (!defined($packageName)) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Package Name Is Null");
                }
                $self->{nameSpaceVector}->add($packageName);
                if ($nameSpaceAndPropertiesVector->size() > 1) {
                    my $properties = $nameSpaceAndPropertiesVector->get(1);
                    my $packagePropertiesHashMap = $self->generatePackagePropertiesHashMap($properties);
                    $self->{nameSpacePropertiesHashMap}->put(("" . ($packageIndex)), $packagePropertiesHashMap);
                }
                (++$packageIndex > 2147483647 && ($packageIndex = -2147483648));
            }
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("NameSpace: " . (java::lang::Object::jstring($self->{nameSpaceVector}) // 'null'), $self, "NameSpaceRequestParam()");
        }
    return $self;
}


sub getPackages {
    my ($self) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("NameSpace: " . (java::lang::Object::jstring($self->{nameSpaceVector}) // 'null'), $self, "getPackages()");
        }
        return $self->{nameSpaceVector};
}


sub getPackageProperties {
    my ($self, $packageIndex) = @_;
        my $packagePropertiesHashMap = $self->{nameSpacePropertiesHashMap}->get(("" . ($packageIndex)));
        if (!defined($packagePropertiesHashMap)) {
            $packagePropertiesHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("Package Properties: " . (java::lang::Object::jstring($packagePropertiesHashMap) // 'null'), $self, "getPackagesProperties()");
        }
        return $packagePropertiesHashMap;
}


sub getValue {
    my ($self) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("\nValue: " . ($self->{value} // 'null'), $self, "getValue()");
        }
        return $self->{value};
}


# throws Exception
sub generatePackagePropertiesHashMap {
    my ($self, $properties) = @_;
        my $propertiesTokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::PROPERTIESSEPARATOR // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'PROPERTIESSEPARATOR')));
        my $packagePropertiesHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $propertyVector = $propertiesTokenizer->getTokensFromString($properties, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $propertyTokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData'))->getInstance()->{EQUALS});
        my $index = 0;
        my $size = $propertyVector->size();
        while ($index < $size) {
            my $property = $propertyVector->get($index);
            $list->clear();
            my $propertyNameValueVector = $propertyTokenizer->getTokensFromString($property, $list);
            my $index2 = 0;
            while ($index2 < $propertyNameValueVector->size()) {
                my $propertyName = $propertyNameValueVector->get(($index2++ + 0 * ($index2 > 2147483647 && ($index2 = -2147483648))));
                if ($propertyNameValueVector->size() > 1) {
                    my $propertyValue = $propertyNameValueVector->get(($index2++ + 0 * ($index2 > 2147483647 && ($index2 = -2147483648))));
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
                        $self->{logUtil}->putF("\nProperty Name: " . ($propertyName // 'null') . "\nProperty Value: " . ($propertyValue // 'null'), $self, "generatePackagePropertiesHashMap()");
                    }
                    $packagePropertiesHashMap->put($propertyName, $propertyValue);
                } else {
                    $packagePropertiesHashMap->put($propertyName, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
                }
            }
        }
        return $packagePropertiesHashMap;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::tokens::Tokenizer ();
# lazy: use org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::http::request::NameSpaceRequestParamData ();

1;

