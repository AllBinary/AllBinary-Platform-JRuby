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
# package org.allbinary.string

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsProperty"

module ::Org; module Allbinary; module StringPackage

class CommonStrings
    attr_accessor :EMPTY, :CREATE_IMAGE, :PLEASE_WAIT, :PLEASE_WAIT_FOR_SERVER, :PERIODS, :LOADING, :CONSTRUCTOR, :START, :END, :EXCEPTION, :EXCEPTION_LABEL, :CLEANUP, :INIT, :CLOSE, :UP, :DOWN, :LEFT, :RIGHT, :DIRECTION_NAME, :CREATE, :REMOVE, :UPDATE, :DELETE, :delete, :LOAD, :SAVE, :ADD, :DROP, :INSERT, :VISIT, :START_METHOD_NAME, :END_METHOD_NAME, :GET, :PROCESS, :GET_INSTANCE, :GET_LIST, :RUN, :START_RUNNABLE, :RUNNING, :END_RUNNABLE, :DISABLE, :ENABLE, :SUCCESS, :FAILURE, :NOT_IMPLEMENTED, :UNKNOWN, :ON_EVENT, :IS_VALID, :TOSTRING, :ADD_LISTENER, :REMOVE_LISTENER, :SIZE
    alias_method :END_, :END
    alias_method :END_=, :END=

    def jfields_org_allbinary_string_CommonStrings
        @EMPTY = "Empty"
        @CREATE_IMAGE = "createImage"
        @PLEASE_WAIT = "Please Wait"
        @PLEASE_WAIT_FOR_SERVER = "Please Wait Getting Data From Server..."
        @PERIODS = "..."
        @LOADING = "Loading..."
        @CONSTRUCTOR = "Constructor"
        @START = "Start"
        @END = "End"
        @EXCEPTION = "Exception"
        @EXCEPTION_LABEL = "Exception: "
        @CLEANUP = "cleanup"
        @INIT = "init"
        @CLOSE = "close"
        @UP = "up"
        @DOWN = "down"
        @LEFT = "left"
        @RIGHT = "right"
        @DIRECTION_NAME = [@DOWN, @LEFT, @RIGHT, @UP]
        @CREATE = "Create"
        @REMOVE = "Remove"
        @UPDATE = "Update"
        @DELETE = "Delete"
        @delete = "delete"
        @LOAD = "load"
        @SAVE = "save"
        @ADD = "Add"
        @DROP = "Drop"
        @INSERT = "Insert"
        @VISIT = "visit"
        @START_METHOD_NAME = @START
        @END_METHOD_NAME = "end"
        @GET = "get"
        @PROCESS = "process"
        @GET_INSTANCE = "getInstance"
        @GET_LIST = "getList"
        @RUN = "run"
        @START_RUNNABLE = "Start Runnable"
        @RUNNING = "Running"
        @END_RUNNABLE = "End Runnable"
        @DISABLE = "disable"
        @ENABLE = "enable"
        @SUCCESS = "Command Success"
        @FAILURE = "Command Failed"
        @NOT_IMPLEMENTED = "Not Implemented"
        @UNKNOWN = "Unknown"
        @ON_EVENT = "onEvent"
        @IS_VALID = "isValid"
        @TOSTRING = "toString"
        @ADD_LISTENER = "addListener"
        @REMOVE_LISTENER = "removeListener"
        @SIZE = "size"
    end

    def initialize
        jfields_org_allbinary_string_CommonStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_string_CommonStrings_instance
    end

    def self.instance()
        CommonStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_string_CommonStrings_instance) ? @@jfields_org_allbinary_string_CommonStrings_instance : nil
    end

    def self.instance=(value)
        CommonStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_string_CommonStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_string_CommonStrings_instance = CommonStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CommonStrings.java_static_fields
            return CommonStrings.const_get(name, false) if CommonStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    CommonStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

