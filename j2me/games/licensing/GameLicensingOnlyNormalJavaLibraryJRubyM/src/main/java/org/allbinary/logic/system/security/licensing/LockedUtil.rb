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
# package org.allbinary.logic.system.security.licensing

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/system/security/licensing/LockedUtilInterface"

module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing

class LockedUtil
    include LockedUtilInterface
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_security_licensing_LockedUtil_instance
    end
    

    def isLocked()
        return false
    end
    java_overload :isLocked, 0
    

    def isLockedFeature(lockableFeatrue)
        return false
    end
    java_overload :isLockedFeature, 1

    def self.instance()
        LockedUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_security_licensing_LockedUtil_instance) ? @@jfields_org_allbinary_logic_system_security_licensing_LockedUtil_instance : nil
    end

    def self.instance=(value)
        LockedUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_security_licensing_LockedUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_security_licensing_LockedUtil_instance = LockedUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LockedUtil.java_static_fields
            return LockedUtil.const_get(name, false) if LockedUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :LockableFeature, "org/allbinary/logic/system/security/licensing/LockableFeature" unless const_defined?(:LockableFeature, false)

begin
    LockedUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

