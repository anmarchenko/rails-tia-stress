# frozen_string_literal: true

module WorkloadPaths
  class Path5104
    INDEX = 5104
    MODEL_OFFSETS = [144, 117, 168, 161, 103, 79].freeze
    SALT = 27419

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
