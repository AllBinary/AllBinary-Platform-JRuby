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
# package org.allbinary.log

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
# require "java/io/BufferedWriter"
# require "java/io/FileReader"
# require "java/io/RandomAccessFile"

module ::Org; module Allbinary; module Log

class FileLog
    

    def initialize()
    end
    

    def self.createLogFile()
        java_monitor.synchronize do
        begin
            @@logFile = ::JavaRuntime::Io::File.new(@@jfields_org_allbinary_log_FileLog_logPath, @@jfields_org_allbinary_log_FileLog_fileName)
            if !(@@firstTime)
                @@fileOut = BufferedWriter.new(::JavaRuntime::Io::FileWriter.new(@@logFile))
            else
                @@firstTime = false
                raFile = RandomAccessFile.new(@@logFile, "rw")
                raFile.seek(raFile.length())
                @@fileOut = BufferedWriter.new(::JavaRuntime::Io::FileWriter.new(raFile.getFD()))
            end
            canWrite = @@logFile.canWrite()
            return canWrite
        rescue StandardError => e
            puts("Error Creating Log: " + (e).java_text)
            return false
        end
        end
    end
    

    def self.createLogFileBackup()
        java_monitor.synchronize do
        begin
            stringMaker = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            @@logFileBak = ::JavaRuntime::Io::File.new(@@jfields_org_allbinary_log_FileLog_logPath, stringMaker.append(@@jfields_org_allbinary_log_FileLog_backupFileName).append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().PERIOD).appendint(@@backupIndex).to_s)
            while @@logFileBak.isFile()
                @@backupIndex = ((((@@backupIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                stringMaker.delete(0, stringMaker.length())
                @@logFileBak = ::JavaRuntime::Io::File.new(@@jfields_org_allbinary_log_FileLog_logPath, stringMaker.append(@@jfields_org_allbinary_log_FileLog_backupFileName).append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().PERIOD).appendint(@@backupIndex).to_s)
            end
            line = ""
            tmpOut = BufferedWriter.new(::JavaRuntime::Io::FileWriter.new(@@logFileBak))
            tmpIn = ::JavaRuntime::Io::BufferedReader.new(FileReader.new(@@logFile))
            while tmpIn.ready()
                line = tmpIn.readLine()
                tmpOut.write(line, 0, line.length)
                tmpOut.newLine()
            end
            tmpOut.flush()
            tmpOut.close()
            tmpIn.close()
            @@logFile.delete()
            return true
        rescue StandardError => e
            puts("Error Creating Backup: " + (e).java_text)
            return false
        end
        end
    end
    

    def self.put_j3_1(specialMessage, anyType, functionName)
        java_monitor.synchronize do
        return FileLog.put(specialMessage, anyType, functionName, nil)
        end
    end
    

    def self.put_j4_1(specialMessage, anyType, functionName, exception)
        java_monitor.synchronize do
        begin
            if @@firstTime == true
                FileLog.createLogFileBackup()
                if FileLog.createLogFile() == false
                    return String.new("Log File Creation Error")
                end
            end
            length = @@logFile.length()
            if length > @@jfields_org_allbinary_log_FileLog_logLength
                if !(FileLog.createLogFileBackup()) || FileLog.createLogFile() == false
                    return String.new("Couldn't Create a Backup file")
                end
            end
            className = JavaSemanticsText.new_string(@@jfields_org_allbinary_log_FileLog_stringUtil.NULL_STRING)
            if functionName == nil
                functionName = JavaSemanticsText.new_string(@@jfields_org_allbinary_log_FileLog_stringUtil.NULL_STRING)
            end
            if specialMessage == nil
                specialMessage = JavaSemanticsText.new_string(@@jfields_org_allbinary_log_FileLog_stringUtil.NULL_STRING)
            end
            if anyType.class.java_name != nil
                className = JavaSemanticsText.new_string(anyType.class.java_name)
            end
            message = ::Org::Allbinary::Logic::Communication::Log::LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
            @@fileOut.write(message, 0, message.length)
            @@fileOut.newLine()
            @@fileOut.flush()
            return JavaSemanticsText.new_string((ORG_ALLBINARY).java_text + (message).java_text)
        rescue StandardError => e
            return JavaSemanticsText.new_string("Error: " + (e).java_text)
        end
        end
    end
    

    def self.put_j3_2(specialMessage, className, functionName)
        java_monitor.synchronize do
        return FileLog.put(specialMessage, className, functionName, nil)
        end
    end
    

    def self.put_j4_2(specialMessage, className, functionName, exception)
        java_monitor.synchronize do
        begin
            if @@firstTime == true
                FileLog.createLogFileBackup()
                if FileLog.createLogFile() == false
                    return String.new("Log File Creation Error")
                end
            end
            length = @@logFile.length()
            if length > @@jfields_org_allbinary_log_FileLog_logLength
                if !(FileLog.createLogFileBackup()) || FileLog.createLogFile() == false
                    return String.new("Couldn't Create a Backup file")
                end
            end
            if functionName == nil
                functionName = JavaSemanticsText.new_string(@@jfields_org_allbinary_log_FileLog_stringUtil.NULL_STRING)
            end
            if specialMessage == nil
                specialMessage = JavaSemanticsText.new_string(@@jfields_org_allbinary_log_FileLog_stringUtil.NULL_STRING)
            end
            message = ::Org::Allbinary::Logic::Communication::Log::LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception)
            @@fileOut.write(message, 0, message.length)
            @@fileOut.newLine()
            @@fileOut.flush()
            return JavaSemanticsText.new_string((ORG_ALLBINARY).java_text + (message).java_text)
        rescue StandardError => e
            return JavaSemanticsText.new_string("Error: " + (e).java_text)
        end
        end
    end

    def self.put(*java_overload_args)
        return put_j3(*java_overload_args) if java_overload_args.length == 3
        return put_j4(*java_overload_args) if java_overload_args.length == 4
        raise ArgumentError, "No method put takes #{java_overload_args.length} arguments"
    end

    def self.put_j3(*java_overload_args)
        return put_j3_2(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String))
        return put_j3_1(*java_overload_args)
    end

    def self.put_j4(*java_overload_args)
        return put_j4_2(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Exception))
        return put_j4_1(*java_overload_args)
    end
    

    def self.getFilePath()
        return (@@jfields_org_allbinary_log_FileLog_logPath).java_text + (@@jfields_org_allbinary_log_FileLog_fileName).java_text
    end

    def self.stringUtil()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_log_FileLog_stringUtil) ? @@jfields_org_allbinary_log_FileLog_stringUtil : nil
    end

    def self.stringUtil=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_log_FileLog_stringUtil = value
    end

    def self.logLength()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_log_FileLog_logLength) ? @@jfields_org_allbinary_log_FileLog_logLength : nil
    end

    def self.logLength=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_log_FileLog_logLength = value
    end

    def self.logPath()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_log_FileLog_logPath) ? @@jfields_org_allbinary_log_FileLog_logPath : nil
    end

    def self.logPath=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_log_FileLog_logPath = value
    end

    def self.extension()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_log_FileLog_extension) ? @@jfields_org_allbinary_log_FileLog_extension : nil
    end

    def self.extension=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_log_FileLog_extension = value
    end

    def self.fileName()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_log_FileLog_fileName) ? @@jfields_org_allbinary_log_FileLog_fileName : nil
    end

    def self.fileName=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_log_FileLog_fileName = value
    end

    def self.backupFileName()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_log_FileLog_backupFileName) ? @@jfields_org_allbinary_log_FileLog_backupFileName : nil
    end

    def self.backupFileName=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_log_FileLog_backupFileName = value
    end

    def self.firstTime()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@firstTime) ? @@firstTime : nil
    end

    def self.firstTime=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@firstTime = value
    end

    def self.logFile()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@logFile) ? @@logFile : nil
    end

    def self.logFile=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@logFile = value
    end

    def self.logFileBak()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@logFileBak) ? @@logFileBak : nil
    end

    def self.logFileBak=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@logFileBak = value
    end

    def self.fileOut()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@fileOut) ? @@fileOut : nil
    end

    def self.fileOut=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@fileOut = value
    end

    def self.backupIndex()
        FileLog.java_static_fields unless @java_static_fields_started
        return defined?(@@backupIndex) ? @@backupIndex : nil
    end

    def self.backupIndex=(value)
        FileLog.java_static_fields unless @java_static_fields_started
        @@backupIndex = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        @@jfields_org_allbinary_log_FileLog_logLength = 33000000
        @@jfields_org_allbinary_log_FileLog_logPath = "g:\\log\\"
        const_set(:ORG_ALLBINARY, "org.allbinary: ")
        @@firstTime = true
        begin
            @@jfields_org_allbinary_log_FileLog_stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @@jfields_org_allbinary_log_FileLog_extension = String.new("dat")
            @@jfields_org_allbinary_log_FileLog_fileName = JavaSemanticsText.new_string("log." + (@@jfields_org_allbinary_log_FileLog_extension).java_text)
            @@jfields_org_allbinary_log_FileLog_backupFileName = @@jfields_org_allbinary_log_FileLog_fileName.concat(".bak")
            @@logFile = ::JavaRuntime::Io::File.new(@@jfields_org_allbinary_log_FileLog_logPath, @@jfields_org_allbinary_log_FileLog_fileName)
            @@logFileBak = nil
            @@fileOut = nil
            @@backupIndex = 0
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:ORG_ALLBINARY].include?(name)
            FileLog.java_static_fields
            return FileLog.const_get(name, false) if FileLog.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :BufferedReader, "java/io/BufferedReader" unless const_defined?(:BufferedReader, false); end; end
module ::JavaRuntime; module Io; autoload :File, "java/io/File" unless const_defined?(:File, false); end; end
module ::JavaRuntime; module Io; autoload :FileWriter, "java/io/FileWriter" unless const_defined?(:FileWriter, false); end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogFormatUtil, "org/allbinary/logic/communication/log/LogFormatUtil" unless const_defined?(:LogFormatUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
require "java/lang/System"

begin
    FileLog.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

