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
# package org.allbinary.logic.communication.log.config.type

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config; module Type

class LogConfigTypeFactory
    attr_accessor :NO_DESCRIPTION, :OS, :FACTORYERROR, :FILE, :FILEERROR, :IDLOGGING, :REPLACE, :REPLACE_INFO, :REPLACEERROR

    def jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory
        @NO_DESCRIPTION = "No Description"
        @OS = LogConfigType.new("Operating System", @NO_DESCRIPTION)
        @FACTORYERROR = LogConfigType.new("Factory Error", @NO_DESCRIPTION)
        @FILE = LogConfigType.new("File", @NO_DESCRIPTION)
        @FILEERROR = LogConfigType.new("File Error", @NO_DESCRIPTION)
        @IDLOGGING = LogConfigType.new("ID Logging", @NO_DESCRIPTION)
        @REPLACE = LogConfigType.new("Replace", @NO_DESCRIPTION)
        @REPLACE_INFO = LogConfigType.new("Replace Info", @NO_DESCRIPTION)
        @REPLACEERROR = LogConfigType.new("Replace Error", @NO_DESCRIPTION)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory
        LogConfigTypes::LOGGING.add(@OS)
        LogConfigTypes::LOGGING.add(@FACTORYERROR)
    end

    def self.instance()
        LogConfigTypeFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance) ? @@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance : nil
    end

    def self.instance=(value)
        LogConfigTypeFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance = LogConfigTypeFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LogConfigTypeFactory.java_static_fields
            return LogConfigTypeFactory.const_get(name, false) if LogConfigTypeFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :LogConfigType, "org/allbinary/logic/communication/log/config/type/LogConfigType" unless const_defined?(:LogConfigType, false)
autoload :LogConfigTypes, "org/allbinary/logic/communication/log/config/type/LogConfigTypes" unless const_defined?(:LogConfigTypes, false)

begin
    LogConfigTypeFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

