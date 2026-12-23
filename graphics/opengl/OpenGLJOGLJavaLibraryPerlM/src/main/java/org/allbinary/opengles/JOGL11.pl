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

#JOGLEToKhronosGL11
package org::allbinary::opengles::JOGL11;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::opengles::JOGL10','javax::microedition::khronos::opengles::GL11';


sub _init_fields {
    my ($self) = @_;
    $self->{gl11} = undef unless exists $self->{gl11};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of JOGL11 takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $gl) = @_;
    my $self = _new2($class, $gl, $gl);
        # this(...) made $self above
    return $self;
}


sub _new2 {
    my ($class, $gl, $gl2) = @_;
    my $self = $class->SUPER::new($gl, $gl2);
    _init_fields($self);
        # super(...) made $self above
        $self->{gl11} = $self->getJOGLGL();
    return $self;
}


sub glBindBuffer {
    my ($self, $target, $buffer) = @_;
    return $self->SUPER::glBindBuffer(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::glBindBuffer');
        $self->{gl11}->glBindBuffer($target, $buffer);
}


sub glBufferData {
    my ($self, $target, $size, $data, $usage) = @_;
    return $self->SUPER::glBufferData(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glBufferData');
        $self->{gl11}->glBufferData($target, $size, $data, $usage);
}


sub glBufferSubData {
    my ($self, $target, $offset, $size, $data) = @_;
    return $self->SUPER::glBufferSubData(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glBufferSubData');
        $self->{gl11}->glBufferSubData($target, $offset, $size, $data);
}


sub glClipPlanef_j3 {
    my ($self, $plane, $equation, $offset) = @_;
        $self->{gl11}->glClipPlanef($plane, $equation, $offset);
}


sub glClipPlanef_j2 {
    my ($self, $plane, $equation) = @_;
        $self->{gl11}->glClipPlanef($plane, $equation);
}

sub glClipPlanef {
    my ($invocant, @arguments) = @_;
    return glClipPlanef_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glClipPlanef_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glClipPlanef(@arguments) if __PACKAGE__->can('SUPER::glClipPlanef');
    die "No method glClipPlanef takes " . scalar(@arguments) . " arguments";
}


sub glColor4ub {
    my ($self, $red, $green, $blue, $alpha) = @_;
    return $self->SUPER::glColor4ub(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glColor4ub');
        $self->{gl11}->glColor4ub($red, $green, $blue, $alpha);
}


sub glColorPointer_jsig_INT_INT_INT_INT {
    my ($self, $size, $type, $stride, $offset) = @_;
    return $self->SUPER::glColorPointer(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glColorPointer');
        $self->{gl11}->glColorPointer($size, $type, $stride, $offset);
}

sub glColorPointer {
return $_[0]->glColorPointer_jsig_INT_INT_INT_INT(@_[1..$#_]) if @_ == 5 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]) && !ref($_[4]);
return $_[0]->SUPER::glColorPointer(@_[1..$#_]) if @_ == 5 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]) && (!defined($_[4]) || (ref($_[4]) && ref($_[4]) ne 'ARRAY'));
    return $_[0]->SUPER::glColorPointer(@_[1..$#_]) if @_ != 5 && __PACKAGE__->can('SUPER::glColorPointer');
    return $_[0]->glColorPointer_jsig_INT_INT_INT_INT(@_[1..$#_]);
}


sub glDeleteBuffers_j3 {
    my ($self, $n, $buffers, $offset) = @_;
        $self->{gl11}->glDeleteBuffers($n, $buffers, $offset);
}


sub glDeleteBuffers_j2 {
    my ($self, $n, $buffers) = @_;
        $self->{gl11}->glDeleteBuffers($n, $buffers);
}

sub glDeleteBuffers {
    my ($invocant, @arguments) = @_;
    return glDeleteBuffers_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glDeleteBuffers_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glDeleteBuffers(@arguments) if __PACKAGE__->can('SUPER::glDeleteBuffers');
    die "No method glDeleteBuffers takes " . scalar(@arguments) . " arguments";
}


sub glDrawElements_jsig_INT_INT_INT_INT {
    my ($self, $mode, $count, $type, $offset) = @_;
    return $self->SUPER::glDrawElements(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glDrawElements');
        $self->{gl11}->glDrawElements($mode, $count, $type, $offset);
}

sub glDrawElements {
return $_[0]->glDrawElements_jsig_INT_INT_INT_INT(@_[1..$#_]) if @_ == 5 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]) && !ref($_[4]);
return $_[0]->SUPER::glDrawElements(@_[1..$#_]) if @_ == 5 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]) && (!defined($_[4]) || (ref($_[4]) && ref($_[4]) ne 'ARRAY'));
    return $_[0]->SUPER::glDrawElements(@_[1..$#_]) if @_ != 5 && __PACKAGE__->can('SUPER::glDrawElements');
    return $_[0]->glDrawElements_jsig_INT_INT_INT_INT(@_[1..$#_]);
}


sub glGenBuffers_j3 {
    my ($self, $n, $buffers, $offset) = @_;
        $self->{gl11}->glGenBuffers($n, $buffers, $offset);
}


sub glGenBuffers_j2 {
    my ($self, $n, $buffers) = @_;
        $self->{gl11}->glGenBuffers($n, $buffers);
}

sub glGenBuffers {
    my ($invocant, @arguments) = @_;
    return glGenBuffers_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glGenBuffers_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glGenBuffers(@arguments) if __PACKAGE__->can('SUPER::glGenBuffers');
    die "No method glGenBuffers takes " . scalar(@arguments) . " arguments";
}


sub glGetBufferParameteriv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
        $self->{gl11}->glGetBufferParameteriv($target, $pname, $params, $offset);
}


sub glGetBufferParameteriv_j3 {
    my ($self, $target, $pname, $params) = @_;
        $self->{gl11}->glGetBufferParameteriv($target, $pname, $params);
}

sub glGetBufferParameteriv {
    my ($invocant, @arguments) = @_;
    return glGetBufferParameteriv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetBufferParameteriv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetBufferParameteriv(@arguments) if __PACKAGE__->can('SUPER::glGetBufferParameteriv');
    die "No method glGetBufferParameteriv takes " . scalar(@arguments) . " arguments";
}


sub glGetClipPlanef_j3 {
    my ($self, $pname, $eqn, $offset) = @_;
        $self->{gl11}->glGetClipPlanef($pname, $eqn, $offset);
}


sub glGetClipPlanef_j2 {
    my ($self, $pname, $eqn) = @_;
        $self->{gl11}->glGetClipPlanef($pname, $eqn);
}

sub glGetClipPlanef {
    my ($invocant, @arguments) = @_;
    return glGetClipPlanef_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glGetClipPlanef_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glGetClipPlanef(@arguments) if __PACKAGE__->can('SUPER::glGetClipPlanef');
    die "No method glGetClipPlanef takes " . scalar(@arguments) . " arguments";
}


sub glGetFloatv_j3 {
    my ($self, $pname, $params, $offset) = @_;
        $self->{gl11}->glGetFloatv($pname, $params, $offset);
}


sub glGetFloatv_j2 {
    my ($self, $pname, $params) = @_;
        $self->{gl11}->glGetFloatv($pname, $params);
}

sub glGetFloatv {
    my ($invocant, @arguments) = @_;
    return glGetFloatv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glGetFloatv_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glGetFloatv(@arguments) if __PACKAGE__->can('SUPER::glGetFloatv');
    die "No method glGetFloatv takes " . scalar(@arguments) . " arguments";
}


sub glGetLightfv_j4 {
    my ($self, $light, $pname, $params, $offset) = @_;
        $self->{gl11}->glGetLightfv($light, $pname, $params, $offset);
}


sub glGetLightfv_j3 {
    my ($self, $light, $pname, $params) = @_;
        $self->{gl11}->glGetLightfv($light, $pname, $params);
}

sub glGetLightfv {
    my ($invocant, @arguments) = @_;
    return glGetLightfv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetLightfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetLightfv(@arguments) if __PACKAGE__->can('SUPER::glGetLightfv');
    die "No method glGetLightfv takes " . scalar(@arguments) . " arguments";
}


sub glGetMaterialfv_j4 {
    my ($self, $face, $pname, $params, $offset) = @_;
        $self->{gl11}->glGetMaterialfv($face, $pname, $params, $offset);
}


sub glGetMaterialfv_j3 {
    my ($self, $face, $pname, $params) = @_;
        $self->{gl11}->glGetMaterialfv($face, $pname, $params);
}

sub glGetMaterialfv {
    my ($invocant, @arguments) = @_;
    return glGetMaterialfv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetMaterialfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetMaterialfv(@arguments) if __PACKAGE__->can('SUPER::glGetMaterialfv');
    die "No method glGetMaterialfv takes " . scalar(@arguments) . " arguments";
}


sub glGetTexEnviv_j4 {
    my ($self, $env, $pname, $params, $offset) = @_;
        $self->{gl11}->glGetTexEnviv($env, $pname, $params, $offset);
}


sub glGetTexEnviv_j3 {
    my ($self, $env, $pname, $params) = @_;
        $self->{gl11}->glGetTexEnviv($env, $pname, $params);
}

sub glGetTexEnviv {
    my ($invocant, @arguments) = @_;
    return glGetTexEnviv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetTexEnviv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetTexEnviv(@arguments) if __PACKAGE__->can('SUPER::glGetTexEnviv');
    die "No method glGetTexEnviv takes " . scalar(@arguments) . " arguments";
}


sub glGetTexParameterfv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
        $self->{gl11}->glGetTexParameterfv($target, $pname, $params, $offset);
}


sub glGetTexParameterfv_j3 {
    my ($self, $target, $pname, $params) = @_;
        $self->{gl11}->glGetTexParameterfv($target, $pname, $params);
}

sub glGetTexParameterfv {
    my ($invocant, @arguments) = @_;
    return glGetTexParameterfv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetTexParameterfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetTexParameterfv(@arguments) if __PACKAGE__->can('SUPER::glGetTexParameterfv');
    die "No method glGetTexParameterfv takes " . scalar(@arguments) . " arguments";
}


sub glGetTexParameteriv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
        $self->{gl11}->glGetTexParameteriv($target, $pname, $params, $offset);
}


sub glGetTexParameteriv_j3 {
    my ($self, $target, $pname, $params) = @_;
        $self->{gl11}->glGetTexParameteriv($target, $pname, $params);
}

sub glGetTexParameteriv {
    my ($invocant, @arguments) = @_;
    return glGetTexParameteriv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glGetTexParameteriv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glGetTexParameteriv(@arguments) if __PACKAGE__->can('SUPER::glGetTexParameteriv');
    die "No method glGetTexParameteriv takes " . scalar(@arguments) . " arguments";
}


sub glIsBuffer {
    my ($self, $buffer) = @_;
    return $self->SUPER::glIsBuffer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::glIsBuffer');
        return $self->{gl11}->glIsBuffer($buffer);
}


sub glIsEnabled {
    my ($self, $cap) = @_;
    return $self->SUPER::glIsEnabled(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::glIsEnabled');
        return $self->{gl11}->glIsEnabled($cap);
}


sub glIsTexture {
    my ($self, $texture) = @_;
    return $self->SUPER::glIsTexture(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::glIsTexture');
        return $self->{gl11}->glIsTexture($texture);
}


sub glNormalPointer_jsig_INT_INT_INT {
    my ($self, $type, $stride, $offset) = @_;
    return $self->SUPER::glNormalPointer(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::glNormalPointer');
        $self->{gl11}->glNormalPointer($type, $stride, $offset);
}

sub glNormalPointer {
return $_[0]->glNormalPointer_jsig_INT_INT_INT(@_[1..$#_]) if @_ == 4 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]);
return $_[0]->SUPER::glNormalPointer(@_[1..$#_]) if @_ == 4 && !ref($_[1]) && !ref($_[2]) && (!defined($_[3]) || (ref($_[3]) && ref($_[3]) ne 'ARRAY'));
    return $_[0]->SUPER::glNormalPointer(@_[1..$#_]) if @_ != 4 && __PACKAGE__->can('SUPER::glNormalPointer');
    return $_[0]->glNormalPointer_jsig_INT_INT_INT(@_[1..$#_]);
}


sub glPointParameterf {
    my ($self, $pname, $param) = @_;
    return $self->SUPER::glPointParameterf(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::glPointParameterf');
        $self->{gl11}->glPointParameterf($pname, $param);
}


sub glPointParameterfv_j3 {
    my ($self, $pname, $params, $offset) = @_;
        $self->{gl11}->glPointParameterfv($pname, $params, $offset);
}


sub glPointParameterfv_j2 {
    my ($self, $pname, $params) = @_;
        $self->{gl11}->glPointParameterfv($pname, $params);
}

sub glPointParameterfv {
    my ($invocant, @arguments) = @_;
    return glPointParameterfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return glPointParameterfv_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::glPointParameterfv(@arguments) if __PACKAGE__->can('SUPER::glPointParameterfv');
    die "No method glPointParameterfv takes " . scalar(@arguments) . " arguments";
}


sub glTexCoordPointer_jsig_INT_INT_INT_INT {
    my ($self, $size, $type, $stride, $offset) = @_;
    return $self->SUPER::glTexCoordPointer(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glTexCoordPointer');
        $self->{gl11}->glTexCoordPointer($size, $type, $stride, $offset);
}

sub glTexCoordPointer {
return $_[0]->glTexCoordPointer_jsig_INT_INT_INT_INT(@_[1..$#_]) if @_ == 5 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]) && !ref($_[4]);
return $_[0]->SUPER::glTexCoordPointer(@_[1..$#_]) if @_ == 5 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]) && (!defined($_[4]) || (ref($_[4]) && ref($_[4]) ne 'ARRAY'));
    return $_[0]->SUPER::glTexCoordPointer(@_[1..$#_]) if @_ != 5 && __PACKAGE__->can('SUPER::glTexCoordPointer');
    return $_[0]->glTexCoordPointer_jsig_INT_INT_INT_INT(@_[1..$#_]);
}


sub glTexEnvi {
    my ($self, $target, $pname, $param) = @_;
    return $self->SUPER::glTexEnvi(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::glTexEnvi');
        $self->{gl11}->glTexEnvi($target, $pname, $param);
}


sub glTexEnviv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
        $self->{gl11}->glTexEnviv($target, $pname, $params, $offset);
}


sub glTexEnviv_j3 {
    my ($self, $target, $pname, $params) = @_;
        $self->{gl11}->glTexEnviv($target, $pname, $params);
}

sub glTexEnviv {
    my ($invocant, @arguments) = @_;
    return glTexEnviv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glTexEnviv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glTexEnviv(@arguments) if __PACKAGE__->can('SUPER::glTexEnviv');
    die "No method glTexEnviv takes " . scalar(@arguments) . " arguments";
}


sub glTexParameterfv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
        $self->{gl11}->glTexParameterfv($target, $pname, $params, $offset);
}


sub glTexParameterfv_j3 {
    my ($self, $target, $pname, $params) = @_;
        $self->{gl11}->glTexParameterfv($target, $pname, $params);
}

sub glTexParameterfv {
    my ($invocant, @arguments) = @_;
    return glTexParameterfv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glTexParameterfv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glTexParameterfv(@arguments) if __PACKAGE__->can('SUPER::glTexParameterfv');
    die "No method glTexParameterfv takes " . scalar(@arguments) . " arguments";
}


sub glTexParameteri {
    my ($self, $target, $pname, $param) = @_;
    return $self->SUPER::glTexParameteri(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::glTexParameteri');
        $self->{gl11}->glTexParameteri($target, $pname, $param);
}


sub glTexParameteriv_j4 {
    my ($self, $target, $pname, $params, $offset) = @_;
        $self->{gl11}->glTexParameteriv($target, $pname, $params, $offset);
}


sub glTexParameteriv_j3 {
    my ($self, $target, $pname, $params) = @_;
        $self->{gl11}->glTexParameteriv($target, $pname, $params);
}

sub glTexParameteriv {
    my ($invocant, @arguments) = @_;
    return glTexParameteriv_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return glTexParameteriv_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::glTexParameteriv(@arguments) if __PACKAGE__->can('SUPER::glTexParameteriv');
    die "No method glTexParameteriv takes " . scalar(@arguments) . " arguments";
}


sub glTexParameterxv {
    my ($self, $target, $pname, $params, $offset) = @_;
    return $self->SUPER::glTexParameterxv(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glTexParameterxv');
        $self->{gl11}->glTexParameteriv($target, $pname, $params, $offset);
}


sub glVertexPointer_jsig_INT_INT_INT_INT {
    my ($self, $size, $type, $stride, $offset) = @_;
    return $self->SUPER::glVertexPointer(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::glVertexPointer');
        $self->{gl11}->glVertexPointer($size, $type, $stride, $offset);
}

sub glVertexPointer {
return $_[0]->glVertexPointer_jsig_INT_INT_INT_INT(@_[1..$#_]) if @_ == 5 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]) && !ref($_[4]);
return $_[0]->SUPER::glVertexPointer(@_[1..$#_]) if @_ == 5 && !ref($_[1]) && !ref($_[2]) && !ref($_[3]) && (!defined($_[4]) || (ref($_[4]) && ref($_[4]) ne 'ARRAY'));
    return $_[0]->SUPER::glVertexPointer(@_[1..$#_]) if @_ != 5 && __PACKAGE__->can('SUPER::glVertexPointer');
    return $_[0]->glVertexPointer_jsig_INT_INT_INT_INT(@_[1..$#_]);
}

use java::lang::Object ();
# lazy: use com::jogamp::opengl::GL ();
# lazy: use com::jogamp::opengl::GL2 ();
# use java::nio::Buffer ();
# use java::nio::FloatBuffer ();
# use java::nio::IntBuffer ();
use javax::microedition::khronos::opengles::GL11 ();
use org::allbinary::opengles::JOGL10 ();

1;

