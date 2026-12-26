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
# package org.allbinary.emulator.swt

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Emulator; module Swt

class SWTProcessor
    attr_accessor :runnable

    def jfields_org_allbinary_emulator_swt_SWTProcessor
        @runnable = ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_emulator_swt_SWTProcessor_instance
    end
    

    def initialize()
        jfields_org_allbinary_emulator_swt_SWTProcessor
    end
    

    def process(display)
        display.sleep()
    end

    def self.instance()
        SWTProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_emulator_swt_SWTProcessor_instance) ? @@jfields_org_allbinary_emulator_swt_SWTProcessor_instance : nil
    end

    def self.instance=(value)
        SWTProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_emulator_swt_SWTProcessor_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_emulator_swt_SWTProcessor_instance = SWTProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SWTProcessor.java_static_fields
            return SWTProcessor.const_get(name, false) if SWTProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module ThreadPackage; autoload :NullRunnable, "org/allbinary/thread/NullRunnable" unless const_defined?(:NullRunnable, false); end; end; end
module ::Org; module Eclipse; module Swt; module Widgets; autoload :Display, "org/eclipse/swt/widgets/Display" unless const_defined?(:Display, false); end; end; end; end
require "java/lang/Runnable"

begin
    SWTProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

