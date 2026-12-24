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

package views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub generate_j2 {
    my ($self, $abeClientInformation, $transformInfoInterface) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Generating Modified Views For: " . ($transformInfoInterface->getName() // 'null'), $self, "generateModifiedViews()");
        }
        my $customizerUtil = 'views::business::context::modules::storefront::customizer::CustomizerUtil'->getInstance();
        my $allCustomizedViews = $customizerUtil->getTransformInfoObjectConfigGroupComponentNodes($transformInfoInterface);
        my $size = $allCustomizedViews->size();
        for (my $index = 0; $index < $size; $index++) {
            my $nextTransformInfoInterface = $allCustomizedViews->get($index);
            my $allViewsToBeModified = $customizerUtil->getTransformInfoObjectConfigComponentNodesToCustomize($transformInfoInterface, $nextTransformInfoInterface);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("View or component that was modified by a Customizer: " . ($nextTransformInfoInterface->getName() // 'null'), $self, "generateModifiedViews()");
            }
            $self->generate($abeClientInformation, $transformInfoInterface, $allViewsToBeModified);
        }
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


# throws Exception
sub generate_j3 {
    my ($self, $abeClientInformation, $transformInfoInterface, $allViewsToBeModifiedVector) = @_;
        my $customizerUtil = 'views::business::context::modules::storefront::customizer::CustomizerUtil'->getInstance();
        my $size = $allViewsToBeModifiedVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $nextTransformInfoInterface = $allViewsToBeModifiedVector->get($index);
            my $specifiedTransformInfoInterface = $customizerUtil->getTransformInfoInterfaceToCustomize($transformInfoInterface, $nextTransformInfoInterface);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Retrieved: " . ($specifiedTransformInfoInterface->getName() // 'null'), $self, "generateModifiedViews()");
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil'))->getInstance()->generate($abeClientInformation, $nextTransformInfoInterface, $specifiedTransformInfoInterface);
        }
}

sub generate {
    my ($invocant, @arguments) = @_;
    return generate_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return generate_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method generate takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfo ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::business::context::modules::storefront::customizer::CustomizerUtil ();

1;

