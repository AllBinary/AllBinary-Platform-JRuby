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
# package org.allbinary.data.tables.user.commerce.inventory.order

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tables/BasicDataTableInterface"

module ::Org; module Allbinary; module DataPackage; module Tables; module User; module Commerce; module Inventory; module Order

module OrderItemsEntityInterface
    include ::Org::Allbinary::DataPackage::Tables::BasicDataTableInterface
    

    def setStatus(orderId, groupId, status)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setStatus, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    

    def isEverythingShipped(orderId)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isEverythingShipped, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def getBasketReview(orderId)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getBasketReview, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def insert_j2(userName, order)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload_classes(:insert_j2) { [nil, ::Org::Allbinary::Business::User::Commerce::Inventory::Order::OrderInterface] }
    

    def insert_j1(values)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload_classes(:insert_j1) { [::Org::Allbinary::Util::BasicArrayList] }

    def insert(*java_overload_args)
        return insert_j2(*java_overload_args) if java_overload_args.length == 2
        return insert_j1(*java_overload_args) if java_overload_args.length == 1
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method insert takes #{java_overload_args.length} arguments"
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Business; module User; module Commerce; module Inventory; module Basket; autoload :BasketReview, "org/allbinary/business/user/commerce/inventory/basket/BasketReview" unless const_defined?(:BasketReview, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Business; module User; module Commerce; module Inventory; module Order; autoload :OrderInterface, "org/allbinary/business/user/commerce/inventory/order/OrderInterface" unless const_defined?(:OrderInterface, false); end; end; end; end; end; end; end

end; end; end; end; end; end; end; end

