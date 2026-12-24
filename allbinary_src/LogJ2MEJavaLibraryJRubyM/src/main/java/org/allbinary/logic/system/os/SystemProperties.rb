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
# package org.allbinary.logic.system.os

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Os

#ActualPlatform
class SystemProperties
    attr_accessor :OS_NAME, :OS_ARCH, :OS_VERSION, :USER_HOME

    def jfields_org_allbinary_logic_system_os_SystemProperties
        @OS_NAME = "os.name"
        @OS_ARCH = "os.arch"
        @OS_VERSION = "os.version"
        @USER_HOME = "user.home"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_os_SystemProperties_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_system_os_SystemProperties
    end
    

    def getName()
        return ::JavaRuntime::Lang::System.getProperty(@OS_NAME)
    end
    

    def getArch()
        return ::JavaRuntime::Lang::System.getProperty(@OS_ARCH)
    end
    

    def getVersion()
        return ::JavaRuntime::Lang::System.getProperty(@OS_VERSION)
    end
    

    def getUserHomePath()
        return ::JavaRuntime::Lang::System.getProperty(@USER_HOME)
    end

    def self.instance()
        SystemProperties.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_os_SystemProperties_instance) ? @@jfields_org_allbinary_logic_system_os_SystemProperties_instance : nil
    end

    def self.instance=(value)
        SystemProperties.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_os_SystemProperties_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_os_SystemProperties_instance = SystemProperties.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SystemProperties.java_static_fields
            return SystemProperties.const_get(name, false) if SystemProperties.const_defined?(name, false)
            return nil
        end
        super
    end
end

require "java/lang/System"

begin
    SystemProperties.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

