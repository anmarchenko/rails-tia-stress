# frozen_string_literal: true

module WorkloadPaths
  class Path0772
    INDEX = 772
    MODEL_OFFSETS = [149, 42, 171, 110, 132, 104, 17, 3, 102, 70].freeze
    SALT = 56404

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
