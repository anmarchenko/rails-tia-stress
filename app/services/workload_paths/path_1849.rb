# frozen_string_literal: true

module WorkloadPaths
  class Path1849
    INDEX = 1849
    MODEL_OFFSETS = [142, 106, 195, 93, 43, 136, 118, 78, 48, 161, 164].freeze
    SALT = 69016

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
