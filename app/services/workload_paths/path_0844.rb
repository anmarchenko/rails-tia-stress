# frozen_string_literal: true

module WorkloadPaths
  class Path0844
    INDEX = 844
    MODEL_OFFSETS = [66, 144, 36, 43, 198].freeze
    SALT = 60679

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
