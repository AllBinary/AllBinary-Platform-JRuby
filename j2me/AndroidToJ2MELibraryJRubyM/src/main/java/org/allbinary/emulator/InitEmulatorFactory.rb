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
# package org.allbinary.emulator

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Emulator

class InitEmulatorFactory
    attr_accessor :initEmulator

    def jfields_org_allbinary_emulator_InitEmulatorFactory
        @initEmulator = false
    end

    def initialize
        jfields_org_allbinary_emulator_InitEmulatorFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_emulator_InitEmulatorFactory_instance
    end
    

    def setInitEmulator(initEmulator)
        @initEmulator = initEmulator
    end
    

    def isInitEmulator()
        return @initEmulator
    end

    def self.instance()
        InitEmulatorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_emulator_InitEmulatorFactory_instance) ? @@jfields_org_allbinary_emulator_InitEmulatorFactory_instance : nil
    end

    def self.instance=(value)
        InitEmulatorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_emulator_InitEmulatorFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_emulator_InitEmulatorFactory_instance = InitEmulatorFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            InitEmulatorFactory.java_static_fields
            return InitEmulatorFactory.const_get(name, false) if InitEmulatorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    InitEmulatorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

