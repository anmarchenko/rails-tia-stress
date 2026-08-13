# frozen_string_literal: true

module WorkloadPaths
  class Path0527
    INDEX = 527
    MODEL_OFFSETS = [114, 99, 72, 87, 131, 64, 52, 46, 126].freeze
    SALT = 48671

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
