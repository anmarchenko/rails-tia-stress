# frozen_string_literal: true

module WorkloadPaths
  class Path3688
    INDEX = 3688
    MODEL_OFFSETS = [116, 89, 154, 75, 22, 161, 25, 178, 50, 87, 51].freeze
    SALT = 31801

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
