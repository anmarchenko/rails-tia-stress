# frozen_string_literal: true

module WorkloadPaths
  class Path1626
    INDEX = 1626
    MODEL_OFFSETS = [84, 15, 53, 22, 25, 5, 60].freeze
    SALT = 36488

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
