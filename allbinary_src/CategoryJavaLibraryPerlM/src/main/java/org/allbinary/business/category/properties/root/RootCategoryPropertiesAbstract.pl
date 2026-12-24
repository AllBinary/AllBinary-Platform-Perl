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

package org::allbinary::business::category::properties::root::RootCategoryPropertiesAbstract;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::category::properties::root::RootCategoryPropertiesInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{category} = ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{ROOTCATEGORY};
    $self->{fileName} = (substr($self->{category} // 'null', 0) // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{UNCRYPTED_EXTENSION} // 'null');
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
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
sub setValue {
    my ($self, $value) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', "No Value Allowed");
}


# throws Exception
sub setRootFilePath_j1_1 {
    my ($self, $value) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}
BEGIN { *setRootFilePath_jsig_AbPath = \&setRootFilePath_j1_1; }


# throws Exception
sub setRootFilePath_j1_2 {
    my ($self, $value) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', "No Value Allowed");
}
BEGIN { *setRootFilePath_jsig_String = \&setRootFilePath_j1_2; }

sub setRootFilePath {
    my ($invocant, @arguments) = @_;
    return setRootFilePath_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method setRootFilePath takes " . scalar(@arguments) . " arguments";
}

sub setRootFilePath_j1 {
    my ($invocant, @arguments) = @_;
    return setRootFilePath_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::path::AbPath'));
    return setRootFilePath_j1_2($invocant, @arguments);
}


# throws Exception
sub getRootFilePath {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', "No Value Allowed");
}


# throws Exception
sub isRealRoot {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', "No A Real Root");
}


# throws Exception
sub isRoot {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', "Root but not implemented");
}


# throws Exception
sub getWebAppPath {
    my ($self, $categoryHierarchyInterface) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', "Not Root");
}


sub getPath {
    my ($self, $categoryHierarchyInterface) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->createAbPath();
}


sub getFileName {
    my ($self) = @_;
        return $self->{fileName};
}


sub isValid {
    my ($self) = @_;
        return 1;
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
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::category::CategoryData ();
# lazy: use org::allbinary::business::category::hierarchy::CategoryHierarchyInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::business::category::properties::root::RootCategoryPropertiesInterface ();

1;

