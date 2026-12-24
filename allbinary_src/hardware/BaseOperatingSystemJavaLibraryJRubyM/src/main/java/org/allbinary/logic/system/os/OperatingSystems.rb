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

class OperatingSystems
    attr_accessor :LINUX, :WINDOWS, :SOLARIS, :WINDOWS2000, :WINDOWS_NT, :WINDOWS_10, :WINDOWS_11, :WINDOWS_VISTA, :WINDOWS_XP, :ANDROID, :HARMONY, :unknownSpecificOSAllowed

    def jfields_org_allbinary_logic_system_os_OperatingSystems
        @LINUX = "Linux"
        @WINDOWS = "Windows"
        @SOLARIS = "Solaris"
        @WINDOWS2000 = "Windows 2000"
        @WINDOWS_NT = "Windows NT"
        @WINDOWS_10 = "Windows 10"
        @WINDOWS_11 = "Windows 11"
        @WINDOWS_VISTA = "Windows Vista"
        @WINDOWS_XP = "Windows XP"
        @ANDROID = @LINUX
        @HARMONY = "HarmonyOS"
        @unknownSpecificOSAllowed = true
    end
    

    def initialize()
        jfields_org_allbinary_logic_system_os_OperatingSystems
    end
    

    def isUnknownSpecificOSAllowed()
        return @unknownSpecificOSAllowed
    end
    

    def setUnknownSpecificOSAllowed(aUnknownSpecificOSAllowed)
        @unknownSpecificOSAllowed = aUnknownSpecificOSAllowed
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_os_OperatingSystems_instance
    end

    def self.instance()
        OperatingSystems.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_os_OperatingSystems_instance) ? @@jfields_org_allbinary_logic_system_os_OperatingSystems_instance : nil
    end

    def self.instance=(value)
        OperatingSystems.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_os_OperatingSystems_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_os_OperatingSystems_instance = OperatingSystems.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OperatingSystems.java_static_fields
            return OperatingSystems.const_get(name, false) if OperatingSystems.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    OperatingSystems.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

