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
# package org.allbinary.logic.java.help

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/net/URL"
# require "javax/help/HelpSet"

module ::Org; module Allbinary; module Logic; module Java; module Help

class JavaHelpSetNotifier
    

    def initialize()
    end
    

    def self.get()
        return @@vector
    end
    

    def self.isNotified(helpSet)
        isNotified = false
        url = helpSet.getHelpSetURL()
        size = @@vector.size()
        urlArray = @@vector.toArray()
        i = 0
        while i < size
            nextURL = urlArray[i]
            if (url.to_s <=> nextURL.to_s) == 0
                isNotified = true
            end
            i += 1
        end
        @@vector.add(url)
        return isNotified
    end

    def self.vector()
        JavaHelpSetNotifier.java_static_fields unless @java_static_fields_started
        return defined?(@@vector) ? @@vector : nil
    end

    def self.vector=(value)
        JavaHelpSetNotifier.java_static_fields unless @java_static_fields_started
        @@vector = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@vector = ::Org::Allbinary::Util::BasicArrayListD.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            JavaHelpSetNotifier.java_static_fields
            return JavaHelpSetNotifier.const_get(name, false) if JavaHelpSetNotifier.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end

begin
    JavaHelpSetNotifier.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

