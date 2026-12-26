# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.osgi.framework

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Osgi; module Framework

module ServiceReference
    include Comparable
    

    def getProperty(key)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getProperty, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def getPropertyKeys()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPropertyKeys, 0
end

end; end; end

