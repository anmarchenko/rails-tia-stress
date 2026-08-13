# frozen_string_literal: true

module WorkloadPaths
  class Path1592
    INDEX = 1592
    MODEL_OFFSETS = [191, 90, 169, 109, 133, 171].freeze
    SALT = 27459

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
