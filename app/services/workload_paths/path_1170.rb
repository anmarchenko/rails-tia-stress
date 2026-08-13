# frozen_string_literal: true

module WorkloadPaths
  class Path1170
    INDEX = 1170
    MODEL_OFFSETS = [179, 69, 145, 7, 0, 67, 108, 187, 190, 169, 192, 128].freeze
    SALT = 57182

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
