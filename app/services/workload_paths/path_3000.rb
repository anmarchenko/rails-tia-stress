# frozen_string_literal: true

module WorkloadPaths
  class Path3000
    INDEX = 3000
    MODEL_OFFSETS = [108, 83, 13, 62, 54, 199, 136, 117].freeze
    SALT = 95942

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
