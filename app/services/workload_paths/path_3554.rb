# frozen_string_literal: true

module WorkloadPaths
  class Path3554
    INDEX = 3554
    MODEL_OFFSETS = [186, 198, 158, 142, 1, 164, 92, 29, 127, 153, 74].freeze
    SALT = 76776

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
