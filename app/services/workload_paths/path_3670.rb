# frozen_string_literal: true

module WorkloadPaths
  class Path3670
    INDEX = 3670
    MODEL_OFFSETS = [76, 12, 69, 18, 175, 153].freeze
    SALT = 60589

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
