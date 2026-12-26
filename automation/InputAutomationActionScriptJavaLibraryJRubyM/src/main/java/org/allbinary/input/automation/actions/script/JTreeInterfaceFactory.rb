# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.input.automation.actions.script

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Automation; module Actions; module Script

class JTreeInterfaceFactory
    attr_accessor :jTreeInterface

    def jfields_org_allbinary_input_automation_actions_script_JTreeInterfaceFactory
        @jTreeInterface = nil unless instance_variable_defined?(:@jTreeInterface)
    end

    def initialize
        jfields_org_allbinary_input_automation_actions_script_JTreeInterfaceFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_input_automation_actions_script_JTreeInterfaceFactory_instance
    end
    

    def set(jTreeInterface)
        @jTreeInterface = jTreeInterface
    end
    

    def getJTreeInterface()
        return @jTreeInterface
    end

    def self.instance()
        JTreeInterfaceFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_input_automation_actions_script_JTreeInterfaceFactory_instance) ? @@jfields_org_allbinary_input_automation_actions_script_JTreeInterfaceFactory_instance : nil
    end

    def self.instance=(value)
        JTreeInterfaceFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_input_automation_actions_script_JTreeInterfaceFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_input_automation_actions_script_JTreeInterfaceFactory_instance = JTreeInterfaceFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            JTreeInterfaceFactory.java_static_fields
            return JTreeInterfaceFactory.const_get(name, false) if JTreeInterfaceFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :JTreeInterface, "org/allbinary/input/automation/actions/script/JTreeInterface" unless const_defined?(:JTreeInterface, false)

begin
    JTreeInterfaceFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

