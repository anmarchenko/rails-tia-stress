# frozen_string_literal: true

module WorkloadPaths
  class Path5160
    INDEX = 5160
    MODEL_OFFSETS = [99, 196, 177, 159, 1, 109, 44, 163, 184, 92, 195, 33].freeze
    SALT = 34699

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
