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
# package org.allbinary.logic.io.file

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Io; module FilePackage

class FilePathData
    attr_accessor :SEPARATORCHAR, :PATH_START

    def jfields_org_allbinary_logic_io_file_FilePathData
        @SEPARATORCHAR = ::File::SEPARATOR
        @PATH_START = ::File::SEPARATOR
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_io_file_FilePathData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_io_file_FilePathData
        if ::File::SEPARATOR == "\\"
            @PATH_START = ::File::SEPARATOR + ::File::SEPARATOR
        end
    end

    def self.instance()
        FilePathData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_io_file_FilePathData_instance) ? @@jfields_org_allbinary_logic_io_file_FilePathData_instance : nil
    end

    def self.instance=(value)
        FilePathData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_io_file_FilePathData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_io_file_FilePathData_instance = FilePathData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            FilePathData.java_static_fields
            return FilePathData.const_get(name, false) if FilePathData.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :File, "java/io/File" unless const_defined?(:File, false); end; end

begin
    FilePathData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

