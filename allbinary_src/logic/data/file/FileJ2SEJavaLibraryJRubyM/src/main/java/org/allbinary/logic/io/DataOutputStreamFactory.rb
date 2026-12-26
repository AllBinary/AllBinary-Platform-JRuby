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

class DataOutputStreamFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_io_DataOutputStreamFactory_instance
    end
    

    # throws Exception
    def getInstanceForAbFile(file)
        idFileOutputStream = AbFileOutputStream.createFromAbFile(file)
        idOutData = AbDataOutputStream.new(idFileOutputStream)
        return idOutData
    end
    

    # throws Exception
    def getInstance(filePath, fileName)
        fileStreamFactory = FileStreamFactory.getInstance()
        fileOutputStream = fileStreamFactory.getFileOutputStreamInstance(filePath, fileName)
        idOutData = AbDataOutputStream.new(fileOutputStream)
        return idOutData
    end

    def self.instance()
        DataOutputStreamFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_io_DataOutputStreamFactory_instance) ? @@jfields_org_allbinary_logic_io_DataOutputStreamFactory_instance : nil
    end

    def self.instance=(value)
        DataOutputStreamFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_io_DataOutputStreamFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_io_DataOutputStreamFactory_instance = DataOutputStreamFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DataOutputStreamFactory.java_static_fields
            return DataOutputStreamFactory.const_get(name, false) if DataOutputStreamFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :AbFile, "org/allbinary/logic/io/file/AbFile" unless const_defined?(:AbFile, false); end; end; end; end; end
autoload :AbDataOutputStream, "org/allbinary/logic/io/AbDataOutputStream" unless const_defined?(:AbDataOutputStream, false)
autoload :AbFileOutputStream, "org/allbinary/logic/io/AbFileOutputStream" unless const_defined?(:AbFileOutputStream, false)
autoload :FileStreamFactory, "org/allbinary/logic/io/FileStreamFactory" unless const_defined?(:FileStreamFactory, false)

begin
    DataOutputStreamFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

