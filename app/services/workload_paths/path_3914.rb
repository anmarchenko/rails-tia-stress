# frozen_string_literal: true

module WorkloadPaths
  class Path3914
    INDEX = 3914
    MODEL_OFFSETS = [11, 23, 155, 186, 113, 56, 79, 42, 153].freeze
    SALT = 99515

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
