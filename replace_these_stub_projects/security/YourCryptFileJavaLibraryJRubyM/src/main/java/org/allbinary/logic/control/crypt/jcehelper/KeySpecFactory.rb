# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.logic.control.crypt.jcehelper

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/security/spec/KeySpec"

module ::Org; module Allbinary; module Logic; module ControlPackage; module Crypt; module Jcehelper

class KeySpecFactory
    

    def initialize()
    end
    

    def self.getInstance(algorithm, keyData)
        return nil
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:DES, "DES")
        const_set(:DESEDE, "DESede")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:DES, :DESEDE].include?(name)
            KeySpecFactory.java_static_fields
            return KeySpecFactory.const_get(name, false) if KeySpecFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    KeySpecFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

