# frozen_string_literal: true

module WorkloadPaths
  class Path2268
    INDEX = 2268
    MODEL_OFFSETS = [137, 68, 169, 67, 15, 2, 198, 157].freeze
    SALT = 98404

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
