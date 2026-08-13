# frozen_string_literal: true

module WorkloadPaths
  class Path3164
    INDEX = 3164
    MODEL_OFFSETS = [42, 62, 35, 88, 186, 163].freeze
    SALT = 35274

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
