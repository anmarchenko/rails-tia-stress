# frozen_string_literal: true

module WorkloadPaths
  class Path3214
    INDEX = 3214
    MODEL_OFFSETS = [139, 13, 182, 97, 152, 188, 123, 115, 30].freeze
    SALT = 95139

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
