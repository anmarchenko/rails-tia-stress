# frozen_string_literal: true

module WorkloadPaths
  class Path3027
    INDEX = 3027
    MODEL_OFFSETS = [198, 75, 151, 32, 26, 14, 65].freeze
    SALT = 81663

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
