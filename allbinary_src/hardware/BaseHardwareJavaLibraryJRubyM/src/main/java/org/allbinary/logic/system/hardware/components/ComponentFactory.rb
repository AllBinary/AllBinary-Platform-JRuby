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
# package org.allbinary.logic.system.hardware.components

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Hardware; module Components

class ComponentFactory
    attr_accessor :VGA, :IDE, :SCSI, :BRIDGE, :ETHERNET, :USB, :MULTIMEDIA, :PCI, :RAID, :SMBUS, :PIC, :Class, :UNKNOWN

    def jfields_org_allbinary_logic_system_hardware_components_ComponentFactory
        @VGA = Component.new("VGA")
        @IDE = Component.new("IDE")
        @SCSI = Component.new("SCSI")
        @BRIDGE = Component.new("bridge")
        @ETHERNET = Component.new("Ethernet")
        @USB = Component.new("USB")
        @MULTIMEDIA = Component.new("Multimedia")
        @PCI = Component.new("PCI")
        @RAID = Component.new("RAID")
        @SMBUS = Component.new("SMBus")
        @PIC = Component.new("PIC")
        @Class = Component.new("Class")
        @UNKNOWN = Component.new(::Org::Allbinary::StringPackage::CommonStrings.getInstance().UNKNOWN)
    end

    def initialize
        jfields_org_allbinary_logic_system_hardware_components_ComponentFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_hardware_components_ComponentFactory_instance
    end

    def self.instance()
        ComponentFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_hardware_components_ComponentFactory_instance) ? @@jfields_org_allbinary_logic_system_hardware_components_ComponentFactory_instance : nil
    end

    def self.instance=(value)
        ComponentFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_hardware_components_ComponentFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_hardware_components_ComponentFactory_instance = ComponentFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ComponentFactory.java_static_fields
            return ComponentFactory.const_get(name, false) if ComponentFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
autoload :Component, "org/allbinary/logic/system/hardware/components/Component" unless const_defined?(:Component, false)

begin
    ComponentFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

