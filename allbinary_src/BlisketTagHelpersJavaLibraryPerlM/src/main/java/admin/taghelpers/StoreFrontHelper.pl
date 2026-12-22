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

package admin::taghelpers::StoreFrontHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::TagHelper';


sub _init_fields {
    my ($self) = @_;
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{currentLocation} = undef unless exists $self->{currentLocation};
    $self->{currentHomeLocation} = undef unless exists $self->{currentHomeLocation};
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        my $storeName = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        if (defined($storeName)) {
            $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
            $self->{currentLocation} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE}, "%20")->all(($self->{storeFrontInterface}->getCurrentHostName() // 'null') . ($self->{storeFrontInterface}->getCurrentHostNamePath() // 'null'));
            $self->{currentHomeLocation} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE}, "%20")->all(($self->{storeFrontInterface}->getCurrentHomeHostName() // 'null') . ($self->{storeFrontInterface}->getCurrentHomeHostNamePath() // 'null'));
        } else {
            my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
            $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFront'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFront'))->new();
            $self->{currentLocation} = $stringUtil->{EMPTY_STRING};
            $self->{currentHomeLocation} = $stringUtil->{EMPTY_STRING};
        }
    return $self;
}


sub getCurrentLocation {
    my ($self) = @_;
    return $self->SUPER::getCurrentLocation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentLocation');
        return $self->{currentLocation};
}


sub getCurrentHomeLocation {
    my ($self) = @_;
    return $self->SUPER::getCurrentHomeLocation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentHomeLocation');
        return $self->{currentHomeLocation};
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFront ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::string::CommonSeps ();
use admin::taghelpers::TagHelper ();

1;

