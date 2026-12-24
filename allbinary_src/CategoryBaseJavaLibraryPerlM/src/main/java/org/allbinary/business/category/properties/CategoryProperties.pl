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

package org::allbinary::business::category::properties::CategoryProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::category::properties::CategoryPropertiesInterface';

our $MAXDEPTH = 100;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{category} = undef unless exists $self->{category};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of CategoryProperties takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && !ref($arguments[0]);
    return _new1_2($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Node'));
    return _new1_3($class, @arguments);
}


sub _new1_1 {
    my ($class, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{category} = $name;
    return $self;
}


sub _new1_2 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{category} = ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryUtil'} // java::lang::Object::jload('org::allbinary::business::category::CategoryUtil'))->getNameFromNode($node);
    return $self;
}


sub _new1_3 {
    my ($class, $categoryPropertiesHashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{category} = ("" . $categoryPropertiesHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME}));
    return $self;
}


sub isRealRoot {
    my ($self) = @_;
        return 0;
}


sub isRoot {
    my ($self) = @_;
        return 0;
}


sub getKey {
    my ($self) = @_;
        return $self->getValue();
}


sub getValue {
    my ($self) = @_;
        return $self->{category};
}


# throws Exception
sub getPath {
    my ($self, $categoryHierarchyInterface) = @_;
        my $abPathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
        my $pathStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $nextParentCategoryInterface = $categoryHierarchyInterface->getParent();
        if (!java::lang::Object::jsame($self, $nextParentCategoryInterface->getProperties())
            ) {
            my $depthIndex = 0;
            while (defined($nextParentCategoryInterface)) {
                if ($nextParentCategoryInterface->getProperties()->isRealRoot()) {
                    last;
                }
                if ($nextParentCategoryInterface->getProperties()->isRoot()) {
                    $list->addAt(0, java::lang::Object::jstring($nextParentCategoryInterface->getPath()));
                } else {
                    $pathStringBuffer->delete(0, java::lang::Object::jstring_call($pathStringBuffer, 'length'));
                    $list->addAt(0, java::lang::Object::jstring($pathStringBuffer->append($abPathData->{SEPARATOR})->append($nextParentCategoryInterface->getProperties()->getValue())));
                }
                if (java::lang::Object::jsame($nextParentCategoryInterface, $nextParentCategoryInterface->getHierarchy()->getParent())
            ) {
                    last;
                }
                $nextParentCategoryInterface = $nextParentCategoryInterface->getHierarchy()->getParent();
                (++$depthIndex > 2147483647 && ($depthIndex = -2147483648));
                if ($depthIndex > $org::allbinary::business::category::properties::CategoryProperties::MAXDEPTH) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Probably Major Error");
                }
            }
        }
        $pathStringBuffer->delete(0, java::lang::Object::jstring_call($pathStringBuffer, 'length'));
        $pathStringBuffer->append($abPathData->{SEPARATOR})->append($self->getValue());
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            $pathStringBuffer->append($list->get($index));
        }
        $pathStringBuffer->append($abPathData->{SEPARATOR});
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            $self->{logUtil}->putF("path = " . (java::lang::Object::jstring($pathStringBuffer) // 'null'), $self, "getPath");
        }
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($pathStringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


sub getFileName {
    my ($self) = @_;
        return ($self->getValue() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{UNCRYPTED_EXTENSION} // 'null');
}


# throws Exception
sub getWebAppPath {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', "Not Root");
}


sub setValue {
    my ($self, $value) = @_;
        $self->{category} = $value;
}


sub isValid {
    my ($self) = @_;
        my $returnBoolean = 0;
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isValidRequired($self->{category}, 1, ($org::allbinary::logic::communication::sql::AbSqlData::MAXSTRING // java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlData', 'MAXSTRING')))) {
            $returnBoolean = 1;
        }
        return $returnBoolean;
}


sub toHashMap {
    my ($self) = @_;
        my $categoryHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $categoryHashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME}, $self->{category});
        return $categoryHashMap;
}


sub toVector {
    my ($self) = @_;
        my $categoryVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $categoryVector->add($self->{category});
        return $categoryVector;
}


# throws Exception
sub toValidationInfoDoc {
    my ($self) = @_;
        return undef;
}


# throws Exception
sub toValidationInfoNode {
    my ($self, $document) = @_;
        return undef;
}


# throws Exception
sub validationInfo {
    my ($self) = @_;
        return undef;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::category::CategoryData ();
# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::allbinary::business::category::CategoryUtil ();
# lazy: use org::allbinary::business::category::hierarchy::CategoryHierarchyInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlData ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::business::category::properties::CategoryPropertiesInterface ();

1;

