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

package org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryPropertiesFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{categoryPropertiesInterface} = undef unless exists $self->{categoryPropertiesInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of RootStoreThemeCategoryPropertiesFactory takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::path::AbPath'));
    return _new2_2($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::w3c::dom::Node'));
    return _new2_3($class, @arguments);
}


sub _new1 {
    my ($class, $transformInfoInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{categoryPropertiesInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties'))->new($transformInfoInterface);
    return $self;
}


sub _new2_1 {
    my ($class, $transformInfoInterface, $abPath) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{categoryPropertiesInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties'))->_new2_1($transformInfoInterface, $abPath);
    return $self;
}


sub _new2_2 {
    my ($class, $transformInfoInterface, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{categoryPropertiesInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties'))->_new2_2($transformInfoInterface, $node);
    return $self;
}


sub _new2_3 {
    my ($class, $transformInfoInterface, $categoryPropertiesHashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{categoryPropertiesInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties'} // java::lang::Object::jload('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties'))->_new2_3($transformInfoInterface, $categoryPropertiesHashMap);
    return $self;
}


sub getInstance {
    my ($self) = @_;
        try {
            return $self->{categoryPropertiesInterface};
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{ENTITYFACTORYERROR})) {
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties ();

1;

