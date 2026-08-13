# frozen_string_literal: true

module WorkloadPaths
  class Path3501
    INDEX = 3501
    MODEL_OFFSETS = [122, 170, 136, 100, 48, 62, 196, 131, 171, 127, 141].freeze
    SALT = 84958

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
