# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graph

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graph

class E
    

    def newInstance()
        return @@jfields_org_allbinary_graph_E_e
    end

    def self.e()
        E.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graph_E_e) ? @@jfields_org_allbinary_graph_E_e : nil
    end

    def self.e=(value)
        E.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graph_E_e = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graph_E_e = E.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            E.java_static_fields
            return E.const_get(name, false) if E.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    E.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

