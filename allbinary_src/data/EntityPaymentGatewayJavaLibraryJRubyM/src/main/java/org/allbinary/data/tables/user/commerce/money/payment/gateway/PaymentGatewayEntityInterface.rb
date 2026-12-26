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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tables/BasicDataTableInterface"

module ::Org; module Allbinary; module DataPackage; module Tables; module User; module Commerce; module Money; module Payment; module Gateway

module PaymentGatewayEntityInterface
    include ::Org::Allbinary::DataPackage::Tables::BasicDataTableInterface
    

    def getPaymentGatewayInterface(storeName, paymentType)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPaymentGatewayInterface, 2, -> { [nil, ::Org::Allbinary::Business::User::Commerce::Money::Payment::Types::BasicPaymentType] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Business::User::Commerce::Money::Payment::Types::BasicPaymentType)) end
    

    def findPaymentTypeVectorByStore(storeName)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :findPaymentTypeVectorByStore, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def remove(storeName, paymentType)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :remove, 2, -> { [nil, ::Org::Allbinary::Business::User::Commerce::Money::Payment::Types::BasicPaymentType] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Business::User::Commerce::Money::Payment::Types::BasicPaymentType)) end
    

    def add(paymentGatewayInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :add, 1, -> { [::Org::Allbinary::Business::User::Commerce::Money::Payment::Gateway::PaymentGatewayInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::User::Commerce::Money::Payment::Gateway::PaymentGatewayInterface)) end
    

    def update(paymentGatewayInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :update, 1, -> { [::Org::Allbinary::Business::User::Commerce::Money::Payment::Gateway::PaymentGatewayInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::User::Commerce::Money::Payment::Gateway::PaymentGatewayInterface)) end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Business; module User; module Commerce; module Money; module Payment; module Gateway; autoload :PaymentGatewayInterface, "org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface" unless const_defined?(:PaymentGatewayInterface, false); end; end; end; end; end; end; end; end
module ::Org; module Allbinary; module Business; module User; module Commerce; module Money; module Payment; module Types; autoload :BasicPaymentType, "org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType" unless const_defined?(:BasicPaymentType, false); end; end; end; end; end; end; end; end

end; end; end; end; end; end; end; end; end

