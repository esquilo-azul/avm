# frozen_string_literal: true

module Avm
  module Sources
    class Change
      acts_as_abstract
      common_constructor :source

      # Message for the commit.
      # @return [String]
      def commit_message
        i18n_translate(__method__)
      end

      # @param entry_suffix [String, Symbol]
      # @param values [Hash]
      # @return [String]
      def i18n_translate(entry_suffix, values = {})
        super(entry_suffix, values.merge(__locale: source.locale))
      end

      # @return [String]
      def id
        self.class.name.demodulize.underscore
      end

      # Apply the changes to the source.
      # @return [void]
      def perform
        raise_abstract_method __method__
      end

      # @return [String]
      def to_s
        "#{source}[#{self.class}]"
      end
    end
  end
end
