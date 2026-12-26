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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Io; module FilePackage

class FileFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_io_file_FileFactory_instance
    end
    

    # throws Exception
    def getInstance_j1(filePath)
        return AbFile.createAbFileFromRawPath(filePath)
    end
    

    # throws Exception
    def getInstance_j2(file, childFilePath)
        return AbFile.createAbFileWithChild(file, childFilePath)
    end
    java_overload_classes(:getInstance_j2) { [AbFile, nil] }

    def getInstance(*java_overload_args)
        return getInstance_j1(*java_overload_args) if java_overload_args.length == 1
        return getInstance_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method getInstance takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def isFile(path)
        file = AbFile.createAbFile(path)
        if file.exists()
            return true
        else
            return false
        end
    end

    def self.instance()
        FileFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_io_file_FileFactory_instance) ? @@jfields_org_allbinary_logic_io_file_FileFactory_instance : nil
    end

    def self.instance=(value)
        FileFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_io_file_FileFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_io_file_FileFactory_instance = FileFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            FileFactory.java_static_fields
            return FileFactory.const_get(name, false) if FileFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :AbFile, "org/allbinary/logic/io/file/AbFile" unless const_defined?(:AbFile, false)

begin
    FileFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

