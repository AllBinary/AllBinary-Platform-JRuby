# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing

class InputAutomationClientInformationFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_security_licensing_InputAutomationClientInformationFactory_instance
    end

    def self.instance()
        InputAutomationClientInformationFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_security_licensing_InputAutomationClientInformationFactory_instance) ? @@jfields_org_allbinary_logic_system_security_licensing_InputAutomationClientInformationFactory_instance : nil
    end

    def self.instance=(value)
        InputAutomationClientInformationFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_security_licensing_InputAutomationClientInformationFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_security_licensing_InputAutomationClientInformationFactory_instance = InputAutomationClientInformation.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            InputAutomationClientInformationFactory.java_static_fields
            return InputAutomationClientInformationFactory.const_get(name, false) if InputAutomationClientInformationFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :InputAutomationClientInformation, "org/allbinary/logic/system/security/licensing/InputAutomationClientInformation" unless const_defined?(:InputAutomationClientInformation, false)

begin
    InputAutomationClientInformationFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

