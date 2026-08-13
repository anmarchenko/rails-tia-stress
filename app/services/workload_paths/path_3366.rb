# frozen_string_literal: true

module WorkloadPaths
  class Path3366
    INDEX = 3366
    MODEL_OFFSETS = [75, 165, 141, 169, 95, 113, 114].freeze
    SALT = 66369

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
