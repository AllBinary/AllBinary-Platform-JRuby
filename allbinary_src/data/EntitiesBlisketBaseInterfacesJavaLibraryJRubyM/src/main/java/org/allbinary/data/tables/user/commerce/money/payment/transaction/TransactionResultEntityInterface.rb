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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tables/BasicDataTableInterface"

module ::Org; module Allbinary; module DataPackage; module Tables; module User; module Commerce; module Money; module Payment; module Transaction

module TransactionResultEntityInterface
    include ::Org::Allbinary::DataPackage::Tables::BasicDataTableInterface
    

    def getTransactionResultInterface(orderNumber)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTransactionResultInterface, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def remove(userName, orderNumber)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :remove, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def add(userName, orderNumber, resultInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :add, 3, -> { [nil, nil, ::Org::Allbinary::Business::User::Commerce::Money::Payment::Gateway::Transaction::TransactionResultInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Business::User::Commerce::Money::Payment::Gateway::Transaction::TransactionResultInterface)) end
end

module ::Org; module Allbinary; module Business; module User; module Commerce; module Money; module Payment; module Gateway; module Transaction; autoload :TransactionResultInterface, "org/allbinary/business/user/commerce/money/payment/gateway/transaction/TransactionResultInterface" unless const_defined?(:TransactionResultInterface, false); end; end; end; end; end; end; end; end; end

end; end; end; end; end; end; end; end; end

