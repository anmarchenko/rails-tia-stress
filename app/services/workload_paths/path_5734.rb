# frozen_string_literal: true

module WorkloadPaths
  class Path5734
    INDEX = 5734
    MODEL_OFFSETS = [192, 180, 35, 178, 153, 54, 156, 92, 104, 133, 26].freeze
    SALT = 64478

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
