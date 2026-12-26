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

module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing

class LicenseUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_security_licensing_LicenseUtil_instance
    end
    

    def init()
    end
    

    def isRunning()
        java_monitor.synchronize do
        return false
        end
    end
    

    def setRunning(running)
        java_monitor.synchronize do
        end
    end
    

    def shouldWait(commandListener)
        return self.isRunning()
    end

    def self.instance()
        LicenseUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_security_licensing_LicenseUtil_instance) ? @@jfields_org_allbinary_logic_system_security_licensing_LicenseUtil_instance : nil
    end

    def self.instance=(value)
        LicenseUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_security_licensing_LicenseUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_security_licensing_LicenseUtil_instance = LicenseUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LicenseUtil.java_static_fields
            return LicenseUtil.const_get(name, false) if LicenseUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :CommandListener, "javax/microedition/lcdui/CommandListener" unless const_defined?(:CommandListener, false); end; end; end

begin
    LicenseUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

