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
# package org.allbinary.logic.communication.http.file.upload

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Communication; module Http; module FilePackage; module Upload

class HttpFilePermissionsUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_communication_http_file_upload_HttpFilePermissionsUtil_instance
    end
    

    # throws Exception
    def create(path)
        file = ::Org::Allbinary::Logic::Io::FilePackage::AbFile.createAbFileFromAbPath(path)
        if !(file.isFile())
            file.createNewFile()
        end
    end

    def self.instance()
        HttpFilePermissionsUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_communication_http_file_upload_HttpFilePermissionsUtil_instance) ? @@jfields_org_allbinary_logic_communication_http_file_upload_HttpFilePermissionsUtil_instance : nil
    end

    def self.instance=(value)
        HttpFilePermissionsUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_communication_http_file_upload_HttpFilePermissionsUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_communication_http_file_upload_HttpFilePermissionsUtil_instance = HttpFilePermissionsUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            HttpFilePermissionsUtil.java_static_fields
            return HttpFilePermissionsUtil.const_get(name, false) if HttpFilePermissionsUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :AbFile, "org/allbinary/logic/io/file/AbFile" unless const_defined?(:AbFile, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module Path; autoload :AbPath, "org/allbinary/logic/io/path/AbPath" unless const_defined?(:AbPath, false); end; end; end; end; end

begin
    HttpFilePermissionsUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

