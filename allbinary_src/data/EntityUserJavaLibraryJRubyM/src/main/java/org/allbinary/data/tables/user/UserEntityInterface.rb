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
# package org.allbinary.data.tables.user

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tables/BasicDataTableInterface"

module ::Org; module Allbinary; module DataPackage; module Tables; module User

module UserEntityInterface
    include ::Org::Allbinary::DataPackage::Tables::BasicDataTableInterface
    

    # throws Exception
    def getAdministrators()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getAdministrators, 0
    

    # throws Exception
    def getStoreManagers(storeFrontInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getStoreManagers, 1, -> { [::Org::Allbinary::Business::Context::Modules::Storefront::StoreFrontInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::Context::Modules::Storefront::StoreFrontInterface)) end
    

    # throws Exception
    def getCustomers()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCustomers, 0
    

    # throws Exception
    def getUsersWithRole(userRole)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getUsersWithRole, 1, -> { [::Org::Allbinary::Business::User::Role::UserRole] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::User::Role::UserRole)) end
    

    # throws Exception
    def getUsers(storeFrontInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getUsers, 1, -> { [::Org::Allbinary::Business::Context::Modules::Storefront::StoreFrontInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::Context::Modules::Storefront::StoreFrontInterface)) end
    

    # throws Exception
    def getUser(userName)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getUser, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def login(userName, password)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :login, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def deleteWhere(key, value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :deleteWhere, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def insert(values)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :insert, 1, -> { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    

    def update(userName, updatedValues)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :update, 2, -> { [nil, ::JavaRuntime::Util::HashMap] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::JavaRuntime::Util::HashMap)) end
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Business; module Context; module Modules; module Storefront; autoload :StoreFrontInterface, "org/allbinary/business/context/modules/storefront/StoreFrontInterface" unless const_defined?(:StoreFrontInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Business; module User; autoload :UserInterface, "org/allbinary/business/user/UserInterface" unless const_defined?(:UserInterface, false); end; end; end; end
module ::Org; module Allbinary; module Business; module User; module Role; autoload :UserRole, "org/allbinary/business/user/role/UserRole" unless const_defined?(:UserRole, false); end; end; end; end; end

end; end; end; end; end

