# frozen_string_literal: true

module WorkloadPaths
  class Path0737
    INDEX = 737
    MODEL_OFFSETS = [97, 151, 144, 18, 102, 136, 96, 81, 173, 50, 32, 176].freeze
    SALT = 18143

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
