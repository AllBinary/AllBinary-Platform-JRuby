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
# package org.allbinary.logic.io.path

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Io; module Path

class AbPathUtil
    attr_accessor :NO_ABPATH

    def jfields_org_allbinary_logic_io_path_AbPathUtil
        @NO_ABPATH = AbPath.createAbPath()
    end

    def initialize
        jfields_org_allbinary_logic_io_path_AbPathUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_io_path_AbPathUtil_instance
    end

    def self.instance()
        AbPathUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_io_path_AbPathUtil_instance) ? @@jfields_org_allbinary_logic_io_path_AbPathUtil_instance : nil
    end

    def self.instance=(value)
        AbPathUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_io_path_AbPathUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_io_path_AbPathUtil_instance = AbPathUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AbPathUtil.java_static_fields
            return AbPathUtil.const_get(name, false) if AbPathUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :AbPath, "org/allbinary/logic/io/path/AbPath" unless const_defined?(:AbPath, false)

begin
    AbPathUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

