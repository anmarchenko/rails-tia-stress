# frozen_string_literal: true

module WorkloadPaths
  class Path6850
    INDEX = 6850
    MODEL_OFFSETS = [84, 85, 38, 147, 112, 144, 49].freeze
    SALT = 85560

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
