# frozen_string_literal: true

module WorkloadPaths
  class Path6267
    INDEX = 6267
    MODEL_OFFSETS = [102, 118, 130, 136, 99, 66, 135].freeze
    SALT = 64075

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
