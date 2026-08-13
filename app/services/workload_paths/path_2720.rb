# frozen_string_literal: true

module WorkloadPaths
  class Path2720
    INDEX = 2720
    MODEL_OFFSETS = [63, 44, 133, 57, 119, 36, 0, 160, 138, 22].freeze
    SALT = 17580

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
