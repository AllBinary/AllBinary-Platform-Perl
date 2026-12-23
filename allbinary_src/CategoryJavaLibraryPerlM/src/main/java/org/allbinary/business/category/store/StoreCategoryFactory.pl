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

package org::allbinary::business::category::store::StoreCategoryFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::category::CategoryAbstractFactory','org::allbinary::business::category::CategoryFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{transformInfoInterface} = undef unless exists $self->{transformInfoInterface};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new();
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
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory'))->new($self->{transformInfoInterface});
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


sub getRootInstance_j1 {
    my ($self, $categoryPath) = @_;
        try {
            my $level = ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryUtil'} // java::lang::Object::jload('org::allbinary::business::category::CategoryUtil'))->getPathLevel($categoryPath);
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory'))->_new2_1($self->{transformInfoInterface}, $categoryPath);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::Category'} // java::lang::Object::jload('org::allbinary::business::category::Category'))->new($categoryPropertiesFactoryInterface, $level);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(String, int)", $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub getRootInstance {
    my ($invocant, @arguments) = @_;
    return getRootInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getRootInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::getRootInstance(@arguments) if __PACKAGE__->can('SUPER::getRootInstance');
    die "No method getRootInstance takes " . scalar(@arguments) . " arguments";
}


sub getRootInstanceFromNode {
    my ($self, $node) = @_;
    return $self->SUPER::getRootInstanceFromNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Node'))) && __PACKAGE__->can('SUPER::getRootInstanceFromNode');
        try {
            my $categoryPropertiesFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory'))->_new2_2($self->{transformInfoInterface}, $node);
            my $categoryPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryUtil'} // java::lang::Object::jload('org::allbinary::business::category::CategoryUtil'))->getNameFromNode($node), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            my $level = ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryUtil'} // java::lang::Object::jload('org::allbinary::business::category::CategoryUtil'))->getPathLevel($categoryPath);
            return ($java::lang::Object::jloaded{'org::allbinary::business::category::Category'} // java::lang::Object::jload('org::allbinary::business::category::Category'))->new($categoryPropertiesFactoryInterface, $level);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getInstance(String, int)", $e);
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::category::Category ();
use org::allbinary::business::category::CategoryAbstractFactory ();
use org::allbinary::business::category::CategoryFactoryInterface ();
# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::allbinary::business::category::CategoryUtil ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface ();
# lazy: use org::allbinary::business::category::properties::root::store::RootStoreCategoryPropertiesFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

