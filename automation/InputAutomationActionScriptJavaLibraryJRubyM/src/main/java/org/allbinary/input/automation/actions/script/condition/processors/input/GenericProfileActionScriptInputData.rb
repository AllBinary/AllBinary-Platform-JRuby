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
# package org.allbinary.input.automation.actions.script.condition.processors.input

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Automation; module Actions; module Script; module Condition; module Processors; module Input

class GenericProfileActionScriptInputData
    

    def initialize()
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:NAME, "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME")
        const_set(:TYPE, "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE")
        const_set(:DELAY, "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NAME, :TYPE, :DELAY].include?(name)
            GenericProfileActionScriptInputData.java_static_fields
            return GenericProfileActionScriptInputData.const_get(name, false) if GenericProfileActionScriptInputData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GenericProfileActionScriptInputData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end; end

