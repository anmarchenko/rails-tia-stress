# frozen_string_literal: true

module WorkloadPaths
  class Path2545
    INDEX = 2545
    MODEL_OFFSETS = [55, 94, 144, 178, 83, 169, 158, 112].freeze
    SALT = 17848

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
