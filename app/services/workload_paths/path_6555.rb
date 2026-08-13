# frozen_string_literal: true

module WorkloadPaths
  class Path6555
    INDEX = 6555
    MODEL_OFFSETS = [182, 154, 109, 181, 118, 70, 175, 61].freeze
    SALT = 79175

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
