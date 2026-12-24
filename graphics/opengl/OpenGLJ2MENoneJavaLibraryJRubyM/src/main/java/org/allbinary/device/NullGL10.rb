# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.device

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "javax/microedition/khronos/opengles/GL10"

module ::Org; module Allbinary; module Device

class NullGL10
    include ::Javax::Microedition::Khronos::Opengles::GL10

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_GL10, NullGL10.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_GL10].include?(name)
            NullGL10.java_static_fields
            return NullGL10.const_get(name, false) if NullGL10.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullGL10.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

