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

package views::business::context::modules::storefront::customizer::template::objectConfig::InsertTemplateCustomizerTransformInfoObjectConfig;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of InsertTemplateCustomizerTransformInfoObjectConfig takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub _new2 {
    my ($class, $transformInfoInterface, $document) = @_;
    my $self = $class->SUPER::new($transformInfoInterface, $document);
    _init_fields($self);
        # super(...) made $self above
        $self->setDocument($self->generate($self->toXmlDoc()));
    return $self;
}


sub _new3 {
    my ($class, $transformInfoInterface, $name, $type) = @_;
    my $self = $class->SUPER::new($transformInfoInterface, $name, $type);
    _init_fields($self);
        # super(...) made $self above
        $self->setDocument($self->generate($self->toXmlDoc()));
    return $self;
}


# throws Exception
sub set {
    my ($self, $aParentViewName) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Setting: " . ($aParentViewName // 'null'), $self, "set()");
        }
        my $document = $self->toXmlDoc();
        my $parentComponentsNodeList = $document->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfosData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfosData'))->getInstance()->{NAME});
        if (defined($parentComponentsNodeList) && $parentComponentsNodeList->getLength() > 0) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Replacing", $self, "set()");
            }
            my $componentNode = $parentComponentsNodeList->item(0)->getChildNodes()->item(0);
            if (defined($componentNode)) {
                $document->removeChild($componentNode);
            }
            $parentComponentsNodeList->item(0)->appendChild(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView'))->new($aParentViewName)->toXmlNode($document));
        } else {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Setting", $self, "set()");
            }
            my $objectConfigNode = $document->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME})->item(0);
            my $parentComponentsNode = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfosData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfosData'))->getInstance()->{NAME});
            $objectConfigNode->appendChild($parentComponentsNode);
            my $transformInfoDomNodeView = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView'))->new($aParentViewName);
            $parentComponentsNode->appendChild($transformInfoDomNodeView->toXmlNode($document));
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoDomNodeView ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfosData ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig ();

1;

