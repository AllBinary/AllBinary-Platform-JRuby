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
# package org.allbinary.logic.io

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Io

class AbIOSystem
    attr_accessor :type

    def jfields_org_allbinary_logic_io_AbIOSystem
        @type = "java.io"
    end

    def initialize
        jfields_org_allbinary_logic_io_AbIOSystem
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_io_AbIOSystem_instance
    end
    

    def getType()
        return @type
    end
    

    def isType(type)
        if (@type <=> type) == 0
            return true
        else
            return false
        end
    end

    def self.instance()
        AbIOSystem.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_io_AbIOSystem_instance) ? @@jfields_org_allbinary_logic_io_AbIOSystem_instance : nil
    end

    def self.instance=(value)
        AbIOSystem.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_io_AbIOSystem_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_io_AbIOSystem_instance = AbIOSystem.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AbIOSystem.java_static_fields
            return AbIOSystem.const_get(name, false) if AbIOSystem.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    AbIOSystem.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

