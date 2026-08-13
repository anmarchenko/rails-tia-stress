# frozen_string_literal: true

module WorkloadPaths
  class Path6539
    INDEX = 6539
    MODEL_OFFSETS = [132, 187, 70, 141, 36, 138, 185, 103, 109, 94].freeze
    SALT = 27360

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
