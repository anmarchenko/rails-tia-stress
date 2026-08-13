# frozen_string_literal: true

module WorkloadPaths
  class Path6528
    INDEX = 6528
    MODEL_OFFSETS = [149, 197, 127, 79, 9, 138, 129, 182].freeze
    SALT = 28198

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
