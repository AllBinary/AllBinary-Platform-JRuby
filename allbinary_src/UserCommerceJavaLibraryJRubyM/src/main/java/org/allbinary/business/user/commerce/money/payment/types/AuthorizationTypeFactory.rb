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
# frozen_string_literal: false
# package org.allbinary.business.user.commerce.money.payment.types

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module User; module Commerce; module Money; module Payment; module Types

class AuthorizationTypeFactory
    attr_accessor :NONE, :VOICE, :RETINAL, :IMAGE, :DNA, :PRINT, :CHIP

    def jfields_org_allbinary_business_user_commerce_money_payment_types_AuthorizationTypeFactory
        @NONE = AuthorizationType.new("None")
        @VOICE = AuthorizationType.new("Voice")
        @RETINAL = AuthorizationType.new("Retinal")
        @IMAGE = AuthorizationType.new("Image")
        @DNA = AuthorizationType.new("DNA")
        @PRINT = AuthorizationType.new("Print")
        @CHIP = AuthorizationType.new("Chip")
    end

    def initialize
        jfields_org_allbinary_business_user_commerce_money_payment_types_AuthorizationTypeFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_user_commerce_money_payment_types_AuthorizationTypeFactory_instance
    end

    def self.instance()
        AuthorizationTypeFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_user_commerce_money_payment_types_AuthorizationTypeFactory_instance) ? @@jfields_org_allbinary_business_user_commerce_money_payment_types_AuthorizationTypeFactory_instance : nil
    end

    def self.instance=(value)
        AuthorizationTypeFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_user_commerce_money_payment_types_AuthorizationTypeFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_user_commerce_money_payment_types_AuthorizationTypeFactory_instance = AuthorizationTypeFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AuthorizationTypeFactory.java_static_fields
            return AuthorizationTypeFactory.const_get(name, false) if AuthorizationTypeFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :AuthorizationType, "org/allbinary/business/user/commerce/money/payment/types/AuthorizationType" unless const_defined?(:AuthorizationType, false)

begin
    AuthorizationTypeFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end

