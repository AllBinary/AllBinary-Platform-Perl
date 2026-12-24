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

package org::allbinary::business::category::store::theme::StoreThemeCategoryFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::category::CategoryFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{transformInfoInterface} = undef unless exists $self->{transformInfoInterface};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)");
        }
        $self->{transformInfoInterface} = $transformInfoInterface;
    return $self;
}


sub getRootInstance_j0 {
    my ($self) = @_;
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory'))->new($self->{transformInfoInterface});
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->new($self->{transformInfoInterface}, $categoryPropertiesFactoryInterface, 0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getRootInstance()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getRootInstance_j1 {
    my ($self, $categoryAbPath) = @_;
        try {
            my $level = ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryUtil'} // java::lang::Object::jload('org::allbinary::business::category::CategoryUtil'))->getPathLevel($categoryAbPath);
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory'))->_new2_1($self->{transformInfoInterface}, $categoryAbPath);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->new($self->{transformInfoInterface}, $categoryPropertiesFactoryInterface, $level);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getRootInstance(String)", $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub getRootInstance {
    my ($invocant, @arguments) = @_;
    return getRootInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getRootInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getRootInstance takes " . scalar(@arguments) . " arguments";
}


sub getRootInstanceFromNode {
    my ($self, $node) = @_;
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory'))->_new2_2($self->{transformInfoInterface}, $node);
            my $categoryPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryUtil'} // java::lang::Object::jload('org::allbinary::business::category::CategoryUtil'))->getNameFromNode($node), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            my $level = ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryUtil'} // java::lang::Object::jload('org::allbinary::business::category::CategoryUtil'))->getPathLevel($categoryPath);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->_new4_2($self->{transformInfoInterface}, $node, $categoryPropertiesFactoryInterface, $level);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getRootInstance(node)", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getInstance_j2_1 {
    my ($self, $categoryPath, $level) = @_;
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_1($categoryPath);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->new($self->{transformInfoInterface}, $categoryPropertiesFactoryInterface, $level);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(String, int)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_String_INT = \&getInstance_j2_1; }


sub getInstance_j3_1 {
    my ($self, $rootCategoryInterface, $parentCategoryInterface, $categoryPath) = @_;
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_1($categoryPath);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->_new4_1($self->{transformInfoInterface}, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(CategoryInterface, CategoryInterface , String, int)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_CategoryInterface_CategoryInterface_String = \&getInstance_j3_1; }


sub getInstance_j2_2 {
    my ($self, $node, $level) = @_;
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_2($node);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->new($self->{transformInfoInterface}, $categoryPropertiesFactoryInterface, $level);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(Node, int)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_Node_INT = \&getInstance_j2_2; }


sub getInstance_j3_2 {
    my ($self, $rootCategoryInterface, $parentCategoryInterface, $node) = @_;
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_2($node);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->_new4_1($self->{transformInfoInterface}, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(CategoryInterface, CategoryInterface, Node, int)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_CategoryInterface_CategoryInterface_Node = \&getInstance_j3_2; }


sub getInstance_j2_3 {
    my ($self, $categoryPropertiesHashMap, $level) = @_;
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_3($categoryPropertiesHashMap);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->new($self->{transformInfoInterface}, $categoryPropertiesFactoryInterface, $level);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(HashMap)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_HashMap_INT = \&getInstance_j2_3; }


sub getInstance_j3_3 {
    my ($self, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesHashMap) = @_;
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_3($categoryPropertiesHashMap);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::store::theme::StoreThemeCategory'} // java::lang::Object::jload('org::allbinary::business::category::store::theme::StoreThemeCategory'))->_new4_1($self->{transformInfoInterface}, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(CategoryInterface, CategoryInterface, HashMap)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_CategoryInterface_CategoryInterface_HashMap = \&getInstance_j3_3; }

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return getInstance_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j2 {
    my ($invocant, @arguments) = @_;
    return getInstance_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]);
    return getInstance_j2_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Node')) && !ref($arguments[1]);
    return getInstance_j2_3($invocant, @arguments);
}

sub getInstance_j3 {
    my ($invocant, @arguments) = @_;
    return getInstance_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::business::category::CategoryInterface')) && !ref($arguments[2]);
    return getInstance_j3_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[2]) || UNIVERSAL::isa($arguments[2], 'org::w3c::dom::Node'));
    return getInstance_j3_3($invocant, @arguments);
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::business::category::CategoryFactoryInterface ();
# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::allbinary::business::category::CategoryUtil ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesFactory ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface ();
# lazy: use org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::category::store::theme::StoreThemeCategory ();

1;

