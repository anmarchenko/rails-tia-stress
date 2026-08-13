# frozen_string_literal: true

module WorkloadPaths
  class Path4111
    INDEX = 4111
    MODEL_OFFSETS = [197, 100, 67, 18, 72, 96, 110, 46, 50, 166, 27].freeze
    SALT = 19087

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
