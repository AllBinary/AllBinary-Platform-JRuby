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

class TenderTypeFactory
    attr_accessor :CREDITCARD, :CHECK, :ACH

    def jfields_org_allbinary_business_user_commerce_money_payment_types_TenderTypeFactory
        @CREDITCARD = TenderType.new("Credit Card")
        @CHECK = TenderType.new("Check")
        @ACH = TenderType.new("Ach")
    end

    def initialize
        jfields_org_allbinary_business_user_commerce_money_payment_types_TenderTypeFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_user_commerce_money_payment_types_TenderTypeFactory_instance
    end

    def self.instance()
        TenderTypeFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_user_commerce_money_payment_types_TenderTypeFactory_instance) ? @@jfields_org_allbinary_business_user_commerce_money_payment_types_TenderTypeFactory_instance : nil
    end

    def self.instance=(value)
        TenderTypeFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_user_commerce_money_payment_types_TenderTypeFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_user_commerce_money_payment_types_TenderTypeFactory_instance = TenderTypeFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TenderTypeFactory.java_static_fields
            return TenderTypeFactory.const_get(name, false) if TenderTypeFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :TenderType, "org/allbinary/business/user/commerce/money/payment/types/TenderType" unless const_defined?(:TenderType, false)

begin
    TenderTypeFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end

