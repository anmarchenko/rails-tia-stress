# frozen_string_literal: true

module WorkloadPaths
  class Path0566
    INDEX = 566
    MODEL_OFFSETS = [156, 20, 165, 128, 21, 192, 62, 169, 85, 113].freeze
    SALT = 93919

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
