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
# package org.allbinary.logic.system.hardware

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Hardware

class HardwareFactory
    attr_accessor :SINGLETON

    def jfields_org_allbinary_logic_system_hardware_HardwareFactory
        @SINGLETON = NoHardware.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_hardware_HardwareFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_system_hardware_HardwareFactory
    end
    

    # throws Exception
    def getInstance(os)
        begin
            return @SINGLETON
        rescue StandardError => e
            raise e
        end
    end

    def self.instance()
        HardwareFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_hardware_HardwareFactory_instance) ? @@jfields_org_allbinary_logic_system_hardware_HardwareFactory_instance : nil
    end

    def self.instance=(value)
        HardwareFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_hardware_HardwareFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_hardware_HardwareFactory_instance = HardwareFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            HardwareFactory.java_static_fields
            return HardwareFactory.const_get(name, false) if HardwareFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module System; module Os; autoload :OperatingSystemInterface, "org/allbinary/logic/system/os/OperatingSystemInterface" unless const_defined?(:OperatingSystemInterface, false); end; end; end; end; end
autoload :HardwareInterface, "org/allbinary/logic/system/hardware/HardwareInterface" unless const_defined?(:HardwareInterface, false)
autoload :NoHardware, "org/allbinary/logic/system/hardware/NoHardware" unless const_defined?(:NoHardware, false)

begin
    HardwareFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

