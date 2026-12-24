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

package org::allbinary::business::user::role::UserRoleFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::role::UserRoleFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{basicUserRoleFactory} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::BasicUserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::BasicUserRoleFactory'))->getInstance();
    $self->{INSTALLER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{INSTALLER}, undef);
    $self->{ADMINISTRATOR} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{ADMINISTRATOR}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::AdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::AdminUserFactory'))->new());
    $self->{CUSTOMER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{CUSTOMER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::UserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::UserFactory'))->new());
    $self->{SUBSCRIBERCUSTOMER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{SUBSCRIBERCUSTOMER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::customer::subscriber::SubscriberUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::customer::subscriber::SubscriberUserFactory'))->new());
    $self->{WHOLESALECUSTOMER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{WHOLESALECUSTOMER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::customer::wholesale::WholesaleUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::customer::wholesale::WholesaleUserFactory'))->new());
    $self->{STOREMANAGER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{STOREMANAGER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::StoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::StoreAdminUserFactory'))->new());
    $self->{PRODUCTMANAGER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{PRODUCTMANAGER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUserFactory'))->new());
    $self->{CUSTOMERMANAGER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{CUSTOMERMANAGER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUserFactory'))->new());
    $self->{PAYMENTMANAGER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{PAYMENTMANAGER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUserFactory'))->new());
    $self->{ORDERMANAGER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{ORDERMANAGER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUserFactory'))->new());
    $self->{WEBMANAGER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{WEBMANAGER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUserFactory'))->new());
    $self->{REVIEWER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{REVIEWER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUserFactory'))->new());
    $self->{SHIPPING} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{SHIPPING}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUserFactory'))->new());
    $self->{ADJUSTER} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{ADJUSTER}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUserFactory'))->new());
    $self->{WORKFLOWEDITOR} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{WORKFLOWEDITOR}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUserFactory'))->new());
    $self->{WIZARD} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{WIZARD}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUserFactory'))->new());
    $self->{VIEWEDITOR} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->new($self->{basicUserRoleFactory}->{VIEWEDITOR}, ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUserFactory'))->new());
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::user::role::UserRoleFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::business::user::modules::UserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::AdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::StoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUserFactory ();
# lazy: use org::allbinary::business::user::modules::customer::subscriber::SubscriberUserFactory ();
# lazy: use org::allbinary::business::user::modules::customer::wholesale::WholesaleUserFactory ();
# lazy: use org::allbinary::business::user::role::BasicUserRoleFactory ();
# lazy: use org::allbinary::business::user::role::UserRoleB ();

1;

