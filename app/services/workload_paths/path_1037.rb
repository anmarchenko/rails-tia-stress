# frozen_string_literal: true

module WorkloadPaths
  class Path1037
    INDEX = 1037
    MODEL_OFFSETS = [140, 159, 33, 139, 38, 36, 198, 21, 137, 3, 149].freeze
    SALT = 26399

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
