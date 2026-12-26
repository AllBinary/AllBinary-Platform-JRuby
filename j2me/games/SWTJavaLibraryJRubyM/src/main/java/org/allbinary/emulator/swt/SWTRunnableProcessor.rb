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
require "org/allbinary/emulator/swt/SWTProcessor"

module ::Org; module Allbinary; module Emulator; module Swt

class SWTRunnableProcessor < SWTProcessor
    

    def self.getInstance()
        return @@jfields_org_allbinary_emulator_swt_SWTRunnableProcessor_instanceR
    end
    

    def initialize()
        super()
    end
    

    def process(display)
        @runnable.run()
    end
    java_overload :process, 1, -> { [::Org::Eclipse::Swt::Widgets::Display] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Eclipse::Swt::Widgets::Display)) end

    def self.instanceR()
        SWTRunnableProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_emulator_swt_SWTRunnableProcessor_instanceR) ? @@jfields_org_allbinary_emulator_swt_SWTRunnableProcessor_instanceR : nil
    end

    def self.instanceR=(value)
        SWTRunnableProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_emulator_swt_SWTRunnableProcessor_instanceR = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_emulator_swt_SWTRunnableProcessor_instanceR = SWTRunnableProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SWTRunnableProcessor.java_static_fields
            return SWTRunnableProcessor.const_get(name, false) if SWTRunnableProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Eclipse; module Swt; module Widgets; autoload :Display, "org/eclipse/swt/widgets/Display" unless const_defined?(:Display, false); end; end; end; end

begin
    SWTRunnableProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

