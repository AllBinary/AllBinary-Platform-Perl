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

package admin::taghelpers::BasicTextEmailHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::TagHelper';


sub _init_fields {
    my ($self) = @_;
    $self->{abeClientInformation} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
    $self->{hashMap} = undef unless exists $self->{hashMap};
    $self->{pageContext} = undef unless exists $self->{pageContext};
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{pageContext} = $pageContext;
        $self->{hashMap} = $hashMap;
    return $self;
}


# throws Exception
sub send {
    my ($self) = @_;
    return $self->SUPER::send(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::send');
        my $adminEmailSubject = $self->{hashMap}->get("Subject");
        my $adminEmailTextBody = $self->{hashMap}->get("Body");
        my $adminBasicEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::AdminEmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::AdminEmailInfo'))->new($adminEmailSubject, $adminEmailTextBody);
        my $adminEmailInfo = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::info::EmailInfo'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::info::EmailInfo'))->new($adminBasicEmailInfo);
        my $adminUserEmailEventHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons'))->getInstance()->getInstance($self->{abeClientInformation}, ($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::INSTALLER // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'INSTALLER')));
        $adminUserEmailEventHandler->receiveEmailInfo(($org::allbinary::logic::communication::smtp::event::UserEmailEventNameData::INSTALLER // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData', 'INSTALLER')), $adminEmailInfo);
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
use org::allbinary::logic::communication::smtp::event::UserEmailEventNameData ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::UserEmailEventHandler ();
# lazy: use org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons ();
# lazy: use org::allbinary::logic::communication::smtp::info::AdminEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::BasicEmailInfo ();
# lazy: use org::allbinary::logic::communication::smtp::info::EmailInfo ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
use admin::taghelpers::TagHelper ();

1;

