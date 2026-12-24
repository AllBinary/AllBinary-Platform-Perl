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

package org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance_j2 {
    my ($self, $abeClientInformation, $transformInfoInterface) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORY})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->putF("Creating View: " . ($transformInfoInterface->getName() // 'null'), $self, $commonStrings->{GET_INSTANCE});
            }
            my $params = [(undef) x (1)];
            my $classes = [(undef) x (1)];
            $classes->[0] = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoInterface'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoInterface'));
            $params->[0] = $transformInfoInterface;
            my $anyType = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance()->getInstance($abeClientInformation, $transformInfoInterface->getObjectFile(), $classes, $params);
            if (!defined($anyType)) {
                if (defined($transformInfoInterface)) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("\nNo Such View Name: ");
                    $stringBuffer->append($transformInfoInterface->getName());
                    $stringBuffer->append("\nNo Such View Object: ");
                    $stringBuffer->append($transformInfoInterface->getObjectFile());
                    die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring($stringBuffer));
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "No Such View Object since transformInfo is null");
                }
            }
            return $anyType;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            my $error = "Failed To Get Instance: ";
            if (defined($transformInfoInterface)) {
                $error = ($error // 'null') . ($transformInfoInterface->getName() // 'null');
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($error, $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed To Get Instance: ";
            if (defined($transformInfoInterface)) {
                $error = ($error // 'null') . ($transformInfoInterface->getName() // 'null');
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERFACTORYERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($error, $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            die $e;
            } else { die $jexception; }}
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::loader::AbeFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::logic::visual::transform::TransformInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

