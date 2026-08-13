# frozen_string_literal: true

module WorkloadPaths
  class Path2337
    INDEX = 2337
    MODEL_OFFSETS = [170, 32, 136, 199, 196, 178, 190, 12].freeze
    SALT = 68117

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
