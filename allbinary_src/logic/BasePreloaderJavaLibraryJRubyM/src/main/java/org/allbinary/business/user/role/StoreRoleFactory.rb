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
# package org.allbinary.business.user.role

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module User; module Role

class StoreRoleFactory
    attr_accessor :roles, :subscriberRoles, :wholesaleRoles

    def jfields_org_allbinary_business_user_role_StoreRoleFactory
        @roles = ::Org::Allbinary::Util::BasicArrayListD.new()
        @subscriberRoles = ::Org::Allbinary::Util::BasicArrayListD.new()
        @wholesaleRoles = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_user_role_StoreRoleFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_business_user_role_StoreRoleFactory
        basicUserRoleFactory = BasicUserRoleFactory.getInstance()
        @roles.add(basicUserRoleFactory.CUSTOMER)
        @roles.add(basicUserRoleFactory.SUBSCRIBERCUSTOMER)
        @roles.add(basicUserRoleFactory.WHOLESALECUSTOMER)
        @subscriberRoles.add(basicUserRoleFactory.SUBSCRIBERCUSTOMER)
        @wholesaleRoles.add(basicUserRoleFactory.WHOLESALECUSTOMER)
    end
    

    def getRoles()
        return @roles
    end
    

    def getSubscriberRoles()
        return @subscriberRoles
    end
    

    def getWholesaleRoles()
        return @wholesaleRoles
    end

    def self.instance()
        StoreRoleFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_user_role_StoreRoleFactory_instance) ? @@jfields_org_allbinary_business_user_role_StoreRoleFactory_instance : nil
    end

    def self.instance=(value)
        StoreRoleFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_user_role_StoreRoleFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_user_role_StoreRoleFactory_instance = StoreRoleFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            StoreRoleFactory.java_static_fields
            return StoreRoleFactory.const_get(name, false) if StoreRoleFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :BasicUserRoleFactory, "org/allbinary/business/user/role/BasicUserRoleFactory" unless const_defined?(:BasicUserRoleFactory, false)

begin
    StoreRoleFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

