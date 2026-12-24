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

package org::allbinary::business::category::CategoryAbstractFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::category::CategoryFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getRootInstance_j0 {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getRootInstance_j1 {
    my ($self, $categoryAbPath) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

sub getRootInstance {
    my ($invocant, @arguments) = @_;
    return getRootInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getRootInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getRootInstance takes " . scalar(@arguments) . " arguments";
}


sub getRootInstanceFromNode {
    my ($self, $node) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getInstance_j1_1 {
    my ($self, $categoryName) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getInstance(String)");
            }
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_1($categoryName);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::Category'} // java::lang::Object::jload('org::allbinary::business::category::Category'))->new($categoryPropertiesFactoryInterface);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(String, int)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_String = \&getInstance_j1_1; }


sub getInstance_j3_1 {
    my ($self, $rootCategoryInterface, $parentCategoryInterface, $categoryName) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getInstance(CategoryInterface, CategoryInterface, String)");
            }
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_1($categoryName);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::Category'} // java::lang::Object::jload('org::allbinary::business::category::Category'))->new($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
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


sub getInstance_j1_2 {
    my ($self, $node) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getInstance(Node)");
            }
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_2($node);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::Category'} // java::lang::Object::jload('org::allbinary::business::category::Category'))->new($categoryPropertiesFactoryInterface);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(Node, int)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_Node = \&getInstance_j1_2; }


sub getInstance_j3_2 {
    my ($self, $rootCategoryInterface, $parentCategoryInterface, $node) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getInstance(CategoryInterface, CategoryInterface, Node)");
            }
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_2($node);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::Category'} // java::lang::Object::jload('org::allbinary::business::category::Category'))->new($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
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


sub getInstance_j3_3 {
    my ($self, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesHashMap) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getInstance(CategoryInterface, CategoryInterface, HashMap)");
            }
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesFactory'))->_new1_3($categoryPropertiesHashMap);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::Category'} // java::lang::Object::jload('org::allbinary::business::category::Category'))->new($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(CategoryInterface, CategoryInterface, HashMap)", $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_CategoryInterface_CategoryInterface_HashMap = \&getInstance_j3_3; }

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getInstance_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j1 {
    my ($invocant, @arguments) = @_;
    return getInstance_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return getInstance_j1_2($invocant, @arguments);
}

sub getInstance_j3 {
    my ($invocant, @arguments) = @_;
    return getInstance_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::business::category::CategoryInterface')) && !ref($arguments[2]);
    return getInstance_j3_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[2]) || UNIVERSAL::isa($arguments[2], 'org::w3c::dom::Node'));
    return getInstance_j3_3($invocant, @arguments);
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesFactory ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::business::category::CategoryFactoryInterface ();
# lazy: use org::allbinary::business::category::Category ();

1;

