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

package views::compound::CompoundTransform;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::AbTransformer';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abeClientInformation} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->setURIResolver(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::StoreUriResolver'} // java::lang::Object::jload('org::allbinary::data::tree::dom::StoreUriResolver'))->new($self->getTransformInfoInterface(), $self->getURIResolver()));
        my $objectConfig = 'views::compound::objectConfig::CompoundContextTransformInfoObjectConfig'->new(do { my $jc = $self->{abeClientInformation}; $jc }, $self->getTransformInfoInterface(), $self->getTransformInfoInterface()->getObjectConfigInterface()->toXmlDoc());
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("\nObjectConfig: \n" . (java::lang::Object::jstring($objectConfig) // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        my $templateInputStream = $objectConfig->createInputStream();
        $self->setInputStream($templateInputStream);
    return $self;
}

use java::lang::Object ();
use java::io::InputStream ();
# use javax::xml::transform::URIResolver ();
# lazy: use org::allbinary::data::tree::dom::BasicUriResolver ();
# lazy: use org::allbinary::data::tree::dom::StoreUriResolver ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
use org::allbinary::logic::visual::transform::AbTransformer ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use views::compound::objectConfig::CompoundContextTransformInfoObjectConfig ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

