# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module User; module Role

class BasicUserRoles
    attr_accessor :roleVector

    def jfields_org_allbinary_business_user_role_BasicUserRoles
        @roleVector = ::Org::Allbinary::Util::BasicArrayListD.new()
    end

    def initialize
        jfields_org_allbinary_business_user_role_BasicUserRoles
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_user_role_BasicUserRoles_instance
    end
    

    # throws Exception
    def getRole(role)
        roleVector = self.getAll()
        size = roleVector.size()
        index = 0
        while index < size
            userRole = roleVector.get(index)
            if (role <=> userRole.to_s) == 0
                return userRole
            end
            index += 1
        end
        raise StandardError.new("Unable to get role - Unknown Role")
    end
    

    def getAll()
        return @roleVector
    end

    def self.instance()
        BasicUserRoles.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_user_role_BasicUserRoles_instance) ? @@jfields_org_allbinary_business_user_role_BasicUserRoles_instance : nil
    end

    def self.instance=(value)
        BasicUserRoles.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_user_role_BasicUserRoles_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_user_role_BasicUserRoles_instance = BasicUserRoles.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BasicUserRoles.java_static_fields
            return BasicUserRoles.const_get(name, false) if BasicUserRoles.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :BasicUserRole, "org/allbinary/business/user/role/BasicUserRole" unless const_defined?(:BasicUserRole, false)

begin
    BasicUserRoles.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

