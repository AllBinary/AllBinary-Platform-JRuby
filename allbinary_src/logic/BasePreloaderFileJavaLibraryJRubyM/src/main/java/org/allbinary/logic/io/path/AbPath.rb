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
# package org.allbinary.logic.io.path

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Io; module Path

class AbPath
    attr_accessor :commonSeps, :abPathData, :abPathUtil, :EMPTY_STRING, :schema, :path, :nameP, :hasSchemaP, :numberOfSeps

    def jfields_org_allbinary_logic_io_path_AbPath
        @commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        @abPathData = AbPathData.getInstance()
        @abPathUtil = PathUtil.getInstance()
        @EMPTY_STRING = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @schema = @EMPTY_STRING
        @path = @EMPTY_STRING
        @nameP = @EMPTY_STRING
        @hasSchemaP = false
        @numberOfSeps = 0
    end
    

    def self.createAbPath()
        begin
            _EMPTY_STRING = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
            return AbPath.new(_EMPTY_STRING, _EMPTY_STRING)
        rescue StandardError => ex
            raise RuntimeError.new()
        end
    end
    

    def initialize(aPath, name)
        jfields_org_allbinary_logic_io_path_AbPath
        stringValidationUtil = ::Org::Allbinary::Logic::StringPackage::StringValidationUtil.getInstance()
        if !(stringValidationUtil.isEmpty(aPath))
            @schema = self.getSchema(aPath)
            @nameP = name
            @path = @abPathUtil.adjustEnd(@abPathUtil.adjust(self.getPathFromPath(aPath)))
        else
            self.init()
            if !(stringValidationUtil.isEmpty(name))
                @nameP = name
            end
        end
    end
    

    def init()
        @schema = @EMPTY_STRING
        self.setPath(@abPathData.SEPARATOR)
        @nameP = @EMPTY_STRING
    end
    

    def getSchema(aPath)
        beginIndex = aPath.indexOf(@commonSeps.COLON)
        if beginIndex >= 0
            @hasSchemaP = true
            return aPath[0...beginIndex]
        end
        @hasSchemaP = false
        return @EMPTY_STRING
    end
    

    def hasSchema()
        return @hasSchemaP
    end
    

    # throws Exception
    def getPathFromPath(aPath)
        filePathData = ::Org::Allbinary::Logic::Io::FilePackage::FilePathData.getInstance()
        tempPath = aPath
        if !(self.hasSchema())
            tempPath = @abPathUtil.adjustStart(tempPath)
        else
            beginIndex = tempPath.indexOf(@commonSeps.COLON)
            if beginIndex >= 0
                beginIndex = ((((beginIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while tempPath[beginIndex] == @abPathData.SEPARATORCHAR || tempPath[beginIndex] == filePathData.SEPARATORCHAR
                    beginIndex = ((((beginIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    @numberOfSeps = ((((@numberOfSeps + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if @numberOfSeps > 2
                        raise StandardError.new("Should Not Have More Than Two Seps")
                    end
                end
                tempPath = tempPath[beginIndex...tempPath.length]
            end
        end
        return tempPath
    end
    

    def setName(name)
        @nameP = name
    end
    

    def getName()
        return @nameP
    end
    

    def toString()
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        if self.hasSchema()
            stringBuffer.append(@schema)
            stringBuffer.append(NETWORK_SEP)
        end
        stringBuffer.append(self.getPath())
        stringBuffer.append(@nameP)
        return stringBuffer.to_s
    end
    alias_method :to_s, :toString
    

    def toFileSystemString()
        if self.hasSchema()
            filePathData = ::Org::Allbinary::Logic::Io::FilePackage::FilePathData.getInstance()
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append(@schema)
            stringBuffer.append(@commonSeps.COLON)
            stringBuffer.append(filePathData.PATH_START)
            stringBuffer.append(::Org::Allbinary::Logic::Io::FilePackage::FilePathUtil.adjust(self.getPath()))
            stringBuffer.append(@nameP)
            return stringBuffer.to_s
        else
            return (::Org::Allbinary::Logic::Io::FilePackage::FilePathUtil.adjust(self.getPath())).java_text + (@nameP).java_text
        end
    end
    

    def getPath()
        return @path
    end
    

    def setPath(path)
        @path = path
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:NETWORK_SEP, ":/")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NETWORK_SEP].include?(name)
            AbPath.java_static_fields
            return AbPath.const_get(name, false) if AbPath.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FilePathData, "org/allbinary/logic/io/file/FilePathData" unless const_defined?(:FilePathData, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FilePathUtil, "org/allbinary/logic/io/file/FilePathUtil" unless const_defined?(:FilePathUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringValidationUtil, "org/allbinary/logic/string/StringValidationUtil" unless const_defined?(:StringValidationUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
autoload :AbPathData, "org/allbinary/logic/io/path/AbPathData" unless const_defined?(:AbPathData, false)
autoload :PathUtil, "org/allbinary/logic/io/path/PathUtil" unless const_defined?(:PathUtil, false)

begin
    AbPath.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

